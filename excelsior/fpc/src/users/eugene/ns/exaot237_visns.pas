unit ExAot237_visNS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/visNS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init237(var Image: TCodeModule);
procedure Run237(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init237(var Image: TCodeModule);
  const DataBytes: array[0..2279] of Byte = (
    118,105,115,78,83,0,0,0,37,51,36,35,104,0,0,0,45,37,51,36,35,104,0,0,37,53,36,35,104,0,0,0,
    45,37,53,36,35,104,0,0,37,57,36,35,104,0,0,0,45,37,57,36,35,104,0,0,37,100,40,37,100,40,37,115,
    41,41,0,0,40,82,37,100,41,0,0,0,70,37,100,0,70,37,100,0,70,37,100,0,70,37,100,0,82,37,100,0,
    40,82,37,100,41,0,0,0,70,80,0,0,83,80,0,0,83,66,0,0,114,101,115,95,109,111,100,101,95,49,52,0,
    64,0,0,0,37,35,104,0,69,88,84,40,0,0,0,0,41,43,0,0,112,111,112,0,112,117,115,104,0,0,0,0,
    116,111,115,0,40,70,80,41,0,0,0,0,40,83,80,41,0,0,0,0,40,83,66,41,0,0,0,0,42,37,43,100,
    32,32,32,91,37,35,104,93,0,0,0,0,105,108,108,101,103,97,108,95,109,111,100,101,0,0,0,0,34,2,0,0,
    34,2,0,0,34,2,0,0,34,2,0,0,34,2,0,0,34,2,0,0,34,2,0,0,34,2,0,0,149,2,0,0,
    149,2,0,0,149,2,0,0,149,2,0,0,149,2,0,0,149,2,0,0,149,2,0,0,149,2,0,0,167,2,0,0,
    173,2,0,0,179,2,0,0,90,3,0,0,185,2,0,0,196,2,0,0,223,2,0,0,246,2,0,0,32,3,0,0,
    44,3,0,0,56,3,0,0,68,3,0,0,66,87,68,81,0,0,0,0,91,82,37,100,58,37,99,93,0,0,0,0,
    32,32,0,0,36,48,37,36,50,104,104,32,0,0,0,0,36,48,37,36,52,104,104,32,0,0,0,0,36,48,37,36,
    56,104,104,32,0,0,0,0,236,3,0,0,254,3,0,0,41,4,0,0,22,4,0,0,36,37,36,56,104,32,0,0,
    36,37,36,56,104,0,0,0,36,37,36,56,104,32,0,0,129,4,0,0,111,4,0,0,37,45,56,46,56,115,32,0,
    235,4,0,0,244,4,0,0,7,5,0,0,253,4,0,0,101,113,110,101,99,115,99,99,104,105,108,115,103,116,108,101,
    102,115,102,99,108,111,104,115,108,116,103,101,114,32,63,63,0,0,0,0,42,37,43,100,32,32,32,91,37,52,35,36,
    104,93,0,0,98,115,114,0,114,101,116,0,99,120,112,0,114,120,112,0,114,101,116,116,0,0,0,0,114,101,116,105,
    0,0,0,0,115,97,118,101,0,0,0,0,37,123,125,0,114,101,115,116,111,114,101,0,37,123,125,0,101,110,116,101,
    114,0,0,0,37,123,125,32,32,0,0,0,101,120,105,116,0,0,0,0,37,123,125,0,110,111,112,0,119,97,105,116,
    0,0,0,0,100,105,97,0,102,108,97,103,0,0,0,0,115,118,99,0,98,112,116,0,228,5,0,0,236,5,0,0,
    243,5,0,0,250,5,0,0,1,6,0,0,8,6,0,0,14,6,0,0,36,6,0,0,60,6,0,0,83,6,0,0,
    107,6,0,0,113,6,0,0,119,6,0,0,125,6,0,0,131,6,0,0,137,6,0,0,97,100,100,0,109,111,118,0,
    99,109,112,0,115,117,98,0,110,101,103,0,100,105,118,0,109,117,108,0,97,98,115,0,198,6,0,0,55,7,0,0,
    212,6,0,0,55,7,0,0,226,6,0,0,55,7,0,0,55,7,0,0,55,7,0,0,240,6,0,0,55,7,0,0,
    254,6,0,0,55,7,0,0,55,7,0,0,55,7,0,0,55,7,0,0,55,7,0,0,12,7,0,0,55,7,0,0,
    55,7,0,0,55,7,0,0,55,7,0,0,55,7,0,0,55,7,0,0,55,7,0,0,26,7,0,0,55,7,0,0,
    40,7,0,0,105,110,100,101,120,0,0,0,82,37,100,32,32,0,0,0,101,120,116,0,82,37,100,32,32,0,0,0,
    105,110,115,0,82,37,100,32,32,0,0,0,99,104,101,99,107,0,0,0,82,37,100,32,32,0,0,0,114,111,116,0,
    97,115,104,0,99,98,105,116,0,0,0,0,99,98,105,116,105,0,0,0,108,115,104,0,115,98,105,116,0,0,0,0,
    115,98,105,116,105,0,0,0,110,101,103,0,110,111,116,0,97,98,115,0,99,111,109,0,105,98,105,116,105,0,0,0,
    93,8,0,0,107,8,0,0,121,8,0,0,135,8,0,0,6,9,0,0,149,8,0,0,163,8,0,0,177,8,0,0,
    191,8,0,0,205,8,0,0,6,9,0,0,6,9,0,0,219,8,0,0,233,8,0,0,247,8,0,0,109,111,118,109,
    0,0,0,0,99,109,112,109,0,0,0,0,105,110,115,115,0,0,0,0,37,100,58,37,100,0,0,0,101,120,116,115,
    0,0,0,0,37,100,58,37,100,0,0,0,109,111,118,120,98,119,0,0,109,111,118,122,98,119,0,0,109,111,118,122,
    98,100,0,0,109,111,118,122,119,100,0,0,109,111,118,120,98,100,0,0,109,111,118,120,119,100,0,0,109,117,108,0,
    109,101,105,0,100,101,105,0,113,117,111,0,114,101,109,0,109,111,100,0,100,105,118,0,62,9,0,0,77,9,0,0,
    92,9,0,0,131,9,0,0,170,9,0,0,190,9,0,0,210,9,0,0,247,9,0,0,28,10,0,0,42,10,0,0,
    127,10,0,0,56,10,0,0,70,10,0,0,84,10,0,0,98,10,0,0,112,10,0,0,66,0,0,0,87,0,0,0,
    85,0,0,0,109,111,118,115,116,0,0,0,109,111,118,115,0,0,0,0,99,109,112,115,116,0,0,0,99,109,112,115,
    0,0,0,0,115,101,116,99,102,103,0,0,73,0,0,0,70,0,0,0,77,0,0,0,67,0,0,0,115,107,112,115,
    116,0,0,0,115,107,112,115,0,0,0,0,231,10,0,0,2,11,0,0,29,11,0,0,101,11,0,0,98,112,114,48,
    0,0,0,0,98,112,114,49,0,0,0,0,112,102,48,0,112,102,49,0,115,99,0,0,109,115,114,0,98,99,110,116,
    0,0,0,0,112,116,98,48,0,0,0,0,112,116,98,49,0,0,0,0,101,105,97,0,32,32,0,0,152,11,0,0,
    164,11,0,0,17,12,0,0,17,12,0,0,176,11,0,0,188,11,0,0,17,12,0,0,17,12,0,0,200,11,0,0,
    17,12,0,0,212,11,0,0,224,11,0,0,236,11,0,0,248,11,0,0,17,12,0,0,4,12,0,0,114,100,118,97,
    108,0,0,0,119,114,118,97,108,0,0,0,108,109,114,0,115,109,114,0,79,12,0,0,122,12,0,0,122,12,0,0,
    122,12,0,0,88,12,0,0,122,12,0,0,122,12,0,0,122,12,0,0,97,12,0,0,122,12,0,0,122,12,0,0,
    122,12,0,0,109,12,0,0,51,69,0,0,54,69,0,0,164,12,0,0,167,12,0,0,170,12,0,0,173,12,0,0,
    176,12,0,0,195,12,0,0,179,12,0,0,195,12,0,0,195,12,0,0,195,12,0,0,182,12,0,0,185,12,0,0,
    188,12,0,0,195,12,0,0,191,12,0,0,97,100,100,0,99,109,112,0,98,105,99,0,97,100,100,99,0,0,0,0,
    109,111,118,0,111,114,0,0,115,117,98,0,97,100,100,114,0,0,0,0,37,36,50,104,32,37,36,50,104,0,0,0,
    97,110,100,0,115,117,98,99,0,0,0,0,116,98,105,116,0,0,0,0,120,111,114,0,253,12,0,0,11,13,0,0,
    25,13,0,0,190,13,0,0,39,13,0,0,53,13,0,0,67,13,0,0,190,13,0,0,81,13,0,0,95,13,0,0,
    129,13,0,0,190,13,0,0,143,13,0,0,157,13,0,0,171,13,0,0,185,13,0,0,99,120,112,100,0,0,0,0,
    98,105,99,112,115,114,0,0,106,117,109,112,0,0,0,0,98,105,115,112,115,114,0,0,97,100,106,115,112,0,0,0,
    106,115,114,0,99,97,115,101,0,0,0,0,227,13,0,0,245,13,0,0,9,14,0,0,27,14,0,0,117,14,0,0,
    47,14,0,0,58,14,0,0,76,14,0,0,85,80,83,82,0,0,0,0,70,80,0,0,83,80,0,0,83,66,0,0,
    80,83,82,0,73,78,84,66,65,83,69,0,77,79,68,0,32,32,0,0,140,14,0,0,225,14,0,0,225,14,0,0,
    225,14,0,0,225,14,0,0,225,14,0,0,225,14,0,0,225,14,0,0,152,14,0,0,164,14,0,0,176,14,0,0,
    225,14,0,0,225,14,0,0,188,14,0,0,200,14,0,0,212,14,0,0,97,100,100,113,0,0,0,0,37,100,32,32,
    0,0,0,0,99,109,112,113,0,0,0,0,37,100,32,32,0,0,0,0,115,112,114,0,97,99,98,0,37,100,32,32,
    0,0,0,0,109,111,118,113,0,0,0,0,37,100,32,32,0,0,0,0,108,112,114,0,37,36,50,104,32,37,36,50,
    104,0,0,0,48,15,0,0,73,15,0,0,98,15,0,0,112,15,0,0,122,15,0,0,149,15,0,0,174,15,0,0,
    188,15,0,0,37,36,35,52,104,58,32,0,37,53,100,32,91,37,52,104,104,93,0,0,37,36,50,104,0,0,0,0,
    87,16,0,0,125,16,0,0,125,16,0,0,125,16,0,0,93,16,0,0,125,16,0,0,125,16,0,0,125,16,0,0,
    108,16,0,0,125,16,0,0,120,16,0,0,120,16,0,0,114,16,0,0,120,16,0,0,9,16,0,0,24,16,0,0,
    140,16,0,0,221,15,0,0,129,16,0,0,160,0,0,0,167,0,0,0,19,1,0,0,205,1,0,0,15,2,0,0,
    244,1,0,0,101,3,0,0,138,3,0,0,209,3,0,0,173,3,0,0,84,4,0,0,48,4,0,0,171,4,0,0,
    190,4,0,0,22,5,0,0,85,5,0,0,144,5,0,0,167,5,0,0,212,5,0,0,178,5,0,0,148,6,0,0,
    59,7,0,0,158,7,0,0,230,7,0,0,45,8,0,0,13,9,0,0,197,10,0,0,134,10,0,0,34,12,0,0,
    136,11,0,0,126,12,0,0,137,12,0,0,148,12,0,0,202,12,0,0,194,13,0,0,124,14,0,0,239,14,0,0,
    7,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'visNS'; Path := Name+'.pas';
    Pool := 528; Procs := 40; Code := Procs;
    Multi := 1; Extra := 2;
    Globals := 14; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
  end end;

procedure Run237(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B160, B166;
  var v1, v2: LongInt;
  begin
    case PC of
      160: goto B160;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B160:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    D.Store(v2);
    PC := 166;
    D.IndirectCall();
    Exit;
  B166:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B167, B170, B177, B183, B185, B190, B197, B205, B215, B217, B223, B230, B233, B241, B247, B253, B265, B267;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      167: goto B167;
      170: goto B170;
      177: goto B177;
      183: goto B183;
      185: goto B185;
      190: goto B190;
      197: goto B197;
      205: goto B205;
      215: goto B215;
      217: goto B217;
      223: goto B223;
      230: goto B230;
      233: goto B233;
      241: goto B241;
      247: goto B247;
      253: goto B253;
      265: goto B265;
      267: goto B267;
    else D.Trap('invalid continuation') end;
  B167:
    D.Reserve(1);
    PC := 170;
    D.Enter(3,D.Frame^);
    Exit;
  B170:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(190); goto B190 end else begin D.Step(177); goto B177 end;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 64);
    if v2=0 then begin D.Step(185); goto B185 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (128));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(223); goto B223 end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (63);
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.ResultWord(v3);
    D.SaveValues();
    PC := 205;
    D.Enter(3,D.Frame^);
    Exit;
  B205:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 < 8192);
    if v5=0 then begin D.Step(217); goto B217 end else begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16384));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(233); goto B233 end else begin D.Step(230); goto B230 end;
  B230:
    D.Trap('TRAP 72');
    Exit;
  B233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (63);
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.ResultWord(v3);
    D.SaveValues();
    PC := 241;
    D.Enter(3,D.Frame^);
    Exit;
  B241:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    D.ResultWord(v5);
    D.SaveValues();
    PC := 247;
    D.Enter(3,D.Frame^);
    Exit;
  B247:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    D.ResultWord(v5);
    D.SaveValues();
    PC := 253;
    D.Enter(3,D.Frame^);
    Exit;
  B253:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 < 33554432);
    if v5=0 then begin D.Step(267); goto B267 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1073741824));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B275, B278, B285, B291, B303, B306, B321, B324, B331, B339, B349, B361, B364, B380, B383, B390, B393, B401, B407, B413, B425, B437, B440, B458;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      275: goto B275;
      278: goto B278;
      285: goto B285;
      291: goto B291;
      303: goto B303;
      306: goto B306;
      321: goto B321;
      324: goto B324;
      331: goto B331;
      339: goto B339;
      349: goto B349;
      361: goto B361;
      364: goto B364;
      380: goto B380;
      383: goto B383;
      390: goto B390;
      393: goto B393;
      401: goto B401;
      407: goto B407;
      413: goto B413;
      425: goto B425;
      437: goto B437;
      440: goto B440;
      458: goto B458;
    else D.Trap('invalid continuation') end;
  B275:
    D.Reserve(1);
    PC := 278;
    D.Enter(3,D.Frame^);
    Exit;
  B278:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(324); goto B324 end else begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 64);
    if v2=0 then begin D.Step(306); goto B306 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 303;
    D.Invoke(D.Target(1),12);
    Exit;
  B303:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B306:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(128) - (v3));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 321;
    D.Invoke(D.Target(1),12);
    Exit;
  B321:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(383); goto B383 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (63);
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.ResultWord(v3);
    D.SaveValues();
    PC := 339;
    D.Enter(3,D.Frame^);
    Exit;
  B339:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 < 8192);
    if v5=0 then begin D.Step(364); goto B364 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 361;
    D.Invoke(D.Target(1),12);
    Exit;
  B361:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B364:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(16384) - (v3));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 380;
    D.Invoke(D.Target(1),12);
    Exit;
  B380:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(393); goto B393 end else begin D.Step(390); goto B390 end;
  B390:
    D.Trap('TRAP 72');
    Exit;
  B393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (63);
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.ResultWord(v3);
    D.SaveValues();
    PC := 401;
    D.Enter(3,D.Frame^);
    Exit;
  B401:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    D.ResultWord(v5);
    D.SaveValues();
    PC := 407;
    D.Enter(3,D.Frame^);
    Exit;
  B407:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    D.ResultWord(v5);
    D.SaveValues();
    PC := 413;
    D.Enter(3,D.Frame^);
    Exit;
  B413:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 < 33554432);
    if v5=0 then begin D.Step(440); goto B440 end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Pool()+10;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 437;
    D.Invoke(D.Target(1),12);
    Exit;
  B437:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(1073741824) - (v3));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 458;
    D.Invoke(D.Target(1),12);
    Exit;
  B458:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B461, B473, B476, B482, B490, B493, B499;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      461: goto B461;
      473: goto B473;
      476: goto B476;
      482: goto B482;
      490: goto B490;
      493: goto B493;
      499: goto B499;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (28));
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(15) shr (v4 and 31)));
    if v5=0 then begin D.Step(482); goto B482 end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 476;
    D.Enter(3,D.Frame^);
    Exit;
  B476:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Global(6);
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 0);
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (28));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(15) shr (v2 and 31)));
    if v3=0 then begin D.Step(499); goto B499 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 493;
    D.Enter(3,D.Frame^);
    Exit;
  B493:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Global(6);
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 1);
    begin D.Step(499); goto B499 end;
  B499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B500, B505, B507, B524;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      500: goto B500;
      505: goto B505;
      507: goto B507;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B500:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 505;
    D.Enter(4,D.Frame^);
    Exit;
  B505:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 507;
    D.Enter(4,D.Frame^);
    Exit;
  B507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+14;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 524;
    D.Invoke(D.Target(1),12);
    Exit;
  B524:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B527, B543, B546, B551, B563, B566, B571, B583, B586, B591, B603, B606, B611, B623, B626, B631, B643, B646, B658, B661, B662, B676, B679, B684, B685, B690, B691, B696, B697, B707, B708, B718, B726, B732, B735, B745, B746, B756, B757, B758, B762, B772, B773, B778, B788, B789, B799, B800, B801, B811, B812, B813, B823, B824, B825, B835, B836, B837, B854, B857, B858, B868;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      527: goto B527;
      543: goto B543;
      546: goto B546;
      551: goto B551;
      563: goto B563;
      566: goto B566;
      571: goto B571;
      583: goto B583;
      586: goto B586;
      591: goto B591;
      603: goto B603;
      606: goto B606;
      611: goto B611;
      623: goto B623;
      626: goto B626;
      631: goto B631;
      643: goto B643;
      646: goto B646;
      658: goto B658;
      661: goto B661;
      662: goto B662;
      676: goto B676;
      679: goto B679;
      684: goto B684;
      685: goto B685;
      690: goto B690;
      691: goto B691;
      696: goto B696;
      697: goto B697;
      707: goto B707;
      708: goto B708;
      718: goto B718;
      726: goto B726;
      732: goto B732;
      735: goto B735;
      745: goto B745;
      746: goto B746;
      756: goto B756;
      757: goto B757;
      758: goto B758;
      762: goto B762;
      772: goto B772;
      773: goto B773;
      778: goto B778;
      788: goto B788;
      789: goto B789;
      799: goto B799;
      800: goto B800;
      801: goto B801;
      811: goto B811;
      812: goto B812;
      813: goto B813;
      823: goto B823;
      824: goto B824;
      825: goto B825;
      835: goto B835;
      836: goto B836;
      837: goto B837;
      854: goto B854;
      857: goto B857;
      858: goto B858;
      868: goto B868;
    else D.Trap('invalid continuation') end;
  B527:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+55;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord((v4>=0) and (v4<=27));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(857); goto B857 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(566); goto B566 end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 563;
    D.Invoke(D.Target(1),12);
    Exit;
  B563:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(586); goto B586 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 583;
    D.Invoke(D.Target(1),12);
    Exit;
  B583:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(606); goto B606 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 603;
    D.Invoke(D.Target(1),12);
    Exit;
  B603:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(626); goto B626 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Pool()+21;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 623;
    D.Invoke(D.Target(1),12);
    Exit;
  B623:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(646); goto B646 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Pool()+22;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 643;
    D.Invoke(D.Target(1),12);
    Exit;
  B643:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B646:
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 658;
    D.Invoke(D.Target(1),12);
    Exit;
  B658:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B661:
    PC := 662;
    D.Enter(5,D.Frame^);
    Exit;
  B662:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (7);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 676;
    D.Invoke(D.Target(1),12);
    Exit;
  B676:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B679:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 684;
    D.Enter(8,D.Frame^);
    Exit;
  B684:
    D.ReturnFrame();
    Exit;
  B685:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 690;
    D.Enter(8,D.Frame^);
    Exit;
  B690:
    D.ReturnFrame();
    Exit;
  B691:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 696;
    D.Enter(8,D.Frame^);
    Exit;
  B696:
    D.ReturnFrame();
    Exit;
  B697:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 707;
    D.Invoke(D.Target(1),12);
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 718;
    D.Invoke(D.Target(1),12);
    Exit;
  B718:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 726;
    D.Enter(4,D.Frame^);
    Exit;
  B726:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 732;
    D.Invoke(D.Target(1),12);
    Exit;
  B732:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B735:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 745;
    D.Invoke(D.Target(1),12);
    Exit;
  B745:
    PC := 746;
    D.Enter(5,D.Frame^);
    Exit;
  B746:
    v1 := D.Pool()+36;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 756;
    D.Invoke(D.Target(1),12);
    Exit;
  B756:
    PC := 757;
    D.Enter(5,D.Frame^);
    Exit;
  B757:
    D.ReturnFrame();
    Exit;
  B758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(773); goto B773 end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 772;
    D.Invoke(D.Target(1),12);
    Exit;
  B772:
    D.ReturnFrame();
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(789); goto B789 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Pool()+38;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 788;
    D.Invoke(D.Target(1),12);
    Exit;
  B788:
    D.ReturnFrame();
    Exit;
  B789:
    v1 := D.Pool()+40;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 799;
    D.Invoke(D.Target(1),12);
    Exit;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    PC := 801;
    D.Enter(5,D.Frame^);
    Exit;
  B801:
    v1 := D.Pool()+41;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 811;
    D.Invoke(D.Target(1),12);
    Exit;
  B811:
    D.ReturnFrame();
    Exit;
  B812:
    PC := 813;
    D.Enter(5,D.Frame^);
    Exit;
  B813:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 823;
    D.Invoke(D.Target(1),12);
    Exit;
  B823:
    D.ReturnFrame();
    Exit;
  B824:
    PC := 825;
    D.Enter(5,D.Frame^);
    Exit;
  B825:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 835;
    D.Invoke(D.Target(1),12);
    Exit;
  B835:
    D.ReturnFrame();
    Exit;
  B836:
    PC := 837;
    D.Enter(4,D.Frame^);
    Exit;
  B837:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+47;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 854;
    D.Invoke(D.Target(1),12);
    Exit;
  B854:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B857:
    v1 := D.Argument();
    begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Pool()+51;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 868;
    D.Invoke(D.Target(1),12);
    Exit;
  B868:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B869, B878, B903;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      869: goto B869;
      878: goto B878;
      903: goto B903;
    else D.Trap('invalid continuation') end;
  B869:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,3 and 31);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 878;
    D.Enter(7,D.Frame^);
    Exit;
  B878:
    v1 := D.Pool()+85;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (7);
    D.Store(v4);
    v5 := D.Pool()+83;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) - (28));
    if (v7<0) or (v7>4) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 903;
    D.Invoke(D.Target(1),12);
    Exit;
  B903:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B906, B915, B922, B924, B927, B940;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      906: goto B906;
      915: goto B915;
      922: goto B922;
      924: goto B924;
      927: goto B927;
      940: goto B940;
    else D.Trap('invalid continuation') end;
  B906:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(924); goto B924 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 922;
    D.Enter(9,D.Frame^);
    Exit;
  B922:
    begin D.Step(927); goto B927 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 927;
    D.Enter(7,D.Frame^);
    Exit;
  B927:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+88;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 940;
    D.Invoke(D.Target(1),12);
    Exit;
  B940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B941, B944, B952, B962, B972;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      941: goto B941;
      944: goto B944;
      952: goto B952;
      962: goto B962;
      972: goto B972;
    else D.Trap('invalid continuation') end;
  B941:
    D.Reserve(1);
    PC := 944;
    D.Enter(3,D.Frame^);
    Exit;
  B944:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(v2);
    D.SaveValues();
    PC := 952;
    D.Enter(3,D.Frame^);
    Exit;
  B952:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.ResultWord(v5);
    D.SaveValues();
    PC := 962;
    D.Enter(3,D.Frame^);
    Exit;
  B962:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.ResultWord(v5);
    D.SaveValues();
    PC := 972;
    D.Enter(3,D.Frame^);
    Exit;
  B972:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B977, B991, B994, B995, B1001, B1004, B1005, B1018, B1022, B1023, B1027, B1042, B1046, B1047, B1060, B1064, B1065, B1068;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      977: goto B977;
      991: goto B991;
      994: goto B994;
      995: goto B995;
      1001: goto B1001;
      1004: goto B1004;
      1005: goto B1005;
      1018: goto B1018;
      1022: goto B1022;
      1023: goto B1023;
      1027: goto B1027;
      1042: goto B1042;
      1046: goto B1046;
      1047: goto B1047;
      1060: goto B1060;
      1064: goto B1064;
      1065: goto B1065;
      1068: goto B1068;
    else D.Trap('invalid continuation') end;
  B977:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+98;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 20);
    if v5=0 then begin D.Step(995); goto B995 end else begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 994;
    D.Enter(10,D.Frame^);
    Exit;
  B994:
    D.ReturnFrame();
    Exit;
  B995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1004:
    PC := 1005;
    D.Enter(3,D.Frame^);
    Exit;
  B1005:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+89;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1018;
    D.Invoke(D.Target(1),12);
    Exit;
  B1018:
    D.Release(1);
    begin D.Step(1068); goto B1068 end;
  B1022:
    PC := 1023;
    D.Enter(3,D.Frame^);
    Exit;
  B1023:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (8 and 31));
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1027;
    D.Enter(3,D.Frame^);
    Exit;
  B1027:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Pool()+92;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v7);
    D.ResultWord(v5);
    D.ResultWord(8);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1042;
    D.Invoke(D.Target(1),12);
    Exit;
  B1042:
    D.Release(1);
    begin D.Step(1068); goto B1068 end;
  B1046:
    PC := 1047;
    D.Enter(12,D.Frame^);
    Exit;
  B1047:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+95;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1060;
    D.Invoke(D.Target(1),12);
    Exit;
  B1060:
    D.Release(1);
    begin D.Step(1068); goto B1068 end;
  B1064:
    v1 := D.Argument();
    begin D.Step(1065); goto B1065 end;
  B1065:
    D.Trap('TRAP 72');
    Exit;
  B1068:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1072, B1075, B1083, B1093, B1103;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1072: goto B1072;
      1075: goto B1075;
      1083: goto B1083;
      1093: goto B1093;
      1103: goto B1103;
    else D.Trap('invalid continuation') end;
  B1072:
    D.Reserve(1);
    PC := 1075;
    D.Enter(3,D.Frame^);
    Exit;
  B1075:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1083;
    D.Enter(3,D.Frame^);
    Exit;
  B1083:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.ResultWord(v5);
    D.SaveValues();
    PC := 1093;
    D.Enter(3,D.Frame^);
    Exit;
  B1093:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.ResultWord(v5);
    D.SaveValues();
    PC := 1103;
    D.Enter(3,D.Frame^);
    Exit;
  B1103:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1108, B1122, B1125, B1126, B1132, B1135, B1136, B1149, B1153, B1154, B1167, B1170, B1183, B1187, B1191;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1108: goto B1108;
      1122: goto B1122;
      1125: goto B1125;
      1126: goto B1126;
      1132: goto B1132;
      1135: goto B1135;
      1136: goto B1136;
      1149: goto B1149;
      1153: goto B1153;
      1154: goto B1154;
      1167: goto B1167;
      1170: goto B1170;
      1183: goto B1183;
      1187: goto B1187;
      1191: goto B1191;
    else D.Trap('invalid continuation') end;
  B1108:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 20);
    if v5=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1125;
    D.Enter(10,D.Frame^);
    Exit;
  B1125:
    D.ReturnFrame();
    Exit;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1187); goto B1187 end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1135:
    PC := 1136;
    D.Enter(14,D.Frame^);
    Exit;
  B1136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+102;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1149;
    D.Invoke(D.Target(1),12);
    Exit;
  B1149:
    D.Release(1);
    begin D.Step(1191); goto B1191 end;
  B1153:
    PC := 1154;
    D.Enter(14,D.Frame^);
    Exit;
  B1154:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+104;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1167;
    D.Invoke(D.Target(1),12);
    Exit;
  B1167:
    D.Release(1);
    PC := 1170;
    D.Enter(14,D.Frame^);
    Exit;
  B1170:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+106;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1183;
    D.Invoke(D.Target(1),12);
    Exit;
  B1183:
    D.Release(1);
    begin D.Step(1191); goto B1191 end;
  B1187:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1191:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1195, B1211;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1195: goto B1195;
      1211: goto B1211;
    else D.Trap('invalid continuation') end;
  B1195:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+110;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1211;
    D.Invoke(D.Target(1),12);
    Exit;
  B1211:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1214, B1228, B1235, B1250, B1256, B1259, B1268, B1277, B1286, B1287, B1290, B1301;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1214: goto B1214;
      1228: goto B1228;
      1235: goto B1235;
      1250: goto B1250;
      1256: goto B1256;
      1259: goto B1259;
      1268: goto B1268;
      1277: goto B1277;
      1286: goto B1286;
      1287: goto B1287;
      1290: goto B1290;
      1301: goto B1301;
    else D.Trap('invalid continuation') end;
  B1214:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+112;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1250); goto B1250 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1228); goto B1228 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(98);
    begin D.Step(1290); goto B1290 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(119);
    begin D.Step(1290); goto B1290 end;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(100);
    begin D.Step(1290); goto B1290 end;
  B1286:
    v1 := D.Argument();
    begin D.Step(1287); goto B1287 end;
  B1287:
    D.Trap('TRAP 72');
    Exit;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 1301;
    D.Enter(15,D.Frame^);
    Exit;
  B1301:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1302, B1312, B1319, B1334, B1337, B1346, B1353, B1364;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1302: goto B1302;
      1312: goto B1312;
      1319: goto B1319;
      1334: goto B1334;
      1337: goto B1337;
      1346: goto B1346;
      1353: goto B1353;
      1364: goto B1364;
    else D.Trap('invalid continuation') end;
  B1302:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1334); goto B1334 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1312); goto B1312 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(102);
    begin D.Step(1353); goto B1353 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(108);
    begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 1364;
    D.Enter(15,D.Frame^);
    Exit;
  B1364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1365, B1414, B1419, B1420, B1423;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1365: goto B1365;
      1414: goto B1414;
      1419: goto B1419;
      1420: goto B1420;
      1423: goto B1423;
    else D.Trap('invalid continuation') end;
  B1365:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v4,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Pool()+116;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (v8));
    if (v9<0) or (v9>32) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Pool()+116;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v14) + (1));
    if (v15<0) or (v15>32) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v12,v15)];
    D.Bytes[D.ByteIndex(v11,2)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v17,3)] := Byte(0);
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := Ord((Cardinal(v18)<32) and Odd(Cardinal(11) shr (v18 and 31)));
    if v19=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 1419;
    D.Enter(16,D.Frame^);
    Exit;
  B1419:
    D.ReturnFrame();
    Exit;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1423;
    D.Enter(15,D.Frame^);
    Exit;
  B1423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1424, B1427, B1444;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1424: goto B1424;
      1427: goto B1427;
      1444: goto B1444;
    else D.Trap('invalid continuation') end;
  B1424:
    D.Reserve(1);
    PC := 1427;
    D.Enter(4,D.Frame^);
    Exit;
  B1427:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+125;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1444;
    D.Invoke(D.Target(1),12);
    Exit;
  B1444:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1447, B1455, B1457;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1447: goto B1447;
      1455: goto B1455;
      1457: goto B1457;
    else D.Trap('invalid continuation') end;
  B1447:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(1);
    D.ResultWord(98);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1455;
    D.Enter(18,D.Frame^);
    Exit;
  B1455:
    PC := 1457;
    D.Enter(19,D.Frame^);
    Exit;
  B1457:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1458, B1467, B1472, B1481, B1490;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1458: goto B1458;
      1467: goto B1467;
      1472: goto B1472;
      1481: goto B1481;
      1490: goto B1490;
    else D.Trap('invalid continuation') end;
  B1458:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(7) - (v2));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1481); goto B1481 end;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1492, B1505, B1508, B1513, B1515, B1516, B1521, B1522, B1523, B1528, B1529, B1530, B1535, B1536, B1537, B1542, B1543, B1544, B1549, B1550, B1555, B1563, B1569, B1572, B1577, B1585, B1587, B1593, B1596, B1601, B1609, B1615, B1618, B1619, B1624, B1632, B1634, B1640, B1643, B1648, B1649, B1654, B1655, B1660, B1661, B1666, B1667, B1672, B1673, B1678, B1679, B1683;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1492: goto B1492;
      1505: goto B1505;
      1508: goto B1508;
      1513: goto B1513;
      1515: goto B1515;
      1516: goto B1516;
      1521: goto B1521;
      1522: goto B1522;
      1523: goto B1523;
      1528: goto B1528;
      1529: goto B1529;
      1530: goto B1530;
      1535: goto B1535;
      1536: goto B1536;
      1537: goto B1537;
      1542: goto B1542;
      1543: goto B1543;
      1544: goto B1544;
      1549: goto B1549;
      1550: goto B1550;
      1555: goto B1555;
      1563: goto B1563;
      1569: goto B1569;
      1572: goto B1572;
      1577: goto B1577;
      1585: goto B1585;
      1587: goto B1587;
      1593: goto B1593;
      1596: goto B1596;
      1601: goto B1601;
      1609: goto B1609;
      1615: goto B1615;
      1618: goto B1618;
      1619: goto B1619;
      1624: goto B1624;
      1632: goto B1632;
      1634: goto B1634;
      1640: goto B1640;
      1643: goto B1643;
      1648: goto B1648;
      1649: goto B1649;
      1654: goto B1654;
      1655: goto B1655;
      1660: goto B1660;
      1661: goto B1661;
      1666: goto B1666;
      1667: goto B1667;
      1672: goto B1672;
      1673: goto B1673;
      1678: goto B1678;
      1679: goto B1679;
      1683: goto B1683;
    else D.Trap('invalid continuation') end;
  B1492:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+158;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=15));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1508:
    v1 := D.Pool()+129;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1513;
    D.Enter(15,D.Frame^);
    Exit;
  B1513:
    PC := 1515;
    D.Enter(19,D.Frame^);
    Exit;
  B1515:
    D.ReturnFrame();
    Exit;
  B1516:
    v1 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1521;
    D.Enter(15,D.Frame^);
    Exit;
  B1521:
    PC := 1522;
    D.Enter(5,D.Frame^);
    Exit;
  B1522:
    D.ReturnFrame();
    Exit;
  B1523:
    v1 := D.Pool()+131;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1528;
    D.Enter(15,D.Frame^);
    Exit;
  B1528:
    PC := 1529;
    D.Enter(5,D.Frame^);
    Exit;
  B1529:
    D.ReturnFrame();
    Exit;
  B1530:
    v1 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1535;
    D.Enter(15,D.Frame^);
    Exit;
  B1535:
    PC := 1536;
    D.Enter(5,D.Frame^);
    Exit;
  B1536:
    D.ReturnFrame();
    Exit;
  B1537:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1542;
    D.Enter(15,D.Frame^);
    Exit;
  B1542:
    PC := 1543;
    D.Enter(5,D.Frame^);
    Exit;
  B1543:
    D.ReturnFrame();
    Exit;
  B1544:
    v1 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1549;
    D.Enter(15,D.Frame^);
    Exit;
  B1549:
    D.ReturnFrame();
    Exit;
  B1550:
    v1 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1555;
    D.Enter(15,D.Frame^);
    Exit;
  B1555:
    v1 := D.Pool()+139;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1563;
    D.Enter(3,D.Frame^);
    Exit;
  B1563:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1569;
    D.Invoke(D.Target(1),12);
    Exit;
  B1569:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1572:
    v1 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1577;
    D.Enter(15,D.Frame^);
    Exit;
  B1577:
    v1 := D.Pool()+142;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1585;
    D.Enter(3,D.Frame^);
    Exit;
  B1585:
    PC := 1587;
    D.Enter(22,D.Frame^);
    Exit;
  B1587:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1593;
    D.Invoke(D.Target(1),12);
    Exit;
  B1593:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1596:
    v1 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1601;
    D.Enter(15,D.Frame^);
    Exit;
  B1601:
    v1 := D.Pool()+145;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1609;
    D.Enter(3,D.Frame^);
    Exit;
  B1609:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1615;
    D.Invoke(D.Target(1),12);
    Exit;
  B1615:
    D.Release(1);
    PC := 1618;
    D.Enter(5,D.Frame^);
    Exit;
  B1618:
    D.ReturnFrame();
    Exit;
  B1619:
    v1 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1624;
    D.Enter(15,D.Frame^);
    Exit;
  B1624:
    v1 := D.Pool()+149;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1632;
    D.Enter(3,D.Frame^);
    Exit;
  B1632:
    PC := 1634;
    D.Enter(22,D.Frame^);
    Exit;
  B1634:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1640;
    D.Invoke(D.Target(1),12);
    Exit;
  B1640:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1643:
    v1 := D.Pool()+150;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1648;
    D.Enter(15,D.Frame^);
    Exit;
  B1648:
    D.ReturnFrame();
    Exit;
  B1649:
    v1 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1654;
    D.Enter(15,D.Frame^);
    Exit;
  B1654:
    D.ReturnFrame();
    Exit;
  B1655:
    v1 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1660;
    D.Enter(15,D.Frame^);
    Exit;
  B1660:
    D.ReturnFrame();
    Exit;
  B1661:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1666;
    D.Enter(15,D.Frame^);
    Exit;
  B1666:
    D.ReturnFrame();
    Exit;
  B1667:
    v1 := D.Pool()+156;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1672;
    D.Enter(15,D.Frame^);
    Exit;
  B1672:
    D.ReturnFrame();
    Exit;
  B1673:
    v1 := D.Pool()+157;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1678;
    D.Enter(15,D.Frame^);
    Exit;
  B1678:
    D.ReturnFrame();
    Exit;
  B1679:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1683:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1684, B1691, B1708, B1724, B1731, B1734, B1741, B1744, B1747, B1748, B1755, B1758, B1761, B1762, B1769, B1772, B1775, B1776, B1783, B1786, B1789, B1790, B1797, B1800, B1803, B1804, B1811, B1814, B1817, B1818, B1825, B1828, B1831, B1832, B1839, B1842, B1845, B1846, B1847, B1850;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1684: goto B1684;
      1691: goto B1691;
      1708: goto B1708;
      1724: goto B1724;
      1731: goto B1731;
      1734: goto B1734;
      1741: goto B1741;
      1744: goto B1744;
      1747: goto B1747;
      1748: goto B1748;
      1755: goto B1755;
      1758: goto B1758;
      1761: goto B1761;
      1762: goto B1762;
      1769: goto B1769;
      1772: goto B1772;
      1775: goto B1775;
      1776: goto B1776;
      1783: goto B1783;
      1786: goto B1786;
      1789: goto B1789;
      1790: goto B1790;
      1797: goto B1797;
      1800: goto B1800;
      1803: goto B1803;
      1804: goto B1804;
      1811: goto B1811;
      1814: goto B1814;
      1817: goto B1817;
      1818: goto B1818;
      1825: goto B1825;
      1828: goto B1828;
      1831: goto B1831;
      1832: goto B1832;
      1839: goto B1839;
      1842: goto B1842;
      1845: goto B1845;
      1846: goto B1846;
      1847: goto B1847;
      1850: goto B1850;
    else D.Trap('invalid continuation') end;
  B1684:
    D.Reserve(6);
    v1 := D.Pool()+182;
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1691;
    D.Enter(3,D.Frame^);
    Exit;
  B1691:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := v4 and (31);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,6 and 31);
    D.Words[D.Check(D.Frame^+7)] := v7;
    PC := 1708;
    D.Enter(3,D.Frame^);
    Exit;
  B1708:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1724;
    D.Enter(6,D.Frame^);
    Exit;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=26));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1734:
    v1 := D.Pool()+174;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1741;
    D.Enter(17,D.Frame^);
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1744;
    D.Enter(13,D.Frame^);
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1747;
    D.Enter(10,D.Frame^);
    Exit;
  B1747:
    D.ReturnFrame();
    Exit;
  B1748:
    v1 := D.Pool()+175;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1755;
    D.Enter(17,D.Frame^);
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1758;
    D.Enter(13,D.Frame^);
    Exit;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1761;
    D.Enter(10,D.Frame^);
    Exit;
  B1761:
    D.ReturnFrame();
    Exit;
  B1762:
    v1 := D.Pool()+176;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1769;
    D.Enter(17,D.Frame^);
    Exit;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1772;
    D.Enter(13,D.Frame^);
    Exit;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1775;
    D.Enter(13,D.Frame^);
    Exit;
  B1775:
    D.ReturnFrame();
    Exit;
  B1776:
    v1 := D.Pool()+177;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1783;
    D.Enter(17,D.Frame^);
    Exit;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1786;
    D.Enter(13,D.Frame^);
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1789;
    D.Enter(10,D.Frame^);
    Exit;
  B1789:
    D.ReturnFrame();
    Exit;
  B1790:
    v1 := D.Pool()+178;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1797;
    D.Enter(17,D.Frame^);
    Exit;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1800;
    D.Enter(13,D.Frame^);
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1803;
    D.Enter(10,D.Frame^);
    Exit;
  B1803:
    D.ReturnFrame();
    Exit;
  B1804:
    v1 := D.Pool()+179;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1811;
    D.Enter(17,D.Frame^);
    Exit;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1814;
    D.Enter(13,D.Frame^);
    Exit;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1817;
    D.Enter(10,D.Frame^);
    Exit;
  B1817:
    D.ReturnFrame();
    Exit;
  B1818:
    v1 := D.Pool()+180;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1825;
    D.Enter(17,D.Frame^);
    Exit;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1828;
    D.Enter(13,D.Frame^);
    Exit;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1831;
    D.Enter(10,D.Frame^);
    Exit;
  B1831:
    D.ReturnFrame();
    Exit;
  B1832:
    v1 := D.Pool()+181;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1839;
    D.Enter(17,D.Frame^);
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1842;
    D.Enter(13,D.Frame^);
    Exit;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1845;
    D.Enter(10,D.Frame^);
    Exit;
  B1845:
    D.ReturnFrame();
    Exit;
  B1846:
    v1 := D.Argument();
    begin D.Step(1847); goto B1847 end;
  B1847:
    D.Trap('TRAP 72');
    Exit;
  B1850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1851, B1854, B1874, B1890, B1893, B1900, B1912, B1917, B1920, B1921, B1928, B1940, B1945, B1948, B1949;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1851: goto B1851;
      1854: goto B1854;
      1874: goto B1874;
      1890: goto B1890;
      1893: goto B1893;
      1900: goto B1900;
      1912: goto B1912;
      1917: goto B1917;
      1920: goto B1920;
      1921: goto B1921;
      1928: goto B1928;
      1940: goto B1940;
      1945: goto B1945;
      1948: goto B1948;
      1949: goto B1949;
    else D.Trap('invalid continuation') end;
  B1851:
    D.Reserve(6);
    PC := 1854;
    D.Enter(3,D.Frame^);
    Exit;
  B1854:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,3 and 31);
    v5 := v4 and (7);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord((Cardinal(2)<32) and Odd(Cardinal(v8) shr (2 and 31)));
    D.Words[D.Check(D.Frame^+9)] := v9;
    PC := 1874;
    D.Enter(3,D.Frame^);
    Exit;
  B1874:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1890;
    D.Enter(6,D.Frame^);
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Pool()+209;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1900;
    D.Enter(16,D.Frame^);
    Exit;
  B1900:
    v1 := D.Pool()+211;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1912;
    D.Invoke(D.Target(1),12);
    Exit;
  B1912:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1917;
    D.Enter(11,D.Frame^);
    Exit;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1920;
    D.Enter(11,D.Frame^);
    Exit;
  B1920:
    D.ReturnFrame();
    Exit;
  B1921:
    v1 := D.Pool()+213;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1928;
    D.Enter(16,D.Frame^);
    Exit;
  B1928:
    v1 := D.Pool()+214;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1940;
    D.Invoke(D.Target(1),12);
    Exit;
  B1940:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1945;
    D.Enter(10,D.Frame^);
    Exit;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1948;
    D.Enter(10,D.Frame^);
    Exit;
  B1948:
    PC := 1949;
    D.Enter(5,D.Frame^);
    Exit;
  B1949:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1950, B1953, B1973, B1976, B1977, B1993, B2000, B2012, B2017, B2020, B2021;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1950: goto B1950;
      1953: goto B1953;
      1973: goto B1973;
      1976: goto B1976;
      1977: goto B1977;
      1993: goto B1993;
      2000: goto B2000;
      2012: goto B2012;
      2017: goto B2017;
      2020: goto B2020;
      2021: goto B2021;
    else D.Trap('invalid continuation') end;
  B1950:
    D.Reserve(5);
    PC := 1953;
    D.Enter(3,D.Frame^);
    Exit;
  B1953:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,3 and 31);
    v5 := v4 and (7);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord((Cardinal(2)<32) and Odd(Cardinal(v8) shr (2 and 31)));
    if v9=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1973); goto B1973 end;
  B1973:
    D.Trap('TRAP 72');
    Exit;
  B1976:
    PC := 1977;
    D.Enter(3,D.Frame^);
    Exit;
  B1977:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1993;
    D.Enter(6,D.Frame^);
    Exit;
  B1993:
    v1 := D.Pool()+216;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2000;
    D.Enter(16,D.Frame^);
    Exit;
  B2000:
    v1 := D.Pool()+217;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2012;
    D.Invoke(D.Target(1),12);
    Exit;
  B2012:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2017;
    D.Enter(11,D.Frame^);
    Exit;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2020;
    D.Enter(10,D.Frame^);
    Exit;
  B2020:
    PC := 2021;
    D.Enter(5,D.Frame^);
    Exit;
  B2021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2022, B2025, B2045, B2048, B2049, B2065, B2072, B2084, B2089, B2092;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2022: goto B2022;
      2025: goto B2025;
      2045: goto B2045;
      2048: goto B2048;
      2049: goto B2049;
      2065: goto B2065;
      2072: goto B2072;
      2084: goto B2084;
      2089: goto B2089;
      2092: goto B2092;
    else D.Trap('invalid continuation') end;
  B2022:
    D.Reserve(5);
    PC := 2025;
    D.Enter(3,D.Frame^);
    Exit;
  B2025:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,3 and 31);
    v5 := v4 and (7);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord((Cardinal(2)<32) and Odd(Cardinal(v8) shr (2 and 31)));
    if v9=0 then begin D.Step(2048); goto B2048 end else begin D.Step(2045); goto B2045 end;
  B2045:
    D.Trap('TRAP 72');
    Exit;
  B2048:
    PC := 2049;
    D.Enter(3,D.Frame^);
    Exit;
  B2049:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2065;
    D.Enter(6,D.Frame^);
    Exit;
  B2065:
    v1 := D.Pool()+219;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 2072;
    D.Enter(16,D.Frame^);
    Exit;
  B2072:
    v1 := D.Pool()+221;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2084;
    D.Invoke(D.Target(1),12);
    Exit;
  B2084:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2089;
    D.Enter(10,D.Frame^);
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2092;
    D.Enter(11,D.Frame^);
    Exit;
  B2092:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2093, B2100, B2116, B2132, B2138, B2141, B2148, B2151, B2154, B2155, B2162, B2165, B2168, B2169, B2176, B2179, B2182, B2183, B2190, B2193, B2196, B2197, B2204, B2207, B2210, B2211, B2218, B2221, B2224, B2225, B2232, B2235, B2238, B2239, B2246, B2249, B2252, B2253, B2260, B2263, B2266, B2267, B2274, B2277, B2280, B2281, B2288, B2291, B2294, B2295, B2302, B2305, B2308, B2309, B2310, B2316;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2093: goto B2093;
      2100: goto B2100;
      2116: goto B2116;
      2132: goto B2132;
      2138: goto B2138;
      2141: goto B2141;
      2148: goto B2148;
      2151: goto B2151;
      2154: goto B2154;
      2155: goto B2155;
      2162: goto B2162;
      2165: goto B2165;
      2168: goto B2168;
      2169: goto B2169;
      2176: goto B2176;
      2179: goto B2179;
      2182: goto B2182;
      2183: goto B2183;
      2190: goto B2190;
      2193: goto B2193;
      2196: goto B2196;
      2197: goto B2197;
      2204: goto B2204;
      2207: goto B2207;
      2210: goto B2210;
      2211: goto B2211;
      2218: goto B2218;
      2221: goto B2221;
      2224: goto B2224;
      2225: goto B2225;
      2232: goto B2232;
      2235: goto B2235;
      2238: goto B2238;
      2239: goto B2239;
      2246: goto B2246;
      2249: goto B2249;
      2252: goto B2252;
      2253: goto B2253;
      2260: goto B2260;
      2263: goto B2263;
      2266: goto B2266;
      2267: goto B2267;
      2274: goto B2274;
      2277: goto B2277;
      2280: goto B2280;
      2281: goto B2281;
      2288: goto B2288;
      2291: goto B2291;
      2294: goto B2294;
      2295: goto B2295;
      2302: goto B2302;
      2305: goto B2305;
      2308: goto B2308;
      2309: goto B2309;
      2310: goto B2310;
      2316: goto B2316;
    else D.Trap('invalid continuation') end;
  B2093:
    D.Reserve(6);
    v1 := D.Pool()+240;
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 2100;
    D.Enter(3,D.Frame^);
    Exit;
  B2100:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    PC := 2116;
    D.Enter(3,D.Frame^);
    Exit;
  B2116:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2132;
    D.Enter(6,D.Frame^);
    Exit;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=14));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2309); goto B2309 end else begin D.Step(2138); goto B2138 end;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2141:
    v1 := D.Pool()+223;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2148;
    D.Enter(16,D.Frame^);
    Exit;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2151;
    D.Enter(11,D.Frame^);
    Exit;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2154;
    D.Enter(10,D.Frame^);
    Exit;
  B2154:
    D.ReturnFrame();
    Exit;
  B2155:
    v1 := D.Pool()+224;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2162;
    D.Enter(16,D.Frame^);
    Exit;
  B2162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2165;
    D.Enter(11,D.Frame^);
    Exit;
  B2165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2168;
    D.Enter(10,D.Frame^);
    Exit;
  B2168:
    D.ReturnFrame();
    Exit;
  B2169:
    v1 := D.Pool()+225;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2176;
    D.Enter(16,D.Frame^);
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2179;
    D.Enter(11,D.Frame^);
    Exit;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2182;
    D.Enter(10,D.Frame^);
    Exit;
  B2182:
    D.ReturnFrame();
    Exit;
  B2183:
    v1 := D.Pool()+227;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 2190;
    D.Enter(16,D.Frame^);
    Exit;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2193;
    D.Enter(11,D.Frame^);
    Exit;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2196;
    D.Enter(10,D.Frame^);
    Exit;
  B2196:
    D.ReturnFrame();
    Exit;
  B2197:
    v1 := D.Pool()+229;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2204;
    D.Enter(16,D.Frame^);
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2207;
    D.Enter(11,D.Frame^);
    Exit;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2210;
    D.Enter(10,D.Frame^);
    Exit;
  B2210:
    D.ReturnFrame();
    Exit;
  B2211:
    v1 := D.Pool()+230;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2218;
    D.Enter(16,D.Frame^);
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2221;
    D.Enter(11,D.Frame^);
    Exit;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2224;
    D.Enter(10,D.Frame^);
    Exit;
  B2224:
    D.ReturnFrame();
    Exit;
  B2225:
    v1 := D.Pool()+232;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 2232;
    D.Enter(16,D.Frame^);
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2235;
    D.Enter(11,D.Frame^);
    Exit;
  B2235:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2238;
    D.Enter(10,D.Frame^);
    Exit;
  B2238:
    D.ReturnFrame();
    Exit;
  B2239:
    v1 := D.Pool()+234;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2246;
    D.Enter(16,D.Frame^);
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2249;
    D.Enter(11,D.Frame^);
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2252;
    D.Enter(10,D.Frame^);
    Exit;
  B2252:
    D.ReturnFrame();
    Exit;
  B2253:
    v1 := D.Pool()+235;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2260;
    D.Enter(16,D.Frame^);
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2263;
    D.Enter(11,D.Frame^);
    Exit;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2266;
    D.Enter(10,D.Frame^);
    Exit;
  B2266:
    D.ReturnFrame();
    Exit;
  B2267:
    v1 := D.Pool()+236;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2274;
    D.Enter(16,D.Frame^);
    Exit;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2277;
    D.Enter(11,D.Frame^);
    Exit;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2280;
    D.Enter(10,D.Frame^);
    Exit;
  B2280:
    D.ReturnFrame();
    Exit;
  B2281:
    v1 := D.Pool()+237;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2288;
    D.Enter(16,D.Frame^);
    Exit;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2291;
    D.Enter(11,D.Frame^);
    Exit;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2294;
    D.Enter(10,D.Frame^);
    Exit;
  B2294:
    D.ReturnFrame();
    Exit;
  B2295:
    v1 := D.Pool()+238;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 2302;
    D.Enter(16,D.Frame^);
    Exit;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2305;
    D.Enter(11,D.Frame^);
    Exit;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2308;
    D.Enter(10,D.Frame^);
    Exit;
  B2308:
    D.ReturnFrame();
    Exit;
  B2309:
    v1 := D.Argument();
    begin D.Step(2310); goto B2310 end;
  B2310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B2316:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2317, B2324, B2340, B2356, B2363, B2366, B2373, B2376, B2379, B2380, B2381, B2388, B2391, B2394, B2395, B2396, B2403, B2406, B2409, B2410, B2432, B2435, B2442, B2445, B2448, B2449, B2471, B2474, B2478, B2483, B2486, B2489, B2490, B2493, B2494, B2498, B2503, B2506, B2509, B2510, B2513, B2514, B2518, B2523, B2526, B2529, B2530, B2535, B2540, B2543, B2546, B2547, B2550, B2551, B2555, B2560, B2563, B2566, B2567, B2572, B2577, B2580, B2583, B2584, B2587, B2588, B2595, B2598, B2601, B2602, B2609, B2612, B2615, B2616, B2623, B2626, B2629, B2630, B2637, B2640, B2643, B2644, B2651, B2654, B2657, B2658, B2665, B2668, B2671, B2672, B2679, B2682, B2685, B2686, B2687, B2693;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2317: goto B2317;
      2324: goto B2324;
      2340: goto B2340;
      2356: goto B2356;
      2363: goto B2363;
      2366: goto B2366;
      2373: goto B2373;
      2376: goto B2376;
      2379: goto B2379;
      2380: goto B2380;
      2381: goto B2381;
      2388: goto B2388;
      2391: goto B2391;
      2394: goto B2394;
      2395: goto B2395;
      2396: goto B2396;
      2403: goto B2403;
      2406: goto B2406;
      2409: goto B2409;
      2410: goto B2410;
      2432: goto B2432;
      2435: goto B2435;
      2442: goto B2442;
      2445: goto B2445;
      2448: goto B2448;
      2449: goto B2449;
      2471: goto B2471;
      2474: goto B2474;
      2478: goto B2478;
      2483: goto B2483;
      2486: goto B2486;
      2489: goto B2489;
      2490: goto B2490;
      2493: goto B2493;
      2494: goto B2494;
      2498: goto B2498;
      2503: goto B2503;
      2506: goto B2506;
      2509: goto B2509;
      2510: goto B2510;
      2513: goto B2513;
      2514: goto B2514;
      2518: goto B2518;
      2523: goto B2523;
      2526: goto B2526;
      2529: goto B2529;
      2530: goto B2530;
      2535: goto B2535;
      2540: goto B2540;
      2543: goto B2543;
      2546: goto B2546;
      2547: goto B2547;
      2550: goto B2550;
      2551: goto B2551;
      2555: goto B2555;
      2560: goto B2560;
      2563: goto B2563;
      2566: goto B2566;
      2567: goto B2567;
      2572: goto B2572;
      2577: goto B2577;
      2580: goto B2580;
      2583: goto B2583;
      2584: goto B2584;
      2587: goto B2587;
      2588: goto B2588;
      2595: goto B2595;
      2598: goto B2598;
      2601: goto B2601;
      2602: goto B2602;
      2609: goto B2609;
      2612: goto B2612;
      2615: goto B2615;
      2616: goto B2616;
      2623: goto B2623;
      2626: goto B2626;
      2629: goto B2629;
      2630: goto B2630;
      2637: goto B2637;
      2640: goto B2640;
      2643: goto B2643;
      2644: goto B2644;
      2651: goto B2651;
      2654: goto B2654;
      2657: goto B2657;
      2658: goto B2658;
      2665: goto B2665;
      2668: goto B2668;
      2671: goto B2671;
      2672: goto B2672;
      2679: goto B2679;
      2682: goto B2682;
      2685: goto B2685;
      2686: goto B2686;
      2687: goto B2687;
      2693: goto B2693;
    else D.Trap('invalid continuation') end;
  B2317:
    D.Reserve(6);
    v1 := D.Pool()+286;
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 2324;
    D.Enter(3,D.Frame^);
    Exit;
  B2324:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    PC := 2340;
    D.Enter(3,D.Frame^);
    Exit;
  B2340:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2356;
    D.Enter(6,D.Frame^);
    Exit;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=15));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2686); goto B2686 end else begin D.Step(2363); goto B2363 end;
  B2363:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2366:
    v1 := D.Pool()+255;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2373;
    D.Enter(16,D.Frame^);
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2376;
    D.Enter(10,D.Frame^);
    Exit;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2379;
    D.Enter(10,D.Frame^);
    Exit;
  B2379:
    PC := 2380;
    D.Enter(5,D.Frame^);
    Exit;
  B2380:
    D.ReturnFrame();
    Exit;
  B2381:
    v1 := D.Pool()+257;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2388;
    D.Enter(16,D.Frame^);
    Exit;
  B2388:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2391;
    D.Enter(10,D.Frame^);
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2394;
    D.Enter(10,D.Frame^);
    Exit;
  B2394:
    PC := 2395;
    D.Enter(5,D.Frame^);
    Exit;
  B2395:
    D.ReturnFrame();
    Exit;
  B2396:
    v1 := D.Pool()+259;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2403;
    D.Enter(16,D.Frame^);
    Exit;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2406;
    D.Enter(11,D.Frame^);
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2409;
    D.Enter(10,D.Frame^);
    Exit;
  B2409:
    PC := 2410;
    D.Enter(3,D.Frame^);
    Exit;
  B2410:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+261;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (31);
    v8 := LongInt(Int64(v7) + (1));
    D.Store(v8);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2432;
    D.Invoke(D.Target(1),12);
    Exit;
  B2432:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B2435:
    v1 := D.Pool()+263;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2442;
    D.Enter(16,D.Frame^);
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2445;
    D.Enter(11,D.Frame^);
    Exit;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2448;
    D.Enter(10,D.Frame^);
    Exit;
  B2448:
    PC := 2449;
    D.Enter(3,D.Frame^);
    Exit;
  B2449:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+265;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (31);
    v8 := LongInt(Int64(v7) + (1));
    D.Store(v8);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2471;
    D.Invoke(D.Target(1),12);
    Exit;
  B2471:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2490); goto B2490 end else begin D.Step(2478); goto B2478 end;
  B2478:
    v1 := D.Pool()+267;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2483;
    D.Enter(15,D.Frame^);
    Exit;
  B2483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2486;
    D.Enter(11,D.Frame^);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2489;
    D.Enter(10,D.Frame^);
    Exit;
  B2489:
    D.ReturnFrame();
    Exit;
  B2490:
    D.Trap('TRAP 72');
    Exit;
  B2493:
    D.ReturnFrame();
    Exit;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2510); goto B2510 end else begin D.Step(2498); goto B2498 end;
  B2498:
    v1 := D.Pool()+269;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2503;
    D.Enter(15,D.Frame^);
    Exit;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2506;
    D.Enter(11,D.Frame^);
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2509;
    D.Enter(10,D.Frame^);
    Exit;
  B2509:
    D.ReturnFrame();
    Exit;
  B2510:
    D.Trap('TRAP 72');
    Exit;
  B2513:
    D.ReturnFrame();
    Exit;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Pool()+271;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2523;
    D.Enter(15,D.Frame^);
    Exit;
  B2523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2526;
    D.Enter(11,D.Frame^);
    Exit;
  B2526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2529;
    D.Enter(10,D.Frame^);
    Exit;
  B2529:
    D.ReturnFrame();
    Exit;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2547); goto B2547 end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Pool()+273;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2540;
    D.Enter(15,D.Frame^);
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2543;
    D.Enter(11,D.Frame^);
    Exit;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2546;
    D.Enter(10,D.Frame^);
    Exit;
  B2546:
    D.ReturnFrame();
    Exit;
  B2547:
    D.Trap('TRAP 72');
    Exit;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2567); goto B2567 end else begin D.Step(2555); goto B2555 end;
  B2555:
    v1 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2560;
    D.Enter(15,D.Frame^);
    Exit;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2563;
    D.Enter(11,D.Frame^);
    Exit;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2566;
    D.Enter(10,D.Frame^);
    Exit;
  B2566:
    D.ReturnFrame();
    Exit;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2572); goto B2572 end;
  B2572:
    v1 := D.Pool()+277;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2577;
    D.Enter(15,D.Frame^);
    Exit;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2580;
    D.Enter(11,D.Frame^);
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2583;
    D.Enter(10,D.Frame^);
    Exit;
  B2583:
    D.ReturnFrame();
    Exit;
  B2584:
    D.Trap('TRAP 72');
    Exit;
  B2587:
    D.ReturnFrame();
    Exit;
  B2588:
    v1 := D.Pool()+279;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2595;
    D.Enter(16,D.Frame^);
    Exit;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2598;
    D.Enter(11,D.Frame^);
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2601;
    D.Enter(10,D.Frame^);
    Exit;
  B2601:
    D.ReturnFrame();
    Exit;
  B2602:
    v1 := D.Pool()+280;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2609;
    D.Enter(16,D.Frame^);
    Exit;
  B2609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2612;
    D.Enter(11,D.Frame^);
    Exit;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2615;
    D.Enter(10,D.Frame^);
    Exit;
  B2615:
    D.ReturnFrame();
    Exit;
  B2616:
    v1 := D.Pool()+281;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2623;
    D.Enter(16,D.Frame^);
    Exit;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2626;
    D.Enter(11,D.Frame^);
    Exit;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2629;
    D.Enter(10,D.Frame^);
    Exit;
  B2629:
    D.ReturnFrame();
    Exit;
  B2630:
    v1 := D.Pool()+282;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2637;
    D.Enter(16,D.Frame^);
    Exit;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2640;
    D.Enter(11,D.Frame^);
    Exit;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2643;
    D.Enter(10,D.Frame^);
    Exit;
  B2643:
    D.ReturnFrame();
    Exit;
  B2644:
    v1 := D.Pool()+283;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2651;
    D.Enter(16,D.Frame^);
    Exit;
  B2651:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2654;
    D.Enter(11,D.Frame^);
    Exit;
  B2654:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2657;
    D.Enter(10,D.Frame^);
    Exit;
  B2657:
    D.ReturnFrame();
    Exit;
  B2658:
    v1 := D.Pool()+284;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2665;
    D.Enter(16,D.Frame^);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2668;
    D.Enter(11,D.Frame^);
    Exit;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2671;
    D.Enter(10,D.Frame^);
    Exit;
  B2671:
    D.ReturnFrame();
    Exit;
  B2672:
    v1 := D.Pool()+285;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2679;
    D.Enter(16,D.Frame^);
    Exit;
  B2679:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2682;
    D.Enter(11,D.Frame^);
    Exit;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2685;
    D.Enter(10,D.Frame^);
    Exit;
  B2685:
    D.ReturnFrame();
    Exit;
  B2686:
    v1 := D.Argument();
    begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B2693:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2694, B2700, B2710, B2722, B2725, B2730, B2740, B2741, B2746, B2756;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2694: goto B2694;
      2700: goto B2700;
      2710: goto B2710;
      2722: goto B2722;
      2725: goto B2725;
      2730: goto B2730;
      2740: goto B2740;
      2741: goto B2741;
      2746: goto B2746;
      2756: goto B2756;
    else D.Trap('invalid continuation') end;
  B2694:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2710); goto B2710 end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Pool()+302;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2710;
    D.Invoke(D.Target(1),12);
    Exit;
  B2710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := v2 and (3);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(11) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2725); goto B2725 end else begin D.Step(2722); goto B2722 end;
  B2722:
    D.Trap('TRAP 72');
    Exit;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2741); goto B2741 end else begin D.Step(2730); goto B2730 end;
  B2730:
    v1 := D.Pool()+303;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2740;
    D.Invoke(D.Target(1),12);
    Exit;
  B2740:
    D.ReturnFrame();
    Exit;
  B2741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2746); goto B2746 end;
  B2746:
    v1 := D.Pool()+304;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2756;
    D.Invoke(D.Target(1),12);
    Exit;
  B2756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2757, B2764, B2781, B2788, B2791, B2794, B2797, B2800, B2805, B2807, B2814, B2817, B2818, B2821, B2824, B2827, B2832, B2834, B2841, B2844, B2845, B2850, B2853, B2858, B2861, B2871, B2876, B2886, B2891, B2901, B2906, B2916, B2917, B2920, B2923, B2926, B2931, B2933, B2940, B2943, B2944, B2951;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2757: goto B2757;
      2764: goto B2764;
      2781: goto B2781;
      2788: goto B2788;
      2791: goto B2791;
      2794: goto B2794;
      2797: goto B2797;
      2800: goto B2800;
      2805: goto B2805;
      2807: goto B2807;
      2814: goto B2814;
      2817: goto B2817;
      2818: goto B2818;
      2821: goto B2821;
      2824: goto B2824;
      2827: goto B2827;
      2832: goto B2832;
      2834: goto B2834;
      2841: goto B2841;
      2844: goto B2844;
      2845: goto B2845;
      2850: goto B2850;
      2853: goto B2853;
      2858: goto B2858;
      2861: goto B2861;
      2871: goto B2871;
      2876: goto B2876;
      2886: goto B2886;
      2891: goto B2891;
      2901: goto B2901;
      2906: goto B2906;
      2916: goto B2916;
      2917: goto B2917;
      2920: goto B2920;
      2923: goto B2923;
      2926: goto B2926;
      2931: goto B2931;
      2933: goto B2933;
      2940: goto B2940;
      2943: goto B2943;
      2944: goto B2944;
      2951: goto B2951;
    else D.Trap('invalid continuation') end;
  B2757:
    D.Reserve(5);
    v1 := D.Pool()+323;
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2764;
    D.Enter(3,D.Frame^);
    Exit;
  B2764:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := v4 and (31);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord((Cardinal(7)<32) and Odd(Cardinal(v6) shr (7 and 31)));
    D.Words[D.Check(D.Frame^+7)] := v7;
    PC := 2781;
    D.Enter(3,D.Frame^);
    Exit;
  B2781:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2944); goto B2944 end else begin D.Step(2788); goto B2788 end;
  B2788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2791:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2794); goto B2794 end;
  B2794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2800); goto B2800 end else begin D.Step(2797); goto B2797 end;
  B2797:
    D.Trap('TRAP 72');
    Exit;
  B2800:
    v1 := D.Pool()+305;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2805;
    D.Enter(15,D.Frame^);
    Exit;
  B2805:
    begin D.Step(2814); goto B2814 end;
  B2807:
    v1 := D.Pool()+307;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2814;
    D.Enter(16,D.Frame^);
    Exit;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2817;
    D.Enter(30,D.Frame^);
    Exit;
  B2817:
    D.ReturnFrame();
    Exit;
  B2818:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2834); goto B2834 end else begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2827); goto B2827 end else begin D.Step(2824); goto B2824 end;
  B2824:
    D.Trap('TRAP 72');
    Exit;
  B2827:
    v1 := D.Pool()+309;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2832;
    D.Enter(15,D.Frame^);
    Exit;
  B2832:
    begin D.Step(2841); goto B2841 end;
  B2834:
    v1 := D.Pool()+311;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2841;
    D.Enter(16,D.Frame^);
    Exit;
  B2841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2844;
    D.Enter(30,D.Frame^);
    Exit;
  B2844:
    D.ReturnFrame();
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(2853); goto B2853 end else begin D.Step(2850); goto B2850 end;
  B2850:
    D.Trap('TRAP 72');
    Exit;
  B2853:
    v1 := D.Pool()+313;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2858;
    D.Enter(15,D.Frame^);
    Exit;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2871); goto B2871 end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Pool()+315;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2871;
    D.Invoke(D.Target(1),12);
    Exit;
  B2871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2876); goto B2876 end;
  B2876:
    v1 := D.Pool()+316;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2886;
    D.Invoke(D.Target(1),12);
    Exit;
  B2886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(2901); goto B2901 end else begin D.Step(2891); goto B2891 end;
  B2891:
    v1 := D.Pool()+317;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2901;
    D.Invoke(D.Target(1),12);
    Exit;
  B2901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(2951); goto B2951 end else begin D.Step(2906); goto B2906 end;
  B2906:
    v1 := D.Pool()+318;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2916;
    D.Invoke(D.Target(1),12);
    Exit;
  B2916:
    D.ReturnFrame();
    Exit;
  B2917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2920); goto B2920 end;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2926); goto B2926 end else begin D.Step(2923); goto B2923 end;
  B2923:
    D.Trap('TRAP 72');
    Exit;
  B2926:
    v1 := D.Pool()+319;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2931;
    D.Enter(15,D.Frame^);
    Exit;
  B2931:
    begin D.Step(2940); goto B2940 end;
  B2933:
    v1 := D.Pool()+321;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 2940;
    D.Enter(16,D.Frame^);
    Exit;
  B2940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2943;
    D.Enter(30,D.Frame^);
    Exit;
  B2943:
    D.ReturnFrame();
    Exit;
  B2944:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(256) + (v2));
    if v3=71 then D.Finished^ := True
    else if v3=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v3));
    Exit;
  B2951:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2952, B2965, B2968, B2978, B2980, B2990, B2992, B3002, B3004, B3014, B3016, B3026, B3028, B3038, B3040, B3050, B3052, B3062, B3064, B3074, B3076, B3086, B3088, B3089, B3095, B3105;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2952: goto B2952;
      2965: goto B2965;
      2968: goto B2968;
      2978: goto B2978;
      2980: goto B2980;
      2990: goto B2990;
      2992: goto B2992;
      3002: goto B3002;
      3004: goto B3004;
      3014: goto B3014;
      3016: goto B3016;
      3026: goto B3026;
      3028: goto B3028;
      3038: goto B3038;
      3040: goto B3040;
      3050: goto B3050;
      3052: goto B3052;
      3062: goto B3062;
      3064: goto B3064;
      3074: goto B3074;
      3076: goto B3076;
      3086: goto B3086;
      3088: goto B3088;
      3089: goto B3089;
      3095: goto B3095;
      3105: goto B3105;
    else D.Trap('invalid continuation') end;
  B2952:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+343;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=15));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3088); goto B3088 end else begin D.Step(2965); goto B2965 end;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2968:
    v1 := D.Pool()+327;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2978;
    D.Invoke(D.Target(1),12);
    Exit;
  B2978:
    begin D.Step(3095); goto B3095 end;
  B2980:
    v1 := D.Pool()+329;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2990;
    D.Invoke(D.Target(1),12);
    Exit;
  B2990:
    begin D.Step(3095); goto B3095 end;
  B2992:
    v1 := D.Pool()+331;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3002;
    D.Invoke(D.Target(1),12);
    Exit;
  B3002:
    begin D.Step(3095); goto B3095 end;
  B3004:
    v1 := D.Pool()+332;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3014;
    D.Invoke(D.Target(1),12);
    Exit;
  B3014:
    begin D.Step(3095); goto B3095 end;
  B3016:
    v1 := D.Pool()+333;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3026;
    D.Invoke(D.Target(1),12);
    Exit;
  B3026:
    begin D.Step(3095); goto B3095 end;
  B3028:
    v1 := D.Pool()+334;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3038;
    D.Invoke(D.Target(1),12);
    Exit;
  B3038:
    begin D.Step(3095); goto B3095 end;
  B3040:
    v1 := D.Pool()+335;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3050;
    D.Invoke(D.Target(1),12);
    Exit;
  B3050:
    begin D.Step(3095); goto B3095 end;
  B3052:
    v1 := D.Pool()+337;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3062;
    D.Invoke(D.Target(1),12);
    Exit;
  B3062:
    begin D.Step(3095); goto B3095 end;
  B3064:
    v1 := D.Pool()+339;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3074;
    D.Invoke(D.Target(1),12);
    Exit;
  B3074:
    begin D.Step(3095); goto B3095 end;
  B3076:
    v1 := D.Pool()+341;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3086;
    D.Invoke(D.Target(1),12);
    Exit;
  B3086:
    begin D.Step(3095); goto B3095 end;
  B3088:
    v1 := D.Argument();
    begin D.Step(3089); goto B3089 end;
  B3089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B3095:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3105;
    D.Invoke(D.Target(1),12);
    Exit;
  B3105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3106, B3113, B3124, B3140, B3148, B3151, B3156, B3159, B3160, B3165, B3168, B3169, B3174, B3177, B3180, B3181, B3186, B3189, B3192, B3193, B3194, B3197;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3106: goto B3106;
      3113: goto B3113;
      3124: goto B3124;
      3140: goto B3140;
      3148: goto B3148;
      3151: goto B3151;
      3156: goto B3156;
      3159: goto B3159;
      3160: goto B3160;
      3165: goto B3165;
      3168: goto B3168;
      3169: goto B3169;
      3174: goto B3174;
      3177: goto B3177;
      3180: goto B3180;
      3181: goto B3181;
      3186: goto B3186;
      3189: goto B3189;
      3192: goto B3192;
      3193: goto B3193;
      3194: goto B3194;
      3197: goto B3197;
    else D.Trap('invalid continuation') end;
  B3106:
    D.Reserve(5);
    v1 := D.Pool()+365;
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 3113;
    D.Enter(3,D.Frame^);
    Exit;
  B3113:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (127);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,7 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 3124;
    D.Enter(3,D.Frame^);
    Exit;
  B3124:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v8);
    PC := 3140;
    D.Enter(6,D.Frame^);
    Exit;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=12));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3193); goto B3193 end else begin D.Step(3148); goto B3148 end;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3151:
    v1 := D.Pool()+359;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3156;
    D.Enter(15,D.Frame^);
    Exit;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3159;
    D.Enter(10,D.Frame^);
    Exit;
  B3159:
    D.ReturnFrame();
    Exit;
  B3160:
    v1 := D.Pool()+361;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3165;
    D.Enter(15,D.Frame^);
    Exit;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3168;
    D.Enter(10,D.Frame^);
    Exit;
  B3168:
    D.ReturnFrame();
    Exit;
  B3169:
    v1 := D.Pool()+363;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3174;
    D.Enter(15,D.Frame^);
    Exit;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3177;
    D.Enter(32,D.Frame^);
    Exit;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3180;
    D.Enter(11,D.Frame^);
    Exit;
  B3180:
    D.ReturnFrame();
    Exit;
  B3181:
    v1 := D.Pool()+364;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3186;
    D.Enter(15,D.Frame^);
    Exit;
  B3186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3189;
    D.Enter(32,D.Frame^);
    Exit;
  B3189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3192;
    D.Enter(10,D.Frame^);
    Exit;
  B3192:
    D.ReturnFrame();
    Exit;
  B3193:
    v1 := D.Argument();
    begin D.Step(3194); goto B3194 end;
  B3194:
    D.Trap('TRAP 72');
    Exit;
  B3197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3198, B3208;
  var v1, v2: LongInt;
  begin
    case PC of
      3198: goto B3198;
      3208: goto B3208;
    else D.Trap('invalid continuation') end;
  B3198:
    v1 := D.Pool()+378;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3208;
    D.Invoke(D.Target(1),12);
    Exit;
  B3208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3209, B3219;
  var v1, v2: LongInt;
  begin
    case PC of
      3209: goto B3209;
      3219: goto B3219;
    else D.Trap('invalid continuation') end;
  B3209:
    v1 := D.Pool()+379;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3219;
    D.Invoke(D.Target(1),12);
    Exit;
  B3219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3220, B3233, B3236, B3238, B3239, B3241, B3242, B3244, B3245, B3247, B3248, B3250, B3251, B3253, B3254, B3256, B3257, B3259, B3260, B3262, B3263, B3265, B3266, B3267, B3273;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3220: goto B3220;
      3233: goto B3233;
      3236: goto B3236;
      3238: goto B3238;
      3239: goto B3239;
      3241: goto B3241;
      3242: goto B3242;
      3244: goto B3244;
      3245: goto B3245;
      3247: goto B3247;
      3248: goto B3248;
      3250: goto B3250;
      3251: goto B3251;
      3253: goto B3253;
      3254: goto B3254;
      3256: goto B3256;
      3257: goto B3257;
      3259: goto B3259;
      3260: goto B3260;
      3262: goto B3262;
      3263: goto B3263;
      3265: goto B3265;
      3266: goto B3266;
      3267: goto B3267;
      3273: goto B3273;
    else D.Trap('invalid continuation') end;
  B3220:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+380;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=14));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3266); goto B3266 end else begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3236:
    PC := 3238;
    D.Enter(29,D.Frame^);
    Exit;
  B3238:
    D.ReturnFrame();
    Exit;
  B3239:
    PC := 3241;
    D.Enter(31,D.Frame^);
    Exit;
  B3241:
    D.ReturnFrame();
    Exit;
  B3242:
    PC := 3244;
    D.Enter(24,D.Frame^);
    Exit;
  B3244:
    D.ReturnFrame();
    Exit;
  B3245:
    PC := 3247;
    D.Enter(33,D.Frame^);
    Exit;
  B3247:
    D.ReturnFrame();
    Exit;
  B3248:
    PC := 3250;
    D.Enter(27,D.Frame^);
    Exit;
  B3250:
    D.ReturnFrame();
    Exit;
  B3251:
    PC := 3253;
    D.Enter(34,D.Frame^);
    Exit;
  B3253:
    D.ReturnFrame();
    Exit;
  B3254:
    PC := 3256;
    D.Enter(25,D.Frame^);
    Exit;
  B3256:
    D.ReturnFrame();
    Exit;
  B3257:
    PC := 3259;
    D.Enter(23,D.Frame^);
    Exit;
  B3259:
    D.ReturnFrame();
    Exit;
  B3260:
    PC := 3262;
    D.Enter(28,D.Frame^);
    Exit;
  B3262:
    D.ReturnFrame();
    Exit;
  B3263:
    PC := 3265;
    D.Enter(26,D.Frame^);
    Exit;
  B3265:
    D.ReturnFrame();
    Exit;
  B3266:
    v1 := D.Argument();
    begin D.Step(3267); goto B3267 end;
  B3267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B3273:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3274, B3300, B3316, B3322, B3325, B3332, B3335, B3338, B3339, B3346, B3349, B3352, B3353, B3360, B3363, B3366, B3367, B3374, B3377, B3380, B3381, B3388, B3391, B3394, B3395, B3402, B3405, B3408, B3409, B3416, B3419, B3422, B3423, B3428, B3433, B3436, B3439, B3440, B3454, B3457, B3464, B3467, B3470, B3471, B3478, B3481, B3484, B3485, B3492, B3495, B3498, B3499, B3506, B3509, B3512, B3513, B3516, B3517, B3518, B3521;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3274: goto B3274;
      3300: goto B3300;
      3316: goto B3316;
      3322: goto B3322;
      3325: goto B3325;
      3332: goto B3332;
      3335: goto B3335;
      3338: goto B3338;
      3339: goto B3339;
      3346: goto B3346;
      3349: goto B3349;
      3352: goto B3352;
      3353: goto B3353;
      3360: goto B3360;
      3363: goto B3363;
      3366: goto B3366;
      3367: goto B3367;
      3374: goto B3374;
      3377: goto B3377;
      3380: goto B3380;
      3381: goto B3381;
      3388: goto B3388;
      3391: goto B3391;
      3394: goto B3394;
      3395: goto B3395;
      3402: goto B3402;
      3405: goto B3405;
      3408: goto B3408;
      3409: goto B3409;
      3416: goto B3416;
      3419: goto B3419;
      3422: goto B3422;
      3423: goto B3423;
      3428: goto B3428;
      3433: goto B3433;
      3436: goto B3436;
      3439: goto B3439;
      3440: goto B3440;
      3454: goto B3454;
      3457: goto B3457;
      3464: goto B3464;
      3467: goto B3467;
      3470: goto B3470;
      3471: goto B3471;
      3478: goto B3478;
      3481: goto B3481;
      3484: goto B3484;
      3485: goto B3485;
      3492: goto B3492;
      3495: goto B3495;
      3498: goto B3498;
      3499: goto B3499;
      3506: goto B3506;
      3509: goto B3509;
      3512: goto B3512;
      3513: goto B3513;
      3516: goto B3516;
      3517: goto B3517;
      3518: goto B3518;
      3521: goto B3521;
    else D.Trap('invalid continuation') end;
  B3274:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+414;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := v7 and (15);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := SarLongInt(v9,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v10;
    PC := 3300;
    D.Enter(3,D.Frame^);
    Exit;
  B3300:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3316;
    D.Enter(6,D.Frame^);
    Exit;
  B3316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=15));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3517); goto B3517 end else begin D.Step(3322); goto B3322 end;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3325:
    v1 := D.Pool()+395;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3332;
    D.Enter(16,D.Frame^);
    Exit;
  B3332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3335;
    D.Enter(11,D.Frame^);
    Exit;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3338;
    D.Enter(10,D.Frame^);
    Exit;
  B3338:
    D.ReturnFrame();
    Exit;
  B3339:
    v1 := D.Pool()+396;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3346;
    D.Enter(16,D.Frame^);
    Exit;
  B3346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3349;
    D.Enter(11,D.Frame^);
    Exit;
  B3349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3352;
    D.Enter(11,D.Frame^);
    Exit;
  B3352:
    D.ReturnFrame();
    Exit;
  B3353:
    v1 := D.Pool()+397;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3360;
    D.Enter(16,D.Frame^);
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3363;
    D.Enter(11,D.Frame^);
    Exit;
  B3363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3366;
    D.Enter(10,D.Frame^);
    Exit;
  B3366:
    D.ReturnFrame();
    Exit;
  B3367:
    v1 := D.Pool()+398;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3374;
    D.Enter(16,D.Frame^);
    Exit;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3377;
    D.Enter(11,D.Frame^);
    Exit;
  B3377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3380;
    D.Enter(10,D.Frame^);
    Exit;
  B3380:
    D.ReturnFrame();
    Exit;
  B3381:
    v1 := D.Pool()+400;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3388;
    D.Enter(16,D.Frame^);
    Exit;
  B3388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3391;
    D.Enter(11,D.Frame^);
    Exit;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3394;
    D.Enter(10,D.Frame^);
    Exit;
  B3394:
    D.ReturnFrame();
    Exit;
  B3395:
    v1 := D.Pool()+401;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 3402;
    D.Enter(16,D.Frame^);
    Exit;
  B3402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3405;
    D.Enter(11,D.Frame^);
    Exit;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3408;
    D.Enter(10,D.Frame^);
    Exit;
  B3408:
    D.ReturnFrame();
    Exit;
  B3409:
    v1 := D.Pool()+402;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3416;
    D.Enter(16,D.Frame^);
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3419;
    D.Enter(11,D.Frame^);
    Exit;
  B3419:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3422;
    D.Enter(10,D.Frame^);
    Exit;
  B3422:
    D.ReturnFrame();
    Exit;
  B3423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(3440); goto B3440 end else begin D.Step(3428); goto B3428 end;
  B3428:
    v1 := D.Pool()+403;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3433;
    D.Enter(15,D.Frame^);
    Exit;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3436;
    D.Enter(10,D.Frame^);
    Exit;
  B3436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3439;
    D.Enter(10,D.Frame^);
    Exit;
  B3439:
    D.ReturnFrame();
    Exit;
  B3440:
    v1 := D.Pool()+405;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3454;
    D.Invoke(D.Target(1),12);
    Exit;
  B3454:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B3457:
    v1 := D.Pool()+408;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3464;
    D.Enter(16,D.Frame^);
    Exit;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3467;
    D.Enter(11,D.Frame^);
    Exit;
  B3467:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3470;
    D.Enter(10,D.Frame^);
    Exit;
  B3470:
    D.ReturnFrame();
    Exit;
  B3471:
    v1 := D.Pool()+409;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3478;
    D.Enter(16,D.Frame^);
    Exit;
  B3478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3481;
    D.Enter(11,D.Frame^);
    Exit;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3484;
    D.Enter(10,D.Frame^);
    Exit;
  B3484:
    D.ReturnFrame();
    Exit;
  B3485:
    v1 := D.Pool()+411;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3492;
    D.Enter(16,D.Frame^);
    Exit;
  B3492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3495;
    D.Enter(11,D.Frame^);
    Exit;
  B3495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3498;
    D.Enter(10,D.Frame^);
    Exit;
  B3498:
    D.ReturnFrame();
    Exit;
  B3499:
    v1 := D.Pool()+413;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3506;
    D.Enter(16,D.Frame^);
    Exit;
  B3506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3509;
    D.Enter(11,D.Frame^);
    Exit;
  B3509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3512;
    D.Enter(10,D.Frame^);
    Exit;
  B3512:
    D.ReturnFrame();
    Exit;
  B3513:
    D.Trap('TRAP 72');
    Exit;
  B3516:
    D.ReturnFrame();
    Exit;
  B3517:
    v1 := D.Argument();
    begin D.Step(3518); goto B3518 end;
  B3518:
    D.Trap('TRAP 72');
    Exit;
  B3521:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3522, B3536, B3542, B3552, B3555, B3560, B3565, B3568, B3569, B3572, B3573, B3579, B3582, B3589, B3592, B3593, B3598, B3603, B3606, B3607, B3610, B3611, B3617, B3620, B3627, B3630, B3631, B3638, B3641, B3642, B3647, B3652, B3655, B3656, B3659, B3660, B3667, B3670, B3675, B3684, B3690, B3692, B3700, B3701, B3707;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3522: goto B3522;
      3536: goto B3536;
      3542: goto B3542;
      3552: goto B3552;
      3555: goto B3555;
      3560: goto B3560;
      3565: goto B3565;
      3568: goto B3568;
      3569: goto B3569;
      3572: goto B3572;
      3573: goto B3573;
      3579: goto B3579;
      3582: goto B3582;
      3589: goto B3589;
      3592: goto B3592;
      3593: goto B3593;
      3598: goto B3598;
      3603: goto B3603;
      3606: goto B3606;
      3607: goto B3607;
      3610: goto B3610;
      3611: goto B3611;
      3617: goto B3617;
      3620: goto B3620;
      3627: goto B3627;
      3630: goto B3630;
      3631: goto B3631;
      3638: goto B3638;
      3641: goto B3641;
      3642: goto B3642;
      3647: goto B3647;
      3652: goto B3652;
      3655: goto B3655;
      3656: goto B3656;
      3659: goto B3659;
      3660: goto B3660;
      3667: goto B3667;
      3670: goto B3670;
      3675: goto B3675;
      3684: goto B3684;
      3690: goto B3690;
      3692: goto B3692;
      3700: goto B3700;
      3701: goto B3701;
      3707: goto B3707;
    else D.Trap('invalid continuation') end;
  B3522:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+443;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := v5 and (1);
    if v6=0 then begin D.Step(3542); goto B3542 end else begin D.Step(3536); goto B3536 end;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B3542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord((v2>=0) and (v2<=7));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3700); goto B3700 end else begin D.Step(3552); goto B3552 end;
  B3552:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(3569); goto B3569 end else begin D.Step(3560); goto B3560 end;
  B3560:
    v1 := D.Pool()+430;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3565;
    D.Enter(15,D.Frame^);
    Exit;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3568;
    D.Enter(10,D.Frame^);
    Exit;
  B3568:
    D.ReturnFrame();
    Exit;
  B3569:
    D.Trap('TRAP 72');
    Exit;
  B3572:
    D.ReturnFrame();
    Exit;
  B3573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3579); goto B3579 end;
  B3579:
    D.Trap('TRAP 72');
    Exit;
  B3582:
    v1 := D.Pool()+432;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 3589;
    D.Enter(16,D.Frame^);
    Exit;
  B3589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3592;
    D.Enter(11,D.Frame^);
    Exit;
  B3592:
    D.ReturnFrame();
    Exit;
  B3593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3598); goto B3598 end;
  B3598:
    v1 := D.Pool()+434;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3603;
    D.Enter(15,D.Frame^);
    Exit;
  B3603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3606;
    D.Enter(10,D.Frame^);
    Exit;
  B3606:
    D.ReturnFrame();
    Exit;
  B3607:
    D.Trap('TRAP 72');
    Exit;
  B3610:
    D.ReturnFrame();
    Exit;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3620); goto B3620 end else begin D.Step(3617); goto B3617 end;
  B3617:
    D.Trap('TRAP 72');
    Exit;
  B3620:
    v1 := D.Pool()+436;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 3627;
    D.Enter(16,D.Frame^);
    Exit;
  B3627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3630;
    D.Enter(11,D.Frame^);
    Exit;
  B3630:
    D.ReturnFrame();
    Exit;
  B3631:
    v1 := D.Pool()+438;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 3638;
    D.Enter(16,D.Frame^);
    Exit;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3641;
    D.Enter(11,D.Frame^);
    Exit;
  B3641:
    D.ReturnFrame();
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(3656); goto B3656 end else begin D.Step(3647); goto B3647 end;
  B3647:
    v1 := D.Pool()+440;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3652;
    D.Enter(15,D.Frame^);
    Exit;
  B3652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3655;
    D.Enter(10,D.Frame^);
    Exit;
  B3655:
    D.ReturnFrame();
    Exit;
  B3656:
    D.Trap('TRAP 72');
    Exit;
  B3659:
    D.ReturnFrame();
    Exit;
  B3660:
    v1 := D.Pool()+441;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3667;
    D.Enter(16,D.Frame^);
    Exit;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3670;
    D.Enter(11,D.Frame^);
    Exit;
  B3670:
    v1 := D.Words[D.Global(6)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(3707); goto B3707 end else begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,3 and 31);
    v4 := Ord(v3 = 27);
    if v4=0 then begin D.Step(3707); goto B3707 end else begin D.Step(3684); goto B3684 end;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (28));
    D.Words[D.Global(8)] := v2;
    PC := 3690;
    D.Enter(3,D.Frame^);
    Exit;
  B3690:
    D.SaveValues();
    PC := 3692;
    D.Enter(3,D.Frame^);
    Exit;
  B3692:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Global(9)] := v5;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Global(10)] := v6;
    D.ReturnFrame();
    Exit;
  B3700:
    v1 := D.Argument();
    begin D.Step(3701); goto B3701 end;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B3707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3708, B3721, B3724, B3734, B3736, B3746, B3748, B3758, B3760, B3770, B3772, B3782, B3784, B3794, B3796, B3806, B3808, B3809, B3812, B3822;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3708: goto B3708;
      3721: goto B3721;
      3724: goto B3724;
      3734: goto B3734;
      3736: goto B3736;
      3746: goto B3746;
      3748: goto B3748;
      3758: goto B3758;
      3760: goto B3760;
      3770: goto B3770;
      3772: goto B3772;
      3782: goto B3782;
      3784: goto B3784;
      3794: goto B3794;
      3796: goto B3796;
      3806: goto B3806;
      3808: goto B3808;
      3809: goto B3809;
      3812: goto B3812;
      3822: goto B3822;
    else D.Trap('invalid continuation') end;
  B3708:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+461;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=15));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3808); goto B3808 end else begin D.Step(3721); goto B3721 end;
  B3721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3724:
    v1 := D.Pool()+451;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3734;
    D.Invoke(D.Target(1),12);
    Exit;
  B3734:
    begin D.Step(3812); goto B3812 end;
  B3736:
    v1 := D.Pool()+453;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3746;
    D.Invoke(D.Target(1),12);
    Exit;
  B3746:
    begin D.Step(3812); goto B3812 end;
  B3748:
    v1 := D.Pool()+454;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3758;
    D.Invoke(D.Target(1),12);
    Exit;
  B3758:
    begin D.Step(3812); goto B3812 end;
  B3760:
    v1 := D.Pool()+455;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3770;
    D.Invoke(D.Target(1),12);
    Exit;
  B3770:
    begin D.Step(3812); goto B3812 end;
  B3772:
    v1 := D.Pool()+456;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3782;
    D.Invoke(D.Target(1),12);
    Exit;
  B3782:
    begin D.Step(3812); goto B3812 end;
  B3784:
    v1 := D.Pool()+457;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3794;
    D.Invoke(D.Target(1),12);
    Exit;
  B3794:
    begin D.Step(3812); goto B3812 end;
  B3796:
    v1 := D.Pool()+459;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3806;
    D.Invoke(D.Target(1),12);
    Exit;
  B3806:
    begin D.Step(3812); goto B3812 end;
  B3808:
    v1 := D.Argument();
    begin D.Step(3809); goto B3809 end;
  B3809:
    D.Trap('TRAP 72');
    Exit;
  B3812:
    v1 := D.Pool()+460;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3822;
    D.Invoke(D.Target(1),12);
    Exit;
  B3822:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3823, B3849, B3867, B3871, B3876, B3879, B3885, B3888, B3895, B3907, B3912, B3913, B3920, B3932, B3937, B3938, B3945, B3948, B3951, B3952, B3958, B3961, B3962, B3969, B3981, B3986, B3988, B3989, B3996, B4008, B4013, B4014, B4021, B4024, B4027, B4028, B4033, B4047, B4050, B4055, B4056, B4060;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3823: goto B3823;
      3849: goto B3849;
      3867: goto B3867;
      3871: goto B3871;
      3876: goto B3876;
      3879: goto B3879;
      3885: goto B3885;
      3888: goto B3888;
      3895: goto B3895;
      3907: goto B3907;
      3912: goto B3912;
      3913: goto B3913;
      3920: goto B3920;
      3932: goto B3932;
      3937: goto B3937;
      3938: goto B3938;
      3945: goto B3945;
      3948: goto B3948;
      3951: goto B3951;
      3952: goto B3952;
      3958: goto B3958;
      3961: goto B3961;
      3962: goto B3962;
      3969: goto B3969;
      3981: goto B3981;
      3986: goto B3986;
      3988: goto B3988;
      3989: goto B3989;
      3996: goto B3996;
      4008: goto B4008;
      4013: goto B4013;
      4014: goto B4014;
      4021: goto B4021;
      4024: goto B4024;
      4027: goto B4027;
      4028: goto B4028;
      4033: goto B4033;
      4047: goto B4047;
      4050: goto B4050;
      4055: goto B4055;
      4056: goto B4056;
      4060: goto B4060;
    else D.Trap('invalid continuation') end;
  B3823:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+497;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,4 and 31);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := v7 and (7);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := SarLongInt(v9,3 and 31);
    D.Words[D.Check(D.Frame^+6)] := v10;
    PC := 3849;
    D.Enter(3,D.Frame^);
    Exit;
  B3849:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Int64(v5) + (v5));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 < 8);
    if v8=0 then begin D.Step(3871); goto B3871 end else begin D.Step(3867); goto B3867 end;
  B3867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3876); goto B3876 end;
  B3871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3876); goto B3876 end;
  B3876:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3879;
    D.Enter(6,D.Frame^);
    Exit;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4056); goto B4056 end else begin D.Step(3885); goto B3885 end;
  B3885:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3888:
    v1 := D.Pool()+477;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3895;
    D.Enter(16,D.Frame^);
    Exit;
  B3895:
    v1 := D.Pool()+479;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3907;
    D.Invoke(D.Target(1),12);
    Exit;
  B3907:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3912;
    D.Enter(10,D.Frame^);
    Exit;
  B3912:
    D.ReturnFrame();
    Exit;
  B3913:
    v1 := D.Pool()+481;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3920;
    D.Enter(16,D.Frame^);
    Exit;
  B3920:
    v1 := D.Pool()+483;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3932;
    D.Invoke(D.Target(1),12);
    Exit;
  B3932:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3937;
    D.Enter(10,D.Frame^);
    Exit;
  B3937:
    D.ReturnFrame();
    Exit;
  B3938:
    v1 := D.Pool()+485;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3945;
    D.Enter(16,D.Frame^);
    Exit;
  B3945:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3948;
    D.Enter(38,D.Frame^);
    Exit;
  B3948:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3951;
    D.Enter(10,D.Frame^);
    Exit;
  B3951:
    D.ReturnFrame();
    Exit;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(115);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3958;
    D.Enter(18,D.Frame^);
    Exit;
  B3958:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3961;
    D.Enter(10,D.Frame^);
    Exit;
  B3961:
    D.ReturnFrame();
    Exit;
  B3962:
    v1 := D.Pool()+486;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 3969;
    D.Enter(16,D.Frame^);
    Exit;
  B3969:
    v1 := D.Pool()+487;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3981;
    D.Invoke(D.Target(1),12);
    Exit;
  B3981:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3986;
    D.Enter(10,D.Frame^);
    Exit;
  B3986:
    PC := 3988;
    D.Enter(19,D.Frame^);
    Exit;
  B3988:
    D.ReturnFrame();
    Exit;
  B3989:
    v1 := D.Pool()+489;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 3996;
    D.Enter(16,D.Frame^);
    Exit;
  B3996:
    v1 := D.Pool()+491;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4008;
    D.Invoke(D.Target(1),12);
    Exit;
  B4008:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4013;
    D.Enter(10,D.Frame^);
    Exit;
  B4013:
    D.ReturnFrame();
    Exit;
  B4014:
    v1 := D.Pool()+493;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 4021;
    D.Enter(16,D.Frame^);
    Exit;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4024;
    D.Enter(38,D.Frame^);
    Exit;
  B4024:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4027;
    D.Enter(11,D.Frame^);
    Exit;
  B4027:
    D.ReturnFrame();
    Exit;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(4050); goto B4050 end else begin D.Step(4033); goto B4033 end;
  B4033:
    v1 := D.Pool()+494;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4047;
    D.Invoke(D.Target(1),12);
    Exit;
  B4047:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4055;
    D.Enter(37,D.Frame^);
    Exit;
  B4055:
    D.ReturnFrame();
    Exit;
  B4056:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B4061, B4089, B4096, B4102, B4105, B4106, B4112, B4120, B4121, B4123, B4133, B4142, B4146, B4165, B4168, B4169, B4180, B4183, B4188, B4189, B4201, B4204, B4209, B4210, B4215, B4216, B4219, B4220, B4221, B4224;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4061: goto B4061;
      4089: goto B4089;
      4096: goto B4096;
      4102: goto B4102;
      4105: goto B4105;
      4106: goto B4106;
      4112: goto B4112;
      4120: goto B4120;
      4121: goto B4121;
      4123: goto B4123;
      4133: goto B4133;
      4142: goto B4142;
      4146: goto B4146;
      4165: goto B4165;
      4168: goto B4168;
      4169: goto B4169;
      4180: goto B4180;
      4183: goto B4183;
      4188: goto B4188;
      4189: goto B4189;
      4201: goto B4201;
      4204: goto B4204;
      4209: goto B4209;
      4210: goto B4210;
      4215: goto B4215;
      4216: goto B4216;
      4219: goto B4219;
      4220: goto B4220;
      4221: goto B4221;
      4224: goto B4224;
    else D.Trap('invalid continuation') end;
  B4061:
    D.Reserve(3);
    v1 := D.Pool()+512;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+526;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Global(4)] := v3;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    v4 := D.Pool()+505;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(4)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 4089;
    D.Invoke(D.Target(1),12);
    Exit;
  B4089:
    D.Release(1);
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4168); goto B4168 end else begin D.Step(4096); goto B4096 end;
  B4096:
    v1 := D.Words[D.Global(8)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4142); goto B4142 end else begin D.Step(4102); goto B4102 end;
  B4102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4105:
    PC := 4106;
    D.Enter(3,D.Frame^);
    Exit;
  B4106:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    if v3=0 then begin D.Step(4146); goto B4146 end else begin D.Step(4112); goto B4112 end;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(128);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(4146); goto B4146 end;
  B4120:
    PC := 4121;
    D.Enter(3,D.Frame^);
    Exit;
  B4121:
    D.SaveValues();
    PC := 4123;
    D.Enter(3,D.Frame^);
    Exit;
  B4123:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord((Cardinal(15)<32) and Odd(Cardinal(v6) shr (15 and 31)));
    if v7=0 then begin D.Step(4146); goto B4146 end else begin D.Step(4133); goto B4133 end;
  B4133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(32768);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(4146); goto B4146 end;
  B4142:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4146:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+507;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4165;
    D.Invoke(D.Target(1),12);
    Exit;
  B4165:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B4168:
    PC := 4169;
    D.Enter(3,D.Frame^);
    Exit;
  B4169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (15);
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4220); goto B4220 end else begin D.Step(4180); goto B4180 end;
  B4180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    PC := 4188;
    D.Enter(21,D.Frame^);
    Exit;
  B4188:
    D.ReturnFrame();
    Exit;
  B4189:
    v1 := D.Pool()+510;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4201;
    D.Invoke(D.Target(1),12);
    Exit;
  B4201:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    PC := 4209;
    D.Enter(20,D.Frame^);
    Exit;
  B4209:
    D.ReturnFrame();
    Exit;
  B4210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    PC := 4215;
    D.Enter(35,D.Frame^);
    Exit;
  B4215:
    D.ReturnFrame();
    Exit;
  B4216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4219;
    D.Enter(39,D.Frame^);
    Exit;
  B4219:
    D.ReturnFrame();
    Exit;
  B4220:
    v1 := D.Argument();
    begin D.Step(4221); goto B4221 end;
  B4221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4224;
    D.Enter(36,D.Frame^);
    Exit;
  B4224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B4225;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4225: goto B4225;
    else D.Trap('invalid continuation') end;
  B4225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v4;
    D.Words[D.Global(9)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4236;
  begin
    case PC of
      4236: goto B4236;
    else D.Trap('invalid continuation') end;
  B4236:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    160..166: Routine3;
    167..267: Routine4;
    275..458: Routine5;
    461..499: Routine6;
    500..524: Routine8;
    527..868: Routine7;
    869..903: Routine9;
    906..940: Routine10;
    941..972: Routine12;
    977..1068: Routine11;
    1072..1103: Routine14;
    1108..1191: Routine13;
    1195..1211: Routine15;
    1214..1301: Routine16;
    1302..1364: Routine17;
    1365..1423: Routine18;
    1424..1444: Routine19;
    1447..1457: Routine20;
    1458..1490: Routine22;
    1492..1683: Routine21;
    1684..1850: Routine23;
    1851..1949: Routine24;
    1950..2021: Routine25;
    2022..2092: Routine26;
    2093..2316: Routine27;
    2317..2693: Routine28;
    2694..2756: Routine30;
    2757..2951: Routine29;
    2952..3105: Routine32;
    3106..3197: Routine31;
    3198..3208: Routine33;
    3209..3219: Routine34;
    3220..3273: Routine35;
    3274..3521: Routine36;
    3522..3707: Routine37;
    3708..3822: Routine38;
    3823..4060: Routine39;
    4061..4224: Routine1;
    4225..4225: Routine2;
    4236..4236: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

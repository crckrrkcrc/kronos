unit ExAot171_msflx;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/msflx.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init171(var Image: TCodeModule);
procedure Run171(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init171(var Image: TCodeModule);
  const DataBytes: array[0..2847] of Byte = (
    109,115,102,108,120,0,0,0,115,101,101,107,0,0,0,0,32,37,37,115,32,40,80,82,69,83,83,32,65,78,89,32,
    75,69,89,41,0,0,0,0,92,110,0,0,114,101,97,100,32,98,108,111,99,107,32,37,100,32,0,0,119,114,105,116,
    101,32,98,108,111,99,107,32,37,100,32,0,235,62,144,80,67,32,84,111,111,108,115,0,2,2,1,0,2,112,0,208,
    2,253,2,0,9,0,2,0,0,0,0,0,0,0,0,0,15,0,0,0,0,1,0,0,0,0,0,0,0,0,6,0,
    1,4,12,0,0,0,0,0,0,0,0,0,250,252,51,192,142,208,188,0,124,54,197,54,120,0,30,86,142,192,141,62,
    32,124,185,11,0,172,38,128,61,0,116,3,38,138,5,170,226,243,51,192,142,216,163,122,0,199,6,120,0,32,124,251,
    205,19,115,3,233,180,0,138,46,48,124,138,14,50,124,138,54,49,124,178,0,187,0,5,184,1,2,205,19,114,229,141,
    54,98,125,139,251,185,11,0,243,166,117,13,191,32,5,185,11,0,243,166,116,26,233,137,0,141,54,120,125,139,251,185,
    11,0,243,166,117,124,191,32,5,185,11,0,243,166,117,114,51,210,161,28,5,247,54,11,124,254,192,162,56,124,187,0,
    7,138,46,51,124,138,14,53,124,138,54,52,124,178,0,161,24,124,42,193,254,192,80,180,2,205,19,88,114,61,40,6,
    56,124,118,26,180,0,82,247,38,11,124,90,3,216,177,1,254,198,58,54,26,124,114,215,254,197,182,0,235,209,205,17,
    208,192,208,192,37,3,0,117,1,64,64,139,200,184,0,0,178,0,139,30,54,124,234,0,0,112,0,141,54,142,125,235,
    5,144,141,54,162,125,172,10,192,116,9,187,7,0,180,14,205,16,235,242,141,30,194,125,59,243,119,4,139,243,235,230,
    50,228,205,22,143,6,120,0,143,6,122,0,205,25,73,66,77,66,73,79,32,32,67,79,77,73,66,77,68,79,83,32,
    32,67,79,77,73,79,32,32,32,32,32,32,83,89,83,77,83,68,79,83,32,32,32,83,89,83,10,13,68,105,115,107,
    32,66,111,111,116,32,70,97,105,108,117,114,101,0,10,13,78,111,110,45,83,121,115,116,101,109,32,100,105,115,107,32,
    111,114,32,100,105,115,107,32,101,114,114,111,114,0,10,13,82,101,112,108,97,99,101,32,97,110,100,32,112,114,101,115,
    115,32,97,110,121,32,107,101,121,32,119,104,101,110,32,114,101,97,100,121,10,13,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,85,170,253,255,255,3,64,0,5,96,0,7,128,0,9,160,0,11,192,0,13,224,
    0,15,0,1,17,32,1,19,64,1,21,96,1,23,128,1,25,160,1,27,192,1,29,224,1,31,0,2,33,32,2,35,
    64,2,37,96,2,255,143,2,41,160,2,43,192,2,45,224,2,47,0,3,49,32,3,51,64,3,53,96,3,55,128,3,
    57,160,3,59,192,3,61,224,3,63,0,4,65,32,4,67,64,4,69,96,4,71,128,4,73,160,4,75,240,255,255,255,
    255,79,176,7,81,32,5,111,144,7,85,96,5,255,143,5,89,160,5,91,192,5,93,224,5,255,15,6,97,32,6,99,
    64,6,101,96,6,103,128,6,105,160,6,107,224,6,109,240,255,255,15,7,113,240,255,255,255,255,117,240,255,119,128,7,
    255,175,7,255,207,7,125,240,255,0,0,0,253,255,255,3,64,0,5,96,0,7,128,0,9,160,0,11,192,0,13,224,
    0,15,0,1,17,32,1,19,64,1,21,96,1,23,128,1,25,160,1,27,192,1,29,224,1,31,0,2,33,32,2,35,
    64,2,37,96,2,255,143,2,41,160,2,43,192,2,45,224,2,47,0,3,49,32,3,51,64,3,53,96,3,55,128,3,
    57,160,3,59,192,3,61,224,3,63,0,4,65,32,4,67,64,4,69,96,4,71,128,4,73,160,4,75,240,255,255,255,
    255,79,176,7,81,32,5,111,144,7,85,96,5,255,143,5,89,160,5,91,192,5,93,224,5,255,15,6,97,32,6,99,
    64,6,101,96,6,103,128,6,105,160,6,107,224,6,109,240,255,255,15,7,113,240,255,255,255,255,117,240,255,119,128,7,
    255,175,7,255,207,7,125,240,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,73,78,73,84,73,65,76,73,90,69,32,86,79,76,85,77,69,63,0,0,
    37,99,92,110,0,0,0,0,51,54,48,32,111,114,32,55,50,48,32,40,34,51,34,32,111,114,32,34,55,34,41,63,
    0,0,0,0,37,99,92,110,0,0,0,0,71,69,84,32,83,80,69,67,92,110,0,0,83,69,84,32,83,80,69,67,
    92,110,0,0,83,69,69,75,32,84,82,65,67,75,32,48,92,110,0,0,73,78,73,84,73,65,76,73,90,69,32,86,
    79,76,85,77,69,92,110,0,73,78,73,84,73,65,76,73,90,69,32,86,79,76,85,77,69,92,110,0,86,79,76,85,
    77,69,32,73,78,73,84,73,65,76,73,90,69,68,46,32,82,85,78,32,109,115,102,108,120,32,65,71,65,73,78,33,
    92,110,0,0,73,108,108,101,103,97,108,32,77,83,68,79,83,32,104,101,97,100,101,114,32,37,48,51,104,104,32,105,
    110,115,116,101,97,100,32,111,102,32,48,69,66,104,32,111,114,32,48,69,57,104,92,110,0,0,0,0,73,108,108,101,
    103,97,108,32,70,65,84,115,33,32,40,65,98,111,114,116,47,73,103,110,111,114,101,47,82,101,116,114,121,41,63,32,
    0,0,0,0,37,99,92,110,0,0,0,0,37,99,92,110,0,0,0,0,0,0,0,0,0,0,0,0,110,111,32,109,
    101,109,111,114,121,32,116,111,32,111,112,101,110,32,100,105,114,101,99,116,111,114,121,92,110,0,0,0,98,121,116,101,
    115,95,112,101,114,95,115,101,99,32,32,37,100,92,110,0,115,101,99,95,112,101,114,95,99,108,117,32,32,32,32,37,
    100,92,110,0,114,101,115,95,115,101,99,32,32,32,32,32,32,32,32,37,100,92,110,0,110,111,95,70,65,84,115,32,
    32,32,32,32,32,32,32,37,100,92,110,0,114,111,111,116,95,100,105,114,95,101,110,116,32,32,32,37,100,92,110,0,
    116,111,116,97,108,95,115,101,99,32,32,32,32,32,32,37,100,92,110,0,109,101,100,105,97,95,100,101,115,99,32,32,
    32,32,32,37,104,92,110,0,115,101,99,95,112,101,114,95,70,65,84,32,32,32,32,37,100,92,110,0,115,101,99,95,
    112,101,114,95,116,114,107,32,32,32,32,37,100,92,110,0,104,101,97,100,115,32,32,32,32,32,32,32,32,32,32,37,
    100,92,110,0,104,105,100,100,101,110,95,115,101,99,32,32,32,32,32,37,100,92,110,0,92,110,0,0,99,108,117,95,
    115,105,122,101,32,32,32,32,32,32,32,37,100,92,110,0,111,102,102,115,101,116,32,32,32,32,32,32,32,32,32,37,
    100,92,110,0,109,97,120,95,99,108,117,32,32,32,32,32,32,32,32,37,100,92,110,0,32,96,67,82,32,115,101,108,
    101,99,116,47,117,110,115,101,108,101,99,116,32,32,32,96,45,32,117,110,115,101,108,101,99,116,32,97,108,108,32,32,
    32,32,32,96,67,32,99,111,112,121,32,32,32,96,68,32,100,101,108,101,116,101,32,0,32,96,46,32,99,104,97,110,
    103,101,32,100,105,114,101,99,116,111,114,121,32,32,32,96,88,32,101,120,99,101,108,115,105,111,114,47,109,115,100,111,
    115,32,32,96,84,32,116,105,109,101,32,116,111,103,108,101,32,32,32,32,32,32,32,0,42,46,42,0,37,37,115,92,
    110,0,0,0,42,0,0,0,0,0,0,0,37,45,56,46,56,115,46,37,45,51,46,51,115,32,37,56,100,37,115,0,
    37,45,56,46,56,115,46,37,45,51,46,51,115,32,37,52,100,44,37,51,100,37,115,0,32,77,83,45,68,79,83,32,
    118,111,108,117,109,101,32,40,37,100,75,41,32,0,0,0,32,32,32,37,115,0,0,0,110,111,32,102,105,108,101,115,
    32,111,110,32,116,104,105,115,32,118,111,108,117,109,101,0,119,0,0,0,99,97,110,39,116,32,99,114,101,97,116,101,
    32,102,105,108,101,32,34,37,115,34,0,0,119,114,105,116,101,32,101,114,114,111,114,32,102,105,108,101,32,34,37,115,
    34,0,0,0,119,114,105,116,101,32,101,114,114,111,114,32,102,105,108,101,32,34,37,115,34,0,0,0,99,97,110,39,
    116,32,99,108,111,115,101,32,102,105,108,101,32,34,37,115,34,0,0,0,99,111,112,121,32,77,83,45,68,79,83,32,
    102,105,108,101,32,0,0,0,37,46,56,115,46,37,46,51,115,0,0,0,32,116,111,32,69,120,99,101,108,115,105,111,
    114,45,73,73,32,102,105,108,101,58,32,0,37,115,0,0,32,63,32,0,37,99,0,0,100,101,108,101,116,101,32,77,
    83,45,68,79,83,32,102,105,108,101,32,0,37,46,56,115,46,37,46,51,115,0,0,0,32,63,32,0,37,99,0,0,
    99,97,110,39,116,32,99,108,111,115,101,32,102,105,108,101,32,34,37,115,34,0,0,0,100,105,114,101,99,116,111,114,
    121,32,111,118,101,114,102,108,111,119,33,33,33,0,0,0,114,0,0,0,99,97,110,39,116,32,111,112,101,110,32,102,
    105,108,101,32,34,37,115,34,0,0,0,0,110,111,32,115,112,97,99,101,32,111,110,32,118,111,108,117,109,101,33,33,
    33,0,0,0,114,101,97,100,32,101,114,114,111,114,32,102,105,108,101,32,34,37,115,34,0,0,0,0,99,111,112,121,
    32,69,120,99,101,108,115,105,111,114,32,102,105,108,101,32,0,0,0,0,37,115,0,0,32,116,111,32,77,83,45,68,
    79,83,32,102,105,108,101,32,0,0,0,0,37,46,56,115,46,37,46,51,115,0,0,0,32,63,32,0,37,99,0,0,
    32,69,120,99,101,108,115,105,111,114,45,73,73,32,100,105,114,101,99,116,111,114,121,32,0,0,0,0,37,45,57,46,
    57,115,32,0,37,45,57,46,57,115,92,110,0,0,0,0,37,45,57,46,57,115,0,0,37,45,57,46,57,115,0,0,
    37,45,57,46,57,115,0,0,110,111,32,101,110,111,117,103,104,32,109,101,109,111,114,121,46,46,46,92,110,0,0,0,
    117,115,97,103,101,58,92,110,32,32,109,115,102,108,120,32,100,101,118,105,99,101,92,110,0,0,0,0,110,111,32,109,
    101,109,111,114,121,32,102,111,114,32,98,117,102,102,101,114,92,110,0,0,114,119,0,0,99,97,110,39,116,32,111,112,
    101,110,32,100,101,118,105,99,101,32,39,37,115,39,0,0,37,115,32,105,115,32,110,111,116,32,100,105,115,107,92,110,
    0,0,0,0,71,69,84,32,83,80,69,67,92,110,0,0,83,69,84,95,83,80,69,67,32,51,54,48,75,32,61,32,
    52,48,116,114,107,32,57,32,115,101,99,32,120,32,53,49,50,92,110,0,83,69,84,95,83,80,69,67,32,55,50,48,
    75,32,61,32,56,48,116,114,107,32,57,32,115,101,99,32,120,32,53,49,50,92,110,0,92,110,0,0,99,108,111,115,
    101,32,34,37,115,34,92,110,0,0,0,0,55,24,0,0,220,0,0,0,226,0,0,0,243,0,0,0,2,1,0,0,
    8,1,0,0,50,1,0,0,104,1,0,0,125,1,0,0,180,1,0,0,28,2,0,0,133,2,0,0,162,2,0,0,
    197,2,0,0,191,2,0,0,100,4,0,0,70,4,0,0,79,4,0,0,244,4,0,0,48,5,0,0,171,5,0,0,
    197,5,0,0,13,6,0,0,26,6,0,0,147,6,0,0,241,7,0,0,219,8,0,0,24,9,0,0,187,9,0,0,
    201,9,0,0,15,10,0,0,185,21,0,0,80,10,0,0,16,10,0,0,107,10,0,0,205,10,0,0,229,10,0,0,
    100,11,0,0,58,12,0,0,168,12,0,0,232,12,0,0,44,13,0,0,86,13,0,0,126,13,0,0,170,13,0,0,
    100,14,0,0,118,15,0,0,216,15,0,0,239,16,0,0,111,17,0,0,84,17,0,0,144,18,0,0,202,19,0,0,
    235,22,0,0,18,24,0,0,29,0,0,0,10,0,0,0,28,0,0,0,14,0,0,0,22,0,0,0,1,16,0,0);

  begin with Image do begin
    Name := 'msflx'; Path := Name+'.pas';
    Pool := 651; Procs := 55; Code := Procs;
    Multi := 3; Extra := 4121;
    Globals := 41; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 37;
    Imports[2].Target := 43;
    Imports[3].Target := 35;
    Imports[4].Target := 76;
    Imports[5].Target := 36;
    Imports[6].Target := 6;
    Imports[7].Target := 7;
    Imports[8].Target := 34;
    Imports[9].Target := 58;
  end end;

procedure Run171(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B220, B225;
  var v1, v2: LongInt;
  begin
    case PC of
      220: goto B220;
      225: goto B225;
    else D.Trap('invalid continuation') end;
  B220:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 225;
    D.Invoke(D.Target(3),28);
    Exit;
  B225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B226, B237, B242;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      226: goto B226;
      237: goto B237;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B226:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := -(1);
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(242); goto B242 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 242;
    D.Invoke(D.Target(3),37);
    Exit;
  B242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B243, B253, B257;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      243: goto B243;
      253: goto B253;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B243:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 > 1);
    if v4=0 then begin D.Step(257); goto B257 end else begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 257;
    D.Invoke(D.Target(3),37);
    Exit;
  B257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B258, B263;
  var v1, v2: LongInt;
  begin
    case PC of
      258: goto B258;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B258:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 263;
    D.Invoke(D.Target(3),29);
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B264, B272, B286, B291, B301, B305;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      264: goto B264;
      272: goto B272;
      286: goto B286;
      291: goto B291;
      301: goto B301;
      305: goto B305;
    else D.Trap('invalid continuation') end;
  B264:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 272;
    D.Invoke(D.Target(3),5);
    Exit;
  B272:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 286;
    D.Invoke(D.Target(3),7);
    Exit;
  B286:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 291;
    D.Invoke(D.Target(4),1);
    Exit;
  B291:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 301;
    D.Invoke(D.Target(3),5);
    Exit;
  B301:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B305:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B306, B316, B322, B330, B331, B341, B347, B357, B359;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      306: goto B306;
      316: goto B316;
      322: goto B322;
      330: goto B330;
      331: goto B331;
      341: goto B341;
      347: goto B347;
      357: goto B357;
      359: goto B359;
    else D.Trap('invalid continuation') end;
  B306:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (12 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 316;
    D.Invoke(D.Target(5),16);
    Exit;
  B316:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(331); goto B331 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 330;
    D.Enter(5,D.Frame^);
    Exit;
  B330:
    D.ReturnFrame();
    Exit;
  B331:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 341;
    D.Invoke(D.Target(5),30);
    Exit;
  B341:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(359); goto B359 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 357;
    D.Enter(5,D.Frame^);
    Exit;
  B357:
    D.Release(1);
    begin D.Step(359); goto B359 end;
  B359:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B360, B363;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      360: goto B360;
      363: goto B363;
    else D.Trap('invalid continuation') end;
  B360:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 363;
    D.Enter(6,D.Frame^);
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Global(19)] := v4;
    v5 := D.Words[D.Global(21)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Global(20)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B381, B391, B397, B405, B406, B416, B422, B433, B435;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      381: goto B381;
      391: goto B391;
      397: goto B397;
      405: goto B405;
      406: goto B406;
      416: goto B416;
      422: goto B422;
      433: goto B433;
      435: goto B435;
    else D.Trap('invalid continuation') end;
  B381:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 391;
    D.Invoke(D.Target(5),16);
    Exit;
  B391:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(406); goto B406 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 405;
    D.Enter(5,D.Frame^);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 416;
    D.Invoke(D.Target(5),31);
    Exit;
  B416:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(435); goto B435 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Pool()+15;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(18)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 433;
    D.Enter(5,D.Frame^);
    Exit;
  B433:
    D.Release(1);
    begin D.Step(435); goto B435 end;
  B435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B436, B446, B451, B454, B457, B462, B468, B472, B474, B479, B489, B493, B500, B524, B539;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      436: goto B436;
      446: goto B446;
      451: goto B451;
      454: goto B454;
      457: goto B457;
      462: goto B462;
      468: goto B468;
      472: goto B472;
      474: goto B474;
      479: goto B479;
      489: goto B489;
      493: goto B493;
      500: goto B500;
      524: goto B524;
      539: goto B539;
    else D.Trap('invalid continuation') end;
  B436:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(0 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(451); goto B451 end end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 <= v4);
    D.ResultWord(v5);
    begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(457); goto B457 end else begin D.Step(454); goto B454 end;
  B454:
    D.Trap('TRAP 72');
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(539); goto B539 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(472); goto B472 end end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Argument();
    if v1=0 then begin D.Step(479); goto B479 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(21)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.ResultWord(v3);
    PC := 479;
    D.Enter(7,D.Frame^);
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(20)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(493); goto B493 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(500); goto B500 end;
  B493:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(19)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v1) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(2)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := SarLongInt(v11,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 524;
    D.Invoke(D.Target(7),1);
    Exit;
  B524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(20)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    begin D.Step(457); goto B457 end;
  B539:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B540, B550, B555, B558, B561, B566, B572, B576, B578, B583, B593, B597, B604, B628, B629, B644;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      540: goto B540;
      550: goto B550;
      555: goto B555;
      558: goto B558;
      561: goto B561;
      566: goto B566;
      572: goto B572;
      576: goto B576;
      578: goto B578;
      583: goto B583;
      593: goto B593;
      597: goto B597;
      604: goto B604;
      628: goto B628;
      629: goto B629;
      644: goto B644;
    else D.Trap('invalid continuation') end;
  B540:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(0 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(555); goto B555 end end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 <= v4);
    D.ResultWord(v5);
    begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(561); goto B561 end else begin D.Step(558); goto B558 end;
  B558:
    D.Trap('TRAP 72');
    Exit;
  B561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(644); goto B644 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(576); goto B576 end end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(583); goto B583 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(21)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.ResultWord(v3);
    PC := 583;
    D.Enter(7,D.Frame^);
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(20)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(597); goto B597 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(604); goto B604 end;
  B597:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(19)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Global(2)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := SarLongInt(v10,2 and 31);
    v12 := LongInt(Int64(v5) + (v11));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 628;
    D.Invoke(D.Target(7),1);
    Exit;
  B628:
    PC := 629;
    D.Enter(8,D.Frame^);
    Exit;
  B629:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(561); goto B561 end;
  B644:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B645, B654, B657, B660, B663, B673;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      645: goto B645;
      654: goto B654;
      657: goto B657;
      660: goto B660;
      663: goto B663;
      673: goto B673;
    else D.Trap('invalid continuation') end;
  B645:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(657); goto B657 end end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(663); goto B663 end else begin D.Step(660); goto B660 end;
  B660:
    D.Trap('TRAP 72');
    Exit;
  B663:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 673;
    D.Enter(9,D.Frame^);
    Exit;
  B673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B674, B683, B686, B689, B692, B702;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      674: goto B674;
      683: goto B683;
      686: goto B686;
      689: goto B689;
      692: goto B692;
      702: goto B702;
    else D.Trap('invalid continuation') end;
  B674:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(686); goto B686 end end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(692); goto B692 end else begin D.Step(689); goto B689 end;
  B689:
    D.Trap('TRAP 72');
    Exit;
  B692:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 702;
    D.Enter(10,D.Frame^);
    Exit;
  B702:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B703;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      703: goto B703;
    else D.Trap('invalid continuation') end;
  B703:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B709, B730, B735, B744, B751, B753, B765, B776, B779, B790, B795, B801, B805, B807, B819, B827, B837, B843, B851, B854, B895, B901, B909, B912, B919, B927, B933, B945, B951, B959, B977, B985, B1002, B1009, B1015, B1023, B1026, B1038, B1044, B1053, B1056, B1061, B1067, B1076, B1079, B1090, B1093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      709: goto B709;
      730: goto B730;
      735: goto B735;
      744: goto B744;
      751: goto B751;
      753: goto B753;
      765: goto B765;
      776: goto B776;
      779: goto B779;
      790: goto B790;
      795: goto B795;
      801: goto B801;
      805: goto B805;
      807: goto B807;
      819: goto B819;
      827: goto B827;
      837: goto B837;
      843: goto B843;
      851: goto B851;
      854: goto B854;
      895: goto B895;
      901: goto B901;
      909: goto B909;
      912: goto B912;
      919: goto B919;
      927: goto B927;
      933: goto B933;
      945: goto B945;
      951: goto B951;
      959: goto B959;
      977: goto B977;
      985: goto B985;
      1002: goto B1002;
      1009: goto B1009;
      1015: goto B1015;
      1023: goto B1023;
      1026: goto B1026;
      1038: goto B1038;
      1044: goto B1044;
      1053: goto B1053;
      1056: goto B1056;
      1061: goto B1061;
      1067: goto B1067;
      1076: goto B1076;
      1079: goto B1079;
      1090: goto B1090;
      1093: goto B1093;
    else D.Trap('invalid continuation') end;
  B709:
    D.Reserve(5);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+259;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 730;
    D.Invoke(D.Target(3),5);
    Exit;
  B730:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 735;
    D.Invoke(D.Target(4),1);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(751); goto B751 end end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 78);
    D.ResultWord(v3);
    begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Argument();
    if v1=0 then begin D.Step(730); goto B730 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Pool()+264;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 765;
    D.Invoke(D.Target(3),5);
    Exit;
  B765:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <> 89);
    if v3=0 then begin D.Step(779); goto B779 end else begin D.Step(776); goto B776 end;
  B776:
    D.Finished^ := True;
    Exit;
  B779:
    v1 := D.Pool()+266;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 790;
    D.Invoke(D.Target(3),5);
    Exit;
  B790:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 795;
    D.Invoke(D.Target(4),1);
    Exit;
  B795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 51);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(805); goto B805 end end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 55);
    D.ResultWord(v2);
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Argument();
    if v1=0 then begin D.Step(790); goto B790 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Pool()+273;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 819;
    D.Invoke(D.Target(3),5);
    Exit;
  B819:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 55);
    if v2=0 then begin D.Step(912); goto B912 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 837;
    D.Invoke(D.Target(5),69);
    Exit;
  B837:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(854); goto B854 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Pool()+275;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 851;
    D.Enter(5,D.Frame^);
    Exit;
  B851:
    D.Finished^ := True;
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(Int64(v2)+4)] := 1440;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+5)] := 9;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+6)] := 512;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+7)] := 80;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+8)] := 2;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+9)] := 1;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+10)] := 9;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+11)] := 0;
    v10 := D.Words[D.Global(16)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    PC := 895;
    D.Invoke(D.Target(5),69);
    Exit;
  B895:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(912); goto B912 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Pool()+278;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 909;
    D.Enter(5,D.Frame^);
    Exit;
  B909:
    D.Finished^ := True;
    Exit;
  B912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 919;
    D.Invoke(D.Target(7),5);
    Exit;
  B919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+19;
    D.ResultWord(v2);
    D.ResultWord(175);
    PC := 927;
    D.Enter(14,D.Frame^);
    Exit;
  B927:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(176);
    PC := 933;
    D.Invoke(D.Target(7),1);
    Exit;
  B933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (384));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Pool()+195;
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 945;
    D.Enter(14,D.Frame^);
    Exit;
  B945:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(64);
    PC := 951;
    D.Invoke(D.Target(7),1);
    Exit;
  B951:
    D.Words[D.Check(D.Frame^+4)] := 2560;
    D.Words[D.Check(D.Frame^+8)] := 4095;
    begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(246);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(959); goto B959 end else begin D.Step(977); goto B977 end;
  B977:
    D.Words[D.Check(D.Frame^+4)] := 2560;
    D.Words[D.Check(D.Frame^+8)] := 4095;
    begin D.Step(985); goto B985 end;
  B985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(985); goto B985 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1009;
    D.Invoke(D.Target(5),16);
    Exit;
  B1009:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Pool()+281;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1023;
    D.Enter(5,D.Frame^);
    Exit;
  B1023:
    D.Finished^ := True;
    Exit;
  B1026:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 1038;
    D.Invoke(D.Target(5),35);
    Exit;
  B1038:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Pool()+285;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1053;
    D.Enter(5,D.Frame^);
    Exit;
  B1053:
    D.Finished^ := True;
    Exit;
  B1056:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 1061;
    D.Invoke(D.Target(5),3);
    Exit;
  B1061:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Pool()+290;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1076;
    D.Enter(5,D.Frame^);
    Exit;
  B1076:
    D.Finished^ := True;
    Exit;
  B1079:
    v1 := D.Pool()+295;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1090;
    D.Invoke(D.Target(3),5);
    Exit;
  B1090:
    D.Finished^ := True;
    Exit;
  B1093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1094;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1094: goto B1094;
    else D.Trap('invalid continuation') end;
  B1094:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1103: goto B1103;
    else D.Trap('invalid continuation') end;
  B1103:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v5) + (v11));
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1124, B1131, B1138, B1146, B1154, B1169, B1172, B1175, B1178, B1182, B1186, B1191, B1196, B1201, B1206, B1211, B1216, B1221, B1226, B1267;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1124: goto B1124;
      1131: goto B1131;
      1138: goto B1138;
      1146: goto B1146;
      1154: goto B1154;
      1169: goto B1169;
      1172: goto B1172;
      1175: goto B1175;
      1178: goto B1178;
      1182: goto B1182;
      1186: goto B1186;
      1191: goto B1191;
      1196: goto B1196;
      1201: goto B1201;
      1206: goto B1206;
      1211: goto B1211;
      1216: goto B1216;
      1221: goto B1221;
      1226: goto B1226;
      1267: goto B1267;
    else D.Trap('invalid continuation') end;
  B1124:
    D.Reserve(1);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(0);
    PC := 1131;
    D.Enter(6,D.Frame^);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 1138;
    D.Invoke(D.Target(7),1);
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 233);
    if v3=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 235);
    if v3=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Pool()+305;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1169;
    D.Invoke(D.Target(3),5);
    Exit;
  B1169:
    D.Release(1);
    PC := 1172;
    D.Enter(13,D.Frame^);
    Exit;
  B1172:
    D.Finished^ := True;
    Exit;
  B1175:
    D.ResultWord(11);
    PC := 1178;
    D.Enter(17,D.Frame^);
    Exit;
  B1178:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.ResultWord(13);
    PC := 1182;
    D.Enter(16,D.Frame^);
    Exit;
  B1182:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    D.ResultWord(14);
    PC := 1186;
    D.Enter(17,D.Frame^);
    Exit;
  B1186:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(16);
    PC := 1191;
    D.Enter(16,D.Frame^);
    Exit;
  B1191:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(17);
    PC := 1196;
    D.Enter(17,D.Frame^);
    Exit;
  B1196:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(19);
    PC := 1201;
    D.Enter(17,D.Frame^);
    Exit;
  B1201:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(21);
    PC := 1206;
    D.Enter(16,D.Frame^);
    Exit;
  B1206:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ResultWord(22);
    PC := 1211;
    D.Enter(17,D.Frame^);
    Exit;
  B1211:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    D.ResultWord(24);
    PC := 1216;
    D.Enter(17,D.Frame^);
    Exit;
  B1216:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.ResultWord(26);
    PC := 1221;
    D.Enter(17,D.Frame^);
    Exit;
  B1221:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    D.ResultWord(28);
    PC := 1226;
    D.Enter(17,D.Frame^);
    Exit;
  B1226:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(9)];
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Global(6)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := D.Words[D.Global(2)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    v14 := LongInt(Int64(v9) + (v13));
    D.Words[D.Global(14)] := v14;
    v15 := D.Words[D.Global(7)];
    v16 := D.Words[D.Global(14)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := D.Words[D.Global(3)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v17,v18,kdDiv);
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Global(15)] := v20;
    D.Words[D.Global(19)] := 0;
    v21 := -(1);
    D.Words[D.Global(20)] := v21;
    v22 := D.Words[D.Global(2)];
    if v22=0 then D.Trap('division by zero');
    v23 := KronosDivide(4096,v22,kdDiv);
    D.Words[D.Global(21)] := v23;
    D.ResultWord(0);
    PC := 1267;
    D.Enter(7,D.Frame^);
    Exit;
  B1267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1268, B1276, B1279, B1282, B1285, B1318, B1322;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1268: goto B1268;
      1276: goto B1276;
      1279: goto B1279;
      1282: goto B1282;
      1285: goto B1285;
      1318: goto B1318;
      1322: goto B1322;
    else D.Trap('invalid continuation') end;
  B1268:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(2 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1279); goto B1279 end end else begin D.Step(1276); goto B1276 end;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1282); goto B1282 end;
  B1282:
    D.Trap('TRAP 72');
    Exit;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>16384) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := D.Words[D.Global(22)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>16384) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v6) + (v11));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := v13 and (1);
    if v14=0 then begin D.Step(1322); goto B1322 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (4095);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1328, B1337, B1340, B1343, B1346, B1351, B1356, B1359, B1362, B1373, B1411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1328: goto B1328;
      1337: goto B1337;
      1340: goto B1340;
      1343: goto B1343;
      1346: goto B1346;
      1351: goto B1351;
      1356: goto B1356;
      1359: goto B1359;
      1362: goto B1362;
      1373: goto B1373;
      1411: goto B1411;
    else D.Trap('invalid continuation') end;
  B1328:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1340); goto B1340 end end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1343); goto B1343 end;
  B1343:
    D.Trap('TRAP 72');
    Exit;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1356); goto B1356 end end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 4095);
    D.ResultWord(v2);
    begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1359); goto B1359 end;
  B1359:
    D.Trap('TRAP 72');
    Exit;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (1);
    if v5=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>16384) then D.Trap('range');
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>16384) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := v5 and (15);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (15);
    v9 := LongInt(Cardinal(v8) shl (4 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v10);
    v11 := D.Words[D.Global(22)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (1));
    if (v13<0) or (v13>16384) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := SarLongInt(v14,4 and 31);
    D.Bytes[D.ByteIndex(v11,v13)] := Byte(v15);
    D.ReturnFrame();
    Exit;
  B1411:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>16384) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (255);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>16384) then D.Trap('range');
    v8 := D.Words[D.Global(22)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>16384) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v8,v10)];
    v12 := v11 and (240);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := SarLongInt(v13,8 and 31);
    v15 := v12 or (v14);
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1451, B1454, B1457, B1464, B1467, B1472, B1476;
  var v1, v2: LongInt;
  begin
    case PC of
      1451: goto B1451;
      1454: goto B1454;
      1457: goto B1457;
      1464: goto B1464;
      1467: goto B1467;
      1472: goto B1472;
      1476: goto B1476;
    else D.Trap('invalid continuation') end;
  B1451:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4095);
    if v2=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1467;
    D.Enter(18,D.Frame^);
    Exit;
  B1467:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1472;
    D.Enter(19,D.Frame^);
    Exit;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1454); goto B1454 end;
  B1476:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1477, B1486, B1489, B1494, B1497, B1500, B1505, B1510, B1514, B1519, B1526, B1529, B1531, B1535, B1541, B1543, B1547;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1477: goto B1477;
      1486: goto B1486;
      1489: goto B1489;
      1494: goto B1494;
      1497: goto B1497;
      1500: goto B1500;
      1505: goto B1505;
      1510: goto B1510;
      1514: goto B1514;
      1519: goto B1519;
      1526: goto B1526;
      1529: goto B1529;
      1531: goto B1531;
      1535: goto B1535;
      1541: goto B1541;
      1543: goto B1543;
      1547: goto B1547;
    else D.Trap('invalid continuation') end;
  B1477:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1486); goto B1486 end;
  B1486:
    D.Trap('TRAP 72');
    Exit;
  B1489:
    D.Words[D.Check(D.Frame^+6)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1494); goto B1494 end;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1497;
    D.Enter(18,D.Frame^);
    Exit;
  B1497:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1500); goto B1500 end;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1514); goto B1514 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1514;
    D.Enter(19,D.Frame^);
    Exit;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1529); goto B1529 end end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1535); goto B1535 end;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4095);
    PC := 1541;
    D.Enter(19,D.Frame^);
    Exit;
  B1541:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1547;
    D.Enter(20,D.Frame^);
    Exit;
  B1547:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1549, B1554, B1561;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1549: goto B1549;
      1554: goto B1554;
      1561: goto B1561;
    else D.Trap('invalid continuation') end;
  B1549:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1554;
    D.Enter(10,D.Frame^);
    Exit;
  B1554:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(22)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1561;
    D.Enter(10,D.Frame^);
    Exit;
  B1561:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1562, B1566, B1577, B1585, B1596, B1601, B1612, B1618, B1622, B1624, B1636, B1640, B1652, B1654, B1660, B1663, B1665, B1666, B1672, B1676, B1682;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1562: goto B1562;
      1566: goto B1566;
      1577: goto B1577;
      1585: goto B1585;
      1596: goto B1596;
      1601: goto B1601;
      1612: goto B1612;
      1618: goto B1618;
      1622: goto B1622;
      1624: goto B1624;
      1636: goto B1636;
      1640: goto B1640;
      1652: goto B1652;
      1654: goto B1654;
      1660: goto B1660;
      1663: goto B1663;
      1665: goto B1665;
      1666: goto B1666;
      1672: goto B1672;
      1676: goto B1676;
      1682: goto B1682;
    else D.Trap('invalid continuation') end;
  B1562:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1566); goto B1566 end;
  B1566:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Global(22)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1577;
    D.Enter(9,D.Frame^);
    Exit;
  B1577:
    v1 := D.Words[D.Global(22)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Pool()+319;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1596;
    D.Invoke(D.Target(3),5);
    Exit;
  B1596:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1601;
    D.Invoke(D.Target(4),1);
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 65);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1622); goto B1622 end end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 73);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1622); goto B1622 end end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 82);
    D.ResultWord(v2);
    begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Pool()+329;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1636;
    D.Invoke(D.Target(3),5);
    Exit;
  B1636:
    D.Release(1);
    begin D.Step(1654); goto B1654 end;
  B1640:
    v1 := D.Pool()+331;
    v2 := D.Reserve(0);
    D.Store(7);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1652;
    D.Invoke(D.Target(3),5);
    Exit;
  B1652:
    D.Release(1);
    begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1660); goto B1660 end;
  B1660:
    D.Finished^ := True;
    Exit;
  B1663:
    begin D.Step(1666); goto B1666 end;
  B1665:
    D.ReturnFrame();
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 82);
    if v2=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(1) - (v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1682); goto B1682 end;
  B1682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1683, B1738, B1742, B1750, B1755, B1763, B1783, B1787, B1811, B1898, B1906, B1913, B1922, B1934, B1974, B1979, B1989, B2000, B2002, B2007, B2019, B2032;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      1683: goto B1683;
      1738: goto B1738;
      1742: goto B1742;
      1750: goto B1750;
      1755: goto B1755;
      1763: goto B1763;
      1783: goto B1783;
      1787: goto B1787;
      1811: goto B1811;
      1898: goto B1898;
      1906: goto B1906;
      1913: goto B1913;
      1922: goto B1922;
      1934: goto B1934;
      1974: goto B1974;
      1979: goto B1979;
      1989: goto B1989;
      2000: goto B2000;
      2002: goto B2002;
      2007: goto B2007;
      2019: goto B2019;
      2032: goto B2032;
    else D.Trap('invalid continuation') end;
  B1683:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 9+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Cardinal(v10) shl (3 and 31));
    v14 := LongInt(Int64(v12) + (v13));
    D.ForwardWords(v7,v14,8);
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Pool()+333;
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v18) + (2));
    v20 := D.Pool()+334;
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v19)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+3)] := 0;
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v23)+6)] := 0;
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v24)+4)] := 0;
    v25 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v25)+5)] := 0;
    v26 := D.Words[D.Check(D.Frame^+11)];
    v27 := D.Bytes[D.ByteIndex(v26,0)];
    v28 := Ord(v27=0);
    if v28=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 229);
    if v3=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 229;
    D.ReturnFrame();
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 255;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 7;
    begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1783); goto B1783 end;
  B1783:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 2;
    begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(8) + (v5));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Bytes[D.ByteIndex(v2,11)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Bytes[D.ByteIndex(v4,22)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Bytes[D.ByteIndex(v6,23)];
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := v9 and (31);
    v11 := LongInt(Int64(v10) + (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := SarLongInt(v12,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := v13 and (63);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := SarLongInt(v15,6 and 31);
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := v16 and (31);
    D.Words[D.Check(D.Frame^+10)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Bytes[D.ByteIndex(v18,24)];
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Bytes[D.ByteIndex(v20,25)];
    v22 := LongInt(Cardinal(v21) shl (8 and 31));
    v23 := LongInt(Int64(v19) + (v22));
    D.Words[D.Check(D.Frame^+7)] := v23;
    v24 := v23 and (31);
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := SarLongInt(v25,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v26;
    v27 := v26 and (15);
    D.Words[D.Check(D.Frame^+13)] := v27;
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := SarLongInt(v28,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v29;
    v30 := v29 and (127);
    v31 := LongInt(Int64(v30) + (1980));
    D.Words[D.Check(D.Frame^+14)] := v31;
    v32 := Ord(v31 < 1986);
    if v32=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1898); goto B1898 end;
  B1898:
    D.Words[D.Check(D.Frame^+12)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 1;
    D.Words[D.Check(D.Frame^+14)] := 1986;
    begin D.Step(1906); goto B1906 end;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 2017);
    if v2=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1913); goto B1913 end;
  B1913:
    D.Words[D.Check(D.Frame^+12)] := 31;
    D.Words[D.Check(D.Frame^+13)] := 12;
    D.Words[D.Check(D.Frame^+14)] := 2017;
    begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1934;
    D.Invoke(D.Target(8),8);
    Exit;
  B1934:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Bytes[D.ByteIndex(v5,26)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Bytes[D.ByteIndex(v7,27)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Bytes[D.ByteIndex(v12,28)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Bytes[D.ByteIndex(v14,29)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Bytes[D.ByteIndex(v18,30)];
    v20 := LongInt(Cardinal(v19) shl (16 and 31));
    v21 := LongInt(Int64(v17) + (v20));
    D.Words[D.Check(Int64(v11)+6)] := v21;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1974); goto B1974 end;
  B2000:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2032); goto B2032 end else begin D.Step(2007); goto B2007 end;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2032); goto B2032 end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(2002); goto B2002 end;
  B2032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2033, B2049, B2066, B2068, B2073, B2080, B2097, B2099, B2104, B2113, B2134, B2161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53: LongInt;
  begin
    case PC of
      2033: goto B2033;
      2049: goto B2049;
      2066: goto B2066;
      2068: goto B2068;
      2073: goto B2073;
      2080: goto B2080;
      2097: goto B2097;
      2099: goto B2099;
      2104: goto B2104;
      2113: goto B2113;
      2134: goto B2134;
      2161: goto B2161;
    else D.Trap('invalid continuation') end;
  B2033:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 9+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 10;
    begin D.Step(2049); goto B2049 end;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2049); goto B2049 end else begin D.Step(2066); goto B2066 end;
  B2066:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(2097); goto B2097 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2097); goto B2097 end else begin D.Step(2080); goto B2080 end;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(2068); goto B2068 end;
  B2097:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2113); goto B2113 end;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (8));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>2) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    begin D.Step(2099); goto B2099 end;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(v3);
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Check(D.Frame^+14);
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Check(D.Frame^+13);
    v9 := D.Check(D.Frame^+12);
    v10 := D.Check(D.Frame^+10);
    v11 := D.Check(D.Frame^+9);
    v12 := D.Check(D.Frame^+8);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2161;
    D.Invoke(D.Target(8),9);
    Exit;
  B2161:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (1980));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v10,22)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := SarLongInt(v13,8 and 31);
    D.Bytes[D.ByteIndex(v12,23)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := LongInt(Cardinal(v17) shl (7 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Cardinal(v19) shl (4 and 31));
    v21 := LongInt(Int64(v15) + (v20));
    D.Words[D.Check(D.Frame^+12)] := v21;
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v22,24)] := Byte(v23);
    v24 := D.Words[D.Check(D.Frame^+11)];
    v25 := D.Words[D.Check(D.Frame^+12)];
    v26 := SarLongInt(v25,8 and 31);
    D.Bytes[D.ByteIndex(v24,25)] := Byte(v26);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(Int64(v28)+5)];
    D.Bytes[D.ByteIndex(v27,26)] := Byte(v29);
    v30 := D.Words[D.Check(D.Frame^+11)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+5)];
    v33 := SarLongInt(v32,8 and 31);
    D.Bytes[D.ByteIndex(v30,27)] := Byte(v33);
    v34 := D.Words[D.Check(D.Frame^+11)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(Int64(v35)+6)];
    D.Bytes[D.ByteIndex(v34,28)] := Byte(v36);
    v37 := D.Words[D.Check(D.Frame^+11)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+6)];
    v40 := SarLongInt(v39,8 and 31);
    D.Bytes[D.ByteIndex(v37,29)] := Byte(v40);
    v41 := D.Words[D.Check(D.Frame^+11)];
    v42 := D.Words[D.Check(D.Frame^+4)];
    v43 := D.Words[D.Check(Int64(v42)+6)];
    v44 := SarLongInt(v43,16 and 31);
    D.Bytes[D.ByteIndex(v41,30)] := Byte(v44);
    v45 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v45,31)] := Byte(0);
    v46 := D.Words[D.Check(D.Frame^+6)];
    v47 := LongInt(Int64(v46) + (8));
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Check(v47);
    if (v48<0) or (v48>D.Words[D.Check(v49+1)]) then D.Trap('dynamic array range');
    v50 := D.Words[v49];
    v51 := LongInt(Cardinal(v48) shl (3 and 31));
    v52 := LongInt(Int64(v50) + (v51));
    v53 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v52,v53,8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2267, B2286, B2302, B2305, B2314, B2316, B2325;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2267: goto B2267;
      2286: goto B2286;
      2302: goto B2302;
      2305: goto B2305;
      2314: goto B2314;
      2316: goto B2316;
      2325: goto B2325;
    else D.Trap('invalid continuation') end;
  B2267:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2305); goto B2305 end else begin D.Step(2302); goto B2302 end;
  B2302:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 229);
    if v3=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2314); goto B2314 end;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2328, B2344, B2347, B2358, B2362, B2367, B2372, B2379, B2385, B2388, B2396, B2412, B2418, B2429, B2433, B2443, B2459, B2460, B2463, B2468, B2475, B2478, B2487, B2490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2328: goto B2328;
      2344: goto B2344;
      2347: goto B2347;
      2358: goto B2358;
      2362: goto B2362;
      2367: goto B2367;
      2372: goto B2372;
      2379: goto B2379;
      2385: goto B2385;
      2388: goto B2388;
      2396: goto B2396;
      2412: goto B2412;
      2418: goto B2418;
      2429: goto B2429;
      2433: goto B2433;
      2443: goto B2443;
      2459: goto B2459;
      2460: goto B2460;
      2463: goto B2463;
      2468: goto B2468;
      2475: goto B2475;
      2478: goto B2478;
      2487: goto B2487;
      2490: goto B2490;
    else D.Trap('invalid continuation') end;
  B2328:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := -2147483632 and (v4);
    v6 := Ord(v5 = 0);
    if v6=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2344); goto B2344 end;
  B2344:
    D.Trap('TRAP 72');
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord((Cardinal(31)<32) and Odd(Cardinal(v4) shr (31 and 31)));
    if v5=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2358); goto B2358 end;
  B2358:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2396); goto B2396 end;
  B2362:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(2388); goto B2388 end else begin D.Step(2372); goto B2372 end;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(2388); goto B2388 end else begin D.Step(2379); goto B2379 end;
  B2379:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 2385;
    D.Enter(18,D.Frame^);
    Exit;
  B2385:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2367); goto B2367 end;
  B2388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(2396); goto B2396 end;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 2412;
    D.Invoke(D.Target(9),3);
    Exit;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2433); goto B2433 end else begin D.Step(2418); goto B2418 end;
  B2418:
    v1 := D.Pool()+335;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2429;
    D.Invoke(D.Target(3),5);
    Exit;
  B2429:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord((Cardinal(31)<32) and Odd(Cardinal(v4) shr (31 and 31)));
    if v5=0 then begin D.Step(2460); goto B2460 end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Global(2)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2459;
    D.Enter(9,D.Frame^);
    Exit;
  B2459:
    D.ReturnFrame();
    Exit;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2463); goto B2463 end;
  B2463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(2490); goto B2490 end else begin D.Step(2468); goto B2468 end;
  B2468:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(2490); goto B2490 end else begin D.Step(2475); goto B2475 end;
  B2475:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2478;
    D.Enter(11,D.Frame^);
    Exit;
  B2478:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(13)];
    v3 := SarLongInt(v2,2 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 2487;
    D.Enter(18,D.Frame^);
    Exit;
  B2487:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2463); goto B2463 end;
  B2490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2491, B2504;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2491: goto B2491;
      2504: goto B2504;
    else D.Trap('invalid continuation') end;
  B2491:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 2504;
    D.Invoke(D.Target(9),3);
    Exit;
  B2504:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2505, B2514, B2517, B2527, B2543, B2544, B2547, B2552, B2559, B2562, B2571, B2574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2505: goto B2505;
      2514: goto B2514;
      2517: goto B2517;
      2527: goto B2527;
      2543: goto B2543;
      2544: goto B2544;
      2547: goto B2547;
      2552: goto B2552;
      2559: goto B2559;
      2562: goto B2562;
      2571: goto B2571;
      2574: goto B2574;
    else D.Trap('invalid continuation') end;
  B2505:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2514); goto B2514 end;
  B2514:
    D.Trap('TRAP 72');
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord((Cardinal(31)<32) and Odd(Cardinal(v4) shr (31 and 31)));
    if v5=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Global(2)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2543;
    D.Enter(10,D.Frame^);
    Exit;
  B2543:
    D.ReturnFrame();
    Exit;
  B2544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2547); goto B2547 end;
  B2547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2552); goto B2552 end;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2562;
    D.Enter(12,D.Frame^);
    Exit;
  B2562:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(13)];
    v3 := SarLongInt(v2,2 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 2571;
    D.Enter(18,D.Frame^);
    Exit;
  B2571:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2547); goto B2547 end;
  B2574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2575;
  begin
    case PC of
      2575: goto B2575;
    else D.Trap('invalid continuation') end;
  B2575:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2576, B2584, B2591, B2601, B2603, B2610, B2618, B2627, B2629, B2631, B2637, B2639;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2576: goto B2576;
      2584: goto B2584;
      2591: goto B2591;
      2601: goto B2601;
      2603: goto B2603;
      2610: goto B2610;
      2618: goto B2618;
      2627: goto B2627;
      2629: goto B2629;
      2631: goto B2631;
      2637: goto B2637;
      2639: goto B2639;
    else D.Trap('invalid continuation') end;
  B2576:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2584); goto B2584 end;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2591); goto B2591 end;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 96);
    if v5=0 then begin D.Step(2610); goto B2610 end else begin D.Step(2601); goto B2601 end;
  B2601:
    D.ResultWord(1);
    PC := 2603;
    D.Enter(3,D.Frame^);
    Exit;
  B2603:
    D.Words[D.Check(D.Frame^+7)] := 32;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 2618;
    D.Invoke(D.Target(3),1);
    Exit;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2631); goto B2631 end else begin D.Step(2627); goto B2627 end;
  B2627:
    D.ResultWord(0);
    PC := 2629;
    D.Enter(3,D.Frame^);
    Exit;
  B2629:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2631); goto B2631 end;
  B2631:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2584); goto B2584 end;
  B2637:
    D.ResultWord(0);
    PC := 2639;
    D.Enter(3,D.Frame^);
    Exit;
  B2639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2640, B2646, B2653, B2659, B2666;
  var v1: LongInt;
  begin
    case PC of
      2640: goto B2640;
      2646: goto B2646;
      2653: goto B2653;
      2659: goto B2659;
      2666: goto B2666;
    else D.Trap('invalid continuation') end;
  B2640:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 2646;
    D.Invoke(D.Target(3),8);
    Exit;
  B2646:
    v1 := D.Pool()+414;
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2653;
    D.Enter(33,D.Frame^);
    Exit;
  B2653:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 2659;
    D.Invoke(D.Target(3),8);
    Exit;
  B2659:
    v1 := D.Pool()+430;
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2666;
    D.Enter(33,D.Frame^);
    Exit;
  B2666:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2667, B2673, B2682, B2688, B2703, B2720, B2726, B2729, B2731, B2736, B2742, B2764;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2667: goto B2667;
      2673: goto B2673;
      2682: goto B2682;
      2688: goto B2688;
      2703: goto B2703;
      2720: goto B2720;
      2726: goto B2726;
      2729: goto B2729;
      2731: goto B2731;
      2736: goto B2736;
      2742: goto B2742;
      2764: goto B2764;
    else D.Trap('invalid continuation') end;
  B2667:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2673); goto B2673 end;
  B2673:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+446;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 2682;
    D.Enter(26,D.Frame^);
    Exit;
  B2682:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2720); goto B2720 end else begin D.Step(2688); goto B2688 end;
  B2688:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v6) shl (3 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v10);
    PC := 2703;
    D.Enter(24,D.Frame^);
    Exit;
  B2703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(v3))] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2729); goto B2729 end end else begin D.Step(2726); goto B2726 end;
  B2726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2673); goto B2673 end else begin D.Step(2731); goto B2731 end;
  B2731:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+11)] := v3;
    begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v7)+3)] := 1073741824;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    begin D.Step(2736); goto B2736 end;
  B2764:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2765, B2770, B2771, B2784, B2788;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2765: goto B2765;
      2770: goto B2770;
      2771: goto B2771;
      2784: goto B2784;
      2788: goto B2788;
    else D.Trap('invalid continuation') end;
  B2765:
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=0 then begin D.Step(2771); goto B2771 end else begin D.Step(2770); goto B2770 end;
  B2770:
    D.ReturnFrame();
    Exit;
  B2771:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.Pool()+447;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2784;
    D.Invoke(D.Target(3),7);
    Exit;
  B2784:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2788:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2789, B2807, B2817, B2827, B2830, B2832, B2836, B2838, B2841, B2847, B2856, B2858, B2861, B2888, B2893, B2896, B2906, B2915;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2789: goto B2789;
      2807: goto B2807;
      2817: goto B2817;
      2827: goto B2827;
      2830: goto B2830;
      2832: goto B2832;
      2836: goto B2836;
      2838: goto B2838;
      2841: goto B2841;
      2847: goto B2847;
      2856: goto B2856;
      2858: goto B2858;
      2861: goto B2861;
      2888: goto B2888;
      2893: goto B2893;
      2896: goto B2896;
      2906: goto B2906;
      2915: goto B2915;
    else D.Trap('invalid continuation') end;
  B2789:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Global(24);
    v3 := D.Global(25);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(64);
    D.ResultWord(32);
    PC := 2807;
    D.Invoke(D.Target(9),3);
    Exit;
  B2807:
    v1 := D.Global(26);
    v2 := D.Global(27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(4);
    PC := 2817;
    D.Invoke(D.Target(9),3);
    Exit;
  B2817:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+449;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 2827;
    D.Invoke(D.Target(6),1);
    Exit;
  B2827:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2830;
    D.Enter(35,v1);
    Exit;
  B2830:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2832); goto B2832 end;
  B2832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2836;
    D.Invoke(D.Target(6),5);
    Exit;
  B2836:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2888); goto B2888 end else begin D.Step(2838); goto B2838 end;
  B2838:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2841;
    D.Enter(35,v1);
    Exit;
  B2841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2832); goto B2832 end else begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 2856;
    D.Invoke(D.Target(6),9);
    Exit;
  B2856:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2832); goto B2832 end else begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2861;
    D.Enter(35,v1);
    Exit;
  B2861:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(27)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v4 := D.Words[D.Global(24)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(25)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (3 and 31));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v8,v9,8);
    v10 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(2841); goto B2841 end;
  B2888:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2893;
    D.Invoke(D.Target(6),16);
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2896;
    D.Enter(35,v1);
    Exit;
  B2896:
    v1 := D.Global(24);
    v2 := D.Global(25);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 2906;
    D.Invoke(D.Target(9),3);
    Exit;
  B2906:
    v1 := D.Global(26);
    v2 := D.Global(27);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2915;
    D.Invoke(D.Target(9),3);
    Exit;
  B2915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2916, B2935, B2957, B2961, B2962, B2969, B2971, B2979, B2981, B2999, B3040, B3044, B3098, B3100, B3106, B3114, B3116, B3123, B3125, B3129;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2916: goto B2916;
      2935: goto B2935;
      2957: goto B2957;
      2961: goto B2961;
      2962: goto B2962;
      2969: goto B2969;
      2971: goto B2971;
      2979: goto B2979;
      2981: goto B2981;
      2999: goto B2999;
      3040: goto B3040;
      3044: goto B3044;
      3098: goto B3098;
      3100: goto B3100;
      3106: goto B3106;
      3114: goto B3114;
      3116: goto B3116;
      3123: goto B3123;
      3125: goto B3125;
      3129: goto B3129;
    else D.Trap('invalid continuation') end;
  B2916:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(2) + (v4));
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2935;
    D.Invoke(D.Target(3),8);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v6) shl (3 and 31));
    v10 := LongInt(Int64(v2) + (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := Ord((Cardinal(30)<32) and Odd(Cardinal(v12) shr (30 and 31)));
    if v13=0 then begin D.Step(2962); goto B2962 end else begin D.Step(2957); goto B2957 end;
  B2957:
    D.ResultWord(0);
    PC := 2961;
    D.Invoke(D.Target(3),13);
    Exit;
  B2961:
    D.ReturnFrame();
    Exit;
  B2962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(2971); goto B2971 end else begin D.Step(2969); goto B2969 end;
  B2969:
    D.ResultWord(1);
    PC := 2971;
    D.Enter(2,D.Frame^);
    Exit;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(29)<32) and Odd(Cardinal(v2) shr (29 and 31)));
    if v3=0 then begin D.Step(2981); goto B2981 end else begin D.Step(2979); goto B2979 end;
  B2979:
    D.ResultWord(1);
    PC := 2981;
    D.Enter(1,D.Frame^);
    Exit;
  B2981:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+450;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 < 1000);
    if v7=0 then begin D.Step(3044); goto B3044 end else begin D.Step(2999); goto B2999 end;
  B2999:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+451;
    D.ResultWord(v4);
    D.ResultWord(19);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(Int64(v5)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+3)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 3040;
    D.Invoke(D.Target(2),4);
    Exit;
  B3040:
    D.Release(6);
    begin D.Step(3100); goto B3100 end;
  B3044:
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+456;
    D.ResultWord(v4);
    D.ResultWord(23);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := KronosDivide(v10,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := KronosDivide(v13,1000,kdMod);
    D.Words[D.Check(Int64(v5)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+4)] := v15;
    D.RestoreValues(v5);
    D.ResultWord(4);
    PC := 3098;
    D.Invoke(D.Target(2),4);
    Exit;
  B3098:
    D.Release(7);
    begin D.Step(3100); goto B3100 end;
  B3100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 3106;
    D.Invoke(D.Target(3),2);
    Exit;
  B3106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(29)<32) and Odd(Cardinal(v2) shr (29 and 31)));
    if v3=0 then begin D.Step(3116); goto B3116 end else begin D.Step(3114); goto B3114 end;
  B3114:
    D.ResultWord(0);
    PC := 3116;
    D.Enter(1,D.Frame^);
    Exit;
  B3116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3123); goto B3123 end;
  B3123:
    D.ResultWord(0);
    PC := 3125;
    D.Enter(2,D.Frame^);
    Exit;
  B3125:
    D.ResultWord(0);
    PC := 3129;
    D.Invoke(D.Target(3),13);
    Exit;
  B3129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3130, B3136, B3141, B3149, B3162, B3166, B3168, B3181, B3185, B3189, B3193, B3197, B3206, B3211, B3217, B3228, B3232, B3235, B3239;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3130: goto B3130;
      3136: goto B3136;
      3141: goto B3141;
      3149: goto B3149;
      3162: goto B3162;
      3166: goto B3166;
      3168: goto B3168;
      3181: goto B3181;
      3185: goto B3185;
      3189: goto B3189;
      3193: goto B3193;
      3197: goto B3197;
      3206: goto B3206;
      3211: goto B3211;
      3217: goto B3217;
      3228: goto B3228;
      3232: goto B3232;
      3235: goto B3235;
      3239: goto B3239;
    else D.Trap('invalid continuation') end;
  B3130:
    D.Reserve(2);
    D.ResultWord(0);
    PC := 3136;
    D.Invoke(D.Target(3),27);
    Exit;
  B3136:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3141;
    D.Invoke(D.Target(3),8);
    Exit;
  B3141:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := SarLongInt(v3,10 and 31);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.ResultWord(1);
    PC := 3149;
    D.Enter(4,D.Frame^);
    Exit;
  B3149:
    v1 := D.Pool()+462;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3162;
    D.Invoke(D.Target(3),5);
    Exit;
  B3162:
    D.Release(1);
    D.ResultWord(0);
    PC := 3166;
    D.Enter(4,D.Frame^);
    Exit;
  B3166:
    D.ResultWord(1);
    PC := 3168;
    D.Enter(3,D.Frame^);
    Exit;
  B3168:
    v1 := D.Pool()+468;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3181;
    D.Invoke(D.Target(3),5);
    Exit;
  B3181:
    D.Release(1);
    D.ResultWord(0);
    PC := 3185;
    D.Enter(3,D.Frame^);
    Exit;
  B3185:
    D.ResultWord(0);
    PC := 3189;
    D.Invoke(D.Target(3),13);
    Exit;
  B3189:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 9;
    begin D.Step(3193); goto B3193 end;
  B3193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 3197;
    D.Enter(37,v2);
    Exit;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3193); goto B3193 end else begin D.Step(3206); goto B3206 end;
  B3206:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 3211;
    D.Invoke(D.Target(3),8);
    Exit;
  B3211:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3228); goto B3228 end else begin D.Step(3217); goto B3217 end;
  B3217:
    v1 := D.Pool()+470;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3228;
    D.Invoke(D.Target(3),5);
    Exit;
  B3228:
    D.ResultWord(0);
    PC := 3232;
    D.Invoke(D.Target(3),13);
    Exit;
  B3232:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3235;
    D.Enter(32,v1);
    Exit;
  B3235:
    D.ResultWord(1);
    PC := 3239;
    D.Invoke(D.Target(3),27);
    Exit;
  B3239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3240, B3245, B3246, B3259, B3268, B3272, B3278, B3281, B3286, B3290, B3296, B3299, B3303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3240: goto B3240;
      3245: goto B3245;
      3246: goto B3246;
      3259: goto B3259;
      3268: goto B3268;
      3272: goto B3272;
      3278: goto B3278;
      3281: goto B3281;
      3286: goto B3286;
      3290: goto B3290;
      3296: goto B3296;
      3299: goto B3299;
      3303: goto B3303;
    else D.Trap('invalid continuation') end;
  B3240:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3246); goto B3246 end else begin D.Step(3245); goto B3245 end;
  B3245:
    D.ReturnFrame();
    Exit;
  B3246:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(3303); goto B3303 end else begin D.Step(3259); goto B3259 end;
  B3259:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Dec(D.Words[D.Check(v2)],1);
    D.ResultWord(11);
    D.ResultWord(0);
    PC := 3268;
    D.Invoke(D.Target(3),8);
    Exit;
  B3268:
    D.ResultWord(1);
    PC := 3272;
    D.Invoke(D.Target(3),26);
    Exit;
  B3272:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3281); goto B3281 end else begin D.Step(3278); goto B3278 end;
  B3278:
    D.Trap('TRAP 72');
    Exit;
  B3281:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 3286;
    D.Invoke(D.Target(3),8);
    Exit;
  B3286:
    D.ResultWord(1);
    PC := 3290;
    D.Invoke(D.Target(3),24);
    Exit;
  B3290:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3299); goto B3299 end else begin D.Step(3296); goto B3296 end;
  B3296:
    D.Trap('TRAP 72');
    Exit;
  B3299:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 3303;
    D.Enter(37,v1);
    Exit;
  B3303:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3304, B3311, B3312, B3327, B3336, B3340, B3346, B3349, B3354, B3358, B3364, B3367, B3371;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3304: goto B3304;
      3311: goto B3311;
      3312: goto B3312;
      3327: goto B3327;
      3336: goto B3336;
      3340: goto B3340;
      3346: goto B3346;
      3349: goto B3349;
      3354: goto B3354;
      3358: goto B3358;
      3364: goto B3364;
      3367: goto B3367;
      3371: goto B3371;
    else D.Trap('invalid continuation') end;
  B3304:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(3312); goto B3312 end else begin D.Step(3311); goto B3311 end;
  B3311:
    D.ReturnFrame();
    Exit;
  B3312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Int64(v8) + (10));
    v10 := Ord(v6 >= v9);
    if v10=0 then begin D.Step(3371); goto B3371 end else begin D.Step(3327); goto B3327 end;
  B3327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 3336;
    D.Invoke(D.Target(3),8);
    Exit;
  B3336:
    D.ResultWord(1);
    PC := 3340;
    D.Invoke(D.Target(3),26);
    Exit;
  B3340:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3349); goto B3349 end else begin D.Step(3346); goto B3346 end;
  B3346:
    D.Trap('TRAP 72');
    Exit;
  B3349:
    D.ResultWord(11);
    D.ResultWord(0);
    PC := 3354;
    D.Invoke(D.Target(3),8);
    Exit;
  B3354:
    D.ResultWord(1);
    PC := 3358;
    D.Invoke(D.Target(3),24);
    Exit;
  B3358:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3364); goto B3364 end;
  B3364:
    D.Trap('TRAP 72');
    Exit;
  B3367:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(9);
    PC := 3371;
    D.Enter(37,v1);
    Exit;
  B3371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3372, B3410, B3413;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      3372: goto B3372;
      3410: goto B3410;
      3413: goto B3413;
    else D.Trap('invalid continuation') end;
  B3372:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v2) + (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    if (v12<0) or (v12>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(v12) shl (3 and 31));
    v16 := LongInt(Int64(v10) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := v17 xor (536870912);
    D.Words[D.Check(Int64(v8)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+9)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+10)];
    v23 := LongInt(Int64(v20) - (v22));
    v24 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v23);
    PC := 3410;
    D.Enter(37,v24);
    Exit;
  B3410:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3413;
    D.Enter(40,v1);
    Exit;
  B3413:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3414, B3426, B3450, B3453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3414: goto B3414;
      3426: goto B3426;
      3450: goto B3450;
      3453: goto B3453;
    else D.Trap('invalid continuation') end;
  B3414:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3426); goto B3426 end;
  B3426:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := LongInt(Int64(v7) + (3));
    v9 := D.Check(v8);
    D.Words[v9] := D.Words[v9] and not (1 shl 29);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(3426); goto B3426 end else begin D.Step(3450); goto B3450 end;
  B3450:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3453;
    D.Enter(38,v1);
    Exit;
  B3453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3454, B3476, B3477, B3491, B3494, B3497;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3454: goto B3454;
      3476: goto B3476;
      3477: goto B3477;
      3491: goto B3491;
      3494: goto B3494;
      3497: goto B3497;
    else D.Trap('invalid continuation') end;
  B3454:
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v5) shl (3 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := Ord((Cardinal(4)<32) and Odd(Cardinal(v10) shr (4 and 31)));
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3476); goto B3476 end;
  B3476:
    D.ReturnFrame();
    Exit;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v5) shl (3 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    PC := 3491;
    D.Enter(27,D.Frame^);
    Exit;
  B3491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3494;
    D.Enter(31,D.Frame^);
    Exit;
  B3494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3497;
    D.Enter(28,D.Frame^);
    Exit;
  B3497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3498, B3523, B3531, B3542, B3545, B3552, B3557, B3564, B3567, B3580, B3588, B3600, B3606, B3617, B3621, B3626, B3634, B3640, B3651, B3653, B3659, B3664, B3670, B3681, B3683;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3498: goto B3498;
      3523: goto B3523;
      3531: goto B3531;
      3542: goto B3542;
      3545: goto B3545;
      3552: goto B3552;
      3557: goto B3557;
      3564: goto B3564;
      3567: goto B3567;
      3580: goto B3580;
      3588: goto B3588;
      3600: goto B3600;
      3606: goto B3606;
      3617: goto B3617;
      3621: goto B3621;
      3626: goto B3626;
      3634: goto B3634;
      3640: goto B3640;
      3651: goto B3651;
      3653: goto B3653;
      3659: goto B3659;
      3664: goto B3664;
      3670: goto B3670;
      3681: goto B3681;
      3683: goto B3683;
    else D.Trap('invalid continuation') end;
  B3498:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := D.Check(D.Frame^+10);
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Pool()+476;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3523;
    D.Invoke(D.Target(5),2);
    Exit;
  B3523:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3545); goto B3545 end else begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.Pool()+477;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3542;
    D.Enter(5,D.Frame^);
    Exit;
  B3542:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3545:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(3552); goto B3552 end;
  B3552:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3621); goto B3621 end else begin D.Step(3557); goto B3557 end;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3621); goto B3621 end else begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3567;
    D.Enter(11,D.Frame^);
    Exit;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    PC := 3580;
    D.Enter(18,D.Frame^);
    Exit;
  B3580:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 >= 4096);
    if v3=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3588); goto B3588 end;
  B3588:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 3600;
    D.Invoke(D.Target(5),31);
    Exit;
  B3600:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3606); goto B3606 end;
  B3606:
    v1 := D.Pool()+483;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3617;
    D.Enter(5,D.Frame^);
    Exit;
  B3617:
    D.Release(1);
    begin D.Step(3552); goto B3552 end;
  B3621:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3634;
    D.Invoke(D.Target(5),31);
    Exit;
  B3634:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Pool()+489;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3651;
    D.Enter(5,D.Frame^);
    Exit;
  B3651:
    D.Release(1);
    begin D.Step(3653); goto B3653 end;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3659;
    D.Invoke(D.Target(5),20);
    Exit;
  B3659:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 3664;
    D.Invoke(D.Target(5),3);
    Exit;
  B3664:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3683); goto B3683 end else begin D.Step(3670); goto B3670 end;
  B3670:
    v1 := D.Pool()+495;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3681;
    D.Enter(5,D.Frame^);
    Exit;
  B3681:
    D.Release(1);
    begin D.Step(3683); goto B3683 end;
  B3683:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3684, B3694, B3699, B3706, B3718, B3724, B3729, B3746, B3760, B3765, B3774, B3788, B3794, B3799, B3816, B3828, B3832, B3843, B3845, B3861, B3865, B3876, B3878, B3890, B3894, B3904, B3909, B3915, B3917, B3923, B3927, B3929, B3941, B3949, B3956;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3684: goto B3684;
      3694: goto B3694;
      3699: goto B3699;
      3706: goto B3706;
      3718: goto B3718;
      3724: goto B3724;
      3729: goto B3729;
      3746: goto B3746;
      3760: goto B3760;
      3765: goto B3765;
      3774: goto B3774;
      3788: goto B3788;
      3794: goto B3794;
      3799: goto B3799;
      3816: goto B3816;
      3828: goto B3828;
      3832: goto B3832;
      3843: goto B3843;
      3845: goto B3845;
      3861: goto B3861;
      3865: goto B3865;
      3876: goto B3876;
      3878: goto B3878;
      3890: goto B3890;
      3894: goto B3894;
      3904: goto B3904;
      3909: goto B3909;
      3915: goto B3915;
      3917: goto B3917;
      3923: goto B3923;
      3927: goto B3927;
      3929: goto B3929;
      3941: goto B3941;
      3949: goto B3949;
      3956: goto B3956;
    else D.Trap('invalid continuation') end;
  B3684:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3694); goto B3694 end;
  B3694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3699); goto B3699 end;
  B3699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(65 <= v4);
    if v5=0 then begin D.Step(3729); goto B3729 end else begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(3729); goto B3729 end else begin D.Step(3724); goto B3724 end;
  B3724:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],32);
    begin D.Step(3729); goto B3729 end;
  B3729:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(3694); goto B3694 end;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3760); goto B3760 end;
  B3760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(3816); goto B3816 end else begin D.Step(3765); goto B3765 end;
  B3765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(3816); goto B3816 end else begin D.Step(3774); goto B3774 end;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(65 <= v5);
    if v6=0 then begin D.Step(3799); goto B3799 end else begin D.Step(3788); goto B3788 end;
  B3788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(3799); goto B3799 end else begin D.Step(3794); goto B3794 end;
  B3794:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],32);
    begin D.Step(3799); goto B3799 end;
  B3799:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(3760); goto B3760 end;
  B3816:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 3828;
    D.Invoke(D.Target(3),8);
    Exit;
  B3828:
    D.ResultWord(0);
    PC := 3832;
    D.Invoke(D.Target(3),12);
    Exit;
  B3832:
    v1 := D.Pool()+501;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3843;
    D.Invoke(D.Target(3),5);
    Exit;
  B3843:
    D.ResultWord(1);
    PC := 3845;
    D.Enter(3,D.Frame^);
    Exit;
  B3845:
    v1 := D.Pool()+506;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3861;
    D.Invoke(D.Target(3),5);
    Exit;
  B3861:
    D.Release(2);
    D.ResultWord(0);
    PC := 3865;
    D.Enter(3,D.Frame^);
    Exit;
  B3865:
    v1 := D.Pool()+509;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3876;
    D.Invoke(D.Target(3),5);
    Exit;
  B3876:
    D.ResultWord(1);
    PC := 3878;
    D.Enter(3,D.Frame^);
    Exit;
  B3878:
    v1 := D.Pool()+515;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3890;
    D.Invoke(D.Target(3),5);
    Exit;
  B3890:
    D.Release(1);
    D.ResultWord(0);
    PC := 3894;
    D.Enter(3,D.Frame^);
    Exit;
  B3894:
    v1 := D.Pool()+516;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3904;
    D.Invoke(D.Target(3),5);
    Exit;
  B3904:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3909;
    D.Invoke(D.Target(4),1);
    Exit;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(3917); goto B3917 end else begin D.Step(3915); goto B3915 end;
  B3915:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3927); goto B3927 end end else begin D.Step(3923); goto B3923 end;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(3927); goto B3927 end;
  B3927:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3929); goto B3929 end;
  B3929:
    v1 := D.Pool()+517;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3941;
    D.Invoke(D.Target(3),5);
    Exit;
  B3941:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(3956); goto B3956 end else begin D.Step(3949); goto B3949 end;
  B3949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3956;
    D.Enter(44,v3);
    Exit;
  B3956:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3958, B3972, B3988, B4005, B4008, B4013, B4017, B4018, B4027, B4031, B4045, B4046, B4051, B4055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3958: goto B3958;
      3972: goto B3972;
      3988: goto B3988;
      4005: goto B4005;
      4008: goto B4008;
      4013: goto B4013;
      4017: goto B4017;
      4018: goto B4018;
      4027: goto B4027;
      4031: goto B4031;
      4045: goto B4045;
      4046: goto B4046;
      4051: goto B4051;
      4055: goto B4055;
    else D.Trap('invalid continuation') end;
  B3958:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4027); goto B4027 end else begin D.Step(3972); goto B3972 end;
  B3972:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord((Cardinal(29)<32) and Odd(Cardinal(v8) shr (29 and 31)));
    if v9=0 then begin D.Step(4018); goto B4018 end else begin D.Step(3988); goto B3988 end;
  B3988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v5) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    PC := 4005;
    D.Enter(45,v10);
    Exit;
  B4005:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4018); goto B4018 end else begin D.Step(4008); goto B4008 end;
  B4008:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 4013;
    D.Invoke(D.Target(3),8);
    Exit;
  B4013:
    D.ResultWord(0);
    PC := 4017;
    D.Invoke(D.Target(3),12);
    Exit;
  B4017:
    D.ReturnFrame();
    Exit;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3972); goto B3972 end else begin D.Step(4027); goto B4027 end;
  B4027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4046); goto B4046 end else begin D.Step(4031); goto B4031 end;
  B4031:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v2) + (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v8);
    PC := 4045;
    D.Enter(45,v9);
    Exit;
  B4045:
    v1 := D.Argument();
    begin D.Step(4046); goto B4046 end;
  B4046:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 4051;
    D.Invoke(D.Target(3),8);
    Exit;
  B4051:
    D.ResultWord(0);
    PC := 4055;
    D.Invoke(D.Target(3),12);
    Exit;
  B4055:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4056, B4067, B4072, B4079, B4091, B4097, B4102, B4119, B4133, B4138, B4147, B4161, B4167, B4172, B4189, B4201, B4205, B4216, B4218, B4234, B4238, B4248, B4253, B4259, B4261, B4267, B4271, B4273, B4285, B4293, B4295, B4323, B4327, B4331, B4333;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4056: goto B4056;
      4067: goto B4067;
      4072: goto B4072;
      4079: goto B4079;
      4091: goto B4091;
      4097: goto B4097;
      4102: goto B4102;
      4119: goto B4119;
      4133: goto B4133;
      4138: goto B4138;
      4147: goto B4147;
      4161: goto B4161;
      4167: goto B4167;
      4172: goto B4172;
      4189: goto B4189;
      4201: goto B4201;
      4205: goto B4205;
      4216: goto B4216;
      4218: goto B4218;
      4234: goto B4234;
      4238: goto B4238;
      4248: goto B4248;
      4253: goto B4253;
      4259: goto B4259;
      4261: goto B4261;
      4267: goto B4267;
      4271: goto B4271;
      4273: goto B4273;
      4285: goto B4285;
      4293: goto B4293;
      4295: goto B4295;
      4323: goto B4323;
      4327: goto B4327;
      4331: goto B4331;
      4333: goto B4333;
    else D.Trap('invalid continuation') end;
  B4056:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4067); goto B4067 end;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(4119); goto B4119 end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(4119); goto B4119 end else begin D.Step(4079); goto B4079 end;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(65 <= v4);
    if v5=0 then begin D.Step(4102); goto B4102 end else begin D.Step(4091); goto B4091 end;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(4102); goto B4102 end else begin D.Step(4097); goto B4097 end;
  B4097:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],32);
    begin D.Step(4102); goto B4102 end;
  B4102:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(4067); goto B4067 end;
  B4119:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4133); goto B4133 end;
  B4133:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(4189); goto B4189 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(4189); goto B4189 end else begin D.Step(4147); goto B4147 end;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(65 <= v5);
    if v6=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4161); goto B4161 end;
  B4161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4167); goto B4167 end;
  B4167:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],32);
    begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(4133); goto B4133 end;
  B4189:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 4201;
    D.Invoke(D.Target(3),8);
    Exit;
  B4201:
    D.ResultWord(0);
    PC := 4205;
    D.Invoke(D.Target(3),12);
    Exit;
  B4205:
    v1 := D.Pool()+518;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4216;
    D.Invoke(D.Target(3),5);
    Exit;
  B4216:
    D.ResultWord(1);
    PC := 4218;
    D.Enter(3,D.Frame^);
    Exit;
  B4218:
    v1 := D.Pool()+523;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4234;
    D.Invoke(D.Target(3),5);
    Exit;
  B4234:
    D.Release(2);
    D.ResultWord(0);
    PC := 4238;
    D.Enter(3,D.Frame^);
    Exit;
  B4238:
    v1 := D.Pool()+526;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4248;
    D.Invoke(D.Target(3),5);
    Exit;
  B4248:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4253;
    D.Invoke(D.Target(4),1);
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4261); goto B4261 end else begin D.Step(4259); goto B4259 end;
  B4259:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4271); goto B4271 end end else begin D.Step(4267); goto B4267 end;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(4271); goto B4271 end;
  B4271:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4248); goto B4248 end else begin D.Step(4273); goto B4273 end;
  B4273:
    v1 := D.Pool()+527;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4285;
    D.Invoke(D.Target(3),5);
    Exit;
  B4285:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(4295); goto B4295 end else begin D.Step(4293); goto B4293 end;
  B4293:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(229);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := 229;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if (v9<0) or (v9>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v8)+(v9))];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 4323;
    D.Enter(25,D.Frame^);
    Exit;
  B4323:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4327;
    D.Enter(29,D.Frame^);
    Exit;
  B4327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4331;
    D.Enter(20,D.Frame^);
    Exit;
  B4331:
    PC := 4333;
    D.Enter(22,D.Frame^);
    Exit;
  B4333:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4335, B4349, B4365, B4383, B4386, B4391, B4395, B4396, B4405, B4409, B4425, B4426, B4431, B4435;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4335: goto B4335;
      4349: goto B4349;
      4365: goto B4365;
      4383: goto B4383;
      4386: goto B4386;
      4391: goto B4391;
      4395: goto B4395;
      4396: goto B4396;
      4405: goto B4405;
      4409: goto B4409;
      4425: goto B4425;
      4426: goto B4426;
      4431: goto B4431;
      4435: goto B4435;
    else D.Trap('invalid continuation') end;
  B4335:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4405); goto B4405 end else begin D.Step(4349); goto B4349 end;
  B4349:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v3) shl (3 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord((Cardinal(29)<32) and Odd(Cardinal(v8) shr (29 and 31)));
    if v9=0 then begin D.Step(4396); goto B4396 end else begin D.Step(4365); goto B4365 end;
  B4365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v6) shl (3 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v10);
    PC := 4383;
    D.Enter(47,v11);
    Exit;
  B4383:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4396); goto B4396 end else begin D.Step(4386); goto B4386 end;
  B4386:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 4391;
    D.Invoke(D.Target(3),8);
    Exit;
  B4391:
    D.ResultWord(0);
    PC := 4395;
    D.Invoke(D.Target(3),12);
    Exit;
  B4395:
    D.ReturnFrame();
    Exit;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4349); goto B4349 end else begin D.Step(4405); goto B4405 end;
  B4405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4426); goto B4426 end else begin D.Step(4409); goto B4409 end;
  B4409:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v6) shl (3 and 31));
    v10 := LongInt(Int64(v4) + (v9));
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v10);
    PC := 4425;
    D.Enter(47,v11);
    Exit;
  B4425:
    v1 := D.Argument();
    begin D.Step(4426); goto B4426 end;
  B4426:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 4431;
    D.Invoke(D.Target(3),8);
    Exit;
  B4431:
    D.ResultWord(0);
    PC := 4435;
    D.Invoke(D.Target(3),12);
    Exit;
  B4435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4436, B4442, B4448, B4460, B4462;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4436: goto B4436;
      4442: goto B4442;
      4448: goto B4448;
      4460: goto B4460;
      4462: goto B4462;
    else D.Trap('invalid continuation') end;
  B4436:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 4442;
    D.Invoke(D.Target(5),3);
    Exit;
  B4442:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4462); goto B4462 end else begin D.Step(4448); goto B4448 end;
  B4448:
    v1 := D.Pool()+528;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4460;
    D.Enter(5,D.Frame^);
    Exit;
  B4460:
    D.Release(1);
    begin D.Step(4462); goto B4462 end;
  B4462:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4463, B4477, B4484, B4497, B4502, B4509, B4511, B4518, B4534, B4539, B4546, B4557, B4558, B4569, B4575, B4586, B4589, B4593, B4606, B4608, B4614, B4633, B4637, B4639, B4641, B4652, B4654, B4655, B4659, B4663, B4668, B4677, B4685, B4687, B4693, B4699, B4710, B4712, B4716, B4721, B4726, B4729, B4732, B4749, B4751;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4463: goto B4463;
      4477: goto B4477;
      4484: goto B4484;
      4497: goto B4497;
      4502: goto B4502;
      4509: goto B4509;
      4511: goto B4511;
      4518: goto B4518;
      4534: goto B4534;
      4539: goto B4539;
      4546: goto B4546;
      4557: goto B4557;
      4558: goto B4558;
      4569: goto B4569;
      4575: goto B4575;
      4586: goto B4586;
      4589: goto B4589;
      4593: goto B4593;
      4606: goto B4606;
      4608: goto B4608;
      4614: goto B4614;
      4633: goto B4633;
      4637: goto B4637;
      4639: goto B4639;
      4641: goto B4641;
      4652: goto B4652;
      4654: goto B4654;
      4655: goto B4655;
      4659: goto B4659;
      4663: goto B4663;
      4668: goto B4668;
      4677: goto B4677;
      4685: goto B4685;
      4687: goto B4687;
      4693: goto B4693;
      4699: goto B4699;
      4710: goto B4710;
      4712: goto B4712;
      4716: goto B4716;
      4721: goto B4721;
      4726: goto B4726;
      4729: goto B4729;
      4732: goto B4732;
      4749: goto B4749;
      4751: goto B4751;
    else D.Trap('invalid continuation') end;
  B4463:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4477); goto B4477 end;
  B4477:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(4502); goto B4502 end else begin D.Step(4484); goto B4484 end;
  B4484:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    if v9=0 then begin D.Step(4502); goto B4502 end else begin D.Step(4497); goto B4497 end;
  B4497:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4477); goto B4477 end;
  B4502:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4509); goto B4509 end;
  B4509:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4511); goto B4511 end;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4518); goto B4518 end;
  B4518:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    v10 := Ord(v9 <> 229);
    if v10=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4534); goto B4534 end;
  B4534:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4511); goto B4511 end;
  B4539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(4558); goto B4558 end else begin D.Step(4546); goto B4546 end;
  B4546:
    v1 := D.Pool()+534;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4557;
    D.Invoke(D.Target(3),5);
    Exit;
  B4557:
    D.ReturnFrame();
    Exit;
  B4558:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+540;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4569;
    D.Invoke(D.Target(5),1);
    Exit;
  B4569:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4589); goto B4589 end else begin D.Step(4575); goto B4575 end;
  B4575:
    v1 := D.Pool()+541;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4586;
    D.Enter(5,D.Frame^);
    Exit;
  B4586:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4593;
    D.Invoke(D.Target(5),18);
    Exit;
  B4593:
    v1 := D.Words[D.Global(13)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(13)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (5));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 4606;
    D.Enter(21,D.Frame^);
    Exit;
  B4606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4641); goto B4641 end else begin D.Step(4608); goto B4608 end;
  B4608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 4614;
    D.Invoke(D.Target(5),18);
    Exit;
  B4614:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 32;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+7)] := 255;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4633;
    D.Enter(25,D.Frame^);
    Exit;
  B4633:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4637;
    D.Enter(29,D.Frame^);
    Exit;
  B4637:
    PC := 4639;
    D.Enter(22,D.Frame^);
    Exit;
  B4639:
    begin D.Step(4655); goto B4655 end;
  B4641:
    v1 := D.Pool()+547;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4652;
    D.Invoke(D.Target(3),5);
    Exit;
  B4652:
    PC := 4654;
    D.Enter(50,D.Frame^);
    Exit;
  B4654:
    D.ReturnFrame();
    Exit;
  B4655:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4659;
    D.Invoke(D.Target(5),18);
    Exit;
  B4659:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(4663); goto B4663 end;
  B4663:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4749); goto B4749 end else begin D.Step(4668); goto B4668 end;
  B4668:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2 > 4096);
    if v3=0 then begin D.Step(4687); goto B4687 end else begin D.Step(4677); goto B4677 end;
  B4677:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 4685;
    D.Invoke(D.Target(5),30);
    Exit;
  B4685:
    begin D.Step(4693); goto B4693 end;
  B4687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4693;
    D.Invoke(D.Target(5),30);
    Exit;
  B4693:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4712); goto B4712 end else begin D.Step(4699); goto B4699 end;
  B4699:
    v1 := D.Pool()+553;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4710;
    D.Enter(5,D.Frame^);
    Exit;
  B4710:
    D.Release(1);
    begin D.Step(4712); goto B4712 end;
  B4712:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    begin D.Step(4716); goto B4716 end;
  B4716:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4663); goto B4663 end else begin D.Step(4721); goto B4721 end;
  B4721:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4663); goto B4663 end else begin D.Step(4726); goto B4726 end;
  B4726:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4729;
    D.Enter(12,D.Frame^);
    Exit;
  B4729:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4732;
    D.Enter(18,D.Frame^);
    Exit;
  B4732:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Global(13)];
    v10 := SarLongInt(v9,2 and 31);
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(D.Frame^+13)] := v11;
    begin D.Step(4716); goto B4716 end;
  B4749:
    PC := 4751;
    D.Enter(50,D.Frame^);
    Exit;
  B4751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4752, B4763, B4768, B4775, B4785, B4797, B4803, B4808, B4813, B4819, B4829, B4834, B4840, B4847, B4857, B4861, B4866, B4873, B4885, B4891, B4896, B4901, B4909, B4919, B4924, B4932, B4937, B4941, B4952, B4954, B4966, B4970, B4981, B4983, B4999, B5003, B5013, B5018, B5024, B5026, B5032, B5036, B5038, B5050, B5058, B5064;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4752: goto B4752;
      4763: goto B4763;
      4768: goto B4768;
      4775: goto B4775;
      4785: goto B4785;
      4797: goto B4797;
      4803: goto B4803;
      4808: goto B4808;
      4813: goto B4813;
      4819: goto B4819;
      4829: goto B4829;
      4834: goto B4834;
      4840: goto B4840;
      4847: goto B4847;
      4857: goto B4857;
      4861: goto B4861;
      4866: goto B4866;
      4873: goto B4873;
      4885: goto B4885;
      4891: goto B4891;
      4896: goto B4896;
      4901: goto B4901;
      4909: goto B4909;
      4919: goto B4919;
      4924: goto B4924;
      4932: goto B4932;
      4937: goto B4937;
      4941: goto B4941;
      4952: goto B4952;
      4954: goto B4954;
      4966: goto B4966;
      4970: goto B4970;
      4981: goto B4981;
      4983: goto B4983;
      4999: goto B4999;
      5003: goto B5003;
      5013: goto B5013;
      5018: goto B5018;
      5024: goto B5024;
      5026: goto B5026;
      5032: goto B5032;
      5036: goto B5036;
      5038: goto B5038;
      5050: goto B5050;
      5058: goto B5058;
      5064: goto B5064;
    else D.Trap('invalid continuation') end;
  B4752:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4763); goto B4763 end;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4829); goto B4829 end else begin D.Step(4768); goto B4768 end;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4829); goto B4829 end else begin D.Step(4775); goto B4775 end;
  B4775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(4829); goto B4829 end else begin D.Step(4785); goto B4785 end;
  B4785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(97 <= v5);
    if v6=0 then begin D.Step(4808); goto B4808 end else begin D.Step(4797); goto B4797 end;
  B4797:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(4808); goto B4808 end else begin D.Step(4803); goto B4803 end;
  B4803:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],32);
    begin D.Step(4808); goto B4808 end;
  B4808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(4819); goto B4819 end else begin D.Step(4813); goto B4813 end;
  B4813:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    begin D.Step(4819); goto B4819 end;
  B4819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(4763); goto B4763 end;
  B4829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(4840); goto B4840 end else begin D.Step(4834); goto B4834 end;
  B4834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(4840); goto B4840 end;
  B4840:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4932); goto B4932 end else begin D.Step(4847); goto B4847 end;
  B4847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(4932); goto B4932 end else begin D.Step(4857); goto B4857 end;
  B4857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4861); goto B4861 end;
  B4861:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4919); goto B4919 end else begin D.Step(4866); goto B4866 end;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4919); goto B4919 end else begin D.Step(4873); goto B4873 end;
  B4873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(97 <= v5);
    if v6=0 then begin D.Step(4896); goto B4896 end else begin D.Step(4885); goto B4885 end;
  B4885:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(4896); goto B4896 end else begin D.Step(4891); goto B4891 end;
  B4891:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],32);
    begin D.Step(4896); goto B4896 end;
  B4896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(4909); goto B4909 end else begin D.Step(4901); goto B4901 end;
  B4901:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    begin D.Step(4909); goto B4909 end;
  B4909:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(4861); goto B4861 end;
  B4919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(4932); goto B4932 end else begin D.Step(4924); goto B4924 end;
  B4924:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(4932); goto B4932 end;
  B4932:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 4937;
    D.Invoke(D.Target(3),8);
    Exit;
  B4937:
    D.ResultWord(0);
    PC := 4941;
    D.Invoke(D.Target(3),12);
    Exit;
  B4941:
    v1 := D.Pool()+559;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4952;
    D.Invoke(D.Target(3),5);
    Exit;
  B4952:
    D.ResultWord(1);
    PC := 4954;
    D.Enter(3,D.Frame^);
    Exit;
  B4954:
    v1 := D.Pool()+565;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4966;
    D.Invoke(D.Target(3),5);
    Exit;
  B4966:
    D.Release(1);
    D.ResultWord(0);
    PC := 4970;
    D.Enter(3,D.Frame^);
    Exit;
  B4970:
    v1 := D.Pool()+566;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4981;
    D.Invoke(D.Target(3),5);
    Exit;
  B4981:
    D.ResultWord(1);
    PC := 4983;
    D.Enter(3,D.Frame^);
    Exit;
  B4983:
    v1 := D.Pool()+571;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (2));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4999;
    D.Invoke(D.Target(3),5);
    Exit;
  B4999:
    D.Release(2);
    D.ResultWord(0);
    PC := 5003;
    D.Enter(3,D.Frame^);
    Exit;
  B5003:
    v1 := D.Pool()+574;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5013;
    D.Invoke(D.Target(3),5);
    Exit;
  B5013:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5018;
    D.Invoke(D.Target(4),1);
    Exit;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(5026); goto B5026 end else begin D.Step(5024); goto B5024 end;
  B5024:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5036); goto B5036 end end else begin D.Step(5032); goto B5032 end;
  B5032:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(5036); goto B5036 end;
  B5036:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5013); goto B5013 end else begin D.Step(5038); goto B5038 end;
  B5038:
    v1 := D.Pool()+575;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5050;
    D.Invoke(D.Target(3),5);
    Exit;
  B5050:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(5064); goto B5064 end else begin D.Step(5058); goto B5058 end;
  B5058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5064;
    D.Enter(49,v4);
    Exit;
  B5064:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5066, B5073, B5077, B5080, B5085, B5087, B5098, B5100, B5105, B5111, B5112, B5122, B5129, B5150, B5154, B5175, B5177, B5195, B5197, B5210, B5212, B5221, B5242, B5246, B5248, B5261, B5267, B5276, B5283, B5290, B5298, B5305, B5306, B5313, B5321, B5327, B5334, B5341, B5347, B5354, B5361, B5367, B5374, B5382, B5388, B5394, B5420, B5441, B5445, B5453, B5457, B5463, B5476, B5485, B5506, B5510, B5515, B5525, B5535, B5550, B5551, B5560;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5066: goto B5066;
      5073: goto B5073;
      5077: goto B5077;
      5080: goto B5080;
      5085: goto B5085;
      5087: goto B5087;
      5098: goto B5098;
      5100: goto B5100;
      5105: goto B5105;
      5111: goto B5111;
      5112: goto B5112;
      5122: goto B5122;
      5129: goto B5129;
      5150: goto B5150;
      5154: goto B5154;
      5175: goto B5175;
      5177: goto B5177;
      5195: goto B5195;
      5197: goto B5197;
      5210: goto B5210;
      5212: goto B5212;
      5221: goto B5221;
      5242: goto B5242;
      5246: goto B5246;
      5248: goto B5248;
      5261: goto B5261;
      5267: goto B5267;
      5276: goto B5276;
      5283: goto B5283;
      5290: goto B5290;
      5298: goto B5298;
      5305: goto B5305;
      5306: goto B5306;
      5313: goto B5313;
      5321: goto B5321;
      5327: goto B5327;
      5334: goto B5334;
      5341: goto B5341;
      5347: goto B5347;
      5354: goto B5354;
      5361: goto B5361;
      5367: goto B5367;
      5374: goto B5374;
      5382: goto B5382;
      5388: goto B5388;
      5394: goto B5394;
      5420: goto B5420;
      5441: goto B5441;
      5445: goto B5445;
      5453: goto B5453;
      5457: goto B5457;
      5463: goto B5463;
      5476: goto B5476;
      5485: goto B5485;
      5506: goto B5506;
      5510: goto B5510;
      5515: goto B5515;
      5525: goto B5525;
      5535: goto B5535;
      5550: goto B5550;
      5551: goto B5551;
      5560: goto B5560;
    else D.Trap('invalid continuation') end;
  B5066:
    D.Reserve(3);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 5073;
    D.Invoke(D.Target(3),8);
    Exit;
  B5073:
    D.ResultWord(0);
    PC := 5077;
    D.Invoke(D.Target(3),12);
    Exit;
  B5077:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5080;
    D.Enter(32,v1);
    Exit;
  B5080:
    D.ResultWord(13);
    D.ResultWord(0);
    PC := 5085;
    D.Invoke(D.Target(3),8);
    Exit;
  B5085:
    D.ResultWord(1);
    PC := 5087;
    D.Enter(4,D.Frame^);
    Exit;
  B5087:
    v1 := D.Pool()+576;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5098;
    D.Invoke(D.Target(3),5);
    Exit;
  B5098:
    D.ResultWord(0);
    PC := 5100;
    D.Enter(4,D.Frame^);
    Exit;
  B5100:
    D.ResultWord(14);
    D.ResultWord(0);
    PC := 5105;
    D.Invoke(D.Target(3),8);
    Exit;
  B5105:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5112); goto B5112 end else begin D.Step(5111); goto B5111 end;
  B5111:
    D.ReturnFrame();
    Exit;
  B5112:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5195); goto B5195 end else begin D.Step(5122); goto B5122 end;
  B5122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (7);
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(5154); goto B5154 end else begin D.Step(5129); goto B5129 end;
  B5129:
    v1 := D.Pool()+583;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(24)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(25)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5150;
    D.Invoke(D.Target(3),5);
    Exit;
  B5150:
    D.Release(1);
    begin D.Step(5177); goto B5177 end;
  B5154:
    v1 := D.Pool()+585;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(24)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(25)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5175;
    D.Invoke(D.Target(3),5);
    Exit;
  B5175:
    D.Release(1);
    begin D.Step(5177); goto B5177 end;
  B5177:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(27)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(5122); goto B5122 end else begin D.Step(5195); goto B5195 end;
  B5195:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5197); goto B5197 end;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Int64(14) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Int64(v5) * (10));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5210;
    D.Invoke(D.Target(3),8);
    Exit;
  B5210:
    D.ResultWord(1);
    PC := 5212;
    D.Enter(2,D.Frame^);
    Exit;
  B5212:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(27)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 5221;
    D.Enter(1,D.Frame^);
    Exit;
  B5221:
    v1 := D.Pool()+588;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(24)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(25)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5242;
    D.Invoke(D.Target(3),5);
    Exit;
  B5242:
    D.Release(1);
    D.ResultWord(0);
    PC := 5246;
    D.Enter(1,D.Frame^);
    Exit;
  B5246:
    D.ResultWord(0);
    PC := 5248;
    D.Enter(2,D.Frame^);
    Exit;
  B5248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Int64(14) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Int64(v5) * (10));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5261;
    D.Invoke(D.Target(3),8);
    Exit;
  B5261:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 5267;
    D.Invoke(D.Target(4),1);
    Exit;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(97 <= v3);
    if v4=0 then begin D.Step(5290); goto B5290 end else begin D.Step(5276); goto B5276 end;
  B5276:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 <= 122);
    if v3=0 then begin D.Step(5290); goto B5290 end else begin D.Step(5283); goto B5283 end;
  B5283:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+12)] := v4;
    begin D.Step(5290); goto B5290 end;
  B5290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 67);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5515); goto B5515 end else begin D.Step(5298); goto B5298 end;
  B5298:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5305); goto B5305 end;
  B5305:
    D.ReturnFrame();
    Exit;
  B5306:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 129);
    if v3=0 then begin D.Step(5327); goto B5327 end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5321); goto B5321 end;
  B5321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5457); goto B5457 end;
  B5327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 128);
    if v3=0 then begin D.Step(5347); goto B5347 end else begin D.Step(5334); goto B5334 end;
  B5334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5341); goto B5341 end;
  B5341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5457); goto B5457 end;
  B5347:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 131);
    if v3=0 then begin D.Step(5367); goto B5367 end else begin D.Step(5354); goto B5354 end;
  B5354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5361); goto B5361 end;
  B5361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5457); goto B5457 end;
  B5367:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 130);
    if v3=0 then begin D.Step(5388); goto B5388 end else begin D.Step(5374); goto B5374 end;
  B5374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5382); goto B5382 end;
  B5382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5457); goto B5457 end;
  B5388:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5394); goto B5394 end;
  B5394:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(27)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(26)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(27)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Global(26)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(27)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v10))];
    D.ResultWord(v12);
    PC := 5420;
    D.Enter(1,D.Frame^);
    Exit;
  B5420:
    v1 := D.Pool()+590;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(24)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(25)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5441;
    D.Invoke(D.Target(3),5);
    Exit;
  B5441:
    D.Release(1);
    D.ResultWord(0);
    PC := 5445;
    D.Enter(1,D.Frame^);
    Exit;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5457); goto B5457 end else begin D.Step(5453); goto B5453 end;
  B5453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5457); goto B5457 end;
  B5457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5197); goto B5197 end else begin D.Step(5463); goto B5463 end;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Int64(14) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := LongInt(Int64(v5) * (10));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5476;
    D.Invoke(D.Target(3),8);
    Exit;
  B5476:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(27)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 5485;
    D.Enter(1,D.Frame^);
    Exit;
  B5485:
    v1 := D.Pool()+592;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(24)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(25)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5506;
    D.Invoke(D.Target(3),5);
    Exit;
  B5506:
    D.Release(1);
    D.ResultWord(0);
    PC := 5510;
    D.Enter(1,D.Frame^);
    Exit;
  B5510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(5197); goto B5197 end;
  B5515:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5560); goto B5560 end else begin D.Step(5525); goto B5525 end;
  B5525:
    v1 := D.Words[D.Global(26)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(27)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    if v4=0 then begin D.Step(5551); goto B5551 end else begin D.Step(5535); goto B5535 end;
  B5535:
    v1 := D.Words[D.Global(24)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(25)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 5550;
    D.Enter(51,v6);
    Exit;
  B5550:
    v1 := D.Argument();
    begin D.Step(5551); goto B5551 end;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5560); goto B5560 end;
  B5560:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5561, B5577, B5581, B5598, B5614, B5619, B5622, B5624, B5635, B5639, B5645, B5647, B5649, B5658, B5663, B5669, B5675, B5680, B5686, B5688, B5690, B5696, B5698, B5700, B5706, B5710, B5712, B5721, B5723, B5729, B5733, B5735, B5744, B5746, B5751, B5753, B5755, B5762, B5768, B5770, B5772, B5774, B5776, B5782, B5784, B5786, B5792, B5794, B5796, B5798, B5804, B5806, B5808, B5810, B5812, B5818, B5825, B5827, B5833, B5835, B5837, B5847, B5856, B5866;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5561: goto B5561;
      5577: goto B5577;
      5581: goto B5581;
      5598: goto B5598;
      5614: goto B5614;
      5619: goto B5619;
      5622: goto B5622;
      5624: goto B5624;
      5635: goto B5635;
      5639: goto B5639;
      5645: goto B5645;
      5647: goto B5647;
      5649: goto B5649;
      5658: goto B5658;
      5663: goto B5663;
      5669: goto B5669;
      5675: goto B5675;
      5680: goto B5680;
      5686: goto B5686;
      5688: goto B5688;
      5690: goto B5690;
      5696: goto B5696;
      5698: goto B5698;
      5700: goto B5700;
      5706: goto B5706;
      5710: goto B5710;
      5712: goto B5712;
      5721: goto B5721;
      5723: goto B5723;
      5729: goto B5729;
      5733: goto B5733;
      5735: goto B5735;
      5744: goto B5744;
      5746: goto B5746;
      5751: goto B5751;
      5753: goto B5753;
      5755: goto B5755;
      5762: goto B5762;
      5768: goto B5768;
      5770: goto B5770;
      5772: goto B5772;
      5774: goto B5774;
      5776: goto B5776;
      5782: goto B5782;
      5784: goto B5784;
      5786: goto B5786;
      5792: goto B5792;
      5794: goto B5794;
      5796: goto B5796;
      5798: goto B5798;
      5804: goto B5804;
      5806: goto B5806;
      5808: goto B5808;
      5810: goto B5810;
      5812: goto B5812;
      5818: goto B5818;
      5825: goto B5825;
      5827: goto B5827;
      5833: goto B5833;
      5835: goto B5835;
      5837: goto B5837;
      5847: goto B5847;
      5856: goto B5856;
      5866: goto B5866;
    else D.Trap('invalid continuation') end;
  B5561:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    PC := 5577;
    D.Invoke(D.Target(3),9);
    Exit;
  B5577:
    D.ResultWord(0);
    PC := 5581;
    D.Invoke(D.Target(3),12);
    Exit;
  B5581:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(32);
    PC := 5598;
    D.Invoke(D.Target(9),3);
    Exit;
  B5598:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 5614;
    D.Invoke(D.Target(9),3);
    Exit;
  B5614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5622); goto B5622 end end else begin D.Step(5619); goto B5619 end;
  B5619:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(5622); goto B5622 end;
  B5622:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5639); goto B5639 end else begin D.Step(5624); goto B5624 end;
  B5624:
    v1 := D.Pool()+594;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5635;
    D.Invoke(D.Target(3),5);
    Exit;
  B5635:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5639:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    PC := 5645;
    D.Enter(34,D.Frame^);
    Exit;
  B5645:
    PC := 5647;
    D.Enter(36,D.Frame^);
    Exit;
  B5647:
    PC := 5649;
    D.Enter(38,D.Frame^);
    Exit;
  B5649:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(2) + (v1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 5658;
    D.Invoke(D.Target(3),8);
    Exit;
  B5658:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 5663;
    D.Invoke(D.Target(4),1);
    Exit;
  B5663:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(97 <= v1);
    if v2=0 then begin D.Step(5680); goto B5680 end else begin D.Step(5669); goto B5669 end;
  B5669:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(5680); goto B5680 end else begin D.Step(5675); goto B5675 end;
  B5675:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(5680); goto B5680 end;
  B5680:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(5690); goto B5690 end else begin D.Step(5686); goto B5686 end;
  B5686:
    PC := 5688;
    D.Enter(39,D.Frame^);
    Exit;
  B5688:
    begin D.Step(5649); goto B5649 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 129);
    if v2=0 then begin D.Step(5700); goto B5700 end else begin D.Step(5696); goto B5696 end;
  B5696:
    PC := 5698;
    D.Enter(40,D.Frame^);
    Exit;
  B5698:
    begin D.Step(5649); goto B5649 end;
  B5700:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 132);
    if v2=0 then begin D.Step(5723); goto B5723 end else begin D.Step(5706); goto B5706 end;
  B5706:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(5710); goto B5710 end;
  B5710:
    PC := 5712;
    D.Enter(39,D.Frame^);
    Exit;
  B5712:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5710); goto B5710 end else begin D.Step(5721); goto B5721 end;
  B5721:
    begin D.Step(5649); goto B5649 end;
  B5723:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 133);
    if v2=0 then begin D.Step(5746); goto B5746 end else begin D.Step(5729); goto B5729 end;
  B5729:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(5733); goto B5733 end;
  B5733:
    PC := 5735;
    D.Enter(40,D.Frame^);
    Exit;
  B5735:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5733); goto B5733 end else begin D.Step(5744); goto B5744 end;
  B5744:
    begin D.Step(5649); goto B5649 end;
  B5746:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(5755); goto B5755 end else begin D.Step(5751); goto B5751 end;
  B5751:
    PC := 5753;
    D.Enter(41,D.Frame^);
    Exit;
  B5753:
    begin D.Step(5649); goto B5649 end;
  B5755:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 27);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5837); goto B5837 end else begin D.Step(5762); goto B5762 end;
  B5762:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 88);
    if v2=0 then begin D.Step(5776); goto B5776 end else begin D.Step(5768); goto B5768 end;
  B5768:
    PC := 5770;
    D.Enter(52,D.Frame^);
    Exit;
  B5770:
    PC := 5772;
    D.Enter(34,D.Frame^);
    Exit;
  B5772:
    PC := 5774;
    D.Enter(38,D.Frame^);
    Exit;
  B5774:
    begin D.Step(5649); goto B5649 end;
  B5776:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(5786); goto B5786 end else begin D.Step(5782); goto B5782 end;
  B5782:
    PC := 5784;
    D.Enter(43,D.Frame^);
    Exit;
  B5784:
    begin D.Step(5649); goto B5649 end;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    if v2=0 then begin D.Step(5798); goto B5798 end else begin D.Step(5792); goto B5792 end;
  B5792:
    PC := 5794;
    D.Enter(46,D.Frame^);
    Exit;
  B5794:
    PC := 5796;
    D.Enter(36,D.Frame^);
    Exit;
  B5796:
    begin D.Step(5649); goto B5649 end;
  B5798:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 68);
    if v2=0 then begin D.Step(5812); goto B5812 end else begin D.Step(5804); goto B5804 end;
  B5804:
    PC := 5806;
    D.Enter(48,D.Frame^);
    Exit;
  B5806:
    PC := 5808;
    D.Enter(34,D.Frame^);
    Exit;
  B5808:
    PC := 5810;
    D.Enter(38,D.Frame^);
    Exit;
  B5810:
    begin D.Step(5649); goto B5649 end;
  B5812:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 84);
    if v2=0 then begin D.Step(5827); goto B5827 end else begin D.Step(5818); goto B5818 end;
  B5818:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1=0);
    D.Words[D.Global(23)] := v2;
    PC := 5825;
    D.Enter(38,D.Frame^);
    Exit;
  B5825:
    begin D.Step(5649); goto B5649 end;
  B5827:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(5649); goto B5649 end else begin D.Step(5833); goto B5833 end;
  B5833:
    PC := 5835;
    D.Enter(42,D.Frame^);
    Exit;
  B5835:
    begin D.Step(5649); goto B5649 end;
  B5837:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 5847;
    D.Invoke(D.Target(9),3);
    Exit;
  B5847:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 5856;
    D.Invoke(D.Target(9),3);
    Exit;
  B5856:
    v1 := D.Global(24);
    v2 := D.Global(25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(32);
    PC := 5866;
    D.Invoke(D.Target(9),3);
    Exit;
  B5866:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5867, B5879, B5890, B5894, B5902, B5908, B5919, B5923, B5948, B5954, B5977, B5979, B5986, B5991, B6016, B6022, B6031, B6041, B6047, B6055, B6058, B6098, B6105, B6111, B6120, B6127, B6143, B6149, B6158, B6159, B6161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5867: goto B5867;
      5879: goto B5879;
      5890: goto B5890;
      5894: goto B5894;
      5902: goto B5902;
      5908: goto B5908;
      5919: goto B5919;
      5923: goto B5923;
      5948: goto B5948;
      5954: goto B5954;
      5977: goto B5977;
      5979: goto B5979;
      5986: goto B5986;
      5991: goto B5991;
      6016: goto B6016;
      6022: goto B6022;
      6031: goto B6031;
      6041: goto B6041;
      6047: goto B6047;
      6055: goto B6055;
      6058: goto B6058;
      6098: goto B6098;
      6105: goto B6105;
      6111: goto B6111;
      6120: goto B6120;
      6127: goto B6127;
      6143: goto B6143;
      6149: goto B6149;
      6158: goto B6158;
      6159: goto B6159;
      6161: goto B6161;
    else D.Trap('invalid continuation') end;
  B5867:
    D.Reserve(2);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5894); goto B5894 end else begin D.Step(5879); goto B5879 end;
  B5879:
    v1 := D.Pool()+600;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5890;
    D.Invoke(D.Target(3),5);
    Exit;
  B5890:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5894:
    v1 := D.Global(17);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 5902;
    D.Invoke(D.Target(9),4);
    Exit;
  B5902:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5923); goto B5923 end else begin D.Step(5908); goto B5908 end;
  B5908:
    v1 := D.Pool()+607;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5919;
    D.Invoke(D.Target(3),5);
    Exit;
  B5919:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5923:
    v1 := D.Global(16);
    v2 := D.ExternalWord(D.Target(10),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 5948;
    D.Invoke(D.Target(5),1);
    Exit;
  B5948:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5979); goto B5979 end else begin D.Step(5954); goto B5954 end;
  B5954:
    v1 := D.Pool()+614;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),2);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5977;
    D.Enter(5,D.Frame^);
    Exit;
  B5977:
    D.Release(1);
    begin D.Step(5979); goto B5979 end;
  B5979:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 5986;
    D.Invoke(D.Target(5),22);
    Exit;
  B5986:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6022); goto B6022 end else begin D.Step(5991); goto B5991 end;
  B5991:
    v1 := D.Pool()+620;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),2);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6016;
    D.Invoke(D.Target(3),5);
    Exit;
  B6016:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B6022:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4096);
    PC := 6031;
    D.Invoke(D.Target(5),28);
    Exit;
  B6031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 6041;
    D.Invoke(D.Target(5),69);
    Exit;
  B6041:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6058); goto B6058 end else begin D.Step(6047); goto B6047 end;
  B6047:
    v1 := D.Pool()+625;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6055;
    D.Enter(5,D.Frame^);
    Exit;
  B6055:
    D.Finished^ := True;
    Exit;
  B6058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Global(28)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,14);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(Int64(v4)+4)] := 720;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+5)] := 9;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+6)] := 512;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+7)] := 40;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+8)] := 2;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := 1;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+10)] := 9;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+11)] := 0;
    PC := 6098;
    D.Enter(15,D.Frame^);
    Exit;
  B6098:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 6105;
    D.Invoke(D.Target(5),69);
    Exit;
  B6105:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6120); goto B6120 end else begin D.Step(6111); goto B6111 end;
  B6111:
    v1 := D.Pool()+628;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6120;
    D.Enter(5,D.Frame^);
    Exit;
  B6120:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 720);
    if v2=0 then begin D.Step(6159); goto B6159 end else begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 80;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 1440;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 6143;
    D.Invoke(D.Target(5),69);
    Exit;
  B6143:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6158); goto B6158 end else begin D.Step(6149); goto B6149 end;
  B6149:
    v1 := D.Pool()+637;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6158;
    D.Enter(5,D.Frame^);
    Exit;
  B6158:
    PC := 6159;
    D.Enter(15,D.Frame^);
    Exit;
  B6159:
    PC := 6161;
    D.Enter(23,D.Frame^);
    Exit;
  B6161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B6162, B6168, B6178, B6185, B6193, B6198;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6162: goto B6162;
      6168: goto B6168;
      6178: goto B6178;
      6185: goto B6185;
      6193: goto B6193;
      6198: goto B6198;
    else D.Trap('invalid continuation') end;
  B6162:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 6168;
    D.Invoke(D.Target(3),8);
    Exit;
  B6168:
    v1 := D.Pool()+646;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6178;
    D.Invoke(D.Target(3),5);
    Exit;
  B6178:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(6198); goto B6198 end else begin D.Step(6185); goto B6185 end;
  B6185:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 6193;
    D.Invoke(D.Target(5),69);
    Exit;
  B6193:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 6198;
    D.Invoke(D.Target(5),3);
    Exit;
  B6198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6199, B6249, B6265, B6272, B6277, B6283, B6305, B6307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6199: goto B6199;
      6249: goto B6249;
      6265: goto B6265;
      6272: goto B6272;
      6277: goto B6277;
      6283: goto B6283;
      6305: goto B6305;
      6307: goto B6307;
    else D.Trap('invalid continuation') end;
  B6199:
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(25)] := v1;
    D.Words[D.Global(26)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(27)] := v2;
    v3 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(16)] := v3;
    v4 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Global(24);
    v6 := D.Global(25);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Global(26);
    v9 := D.Global(27);
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    PC := 6249;
    D.Enter(53,D.Frame^);
    Exit;
  B6249:
    v1 := D.Words[D.Global(29)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v3)+0)] := 92;
    v4 := D.Words[D.Global(29)];
    D.ResultWord(v4);
    D.ResultWord(v4);
    PC := 6265;
    D.Enter(27,D.Frame^);
    Exit;
  B6265:
    D.Words[D.Global(23)] := 0;
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    PC := 6272;
    D.Enter(31,D.Frame^);
    Exit;
  B6272:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 6277;
    D.Invoke(D.Target(5),3);
    Exit;
  B6277:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6307); goto B6307 end else begin D.Step(6283); goto B6283 end;
  B6283:
    v1 := D.Pool()+647;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),2);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6305;
    D.Enter(5,D.Frame^);
    Exit;
  B6305:
    D.Release(1);
    begin D.Step(6307); goto B6307 end;
  B6307:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    220..225: Routine1;
    226..242: Routine2;
    243..257: Routine3;
    258..263: Routine4;
    264..305: Routine5;
    306..359: Routine6;
    360..363: Routine7;
    381..435: Routine8;
    436..539: Routine9;
    540..644: Routine10;
    645..673: Routine11;
    674..702: Routine12;
    703..703: Routine14;
    709..1093: Routine13;
    1094..1094: Routine16;
    1103..1103: Routine17;
    1124..1267: Routine15;
    1268..1322: Routine18;
    1328..1411: Routine19;
    1451..1476: Routine20;
    1477..1547: Routine21;
    1549..1561: Routine22;
    1562..1682: Routine23;
    1683..2032: Routine24;
    2033..2161: Routine25;
    2267..2325: Routine26;
    2328..2490: Routine27;
    2491..2504: Routine28;
    2505..2574: Routine29;
    2575..2575: Routine30;
    2576..2639: Routine33;
    2640..2666: Routine32;
    2667..2764: Routine34;
    2765..2788: Routine35;
    2789..2915: Routine36;
    2916..3129: Routine37;
    3130..3239: Routine38;
    3240..3303: Routine39;
    3304..3371: Routine40;
    3372..3413: Routine41;
    3414..3453: Routine42;
    3454..3497: Routine43;
    3498..3683: Routine44;
    3684..3956: Routine45;
    3958..4055: Routine46;
    4056..4333: Routine47;
    4335..4435: Routine48;
    4436..4462: Routine50;
    4463..4751: Routine49;
    4752..5064: Routine51;
    5066..5560: Routine52;
    5561..5866: Routine31;
    5867..6161: Routine53;
    6162..6198: Routine54;
    6199..6307: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

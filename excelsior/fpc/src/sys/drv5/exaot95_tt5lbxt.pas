unit ExAot95_TT5LBXT;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/TT5LBXT.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init95(var Image: TCodeModule);
procedure Run95(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init95(var Image: TCodeModule);
  const DataBytes: array[0..1087] of Byte = (
    84,84,53,76,66,88,84,0,185,187,171,0,188,190,169,0,184,186,172,0,27,63,49,55,59,51,59,49,84,27,63,50,
    59,49,84,155,48,109,27,63,49,55,59,50,59,49,84,0,155,63,0,0,155,48,63,0,155,48,48,63,0,0,0,0,
    155,72,0,0,27,61,32,32,0,0,0,0,32,155,0,0,155,48,74,0,155,48,75,0,27,61,32,32,0,0,0,0,
    27,61,32,32,155,0,0,0,155,72,155,0,27,63,50,59,48,84,0,0,155,51,108,0,155,50,55,109,0,0,0,0,
    155,55,109,0,155,50,52,109,0,0,0,0,155,52,109,0,155,51,48,109,0,0,0,0,155,52,48,109,0,0,0,0,
    155,49,48,109,0,0,0,0,27,63,49,55,59,51,59,49,84,0,0,0,27,63,49,55,59,51,59,48,84,0,0,0,
    27,63,49,55,59,50,59,49,84,0,0,0,27,63,49,55,59,50,59,48,84,0,0,0,37,3,0,0,59,3,0,0,
    62,3,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,78,3,0,0,5,6,0,0,
    36,6,0,0,72,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,103,3,0,0,
    109,3,0,0,121,3,0,0,115,3,0,0,127,3,0,0,138,3,0,0,234,3,0,0,3,4,0,0,28,4,0,0,
    154,3,0,0,40,4,0,0,99,4,0,0,118,4,0,0,132,4,0,0,144,4,0,0,156,4,0,0,168,4,0,0,
    180,4,0,0,192,4,0,0,204,4,0,0,14,5,0,0,61,5,0,0,69,6,0,0,14,5,0,0,239,4,0,0,
    96,5,0,0,162,5,0,0,227,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,
    0,0,4,0,5,0,6,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,7,0,0,0,27,49,50,51,52,53,54,55,56,57,48,45,61,8,9,113,119,101,114,116,121,117,105,111,112,91,93,
    13,0,97,115,100,102,103,104,106,107,108,59,39,96,0,92,122,120,99,118,98,110,109,44,46,47,0,139,0,32,0,144,
    145,146,147,148,149,150,151,152,153,0,10,134,128,132,45,131,159,130,43,135,129,133,137,136,3,0,0,42,0,27,33,64,
    35,36,37,94,38,42,40,41,95,43,8,9,113,119,101,114,116,121,117,105,111,112,123,125,13,0,97,115,100,102,103,104,
    106,107,108,58,34,126,0,124,122,120,99,118,98,110,109,60,62,63,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,223,0,0,202,195,213,203,197,206,199,219,221,218,200,0,0,0,198,217,215,193,208,210,207,204,196,214,220,0,0,0,
    209,222,211,205,201,212,216,194,192,0,0,0,191,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,
    210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,186,6,0,0,181,6,0,0,
    210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,195,6,0,0,210,6,0,0,210,6,0,0,
    202,6,0,0,27,63,52,54,59,48,84,155,72,155,50,74,69,83,67,32,45,32,101,120,105,116,0,0,27,63,52,54,
    59,49,84,155,50,51,59,48,72,0,0,0,138,7,0,0,180,7,0,0,180,7,0,0,180,7,0,0,180,7,0,0,
    162,7,0,0,173,7,0,0,27,63,52,49,59,52,53,52,53,84,27,63,52,50,59,50,84,27,63,52,54,59,49,84,
    0,0,0,0,27,63,52,49,59,48,48,48,48,84,27,63,52,50,59,48,48,84,0,0,45,10,0,0,67,10,0,0,
    70,10,0,0,115,10,0,0,102,10,0,0,30,11,0,0,125,10,0,0,246,10,0,0,87,10,0,0,76,11,0,0,
    45,11,0,0,60,11,0,0,116,116,121,48,0,0,0,0,0,0,0,0,83,89,83,76,79,71,48,0,107,101,121,48,
    0,0,0,0,0,0,0,0,85,12,0,0,120,0,0,0,88,0,0,0,226,2,0,0,21,1,0,0,32,1,0,0,
    10,2,0,0,113,2,0,0,104,6,0,0,149,6,0,0,151,6,0,0,162,6,0,0,215,6,0,0,52,7,0,0,
    214,8,0,0,238,9,0,0,34,9,0,0,45,9,0,0,202,9,0,0,81,11,0,0,131,11,0,0,26,12,0,0,
    5,0,0,0,15,0,0,0,4,0,0,0,25,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'TT5LBXT'; Path := Name+'.pas';
    Pool := 242; Procs := 22; Code := Procs;
    Multi := 4; Extra := 44;
    Globals := 20; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 94;
    Imports[1].Target := 58;
    Imports[2].Target := 50;
    Imports[3].Target := 60;
    Imports[4].Target := 46;
    Imports[5].Target := 57;
    Imports[6].Target := 34;
    Imports[7].Target := 56;
    Imports[8].Target := 32;
  end end;

procedure Run95(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B88;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B88:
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
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v14) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v13,2)];
    D.Bytes[D.ByteIndex(v11,2)] := Byte(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B120, B161, B180, B192, B199, B214, B220, B256;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      120: goto B120;
      161: goto B161;
      180: goto B180;
      192: goto B192;
      199: goto B199;
      214: goto B214;
      220: goto B220;
      256: goto B256;
    else D.Trap('invalid continuation') end;
  B120:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.ExternalAddress(D.Target(9),4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+5;
    D.ForwardWords(v3,v4,7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 27;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    PC := 161;
    D.Invoke(D.Target(9),1);
    Exit;
  B161:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 92;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 189;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 180;
    D.Enter(2,D.Frame^);
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 25;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 170;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v4);
    D.ResultWord(1);
    begin D.Step(192); goto B192 end;
  B192:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := D.Pool()+3;
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 199;
    D.Enter(2,D.Frame^);
    Exit;
  B199:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 80;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Pool()+4;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 214;
    D.Enter(2,D.Frame^);
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(2);
    begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Argument();
    v2 := -(v1);
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+10)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+12)] := 10;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+13)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+14)] := 1;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+15)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+16)] := 1;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+17)] := 1;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+18)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+19)] := 0;
    begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+20)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+23)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+22)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+21)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+24)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B277, B286;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      277: goto B277;
      286: goto B286;
    else D.Trap('invalid continuation') end;
  B277:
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
    PC := 286;
    D.Enter(3,D.Frame^);
    Exit;
  B286:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B288, B300, B312, B314, B321, B333, B335, B342, B354, B356, B365, B378, B380, B389, B402, B404, B413, B426, B428, B437, B449, B451, B460, B472, B474, B483, B496, B498, B507, B512, B519, B521;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      288: goto B288;
      300: goto B300;
      312: goto B312;
      314: goto B314;
      321: goto B321;
      333: goto B333;
      335: goto B335;
      342: goto B342;
      354: goto B354;
      356: goto B356;
      365: goto B365;
      378: goto B378;
      380: goto B380;
      389: goto B389;
      402: goto B402;
      404: goto B404;
      413: goto B413;
      426: goto B426;
      428: goto B428;
      437: goto B437;
      449: goto B449;
      451: goto B451;
      460: goto B460;
      472: goto B472;
      474: goto B474;
      483: goto B483;
      496: goto B496;
      498: goto B498;
      507: goto B507;
      512: goto B512;
      519: goto B519;
      521: goto B521;
    else D.Trap('invalid continuation') end;
  B288:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(314); goto B314 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(43);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 312;
    D.Enter(4,v4);
    Exit;
  B312:
    D.Release(1);
    begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(335); goto B335 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(42);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 333;
    D.Enter(4,v4);
    Exit;
  B333:
    D.Release(1);
    begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(356); goto B356 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(44);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 354;
    D.Enter(4,v4);
    Exit;
  B354:
    D.Release(1);
    begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(380); goto B380 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(36);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 378;
    D.Enter(4,v4);
    Exit;
  B378:
    D.Release(1);
    begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(404); goto B404 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(37);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 402;
    D.Enter(4,v4);
    Exit;
  B402:
    D.Release(1);
    begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(428); goto B428 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 426;
    D.Enter(4,v4);
    Exit;
  B426:
    D.Release(1);
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(451); goto B451 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 449;
    D.Enter(4,v4);
    Exit;
  B449:
    D.Release(1);
    begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(474); goto B474 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 472;
    D.Enter(4,v4);
    Exit;
  B472:
    D.Release(1);
    begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(498); goto B498 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(41);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 496;
    D.Enter(4,v4);
    Exit;
  B496:
    D.Release(1);
    begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(521); goto B521 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 519;
    D.Enter(4,v4);
    Exit;
  B519:
    D.Release(1);
    begin D.Step(521); goto B521 end;
  B521:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B522, B529, B534, B536, B539, B545, B557, B563, B583, B613;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      522: goto B522;
      529: goto B529;
      534: goto B534;
      536: goto B536;
      539: goto B539;
      545: goto B545;
      557: goto B557;
      563: goto B563;
      583: goto B583;
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B522:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(534); goto B534 end end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Argument();
    if v1=0 then begin D.Step(539); goto B539 end else begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(557); goto B557 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Pool()+12;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+8)] := 2;
    begin D.Step(613); goto B613 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(583); goto B583 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Pool()+13;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+8)] := 3;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Check(Int64(v9)+48);
    D.Bytes[D.ByteIndex(v7,1)] := Byte(v10);
    begin D.Step(613); goto B613 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Pool()+14;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+8)] := 4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := KronosDivide(v8,10,kdDiv);
    v10 := D.Check(Int64(v9)+48);
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := KronosDivide(v14,10,kdMod);
    v16 := D.Check(Int64(v15)+48);
    D.Bytes[D.ByteIndex(v12,2)] := Byte(v16);
    begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>47) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B625, B632, B637, B639, B642, B648, B662, B668, B688, B724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      625: goto B625;
      632: goto B632;
      637: goto B637;
      639: goto B639;
      642: goto B642;
      648: goto B648;
      662: goto B662;
      668: goto B668;
      688: goto B688;
      724: goto B724;
    else D.Trap('invalid continuation') end;
  B625:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(637); goto B637 end end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(642); goto B642 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(662); goto B662 end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B662:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(688); goto B688 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := KronosDivide(v6,10,kdMod);
    v8 := D.Check(Int64(v7)+48);
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (8));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(724); goto B724 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := KronosDivide(v6,10,kdDiv);
    v8 := D.Check(Int64(v7)+48);
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (8));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if (v14<0) or (v14>47) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    v17 := KronosDivide(v16,10,kdMod);
    v18 := D.Check(Int64(v17)+48);
    D.Bytes[D.ByteIndex(v12,v14)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) + (8));
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B738, B769, B775, B782, B788, B801, B805, B810, B813, B815, B818, B827, B828, B830, B835, B838, B844, B846, B857, B864, B869, B871, B874, B877, B880, B883, B886, B889, B892, B895, B906, B922, B927, B929, B938, B941, B946, B958, B975, B980, B999, B1002, B1008, B1010, B1027, B1033, B1035, B1052, B1061, B1064, B1069, B1073, B1079, B1082, B1087, B1091, B1097, B1100, B1123, B1139, B1142, B1153, B1156, B1165, B1168, B1177, B1180, B1189, B1192, B1201, B1204, B1213, B1216, B1225, B1228, B1239, B1246, B1251, B1263, B1281, B1294, B1299, B1320, B1341, B1346, B1361, B1376, B1389, B1391, B1397, B1404, B1410, B1417, B1422, B1429, B1436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      738: goto B738;
      769: goto B769;
      775: goto B775;
      782: goto B782;
      788: goto B788;
      801: goto B801;
      805: goto B805;
      810: goto B810;
      813: goto B813;
      815: goto B815;
      818: goto B818;
      827: goto B827;
      828: goto B828;
      830: goto B830;
      835: goto B835;
      838: goto B838;
      844: goto B844;
      846: goto B846;
      857: goto B857;
      864: goto B864;
      869: goto B869;
      871: goto B871;
      874: goto B874;
      877: goto B877;
      880: goto B880;
      883: goto B883;
      886: goto B886;
      889: goto B889;
      892: goto B892;
      895: goto B895;
      906: goto B906;
      922: goto B922;
      927: goto B927;
      929: goto B929;
      938: goto B938;
      941: goto B941;
      946: goto B946;
      958: goto B958;
      975: goto B975;
      980: goto B980;
      999: goto B999;
      1002: goto B1002;
      1008: goto B1008;
      1010: goto B1010;
      1027: goto B1027;
      1033: goto B1033;
      1035: goto B1035;
      1052: goto B1052;
      1061: goto B1061;
      1064: goto B1064;
      1069: goto B1069;
      1073: goto B1073;
      1079: goto B1079;
      1082: goto B1082;
      1087: goto B1087;
      1091: goto B1091;
      1097: goto B1097;
      1100: goto B1100;
      1123: goto B1123;
      1139: goto B1139;
      1142: goto B1142;
      1153: goto B1153;
      1156: goto B1156;
      1165: goto B1165;
      1168: goto B1168;
      1177: goto B1177;
      1180: goto B1180;
      1189: goto B1189;
      1192: goto B1192;
      1201: goto B1201;
      1204: goto B1204;
      1213: goto B1213;
      1216: goto B1216;
      1225: goto B1225;
      1228: goto B1228;
      1239: goto B1239;
      1246: goto B1246;
      1251: goto B1251;
      1263: goto B1263;
      1281: goto B1281;
      1294: goto B1294;
      1299: goto B1299;
      1320: goto B1320;
      1341: goto B1341;
      1346: goto B1346;
      1361: goto B1361;
      1376: goto B1376;
      1389: goto B1389;
      1391: goto B1391;
      1397: goto B1397;
      1404: goto B1404;
      1410: goto B1410;
      1417: goto B1417;
      1422: goto B1422;
      1429: goto B1429;
      1436: goto B1436;
    else D.Trap('invalid continuation') end;
  B738:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(775); goto B775 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(788); goto B788 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(788); goto B788 end;
  B788:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin PC := 1611; Exit end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B805:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(813); goto B813 end end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Argument();
    if v1=0 then begin D.Step(818); goto B818 end else begin D.Step(815); goto B815 end;
  B815:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B818:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B827:
    PC := 828;
    D.Enter(1,D.Frame^);
    Exit;
  B828:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(838); goto B838 end else begin D.Step(835); goto B835 end;
  B835:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.ResultWord(v1);
    PC := 844;
    D.Enter(5,D.Frame^);
    Exit;
  B844:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    D.Words[D.ExternalAddress(D.Target(9),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(864); goto B864 end else begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+19)] := 0;
    begin D.Step(869); goto B869 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+19)] := 1;
    begin D.Step(869); goto B869 end;
  B869:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B871:
    D.ResultWord(65);
    PC := 874;
    D.Enter(6,D.Frame^);
    Exit;
  B874:
    begin PC := 1615; Exit end;
  B877:
    D.ResultWord(66);
    PC := 880;
    D.Enter(6,D.Frame^);
    Exit;
  B880:
    begin PC := 1615; Exit end;
  B883:
    D.ResultWord(67);
    PC := 886;
    D.Enter(6,D.Frame^);
    Exit;
  B886:
    begin PC := 1615; Exit end;
  B889:
    D.ResultWord(68);
    PC := 892;
    D.Enter(6,D.Frame^);
    Exit;
  B892:
    begin PC := 1615; Exit end;
  B895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+16;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin PC := 1615; Exit end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+17;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(56);
    begin PC := 1615; Exit end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(929); goto B929 end else begin D.Step(927); goto B927 end;
  B927:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (127);
    v3 := Ord(v2 < 32);
    if v3=0 then begin D.Step(941); goto B941 end else begin D.Step(938); goto B938 end;
  B938:
    D.Words[D.Check(D.Frame^+10)] := 63;
    begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 4);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(946); goto B946 end;
  B946:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(975); goto B975 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>47) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(958); goto B958 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin PC := 1615; Exit end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+19;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v4,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    D.Words[D.Check(D.Frame^+8)] := 2;
    D.ResultWord(98);
    PC := 999;
    D.Enter(7,D.Frame^);
    Exit;
  B999:
    begin PC := 1615; Exit end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1008); goto B1008 end;
  B1008:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+20;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(Int64(v5)+48);
    D.Bytes[D.ByteIndex(v4,1)] := Byte(v6);
    begin PC := 1615; Exit end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1033); goto B1033 end;
  B1033:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+21;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(Int64(v5)+48);
    D.Bytes[D.ByteIndex(v4,1)] := Byte(v6);
    begin PC := 1615; Exit end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(88);
    PC := 1061;
    D.Enter(7,D.Frame^);
    Exit;
  B1061:
    begin PC := 1615; Exit end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1069); goto B1069 end;
  B1069:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1082); goto B1082 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 25);
    if v2=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1079); goto B1079 end;
  B1079:
    D.Words[D.Check(D.Frame^+10)] := 24;
    begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1087); goto B1087 end;
  B1087:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1100); goto B1100 end;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 79);
    if v2=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1097); goto B1097 end;
  B1097:
    D.Words[D.Check(D.Frame^+11)] := 79;
    begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+22;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(Int64(v4)+32);
    D.Bytes[D.ByteIndex(v3,2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Check(Int64(v7)+32);
    D.Bytes[D.ByteIndex(v6,3)] := Byte(v8);
    begin PC := 1615; Exit end;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+24;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(56);
    D.Words[D.Check(D.Frame^+8)] := 5;
    D.ResultWord(83);
    PC := 1139;
    D.Enter(7,D.Frame^);
    Exit;
  B1139:
    begin PC := 1615; Exit end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+26;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    D.ResultWord(84);
    PC := 1153;
    D.Enter(7,D.Frame^);
    Exit;
  B1153:
    begin PC := 1615; Exit end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(83);
    PC := 1165;
    D.Enter(7,D.Frame^);
    Exit;
  B1165:
    begin PC := 1615; Exit end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(84);
    PC := 1177;
    D.Enter(7,D.Frame^);
    Exit;
  B1177:
    begin PC := 1615; Exit end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(64);
    PC := 1189;
    D.Enter(7,D.Frame^);
    Exit;
  B1189:
    begin PC := 1615; Exit end;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(80);
    PC := 1201;
    D.Enter(7,D.Frame^);
    Exit;
  B1201:
    begin PC := 1615; Exit end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(76);
    PC := 1213;
    D.Enter(7,D.Frame^);
    Exit;
  B1213:
    begin PC := 1615; Exit end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.ResultWord(77);
    PC := 1225;
    D.Enter(7,D.Frame^);
    Exit;
  B1225:
    begin PC := 1615; Exit end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+27;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 6;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+16)] := 1;
    begin D.Step(1251); goto B1251 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Check(Int64(v3)+48);
    D.Bytes[D.ByteIndex(v1,4)] := Byte(v4);
    begin PC := 1615; Exit end;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+29;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v4)+23)] := 1;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v5=0);
    if v6=0 then begin PC := 1615; Exit end else begin D.Step(1281); goto B1281 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(104);
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v2)+23)] := 0;
    begin PC := 1615; Exit end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+30;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+22)] := 0;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v4)+18)] := 0;
    begin PC := 1615; Exit end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v4)+22)] := 1;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v5)+18)] := 1;
    begin PC := 1615; Exit end;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1361); goto B1361 end else begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+33;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+24)] := 0;
    begin PC := 1615; Exit end;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+35;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v4)+24)] := 1;
    begin PC := 1615; Exit end;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+36;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1389); goto B1389 end;
  B1389:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(48);
    begin D.Step(1436); goto B1436 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(49);
    begin D.Step(1436); goto B1436 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(51);
    begin D.Step(1436); goto B1436 end;
  B1429:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(50);
    begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin PC := 1615; Exit end;
  end;
  procedure Routine3_1;
  label B1442, B1455, B1457, B1461, B1468, B1474, B1481, B1486, B1493, B1501, B1507, B1520, B1524, B1528, B1541, B1544, B1557, B1568, B1572, B1577, B1590, B1601, B1605, B1608, B1611, B1612, B1615, B1637;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1442: goto B1442;
      1455: goto B1455;
      1457: goto B1457;
      1461: goto B1461;
      1468: goto B1468;
      1474: goto B1474;
      1481: goto B1481;
      1486: goto B1486;
      1493: goto B1493;
      1501: goto B1501;
      1507: goto B1507;
      1520: goto B1520;
      1524: goto B1524;
      1528: goto B1528;
      1541: goto B1541;
      1544: goto B1544;
      1557: goto B1557;
      1568: goto B1568;
      1572: goto B1572;
      1577: goto B1577;
      1590: goto B1590;
      1601: goto B1601;
      1605: goto B1605;
      1608: goto B1608;
      1611: goto B1611;
      1612: goto B1612;
      1615: goto B1615;
      1637: goto B1637;
    else D.Trap('invalid continuation') end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+38;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1455); goto B1455 end;
  B1455:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(50);
    begin D.Step(1501); goto B1501 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(49);
    begin D.Step(1501); goto B1501 end;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1493); goto B1493 end else begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(51);
    begin D.Step(1501); goto B1501 end;
  B1493:
    v1 := -(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v2,2)] := Byte(48);
    begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(1615); goto B1615 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+40;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1524); goto B1524 end else begin D.Step(1520); goto B1520 end;
  B1520:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1528); goto B1528 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := KronosDivide(v1,10,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(48) + (v2));
    D.Bytes[D.ByteIndex(v1,2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+13)] := v5;
    begin D.Step(1615); goto B1615 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+42;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+17)] := 1;
    begin D.Step(1568); goto B1568 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+45;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+17)] := 0;
    begin D.Step(1568); goto B1568 end;
  B1568:
    D.Words[D.Check(D.Frame^+8)] := 9;
    begin D.Step(1615); goto B1615 end;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+48;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+21)] := 0;
    begin D.Step(1601); goto B1601 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+51;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+21)] := 1;
    begin D.Step(1601); goto B1601 end;
  B1601:
    D.Words[D.Check(D.Frame^+8)] := 9;
    begin D.Step(1615); goto B1615 end;
  B1605:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1608:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1611:
    v1 := D.Argument();
    begin D.Step(1612); goto B1612 end;
  B1612:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v9);
    PC := 1637;
    D.Invoke(D.Target(9),1);
    Exit;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1640, B1660, B1677, B1680, B1684;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1640: goto B1640;
      1660: goto B1660;
      1677: goto B1677;
      1680: goto B1680;
      1684: goto B1684;
    else D.Trap('invalid continuation') end;
  B1640:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v5 and (255);
    v7 := Ord(v6 = 7);
    if v7=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1660); goto B1660 end;
  B1660:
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
    PC := 1677;
    D.Enter(3,D.Frame^);
    Exit;
  B1677:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1684;
    D.Invoke(D.Target(9),1);
    Exit;
  B1684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1685;
  var v1: LongInt;
  begin
    case PC of
      1685: goto B1685;
    else D.Trap('invalid continuation') end;
  B1685:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1687, B1692, B1697;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1687: goto B1687;
      1692: goto B1692;
      1697: goto B1697;
    else D.Trap('invalid continuation') end;
  B1687:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(1697); goto B1697 end else begin D.Step(1692); goto B1692 end;
  B1692:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1697;
    D.IndirectCall();
    Exit;
  B1697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1698, B1714, B1717, B1722, B1727, B1729, B1731, B1733, B1738, B1740, B1745, B1746, B1750;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1698: goto B1698;
      1714: goto B1714;
      1717: goto B1717;
      1722: goto B1722;
      1727: goto B1727;
      1729: goto B1729;
      1731: goto B1731;
      1733: goto B1733;
      1738: goto B1738;
      1740: goto B1740;
      1745: goto B1745;
      1746: goto B1746;
      1750: goto B1750;
    else D.Trap('invalid continuation') end;
  B1698:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+171;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := Ord((v4>=0) and (v4<=21));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1745); goto B1745 end else begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1717:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(1746); goto B1746 end;
  B1722:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1746); goto B1746 end;
  B1727:
    D.ResultWord(0);
    PC := 1729;
    D.Enter(10,D.Frame^);
    Exit;
  B1729:
    begin D.Step(1746); goto B1746 end;
  B1731:
    D.ResultWord(1);
    PC := 1733;
    D.Enter(10,D.Frame^);
    Exit;
  B1733:
    D.Words[D.Check(D.Frame^+4)] := 21;
    begin D.Step(1746); goto B1746 end;
  B1738:
    D.ResultWord(2);
    PC := 1740;
    D.Enter(10,D.Frame^);
    Exit;
  B1740:
    D.Words[D.Check(D.Frame^+4)] := 24;
    begin D.Step(1746); goto B1746 end;
  B1745:
    v1 := D.Argument();
    begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1750;
    D.Invoke(D.Target(9),5);
    Exit;
  B1750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1751, B1789, B1792, B1795, B1800, B1806, B1835, B1841;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1751: goto B1751;
      1789: goto B1789;
      1792: goto B1792;
      1795: goto B1795;
      1800: goto B1800;
      1806: goto B1806;
      1835: goto B1835;
      1841: goto B1841;
    else D.Trap('invalid continuation') end;
  B1751:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+193;
    D.ForwardWords(v2,v3,6);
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
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(63);
    PC := 1789;
    D.Invoke(D.Target(3),1);
    Exit;
  B1789:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    begin D.Step(1792); goto B1792 end;
  B1792:
    PC := 1795;
    D.Invoke(D.Target(9),1);
    Exit;
  B1795:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1800;
    D.Invoke(D.Target(9),4);
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1806); goto B1806 end;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+199;
    D.ForwardWords(v1,v2,4);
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
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(63);
    PC := 1835;
    D.Invoke(D.Target(3),1);
    Exit;
  B1835:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1841;
    D.Invoke(D.Target(9),1);
    Exit;
  B1841:
    D.Words[D.Global(6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1844, B1856, B1860, B1864, B1865, B1881, B1891, B1903, B1912, B1919, B1927, B1930, B1933, B1934, B1944, B1948, B1949, B1953, B1954, B1957, B1958, B1965, B1971, B1972, B1973, B1976, B1977, B1983, B1993, B2004, B2006, B2012, B2022, B2033, B2035, B2041, B2051, B2062, B2064, B2081, B2087, B2088, B2089, B2093, B2100, B2103, B2107, B2110, B2113, B2117, B2121, B2128, B2131, B2134, B2135, B2141, B2147, B2150, B2151, B2154, B2157, B2159, B2165, B2170, B2175, B2181, B2187, B2194, B2200, B2206, B2213, B2219, B2225, B2232, B2238, B2244, B2249, B2254, B2258, B2259, B2261;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1844: goto B1844;
      1856: goto B1856;
      1860: goto B1860;
      1864: goto B1864;
      1865: goto B1865;
      1881: goto B1881;
      1891: goto B1891;
      1903: goto B1903;
      1912: goto B1912;
      1919: goto B1919;
      1927: goto B1927;
      1930: goto B1930;
      1933: goto B1933;
      1934: goto B1934;
      1944: goto B1944;
      1948: goto B1948;
      1949: goto B1949;
      1953: goto B1953;
      1954: goto B1954;
      1957: goto B1957;
      1958: goto B1958;
      1965: goto B1965;
      1971: goto B1971;
      1972: goto B1972;
      1973: goto B1973;
      1976: goto B1976;
      1977: goto B1977;
      1983: goto B1983;
      1993: goto B1993;
      2004: goto B2004;
      2006: goto B2006;
      2012: goto B2012;
      2022: goto B2022;
      2033: goto B2033;
      2035: goto B2035;
      2041: goto B2041;
      2051: goto B2051;
      2062: goto B2062;
      2064: goto B2064;
      2081: goto B2081;
      2087: goto B2087;
      2088: goto B2088;
      2089: goto B2089;
      2093: goto B2093;
      2100: goto B2100;
      2103: goto B2103;
      2107: goto B2107;
      2110: goto B2110;
      2113: goto B2113;
      2117: goto B2117;
      2121: goto B2121;
      2128: goto B2128;
      2131: goto B2131;
      2134: goto B2134;
      2135: goto B2135;
      2141: goto B2141;
      2147: goto B2147;
      2150: goto B2150;
      2151: goto B2151;
      2154: goto B2154;
      2157: goto B2157;
      2159: goto B2159;
      2165: goto B2165;
      2170: goto B2170;
      2175: goto B2175;
      2181: goto B2181;
      2187: goto B2187;
      2194: goto B2194;
      2200: goto B2200;
      2206: goto B2206;
      2213: goto B2213;
      2219: goto B2219;
      2225: goto B2225;
      2232: goto B2232;
      2238: goto B2238;
      2244: goto B2244;
      2249: goto B2249;
      2254: goto B2254;
      2258: goto B2258;
      2259: goto B2259;
      2261: goto B2261;
    else D.Trap('invalid continuation') end;
  B1844:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+203;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 1856;
    D.Invoke(D.Target(9),4);
    Exit;
  B1856:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(1865); goto B1865 end else begin D.Step(1860); goto B1860 end;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1864;
    D.Invoke(D.Target(9),5);
    Exit;
  B1864:
    D.ReturnFrame();
    Exit;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 127);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (127);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 <= 85);
    if v5=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1881); goto B1881 end;
  B1881:
    v1 := D.Pool()+99;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>85) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Pool()+99;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>85) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(1919); goto B1919 end;
  B1912:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1971); goto B1971 end else begin D.Step(1927); goto B1927 end;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1933); goto B1933 end;
  B1933:
    D.ReturnFrame();
    Exit;
  B1934:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1944); goto B1944 end;
  B1944:
    D.ResultWord(14);
    PC := 1948;
    D.Invoke(D.Target(9),5);
    Exit;
  B1948:
    D.ReturnFrame();
    Exit;
  B1949:
    D.ResultWord(15);
    PC := 1953;
    D.Invoke(D.Target(9),5);
    Exit;
  B1953:
    D.ReturnFrame();
    Exit;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1958); goto B1958 end else begin D.Step(1957); goto B1957 end;
  B1957:
    D.ReturnFrame();
    Exit;
  B1958:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    D.ReturnFrame();
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(9),5)] := v2;
    D.ReturnFrame();
    Exit;
  B1971:
    v1 := D.Argument();
    begin D.Step(1972); goto B1972 end;
  B1972:
    D.ReturnFrame();
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1976); goto B1976 end;
  B1976:
    D.ReturnFrame();
    Exit;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 87);
    if v2=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1983); goto B1983 end;
  B1983:
    v1 := D.Pool()+121;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>87) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Pool()+121;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>87) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(2006); goto B2006 end;
  B2004:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 53);
    if v2=0 then begin D.Step(2033); goto B2033 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Pool()+143;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>53) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2033); goto B2033 end else begin D.Step(2022); goto B2022 end;
  B2022:
    v1 := D.Pool()+143;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>53) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2035); goto B2035 end;
  B2033:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2035); goto B2035 end;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 52);
    if v2=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Pool()+157;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>52) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Pool()+157;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>52) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(2064); goto B2064 end;
  B2062:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2064); goto B2064 end;
  B2064:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (24);
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v5 <> 0);
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+11)];
    if v7=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2087); goto B2087 end;
  B2087:
    PC := 2088;
    D.Enter(12,D.Frame^);
    Exit;
  B2088:
    D.ReturnFrame();
    Exit;
  B2089:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (36);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2107); goto B2107 end else begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2107); goto B2107 end else begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2170); goto B2170 end;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2110); goto B2110 end;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2113); goto B2113 end;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2170); goto B2170 end;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2170); goto B2170 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2128); goto B2128 end;
  B2128:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2131); goto B2131 end;
  B2131:
    D.ResultWord(138);
    PC := 2134;
    D.Enter(11,D.Frame^);
    Exit;
  B2134:
    D.ReturnFrame();
    Exit;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2147); goto B2147 end;
  B2147:
    D.ResultWord(24);
    PC := 2150;
    D.Enter(11,D.Frame^);
    Exit;
  B2150:
    D.ReturnFrame();
    Exit;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2159); goto B2159 end else begin D.Step(2154); goto B2154 end;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2159); goto B2159 end else begin D.Step(2157); goto B2157 end;
  B2157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2159); goto B2159 end;
  B2159:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2165); goto B2165 end;
  B2165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 xor (128);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 64);
    if v2=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 95);
    if v2=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],64);
    begin D.Step(2249); goto B2249 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 96);
    if v2=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],96);
    begin D.Step(2249); goto B2249 end;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 192);
    if v2=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 223);
    if v2=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],64);
    begin D.Step(2249); goto B2249 end;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 224);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],96);
    begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2259); goto B2259 end else begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2258;
    D.Invoke(D.Target(1),3);
    Exit;
  B2258:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2259); goto B2259 end;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2261;
    D.Enter(11,D.Frame^);
    Exit;
  B2261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2262, B2299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2262: goto B2262;
      2299: goto B2299;
    else D.Trap('invalid continuation') end;
  B2262:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+210;
    D.ForwardWords(v2,v3,7);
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
    D.Words[D.Check(Int64(v10)+6)] := 24;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    PC := 2299;
    D.Invoke(D.Target(9),1);
    Exit;
  B2299:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 10;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+5)] := 4545;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := 40;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+8)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+11)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+14)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+13)] := 1;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+10)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+9)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2338, B2347;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2338: goto B2338;
      2347: goto B2347;
    else D.Trap('invalid continuation') end;
  B2338:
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
    PC := 2347;
    D.Enter(15,D.Frame^);
    Exit;
  B2347:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2349, B2361, B2366, B2368, B2383, B2385, B2392, B2403, B2405, B2412, B2423, B2425, B2432, B2443, B2445, B2452, B2463, B2465, B2472, B2483, B2485, B2492, B2503, B2505;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2349: goto B2349;
      2361: goto B2361;
      2366: goto B2366;
      2368: goto B2368;
      2383: goto B2383;
      2385: goto B2385;
      2392: goto B2392;
      2403: goto B2403;
      2405: goto B2405;
      2412: goto B2412;
      2423: goto B2423;
      2425: goto B2425;
      2432: goto B2432;
      2443: goto B2443;
      2445: goto B2445;
      2452: goto B2452;
      2463: goto B2463;
      2465: goto B2465;
      2472: goto B2472;
      2483: goto B2483;
      2485: goto B2485;
      2492: goto B2492;
      2503: goto B2503;
      2505: goto B2505;
    else D.Trap('invalid continuation') end;
  B2349:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v4 <> v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2366); goto B2366 end end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2383;
    D.Enter(16,v6);
    Exit;
  B2383:
    D.Release(2);
    begin D.Step(2385); goto B2385 end;
  B2385:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2405); goto B2405 end else begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2403;
    D.Enter(16,v4);
    Exit;
  B2403:
    D.Release(1);
    begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2425); goto B2425 end else begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2423;
    D.Enter(16,v4);
    Exit;
  B2423:
    D.Release(1);
    begin D.Step(2425); goto B2425 end;
  B2425:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2443;
    D.Enter(16,v4);
    Exit;
  B2443:
    D.Release(1);
    begin D.Step(2445); goto B2445 end;
  B2445:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2465); goto B2465 end else begin D.Step(2452); goto B2452 end;
  B2452:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2463;
    D.Enter(16,v4);
    Exit;
  B2463:
    D.Release(1);
    begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2485); goto B2485 end else begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2483;
    D.Enter(16,v4);
    Exit;
  B2483:
    D.Release(1);
    begin D.Step(2485); goto B2485 end;
  B2485:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2505); goto B2505 end else begin D.Step(2492); goto B2492 end;
  B2492:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2503;
    D.Enter(16,v4);
    Exit;
  B2503:
    D.Release(1);
    begin D.Step(2505); goto B2505 end;
  B2505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2506, B2541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2506: goto B2506;
      2541: goto B2541;
    else D.Trap('invalid continuation') end;
  B2506:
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
    PC := 2541;
    D.Invoke(D.Target(9),1);
    Exit;
  B2541:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2542, B2573, B2579, B2586, B2592, B2601, B2605, B2610, B2613, B2615, B2618, B2627, B2628, B2630, B2635, B2638, B2645, B2647, B2652, B2657, B2662, B2665, B2670, B2675, B2680, B2685, B2690, B2693, B2695, B2698, B2771, B2774, B2804, B2806, B2811, B2813, B2828, B2834, B2844, B2846, B2851, B2856, B2861, B2866, B2871, B2876, B2881, B2886, B2891, B2892, B2895;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      2542: goto B2542;
      2573: goto B2573;
      2579: goto B2579;
      2586: goto B2586;
      2592: goto B2592;
      2601: goto B2601;
      2605: goto B2605;
      2610: goto B2610;
      2613: goto B2613;
      2615: goto B2615;
      2618: goto B2618;
      2627: goto B2627;
      2628: goto B2628;
      2630: goto B2630;
      2635: goto B2635;
      2638: goto B2638;
      2645: goto B2645;
      2647: goto B2647;
      2652: goto B2652;
      2657: goto B2657;
      2662: goto B2662;
      2665: goto B2665;
      2670: goto B2670;
      2675: goto B2675;
      2680: goto B2680;
      2685: goto B2685;
      2690: goto B2690;
      2693: goto B2693;
      2695: goto B2695;
      2698: goto B2698;
      2771: goto B2771;
      2774: goto B2774;
      2804: goto B2804;
      2806: goto B2806;
      2811: goto B2811;
      2813: goto B2813;
      2828: goto B2828;
      2834: goto B2834;
      2844: goto B2844;
      2846: goto B2846;
      2851: goto B2851;
      2856: goto B2856;
      2861: goto B2861;
      2866: goto B2866;
      2871: goto B2871;
      2876: goto B2876;
      2881: goto B2881;
      2886: goto B2886;
      2891: goto B2891;
      2892: goto B2892;
      2895: goto B2895;
    else D.Trap('invalid continuation') end;
  B2542:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+222;
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2579); goto B2579 end else begin D.Step(2573); goto B2573 end;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(2579); goto B2579 end;
  B2579:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2592); goto B2592 end else begin D.Step(2586); goto B2586 end;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2891); goto B2891 end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2613); goto B2613 end end else begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(2613); goto B2613 end;
  B2613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2618); goto B2618 end else begin D.Step(2615); goto B2615 end;
  B2615:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2627:
    PC := 2628;
    D.Enter(14,D.Frame^);
    Exit;
  B2628:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2630:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2635); goto B2635 end;
  B2635:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 2645;
    D.Enter(17,D.Frame^);
    Exit;
  B2645:
    begin D.Step(2895); goto B2895 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2657); goto B2657 end else begin D.Step(2652); goto B2652 end;
  B2652:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    begin D.Step(2895); goto B2895 end;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    begin D.Step(2895); goto B2895 end;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2665); goto B2665 end;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(2895); goto B2895 end;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(2895); goto B2895 end;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2895); goto B2895 end else begin D.Step(2680); goto B2680 end;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2895); goto B2895 end;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2693); goto B2693 end end else begin D.Step(2690); goto B2690 end;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2698); goto B2698 end else begin D.Step(2695); goto B2695 end;
  B2695:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Pool()+217;
    D.ForwardWords(v5,v6,5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := KronosDivide(v8,10,kdMod);
    v10 := LongInt(Int64(48) + (v9));
    D.Bytes[D.ByteIndex(v7,8)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := KronosDivide(v11,10,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := KronosDivide(v14,10,kdMod);
    v16 := LongInt(Int64(48) + (v15));
    D.Bytes[D.ByteIndex(v13,7)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := KronosDivide(v17,10,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := KronosDivide(v20,10,kdMod);
    v22 := LongInt(Int64(48) + (v21));
    D.Bytes[D.ByteIndex(v19,6)] := Byte(v22);
    v23 := D.Words[D.Check(D.Frame^+12)];
    v24 := KronosDivide(v23,10,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(D.Frame^+12)];
    v27 := KronosDivide(v26,10,kdMod);
    v28 := LongInt(Int64(48) + (v27));
    D.Bytes[D.ByteIndex(v25,5)] := Byte(v28);
    v29 := D.Words[D.Check(D.Frame^+13)];
    v30 := D.Check(Int64(v29)+19);
    v31 := KronosDivide(v30,20,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v31;
    v32 := Ord(v31 > 99);
    if v32=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2771); goto B2771 end;
  B2771:
    D.Words[D.Check(D.Frame^+13)] := 99;
    begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := KronosDivide(v2,10,kdMod);
    v4 := LongInt(Int64(48) + (v3));
    D.Bytes[D.ByteIndex(v1,16)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := KronosDivide(v5,10,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := KronosDivide(v8,10,kdMod);
    v10 := LongInt(Int64(48) + (v9));
    D.Bytes[D.ByteIndex(v7,15)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    D.ResultWord(23);
    D.ResultWord(17);
    PC := 2804;
    D.Enter(18,D.Frame^);
    Exit;
  B2804:
    begin D.Step(2895); goto B2895 end;
  B2806:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2813); goto B2813 end else begin D.Step(2811); goto B2811 end;
  B2811:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2895); goto B2895 end else begin D.Step(2828); goto B2828 end;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(1);
    PC := 2834;
    D.Enter(18,D.Frame^);
    Exit;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2828); goto B2828 end else begin D.Step(2844); goto B2844 end;
  B2844:
    begin D.Step(2895); goto B2895 end;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2856); goto B2856 end else begin D.Step(2851); goto B2851 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(2895); goto B2895 end;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(2895); goto B2895 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2871); goto B2871 end else begin D.Step(2866); goto B2866 end;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2895); goto B2895 end;
  B2871:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(2895); goto B2895 end;
  B2876:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(2895); goto B2895 end;
  B2886:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(2895); goto B2895 end;
  B2891:
    v1 := D.Argument();
    begin D.Step(2892); goto B2892 end;
  B2892:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2895:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2897, B2922, B2939, B2942, B2946;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2897: goto B2897;
      2922: goto B2922;
      2939: goto B2939;
      2942: goto B2942;
      2946: goto B2946;
    else D.Trap('invalid continuation') end;
  B2897:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord(v7 = 7);
    if v8=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2922); goto B2922 end;
  B2922:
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
    PC := 2939;
    D.Enter(15,D.Frame^);
    Exit;
  B2939:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2946;
    D.Invoke(D.Target(9),1);
    Exit;
  B2946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2947, B2957, B2961, B2963, B2972, B3005, B3011, B3013, B3044, B3050, B3052, B3060, B3093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2947: goto B2947;
      2957: goto B2957;
      2961: goto B2961;
      2963: goto B2963;
      2972: goto B2972;
      3005: goto B3005;
      3011: goto B3011;
      3013: goto B3013;
      3044: goto B3044;
      3050: goto B3050;
      3052: goto B3052;
      3060: goto B3060;
      3093: goto B3093;
    else D.Trap('invalid continuation') end;
  B2947:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2957;
    D.Invoke(D.Target(9),2);
    Exit;
  B2957:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(2963); goto B2963 end else begin D.Step(2961); goto B2961 end;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2963:
    D.Words[D.ExternalAddress(D.Target(9),2)] := 0;
    D.Words[D.ExternalAddress(D.Target(9),3)] := 0;
    PC := 2972;
    D.Enter(1,D.Frame^);
    Exit;
  B2972:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+234;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+236;
    v9 := D.Token(0,8);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 3005;
    D.Invoke(D.Target(7),33);
    Exit;
  B3005:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3013); goto B3013 end else begin D.Step(3011); goto B3011 end;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+237;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,6)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Token(0,8);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 3044;
    D.Invoke(D.Target(7),33);
    Exit;
  B3044:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3052); goto B3052 end else begin D.Step(3050); goto B3050 end;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3052:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Token(0,9);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 3060;
    D.Enter(14,D.Frame^);
    Exit;
  B3060:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+239;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+241;
    v9 := D.Token(0,19);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 3093;
    D.Invoke(D.Target(7),33);
    Exit;
  B3093:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3098, B3120, B3126, B3127, B3138, B3148, B3152, B3156;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3098: goto B3098;
      3120: goto B3120;
      3126: goto B3126;
      3127: goto B3127;
      3138: goto B3138;
      3148: goto B3148;
      3152: goto B3152;
      3156: goto B3156;
    else D.Trap('invalid continuation') end;
  B3098:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.ExternalWord(D.Target(5),1);
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    PC := 3120;
    D.Invoke(D.Target(5),1);
    Exit;
  B3120:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3127); goto B3127 end else begin D.Step(3126); goto B3126 end;
  B3126:
    D.ReturnFrame();
    Exit;
  B3127:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 3138;
    D.Invoke(D.Target(3),12);
    Exit;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3148;
    D.Invoke(D.Target(3),15);
    Exit;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3152); goto B3152 end;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3157, B3161, B3164, B3168, B3172, B3175, B3177;
  var v1: LongInt;
  begin
    case PC of
      3157: goto B3157;
      3161: goto B3161;
      3164: goto B3164;
      3168: goto B3168;
      3172: goto B3172;
      3175: goto B3175;
      3177: goto B3177;
    else D.Trap('invalid continuation') end;
  B3157:
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 3161;
    D.Enter(21,D.Frame^);
    Exit;
  B3161:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 3164;
    D.Enter(20,D.Frame^);
    Exit;
  B3164:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    if v1=0 then begin D.Step(3172); goto B3172 end else begin D.Step(3168); goto B3168 end;
  B3168:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3172:
    PC := 3175;
    D.Invoke(D.Target(5),8);
    Exit;
  B3175:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 3177;
    D.Enter(13,D.Frame^);
    Exit;
  B3177:
    begin D.Step(3175); goto B3175 end;
  end;
begin
  case PC of
    88..88: Routine2;
    120..256: Routine1;
    277..286: Routine4;
    288..521: Routine5;
    522..613: Routine6;
    625..724: Routine7;
    738..1436: Routine3;
    1442..1637: Routine3_1;
    1640..1684: Routine8;
    1685..1685: Routine9;
    1687..1697: Routine10;
    1698..1750: Routine11;
    1751..1841: Routine12;
    1844..2261: Routine13;
    2262..2299: Routine14;
    2338..2347: Routine16;
    2349..2505: Routine17;
    2506..2541: Routine18;
    2542..2895: Routine15;
    2897..2946: Routine19;
    2947..3093: Routine20;
    3098..3156: Routine21;
    3157..3177: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

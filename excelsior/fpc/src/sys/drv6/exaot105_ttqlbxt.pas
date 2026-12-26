unit ExAot105_TTqLBXT;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/TTqLBXT.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init105(var Image: TCodeModule);
procedure Run105(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init105(var Image: TCodeModule);
  const DataBytes: array[0..1107] of Byte = (
    84,84,113,76,66,88,84,0,185,187,171,0,188,190,169,0,184,186,172,0,27,63,49,55,59,51,59,49,84,27,63,50,
    59,49,84,27,91,48,109,27,63,49,55,59,50,59,49,84,0,0,0,0,155,63,0,0,155,48,63,0,155,48,48,63,
    0,0,0,0,155,72,0,0,27,61,32,32,0,0,0,0,32,155,0,0,155,48,74,0,155,48,75,0,27,61,32,32,
    0,0,0,0,27,61,32,32,155,0,0,0,155,72,155,0,27,63,50,59,48,84,0,0,155,51,108,0,155,50,55,109,
    0,0,0,0,155,55,109,0,155,50,52,109,0,0,0,0,155,52,109,0,155,51,48,109,0,0,0,0,155,52,48,109,
    0,0,0,0,155,49,48,109,0,0,0,0,27,63,49,55,59,51,59,49,84,0,0,0,27,63,49,55,59,51,59,48,
    84,0,0,0,27,63,49,55,59,50,59,49,84,0,0,0,27,63,49,55,59,50,59,48,84,0,0,0,37,3,0,0,
    59,3,0,0,62,3,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,78,3,0,0,
    5,6,0,0,36,6,0,0,72,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,76,6,0,0,
    103,3,0,0,109,3,0,0,121,3,0,0,115,3,0,0,127,3,0,0,138,3,0,0,234,3,0,0,3,4,0,0,
    28,4,0,0,154,3,0,0,40,4,0,0,99,4,0,0,118,4,0,0,132,4,0,0,144,4,0,0,156,4,0,0,
    168,4,0,0,180,4,0,0,192,4,0,0,204,4,0,0,14,5,0,0,61,5,0,0,69,6,0,0,14,5,0,0,
    239,4,0,0,96,5,0,0,162,5,0,0,227,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,
    0,0,0,0,0,0,4,0,5,0,6,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,7,0,0,0,27,49,50,51,52,53,54,55,56,57,48,45,61,8,9,113,119,101,114,116,121,117,105,
    111,112,91,93,13,0,97,115,100,102,103,104,106,107,108,59,39,96,0,92,122,120,99,118,98,110,109,44,46,47,0,139,
    0,32,0,144,145,146,147,148,149,150,151,152,153,0,10,134,128,132,45,131,159,130,43,135,129,133,137,136,3,0,0,42,
    0,27,33,64,35,36,37,94,38,42,40,41,95,43,8,9,113,119,101,114,116,121,117,105,111,112,123,125,13,0,97,115,
    100,102,103,104,106,107,108,58,34,126,0,124,122,120,99,118,98,110,109,60,62,63,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,223,0,0,202,195,213,203,197,206,199,219,221,218,200,0,0,0,198,217,215,193,208,210,207,204,196,214,
    220,0,0,0,209,222,211,205,201,212,216,194,192,0,0,0,191,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,
    210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,186,6,0,0,
    181,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,210,6,0,0,195,6,0,0,210,6,0,0,
    210,6,0,0,202,6,0,0,27,63,52,54,59,48,84,155,72,155,50,74,69,83,67,32,45,32,101,120,105,116,0,0,
    27,63,52,54,59,49,84,155,50,51,59,48,72,0,0,0,135,7,0,0,171,7,0,0,171,7,0,0,171,7,0,0,
    171,7,0,0,159,7,0,0,27,63,52,49,59,52,53,52,53,84,27,63,52,50,59,50,84,27,63,52,54,59,49,84,
    0,0,0,0,27,63,52,49,59,48,48,48,48,84,27,63,52,50,59,48,48,84,0,0,36,10,0,0,58,10,0,0,
    61,10,0,0,106,10,0,0,93,10,0,0,21,11,0,0,116,10,0,0,237,10,0,0,78,10,0,0,67,11,0,0,
    36,11,0,0,51,11,0,0,116,116,121,48,0,0,0,0,0,0,0,0,83,89,83,76,79,71,48,0,107,101,121,48,
    0,0,0,0,0,0,0,0,0,0,0,0,32,0,0,0,144,11,0,0,155,11,0,0,166,11,0,0,165,12,0,0,
    120,0,0,0,88,0,0,0,226,2,0,0,21,1,0,0,32,1,0,0,10,2,0,0,113,2,0,0,104,6,0,0,
    149,6,0,0,151,6,0,0,162,6,0,0,215,6,0,0,51,7,0,0,205,8,0,0,229,9,0,0,25,9,0,0,
    36,9,0,0,193,9,0,0,72,11,0,0,122,11,0,0,106,12,0,0,5,0,0,0,15,0,0,0,4,0,0,0,
    25,0,0,0,3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'TTqLBXT'; Path := Name+'.pas';
    Pool := 247; Procs := 22; Code := Procs;
    Multi := 4; Extra := 44;
    Globals := 19; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 103;
    Imports[1].Target := 58;
    Imports[2].Target := 50;
    Imports[3].Target := 60;
    Imports[4].Target := 46;
    Imports[5].Target := 57;
    Imports[6].Target := 34;
    Imports[7].Target := 56;
    Imports[8].Target := 32;
  end end;

procedure Run105(var PC: Integer; const D: TDirectContext);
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
  label B120, B132, B161, B180, B192, B199, B214, B220, B256;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      120: goto B120;
      132: goto B132;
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
    D.ResultWord(0);
    PC := 132;
    D.Invoke(D.Target(9),1);
    Exit;
  B132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+5;
    D.ForwardWords(v1,v2,8);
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
    D.Words[D.Check(Int64(v9)+6)] := 28;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 161;
    D.Invoke(D.Target(9),2);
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
    v3 := D.Pool()+13;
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
    v3 := D.Pool()+14;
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
    v3 := D.Pool()+15;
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
  label B738, B769, B775, B782, B788, B801, B805, B810, B813, B815, B818, B827, B828, B830, B835, B838, B844, B846, B852, B857, B864, B869, B871, B874, B877, B880, B883, B886, B889, B892, B895, B906, B922, B927, B929, B938, B941, B946, B958, B975, B980, B999, B1002, B1008, B1010, B1027, B1033, B1035, B1052, B1061, B1064, B1069, B1073, B1079, B1082, B1087, B1091, B1097, B1100, B1123, B1139, B1142, B1153, B1156, B1165, B1168, B1177, B1180, B1189, B1192, B1201, B1204, B1213, B1216, B1225, B1228, B1239, B1246, B1251, B1263, B1281, B1294, B1299, B1320, B1341, B1346, B1361, B1376, B1389, B1391, B1397, B1404, B1410, B1417, B1422, B1429;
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
      852: goto B852;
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
    else D.Trap('invalid continuation') end;
  B738:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+55;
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
    D.ResultWord(v2);
    PC := 852;
    D.Invoke(D.Target(9),1);
    Exit;
  B852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(864); goto B864 end else begin D.Step(857); goto B857 end;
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
    v2 := D.Pool()+17;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin PC := 1615; Exit end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+18;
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
    v2 := D.Pool()+20;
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
    v2 := D.Pool()+21;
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
    v2 := D.Pool()+22;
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
    v2 := D.Pool()+23;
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
    v2 := D.Pool()+25;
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
    v2 := D.Pool()+27;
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
    v2 := D.Pool()+28;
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
    v2 := D.Pool()+30;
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
    v2 := D.Pool()+31;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+22)] := 0;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v4)+18)] := 0;
    begin PC := 1615; Exit end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+33;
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
    v2 := D.Pool()+34;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+8)] := 4;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+24)] := 0;
    begin PC := 1615; Exit end;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v4)+24)] := 1;
    begin PC := 1615; Exit end;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+37;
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
    begin PC := 1436; Exit end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(49);
    begin PC := 1436; Exit end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(51);
    begin PC := 1436; Exit end;
  B1429:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(50);
    begin PC := 1436; Exit end;
  end;
  procedure Routine3_1;
  label B1436, B1442, B1455, B1457, B1461, B1468, B1474, B1481, B1486, B1493, B1501, B1507, B1520, B1524, B1528, B1541, B1544, B1557, B1568, B1572, B1577, B1590, B1601, B1605, B1608, B1611, B1612, B1615, B1637;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1436: goto B1436;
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
  B1436:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(1615); goto B1615 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+39;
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
    v2 := D.Pool()+41;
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
    v2 := D.Pool()+43;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+17)] := 1;
    begin D.Step(1568); goto B1568 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+46;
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
    v2 := D.Pool()+49;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+21)] := 0;
    begin D.Step(1601); goto B1601 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+52;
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
    D.Invoke(D.Target(9),2);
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
    D.Invoke(D.Target(9),2);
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
    v2 := D.Pool()+172;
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
    D.Invoke(D.Target(9),4);
    Exit;
  B1750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1751, B1789, B1792, B1795, B1798, B1805, B1834, B1840;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1751: goto B1751;
      1789: goto B1789;
      1792: goto B1792;
      1795: goto B1795;
      1798: goto B1798;
      1805: goto B1805;
      1834: goto B1834;
      1840: goto B1840;
    else D.Trap('invalid continuation') end;
  B1751:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+194;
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
    D.Invoke(D.Target(9),2);
    Exit;
  B1795:
    PC := 1798;
    D.Invoke(D.Target(9),3);
    Exit;
  B1798:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+200;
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
    PC := 1834;
    D.Invoke(D.Target(3),1);
    Exit;
  B1834:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1840;
    D.Invoke(D.Target(9),2);
    Exit;
  B1840:
    D.Words[D.Global(6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1843, B1852, B1857, B1861, B1862, B1878, B1888, B1900, B1909, B1916, B1924, B1927, B1930, B1931, B1941, B1945, B1946, B1950, B1951, B1954, B1955, B1962, B1963, B1964, B1967, B1968, B1974, B1984, B1995, B1997, B2003, B2013, B2024, B2026, B2032, B2042, B2053, B2055, B2072, B2078, B2079, B2080, B2084, B2091, B2094, B2098, B2101, B2104, B2108, B2112, B2119, B2122, B2125, B2126, B2132, B2138, B2141, B2142, B2145, B2148, B2150, B2156, B2161, B2166, B2172, B2178, B2185, B2191, B2197, B2204, B2210, B2216, B2223, B2229, B2235, B2240, B2245, B2249, B2250, B2252;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1843: goto B1843;
      1852: goto B1852;
      1857: goto B1857;
      1861: goto B1861;
      1862: goto B1862;
      1878: goto B1878;
      1888: goto B1888;
      1900: goto B1900;
      1909: goto B1909;
      1916: goto B1916;
      1924: goto B1924;
      1927: goto B1927;
      1930: goto B1930;
      1931: goto B1931;
      1941: goto B1941;
      1945: goto B1945;
      1946: goto B1946;
      1950: goto B1950;
      1951: goto B1951;
      1954: goto B1954;
      1955: goto B1955;
      1962: goto B1962;
      1963: goto B1963;
      1964: goto B1964;
      1967: goto B1967;
      1968: goto B1968;
      1974: goto B1974;
      1984: goto B1984;
      1995: goto B1995;
      1997: goto B1997;
      2003: goto B2003;
      2013: goto B2013;
      2024: goto B2024;
      2026: goto B2026;
      2032: goto B2032;
      2042: goto B2042;
      2053: goto B2053;
      2055: goto B2055;
      2072: goto B2072;
      2078: goto B2078;
      2079: goto B2079;
      2080: goto B2080;
      2084: goto B2084;
      2091: goto B2091;
      2094: goto B2094;
      2098: goto B2098;
      2101: goto B2101;
      2104: goto B2104;
      2108: goto B2108;
      2112: goto B2112;
      2119: goto B2119;
      2122: goto B2122;
      2125: goto B2125;
      2126: goto B2126;
      2132: goto B2132;
      2138: goto B2138;
      2141: goto B2141;
      2142: goto B2142;
      2145: goto B2145;
      2148: goto B2148;
      2150: goto B2150;
      2156: goto B2156;
      2161: goto B2161;
      2166: goto B2166;
      2172: goto B2172;
      2178: goto B2178;
      2185: goto B2185;
      2191: goto B2191;
      2197: goto B2197;
      2204: goto B2204;
      2210: goto B2210;
      2216: goto B2216;
      2223: goto B2223;
      2229: goto B2229;
      2235: goto B2235;
      2240: goto B2240;
      2245: goto B2245;
      2249: goto B2249;
      2250: goto B2250;
      2252: goto B2252;
    else D.Trap('invalid continuation') end;
  B1843:
    D.Reserve(9);
    v1 := D.Pool()+204;
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 1852;
    D.Invoke(D.Target(9),3);
    Exit;
  B1852:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1861;
    D.Invoke(D.Target(9),4);
    Exit;
  B1861:
    D.ReturnFrame();
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 127);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (127);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 <= 85);
    if v5=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1878); goto B1878 end;
  B1878:
    v1 := D.Pool()+100;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>85) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Pool()+100;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>85) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=0 then begin D.Step(1909); goto B1909 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(1916); goto B1916 end;
  B1909:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1962); goto B1962 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1931); goto B1931 end else begin D.Step(1930); goto B1930 end;
  B1930:
    D.ReturnFrame();
    Exit;
  B1931:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then begin D.Step(1946); goto B1946 end else begin D.Step(1941); goto B1941 end;
  B1941:
    D.ResultWord(14);
    PC := 1945;
    D.Invoke(D.Target(9),4);
    Exit;
  B1945:
    D.ReturnFrame();
    Exit;
  B1946:
    D.ResultWord(15);
    PC := 1950;
    D.Invoke(D.Target(9),4);
    Exit;
  B1950:
    D.ReturnFrame();
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1955); goto B1955 end else begin D.Step(1954); goto B1954 end;
  B1954:
    D.ReturnFrame();
    Exit;
  B1955:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    D.ReturnFrame();
    Exit;
  B1962:
    v1 := D.Argument();
    begin D.Step(1963); goto B1963 end;
  B1963:
    D.ReturnFrame();
    Exit;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1967); goto B1967 end;
  B1967:
    D.ReturnFrame();
    Exit;
  B1968:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 87);
    if v2=0 then begin D.Step(1995); goto B1995 end else begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Pool()+122;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>87) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1995); goto B1995 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Pool()+122;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>87) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1997); goto B1997 end;
  B1995:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1997); goto B1997 end;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 53);
    if v2=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Pool()+144;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>53) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Pool()+144;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>53) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2026); goto B2026 end;
  B2024:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 52);
    if v2=0 then begin D.Step(2053); goto B2053 end else begin D.Step(2032); goto B2032 end;
  B2032:
    v1 := D.Pool()+158;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>52) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2053); goto B2053 end else begin D.Step(2042); goto B2042 end;
  B2042:
    v1 := D.Pool()+158;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>52) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(2055); goto B2055 end;
  B2053:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (24);
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v5 <> 0);
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+11)];
    if v7=0 then begin D.Step(2080); goto B2080 end else begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2080); goto B2080 end else begin D.Step(2078); goto B2078 end;
  B2078:
    PC := 2079;
    D.Enter(12,D.Frame^);
    Exit;
  B2079:
    D.ReturnFrame();
    Exit;
  B2080:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2084); goto B2084 end;
  B2084:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (36);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2161); goto B2161 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2108); goto B2108 end else begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2108); goto B2108 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2161); goto B2161 end;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2161); goto B2161 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2122); goto B2122 end;
  B2122:
    D.ResultWord(138);
    PC := 2125;
    D.Enter(11,D.Frame^);
    Exit;
  B2125:
    D.ReturnFrame();
    Exit;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2138); goto B2138 end;
  B2138:
    D.ResultWord(24);
    PC := 2141;
    D.Enter(11,D.Frame^);
    Exit;
  B2141:
    D.ReturnFrame();
    Exit;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2145); goto B2145 end;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2150); goto B2150 end;
  B2150:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2156); goto B2156 end;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 xor (128);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(2240); goto B2240 end else begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 64);
    if v2=0 then begin D.Step(2185); goto B2185 end else begin D.Step(2172); goto B2172 end;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 95);
    if v2=0 then begin D.Step(2185); goto B2185 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],64);
    begin D.Step(2240); goto B2240 end;
  B2185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 96);
    if v2=0 then begin D.Step(2204); goto B2204 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2204); goto B2204 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],96);
    begin D.Step(2240); goto B2240 end;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 192);
    if v2=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 223);
    if v2=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2216); goto B2216 end;
  B2216:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],64);
    begin D.Step(2240); goto B2240 end;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 224);
    if v2=0 then begin D.Step(2240); goto B2240 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2240); goto B2240 end else begin D.Step(2235); goto B2235 end;
  B2235:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],96);
    begin D.Step(2240); goto B2240 end;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2250); goto B2250 end else begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2249;
    D.Invoke(D.Target(1),3);
    Exit;
  B2249:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2252;
    D.Enter(11,D.Frame^);
    Exit;
  B2252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2253, B2290;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2253: goto B2253;
      2290: goto B2290;
    else D.Trap('invalid continuation') end;
  B2253:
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
    PC := 2290;
    D.Invoke(D.Target(9),2);
    Exit;
  B2290:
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
  label B2329, B2338;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2329: goto B2329;
      2338: goto B2338;
    else D.Trap('invalid continuation') end;
  B2329:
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
    PC := 2338;
    D.Enter(15,D.Frame^);
    Exit;
  B2338:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2340, B2352, B2357, B2359, B2374, B2376, B2383, B2394, B2396, B2403, B2414, B2416, B2423, B2434, B2436, B2443, B2454, B2456, B2463, B2474, B2476, B2483, B2494, B2496;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2340: goto B2340;
      2352: goto B2352;
      2357: goto B2357;
      2359: goto B2359;
      2374: goto B2374;
      2376: goto B2376;
      2383: goto B2383;
      2394: goto B2394;
      2396: goto B2396;
      2403: goto B2403;
      2414: goto B2414;
      2416: goto B2416;
      2423: goto B2423;
      2434: goto B2434;
      2436: goto B2436;
      2443: goto B2443;
      2454: goto B2454;
      2456: goto B2456;
      2463: goto B2463;
      2474: goto B2474;
      2476: goto B2476;
      2483: goto B2483;
      2494: goto B2494;
      2496: goto B2496;
    else D.Trap('invalid continuation') end;
  B2340:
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
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2357); goto B2357 end end else begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2376); goto B2376 end else begin D.Step(2359); goto B2359 end;
  B2359:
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
    PC := 2374;
    D.Enter(16,v6);
    Exit;
  B2374:
    D.Release(2);
    begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2396); goto B2396 end else begin D.Step(2383); goto B2383 end;
  B2383:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2394;
    D.Enter(16,v4);
    Exit;
  B2394:
    D.Release(1);
    begin D.Step(2396); goto B2396 end;
  B2396:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2416); goto B2416 end else begin D.Step(2403); goto B2403 end;
  B2403:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2414;
    D.Enter(16,v4);
    Exit;
  B2414:
    D.Release(1);
    begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2434;
    D.Enter(16,v4);
    Exit;
  B2434:
    D.Release(1);
    begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2454;
    D.Enter(16,v4);
    Exit;
  B2454:
    D.Release(1);
    begin D.Step(2456); goto B2456 end;
  B2456:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2463); goto B2463 end;
  B2463:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2474;
    D.Enter(16,v4);
    Exit;
  B2474:
    D.Release(1);
    begin D.Step(2476); goto B2476 end;
  B2476:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2496); goto B2496 end else begin D.Step(2483); goto B2483 end;
  B2483:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2494;
    D.Enter(16,v4);
    Exit;
  B2494:
    D.Release(1);
    begin D.Step(2496); goto B2496 end;
  B2496:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2497, B2532;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2497: goto B2497;
      2532: goto B2532;
    else D.Trap('invalid continuation') end;
  B2497:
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
    PC := 2532;
    D.Invoke(D.Target(9),2);
    Exit;
  B2532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2533, B2564, B2570, B2577, B2583, B2592, B2596, B2601, B2604, B2606, B2609, B2618, B2619, B2621, B2626, B2629, B2636, B2638, B2643, B2648, B2653, B2656, B2661, B2666, B2671, B2676, B2681, B2684, B2686, B2689, B2762, B2765, B2795, B2797, B2802, B2804, B2819, B2825, B2835, B2837, B2842, B2847, B2852, B2857, B2862, B2867, B2872, B2877, B2882, B2883, B2886;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      2533: goto B2533;
      2564: goto B2564;
      2570: goto B2570;
      2577: goto B2577;
      2583: goto B2583;
      2592: goto B2592;
      2596: goto B2596;
      2601: goto B2601;
      2604: goto B2604;
      2606: goto B2606;
      2609: goto B2609;
      2618: goto B2618;
      2619: goto B2619;
      2621: goto B2621;
      2626: goto B2626;
      2629: goto B2629;
      2636: goto B2636;
      2638: goto B2638;
      2643: goto B2643;
      2648: goto B2648;
      2653: goto B2653;
      2656: goto B2656;
      2661: goto B2661;
      2666: goto B2666;
      2671: goto B2671;
      2676: goto B2676;
      2681: goto B2681;
      2684: goto B2684;
      2686: goto B2686;
      2689: goto B2689;
      2762: goto B2762;
      2765: goto B2765;
      2795: goto B2795;
      2797: goto B2797;
      2802: goto B2802;
      2804: goto B2804;
      2819: goto B2819;
      2825: goto B2825;
      2835: goto B2835;
      2837: goto B2837;
      2842: goto B2842;
      2847: goto B2847;
      2852: goto B2852;
      2857: goto B2857;
      2862: goto B2862;
      2867: goto B2867;
      2872: goto B2872;
      2877: goto B2877;
      2882: goto B2882;
      2883: goto B2883;
      2886: goto B2886;
    else D.Trap('invalid continuation') end;
  B2533:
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
    if v10=0 then begin D.Step(2570); goto B2570 end else begin D.Step(2564); goto B2564 end;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(2570); goto B2570 end;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2583); goto B2583 end else begin D.Step(2577); goto B2577 end;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2583); goto B2583 end;
  B2583:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2596:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2604); goto B2604 end end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(2604); goto B2604 end;
  B2604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2609); goto B2609 end else begin D.Step(2606); goto B2606 end;
  B2606:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2618:
    PC := 2619;
    D.Enter(14,D.Frame^);
    Exit;
  B2619:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2626); goto B2626 end;
  B2626:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 2636;
    D.Enter(17,D.Frame^);
    Exit;
  B2636:
    begin D.Step(2886); goto B2886 end;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2643); goto B2643 end;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    begin D.Step(2886); goto B2886 end;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    begin D.Step(2886); goto B2886 end;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2661); goto B2661 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(2886); goto B2886 end;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(2886); goto B2886 end;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2886); goto B2886 end;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2684); goto B2684 end end else begin D.Step(2681); goto B2681 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2686); goto B2686 end;
  B2686:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2689:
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
    if v32=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2762); goto B2762 end;
  B2762:
    D.Words[D.Check(D.Frame^+13)] := 99;
    begin D.Step(2765); goto B2765 end;
  B2765:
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
    PC := 2795;
    D.Enter(18,D.Frame^);
    Exit;
  B2795:
    begin D.Step(2886); goto B2886 end;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2804); goto B2804 end else begin D.Step(2802); goto B2802 end;
  B2802:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(2804); goto B2804 end;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(1);
    PC := 2825;
    D.Enter(18,D.Frame^);
    Exit;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2835); goto B2835 end;
  B2835:
    begin D.Step(2886); goto B2886 end;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2847); goto B2847 end else begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(2886); goto B2886 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(2886); goto B2886 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2862); goto B2862 end else begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(2886); goto B2886 end;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(2886); goto B2886 end;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(2886); goto B2886 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(2886); goto B2886 end;
  B2882:
    v1 := D.Argument();
    begin D.Step(2883); goto B2883 end;
  B2883:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2886:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2888, B2913, B2930, B2933, B2937;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2888: goto B2888;
      2913: goto B2913;
      2930: goto B2930;
      2933: goto B2933;
      2937: goto B2937;
    else D.Trap('invalid continuation') end;
  B2888:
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
    if v8=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2913); goto B2913 end;
  B2913:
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
    PC := 2930;
    D.Enter(15,D.Frame^);
    Exit;
  B2930:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2937;
    D.Invoke(D.Target(9),2);
    Exit;
  B2937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2938, B2957, B2960, B2968, B2971, B2979, B2982, B2990, B2993, B2997, B3000, B3002, B3006, B3007, B3040, B3046, B3048, B3079, B3085, B3087, B3095, B3128, B3145, B3155, B3163, B3176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2938: goto B2938;
      2957: goto B2957;
      2960: goto B2960;
      2968: goto B2968;
      2971: goto B2971;
      2979: goto B2979;
      2982: goto B2982;
      2990: goto B2990;
      2993: goto B2993;
      2997: goto B2997;
      3000: goto B3000;
      3002: goto B3002;
      3006: goto B3006;
      3007: goto B3007;
      3040: goto B3040;
      3046: goto B3046;
      3048: goto B3048;
      3079: goto B3079;
      3085: goto B3085;
      3087: goto B3087;
      3095: goto B3095;
      3128: goto B3128;
      3145: goto B3145;
      3155: goto B3155;
      3163: goto B3163;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B2938:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+244;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((v5>=0) and (v5<=2));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2993); goto B2993 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2960:
    D.ResultWord(65392);
    D.ResultWord(48);
    PC := 2968;
    D.Invoke(D.Target(9),5);
    Exit;
  B2968:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2997); goto B2997 end;
  B2971:
    D.ResultWord(64832);
    D.ResultWord(192);
    PC := 2979;
    D.Invoke(D.Target(9),5);
    Exit;
  B2979:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2997); goto B2997 end;
  B2982:
    D.ResultWord(65376);
    D.ResultWord(224);
    PC := 2990;
    D.Invoke(D.Target(9),5);
    Exit;
  B2990:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2997); goto B2997 end;
  B2993:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := 143;
    begin D.Step(2997); goto B2997 end;
  B2997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3002); goto B3002 end else begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3002:
    D.ResultWord(0);
    PC := 3006;
    D.Invoke(D.Target(9),7);
    Exit;
  B3006:
    PC := 3007;
    D.Enter(1,D.Frame^);
    Exit;
  B3007:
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
    PC := 3040;
    D.Invoke(D.Target(7),33);
    Exit;
  B3040:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3048); goto B3048 end else begin D.Step(3046); goto B3046 end;
  B3046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+237;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,6)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Token(0,8);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 3079;
    D.Invoke(D.Target(7),33);
    Exit;
  B3079:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3085); goto B3085 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3087:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Token(0,9);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 3095;
    D.Enter(14,D.Frame^);
    Exit;
  B3095:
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
    PC := 3128;
    D.Invoke(D.Target(7),33);
    Exit;
  B3128:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+242;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 3145;
    D.Invoke(D.Target(3),2);
    Exit;
  B3145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+243;
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3155;
    D.Invoke(D.Target(3),2);
    Exit;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3163;
    D.Invoke(D.Target(3),2);
    Exit;
  B3163:
    v1 := D.ExternalWord(D.Target(5),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(1);
    PC := 3176;
    D.Invoke(D.Target(5),4);
    Exit;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3178, B3200, B3206, B3207, B3218, B3228, B3232, B3236;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3178: goto B3178;
      3200: goto B3200;
      3206: goto B3206;
      3207: goto B3207;
      3218: goto B3218;
      3228: goto B3228;
      3232: goto B3232;
      3236: goto B3236;
    else D.Trap('invalid continuation') end;
  B3178:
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
    PC := 3200;
    D.Invoke(D.Target(5),1);
    Exit;
  B3200:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3207); goto B3207 end else begin D.Step(3206); goto B3206 end;
  B3206:
    D.ReturnFrame();
    Exit;
  B3207:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 3218;
    D.Invoke(D.Target(3),12);
    Exit;
  B3218:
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
    PC := 3228;
    D.Invoke(D.Target(3),15);
    Exit;
  B3228:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3232); goto B3232 end;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3237, B3241, B3244, B3248, B3252, B3255, B3261;
  var v1: LongInt;
  begin
    case PC of
      3237: goto B3237;
      3241: goto B3241;
      3244: goto B3244;
      3248: goto B3248;
      3252: goto B3252;
      3255: goto B3255;
      3261: goto B3261;
    else D.Trap('invalid continuation') end;
  B3237:
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 3241;
    D.Enter(21,D.Frame^);
    Exit;
  B3241:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 3244;
    D.Enter(20,D.Frame^);
    Exit;
  B3244:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    if v1=0 then begin D.Step(3252); goto B3252 end else begin D.Step(3248); goto B3248 end;
  B3248:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3252:
    PC := 3255;
    D.Invoke(D.Target(5),8);
    Exit;
  B3255:
    v1 := D.Token(0,13);
    D.ResultWord(v1);
    PC := 3261;
    D.Invoke(D.Target(9),8);
    Exit;
  B3261:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..88: Routine2;
    120..256: Routine1;
    277..286: Routine4;
    288..521: Routine5;
    522..613: Routine6;
    625..724: Routine7;
    738..1429: Routine3;
    1436..1637: Routine3_1;
    1640..1684: Routine8;
    1685..1685: Routine9;
    1687..1697: Routine10;
    1698..1750: Routine11;
    1751..1840: Routine12;
    1843..2252: Routine13;
    2253..2290: Routine14;
    2329..2338: Routine16;
    2340..2496: Routine17;
    2497..2532: Routine18;
    2533..2886: Routine15;
    2888..2937: Routine19;
    2938..3176: Routine20;
    3178..3236: Routine21;
    3237..3261: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

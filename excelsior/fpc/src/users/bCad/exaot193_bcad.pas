unit ExAot193_bcad;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/bcad.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init193(var Image: TCodeModule);
procedure Run193(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init193(var Image: TCodeModule);
  const DataBytes: array[0..2103] of Byte = (
    98,99,97,100,0,0,0,0,240,210,201,205,201,212,201,215,217,0,0,0,233,218,205,197,206,197,206,201,209,0,0,0,
    252,203,210,193,206,0,0,0,230,193,202,204,217,0,0,0,245,211,212,193,206,207,215,203,201,0,0,0,242,193,218,205,
    197,210,217,0,237,207,196,197,204,216,0,0,0,0,0,0,32,240,210,201,205,201,212,201,215,217,0,0,240,210,209,205,
    193,209,32,32,32,32,32,32,32,0,0,0,239,203,210,213,214,206,207,211,212,216,32,32,32,0,0,0,228,213,199,193,
    32,32,32,32,32,32,32,32,32,0,0,0,236,207,205,193,206,193,209,32,32,32,32,32,32,0,0,0,208,210,209,205,
    207,213,231,207,204,216,206,201,203,0,0,0,244,197,203,211,212,32,32,32,32,32,32,32,32,0,0,0,251,212,210,201,
    200,207,215,203,193,32,32,32,32,0,0,0,208,197,210,197,242,201,211,207,215,193,212,216,32,0,0,0,32,252,203,210,
    193,206,0,0,213,215,197,204,201,222,201,212,216,32,239,203,206,207,32,0,240,207,203,193,218,193,212,216,32,215,211,197,
    32,32,32,0,208,207,235,193,218,193,212,216,32,207,203,206,207,0,0,0,237,193,211,219,212,193,194,32,37,45,51,102,
    32,32,32,0,227,197,206,212,210,32,220,203,210,193,206,193,32,32,0,0,206,207,215,217,202,32,247,201,196,32,32,32,
    32,32,32,0,245,205,197,206,219,201,212,216,32,215,201,196,32,32,32,0,32,233,218,205,197,206,197,206,201,209,32,0,
    245,196,193,204,201,212,216,32,32,32,32,32,0,0,0,0,243,196,215,201,206,213,212,216,32,32,32,32,0,0,0,0,
    235,207,208,201,210,207,215,193,212,216,32,32,0,0,0,0,250,197,210,203,193,204,207,32,32,32,32,32,0,0,0,0,
    240,207,215,207,210,207,212,32,32,32,32,32,0,0,0,0,208,197,242,197,210,201,211,207,215,193,212,216,0,0,0,0,
    210,197,196,193,203,212,207,210,32,236,207,205,193,206,217,200,32,0,0,0,211,207,194,210,193,212,216,32,231,210,213,208,
    208,213,32,0,210,193,218,207,226,210,193,212,216,32,199,210,213,208,208,213,32,0,0,0,32,230,193,202,204,217,0,0,
    250,193,208,201,211,216,32,198,193,202,204,193,0,0,0,0,254,212,197,206,201,197,32,198,193,202,204,193,0,0,0,0,
    218,193,208,201,211,216,32,237,193,203,210,207,211,193,0,0,222,212,197,206,201,197,32,205,193,235,210,207,211,193,0,0,
    247,217,200,207,196,32,211,32,218,193,208,201,211,216,192,0,215,217,232,207,196,32,194,197,218,32,218,193,208,201,211,201,
    0,0,0,0,240,204,207,212,212,197,210,32,32,32,32,0,32,245,211,212,193,206,207,215,203,201,0,0,227,215,197,212,
    32,32,32,32,32,32,0,0,244,201,208,32,204,201,206,201,202,32,0,0,251,193,199,32,32,32,32,32,32,32,0,0,
    243,197,212,203,193,32,32,32,32,32,0,0,211,236,207,201,32,32,32,32,32,32,0,0,69,110,103,108,105,115,104,32,
    32,32,0,0,32,242,193,218,205,197,210,217,0,0,0,0,231,207,210,201,218,207,206,212,193,204,216,206,217,202,0,0,
    247,197,210,212,201,203,193,204,216,206,217,202,32,32,0,0,242,193,196,201,213,211,32,32,32,32,32,32,32,32,0,0,
    228,201,193,205,197,212,210,32,32,32,32,32,32,32,0,0,245,199,207,204,32,32,32,32,32,32,32,32,32,32,0,0,
    238,193,203,204,207,206,206,217,202,32,32,32,32,32,0,0,32,237,207,196,197,204,216,0,206,207,215,193,209,32,237,207,
    196,197,204,216,32,32,32,0,240,210,207,222,197,211,212,216,32,205,207,196,197,204,216,0,250,193,208,201,211,193,212,216,
    32,205,207,196,197,204,216,0,218,193,208,201,243,193,212,216,32,215,211,197,32,32,32,0,213,228,193,204,201,212,216,32,
    205,207,196,197,204,216,32,0,80,105,99,116,117,114,101,0,69,100,105,116,0,0,0,0,86,105,101,119,0,0,0,0,
    70,105,108,101,115,0,0,0,83,101,116,116,105,110,103,115,0,0,0,0,68,105,109,101,110,115,105,111,110,0,0,0,
    77,111,100,101,108,0,0,0,0,0,0,0,32,80,105,99,116,117,114,101,0,0,0,0,76,105,110,101,32,32,32,0,
    67,105,114,99,108,101,32,0,65,114,99,97,51,32,32,0,80,108,105,110,101,32,32,0,66,111,120,32,32,32,32,0,
    84,101,120,116,32,32,32,0,72,97,116,99,104,32,32,0,82,101,102,114,101,115,104,0,32,86,105,101,119,32,0,0,
    122,111,111,109,32,87,105,110,100,111,119,32,0,0,0,0,122,111,111,109,32,65,108,108,32,32,32,32,0,0,0,0,
    122,111,111,109,32,68,121,110,97,109,105,120,0,0,0,0,83,99,97,108,101,32,37,45,51,102,0,0,67,101,110,116,
    101,114,32,115,99,114,101,101,110,0,0,0,78,101,119,32,118,105,101,119,32,32,32,32,32,0,0,0,85,110,122,111,
    111,109,32,118,105,101,119,115,32,0,0,0,32,69,100,105,116,32,0,0,68,101,108,101,116,101,32,32,32,32,32,32,
    0,0,0,0,83,104,105,102,116,32,32,32,32,32,32,32,0,0,0,0,67,111,112,121,32,32,32,32,32,32,32,32,
    0,0,0,0,77,105,114,114,111,114,32,32,32,32,32,32,0,0,0,0,84,117,114,110,32,32,32,32,32,32,32,32,
    0,0,0,0,82,101,102,114,101,115,104,32,32,32,32,32,0,0,0,0,101,100,105,116,32,80,108,105,110,101,32,32,
    0,0,0,0,109,97,107,101,32,71,114,111,117,112,32,32,0,0,0,0,114,101,109,97,107,101,32,103,114,79,117,112,
    0,0,0,0,32,70,105,108,101,115,0,0,87,114,105,116,101,32,32,32,32,32,32,0,82,101,97,100,32,32,32,32,
    32,32,32,0,83,97,118,101,32,109,97,99,114,111,115,0,76,111,97,100,32,109,97,99,114,111,115,0,69,120,105,116,
    32,32,32,32,32,32,0,0,81,117,105,116,32,32,32,32,32,32,0,0,80,108,111,116,32,105,110,32,102,105,108,101,
    0,0,0,0,32,83,101,116,116,105,110,103,115,0,0,0,67,111,108,111,114,32,32,32,32,32,0,0,84,121,112,101,
    32,32,108,105,110,101,0,0,83,116,101,112,32,32,32,32,32,32,0,0,71,114,105,100,32,32,32,32,32,32,0,0,
    76,97,121,101,114,32,32,32,32,32,0,0,242,213,211,211,203,201,202,32,32,32,0,0,32,68,105,109,101,110,115,105,
    111,110,0,0,72,111,114,105,122,111,110,116,97,108,0,0,86,101,114,116,105,99,97,108,32,32,0,0,82,97,100,105,
    117,115,32,32,32,32,0,0,68,105,97,109,101,116,101,114,32,32,0,0,65,110,103,108,101,32,32,32,32,32,0,0,
    79,116,104,101,114,32,32,32,32,32,0,0,32,77,111,100,101,108,0,0,110,101,119,32,77,111,100,101,108,32,32,32,
    32,0,0,0,82,101,97,100,32,109,111,100,101,108,32,32,32,0,0,0,87,114,105,116,101,32,109,111,100,101,108,32,
    32,0,0,0,119,114,105,116,101,32,65,108,108,32,32,32,32,0,0,0,68,105,115,112,111,115,101,32,109,111,100,101,
    108,0,0,0,161,14,0,0,170,14,0,0,179,14,0,0,188,14,0,0,197,14,0,0,206,14,0,0,215,14,0,0,
    224,14,0,0,42,15,0,0,51,15,0,0,60,15,0,0,69,15,0,0,78,15,0,0,87,15,0,0,95,15,0,0,
    104,15,0,0,113,15,0,0,188,15,0,0,200,15,0,0,212,15,0,0,226,15,0,0,238,15,0,0,250,15,0,0,
    78,16,0,0,85,16,0,0,97,16,0,0,108,16,0,0,124,16,0,0,139,16,0,0,154,16,0,0,83,99,97,108,
    101,0,0,0,115,84,101,112,32,98,121,32,103,114,105,100,0,0,0,0,115,84,101,112,32,111,102,102,32,32,32,32,
    32,32,32,32,0,0,0,0,237,193,211,219,212,193,194,0,251,193,199,32,208,207,32,211,197,212,203,197,32,0,0,0,
    251,193,199,32,215,217,203,204,46,32,32,32,32,32,32,0,37,115,32,37,45,51,102,32,32,32,0,0,37,115,32,37,
    45,51,102,32,32,32,0,0,37,115,32,37,45,51,102,32,32,32,0,0,37,115,32,37,45,51,102,32,32,32,0,0,
    37,115,32,37,45,51,102,32,32,32,0,0,55,17,0,0,90,17,0,0,121,17,0,0,156,17,0,0,187,17,0,0,
    200,17,0,0,209,17,0,0,38,18,0,0,52,18,0,0,59,18,0,0,71,18,0,0,83,18,0,0,161,18,0,0,
    170,18,0,0,179,18,0,0,188,18,0,0,197,18,0,0,207,18,0,0,13,19,0,0,18,19,0,0,23,19,0,0,
    28,19,0,0,33,19,0,0,38,19,0,0,43,19,0,0,62,19,0,0,64,0,0,0,74,0,0,0,84,0,0,0,
    120,0,0,0,62,1,0,0,199,7,0,0,77,14,0,0,98,14,0,0,239,14,0,0,129,15,0,0,7,16,0,0,
    168,16,0,0,221,17,0,0,102,18,0,0,213,18,0,0,13,0,0,0,28,0,0,0);

  begin with Image do begin
    Name := 'bcad'; Path := Name+'.pas';
    Pool := 508; Procs := 16; Code := Procs;
    Multi := 1; Extra := 28;
    Globals := 31; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 132;
    Imports[1].Target := 184;
    Imports[2].Target := 186;
    Imports[3].Target := 190;
    Imports[4].Target := 192;
    Imports[5].Target := 187;
    Imports[6].Target := 191;
    Imports[7].Target := 188;
    Imports[8].Target := 182;
    Imports[9].Target := 183;
    Imports[10].Target := 185;
    Imports[11].Target := 36;
    Imports[12].Target := 67;
    Imports[13].Target := 68;
    Imports[14].Target := 134;
    Imports[15].Target := 189;
  end end;

procedure Run193(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64, B69, B73;
  var v1, v2: LongInt;
  begin
    case PC of
      64: goto B64;
      69: goto B69;
      73: goto B73;
    else D.Trap('invalid continuation') end;
  B64:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 69;
    D.Invoke(D.Target(1),62);
    Exit;
  B69:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 73;
    D.Invoke(D.Target(1),81);
    Exit;
  B73:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B74, B79, B83;
  var v1, v2: LongInt;
  begin
    case PC of
      74: goto B74;
      79: goto B79;
      83: goto B83;
    else D.Trap('invalid continuation') end;
  B74:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    PC := 79;
    D.Invoke(D.Target(1),80);
    Exit;
  B79:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 83;
    D.Invoke(D.Target(1),61);
    Exit;
  B83:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B84, B89, B94, B99, B101, B104, B109, B114, B119;
  var v1: LongInt;
  begin
    case PC of
      84: goto B84;
      89: goto B89;
      94: goto B94;
      99: goto B99;
      101: goto B101;
      104: goto B104;
      109: goto B109;
      114: goto B114;
      119: goto B119;
    else D.Trap('invalid continuation') end;
  B84:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 89;
    D.Invoke(D.Target(1),46);
    Exit;
  B89:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 94;
    D.Invoke(D.Target(1),46);
    Exit;
  B94:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 99;
    D.Invoke(D.Target(1),46);
    Exit;
  B99:
    v1 := D.Global(5);
    D.ResultWord(v1);
    begin D.Step(101); goto B101 end;
  B101:
    PC := 104;
    D.Invoke(D.Target(1),46);
    Exit;
  B104:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 109;
    D.Invoke(D.Target(1),46);
    Exit;
  B109:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 114;
    D.Invoke(D.Target(1),46);
    Exit;
  B114:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 119;
    D.Invoke(D.Target(1),67);
    Exit;
  B119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B120, B130, B144, B148, B149, B161, B188, B194, B201, B203, B206, B207, B209, B212, B217, B224, B230, B242, B248, B260, B266, B279, B285, B298, B304, B317;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      120: goto B120;
      130: goto B130;
      144: goto B144;
      148: goto B148;
      149: goto B149;
      161: goto B161;
      188: goto B188;
      194: goto B194;
      201: goto B201;
      203: goto B203;
      206: goto B206;
      207: goto B207;
      209: goto B209;
      212: goto B212;
      217: goto B217;
      224: goto B224;
      230: goto B230;
      242: goto B242;
      248: goto B248;
      260: goto B260;
      266: goto B266;
      279: goto B279;
      285: goto B285;
      298: goto B298;
      304: goto B304;
      317: goto B317;
    else D.Trap('invalid continuation') end;
  B120:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 130;
    D.Invoke(D.Target(1),82);
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(149); goto B149 end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(149); goto B149 end else begin D.Step(148); goto B148 end;
  B148:
    D.ReturnFrame();
    Exit;
  B149:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(10)] := v6;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 6;
    begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v4)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(161); goto B161 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 194;
    D.Invoke(D.Target(1),63);
    Exit;
  B194:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    begin D.Step(203); goto B203 end;
  B203:
    PC := 206;
    D.Invoke(D.Target(1),48);
    Exit;
  B206:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    begin D.Step(209); goto B209 end;
  B209:
    PC := 212;
    D.Invoke(D.Target(1),63);
    Exit;
  B212:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 224;
    D.Invoke(D.Target(1),48);
    Exit;
  B224:
    v1 := D.Words[D.Global(6)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 230;
    D.Invoke(D.Target(1),63);
    Exit;
  B230:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 242;
    D.Invoke(D.Target(1),48);
    Exit;
  B242:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 248;
    D.Invoke(D.Target(1),63);
    Exit;
  B248:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 260;
    D.Invoke(D.Target(1),48);
    Exit;
  B260:
    v1 := D.Words[D.Global(3)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 266;
    D.Invoke(D.Target(1),63);
    Exit;
  B266:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 279;
    D.Invoke(D.Target(1),48);
    Exit;
  B279:
    v1 := D.Words[D.Global(4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 285;
    D.Invoke(D.Target(1),63);
    Exit;
  B285:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 298;
    D.Invoke(D.Target(1),48);
    Exit;
  B298:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 304;
    D.Invoke(D.Target(1),63);
    Exit;
  B304:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 317;
    D.Invoke(D.Target(1),48);
    Exit;
  B317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B318, B336, B349, B362, B375, B388, B401, B414, B443, B453, B461, B469, B477, B485, B493, B501, B507, B511, B523, B554, B595, B610, B620, B633, B643, B656, B666, B679, B689, B702, B712, B725, B735, B748, B758, B771, B781, B822, B837, B847, B860, B870, B883, B893, B916, B926, B939, B949, B962, B972, B985, B995, B1036, B1051, B1061, B1074, B1084, B1097, B1107, B1120, B1130, B1143, B1153, B1166, B1176, B1190, B1200, B1213, B1223, B1237, B1247, B1288, B1303, B1313, B1326, B1336, B1349, B1359, B1372, B1382, B1395, B1405, B1419, B1429, B1442, B1452, B1494, B1509, B1519, B1532, B1542, B1555, B1565, B1578, B1588, B1601;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      318: goto B318;
      336: goto B336;
      349: goto B349;
      362: goto B362;
      375: goto B375;
      388: goto B388;
      401: goto B401;
      414: goto B414;
      443: goto B443;
      453: goto B453;
      461: goto B461;
      469: goto B469;
      477: goto B477;
      485: goto B485;
      493: goto B493;
      501: goto B501;
      507: goto B507;
      511: goto B511;
      523: goto B523;
      554: goto B554;
      595: goto B595;
      610: goto B610;
      620: goto B620;
      633: goto B633;
      643: goto B643;
      656: goto B656;
      666: goto B666;
      679: goto B679;
      689: goto B689;
      702: goto B702;
      712: goto B712;
      725: goto B725;
      735: goto B735;
      748: goto B748;
      758: goto B758;
      771: goto B771;
      781: goto B781;
      822: goto B822;
      837: goto B837;
      847: goto B847;
      860: goto B860;
      870: goto B870;
      883: goto B883;
      893: goto B893;
      916: goto B916;
      926: goto B926;
      939: goto B939;
      949: goto B949;
      962: goto B962;
      972: goto B972;
      985: goto B985;
      995: goto B995;
      1036: goto B1036;
      1051: goto B1051;
      1061: goto B1061;
      1074: goto B1074;
      1084: goto B1084;
      1097: goto B1097;
      1107: goto B1107;
      1120: goto B1120;
      1130: goto B1130;
      1143: goto B1143;
      1153: goto B1153;
      1166: goto B1166;
      1176: goto B1176;
      1190: goto B1190;
      1200: goto B1200;
      1213: goto B1213;
      1223: goto B1223;
      1237: goto B1237;
      1247: goto B1247;
      1288: goto B1288;
      1303: goto B1303;
      1313: goto B1313;
      1326: goto B1326;
      1336: goto B1336;
      1349: goto B1349;
      1359: goto B1359;
      1372: goto B1372;
      1382: goto B1382;
      1395: goto B1395;
      1405: goto B1405;
      1419: goto B1419;
      1429: goto B1429;
      1442: goto B1442;
      1452: goto B1452;
      1494: goto B1494;
      1509: goto B1509;
      1519: goto B1519;
      1532: goto B1532;
      1542: goto B1542;
      1555: goto B1555;
      1565: goto B1565;
      1578: goto B1578;
      1588: goto B1588;
      1601: goto B1601;
    else D.Trap('invalid continuation') end;
  B318:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 336;
    D.Invoke(D.Target(1),6);
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Pool()+5;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 349;
    D.Invoke(D.Target(1),6);
    Exit;
  B349:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Pool()+8;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 362;
    D.Invoke(D.Target(1),6);
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Pool()+10;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 375;
    D.Invoke(D.Target(1),6);
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 388;
    D.Invoke(D.Target(1),6);
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Pool()+15;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 401;
    D.Invoke(D.Target(1),6);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Pool()+17;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 414;
    D.Invoke(D.Target(1),6);
    Exit;
  B414:
    v1 := D.Reserve(5);
    v2 := D.Global(12);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Pool()+19;
    v7 := -(1);
    D.ResultWord(16);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 443;
    D.Invoke(D.Target(1),66);
    Exit;
  B443:
    D.Release(5);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(208);
    D.ResultWord(1);
    PC := 453;
    D.Invoke(D.Target(1),68);
    Exit;
  B453:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(201);
    D.ResultWord(1);
    PC := 461;
    D.Invoke(D.Target(1),68);
    Exit;
  B461:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(220);
    D.ResultWord(1);
    PC := 469;
    D.Invoke(D.Target(1),68);
    Exit;
  B469:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(198);
    D.ResultWord(1);
    PC := 477;
    D.Invoke(D.Target(1),68);
    Exit;
  B477:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(213);
    D.ResultWord(1);
    PC := 485;
    D.Invoke(D.Target(1),68);
    Exit;
  B485:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(210);
    D.ResultWord(1);
    PC := 493;
    D.Invoke(D.Target(1),68);
    Exit;
  B493:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(205);
    D.ResultWord(1);
    PC := 501;
    D.Invoke(D.Target(1),68);
    Exit;
  B501:
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 507;
    D.Invoke(D.Target(1),82);
    Exit;
  B507:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 6;
    begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 523;
    D.Invoke(D.Target(1),83);
    Exit;
  B523:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+23)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(Int64(v4)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(511); goto B511 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Reserve(7);
    v2 := D.Global(2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 8;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (9));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 100;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+20;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 595;
    D.Invoke(D.Target(1),45);
    Exit;
  B595:
    D.Release(7);
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+23;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 610;
    D.Invoke(D.Target(1),59);
    Exit;
  B610:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(208);
    D.ResultWord(1);
    PC := 620;
    D.Invoke(D.Target(1),47);
    Exit;
  B620:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+27;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 633;
    D.Invoke(D.Target(1),59);
    Exit;
  B633:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(207);
    D.ResultWord(1);
    PC := 643;
    D.Invoke(D.Target(1),47);
    Exit;
  B643:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+31;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 656;
    D.Invoke(D.Target(1),59);
    Exit;
  B656:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(196);
    D.ResultWord(1);
    PC := 666;
    D.Invoke(D.Target(1),47);
    Exit;
  B666:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+35;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 679;
    D.Invoke(D.Target(1),59);
    Exit;
  B679:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(204);
    D.ResultWord(1);
    PC := 689;
    D.Invoke(D.Target(1),47);
    Exit;
  B689:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+39;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 702;
    D.Invoke(D.Target(1),59);
    Exit;
  B702:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(199);
    D.ResultWord(1);
    PC := 712;
    D.Invoke(D.Target(1),47);
    Exit;
  B712:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+43;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 725;
    D.Invoke(D.Target(1),59);
    Exit;
  B725:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(212);
    D.ResultWord(1);
    PC := 735;
    D.Invoke(D.Target(1),47);
    Exit;
  B735:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+47;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 748;
    D.Invoke(D.Target(1),59);
    Exit;
  B748:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(219);
    D.ResultWord(1);
    PC := 758;
    D.Invoke(D.Target(1),47);
    Exit;
  B758:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+51;
    v3 := -(1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 771;
    D.Invoke(D.Target(1),59);
    Exit;
  B771:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(210);
    D.ResultWord(1);
    PC := 781;
    D.Invoke(D.Target(1),47);
    Exit;
  B781:
    v1 := D.Reserve(7);
    v2 := D.Global(6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 7;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 120;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+55;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 822;
    D.Invoke(D.Target(1),45);
    Exit;
  B822:
    D.Release(7);
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+57;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 837;
    D.Invoke(D.Target(1),59);
    Exit;
  B837:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(207);
    D.ResultWord(1);
    PC := 847;
    D.Invoke(D.Target(1),47);
    Exit;
  B847:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+61;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 860;
    D.Invoke(D.Target(1),59);
    Exit;
  B860:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(208);
    D.ResultWord(1);
    PC := 870;
    D.Invoke(D.Target(1),47);
    Exit;
  B870:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+65;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 883;
    D.Invoke(D.Target(1),59);
    Exit;
  B883:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(203);
    D.ResultWord(1);
    PC := 893;
    D.Invoke(D.Target(1),47);
    Exit;
  B893:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+69;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(8),14);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 916;
    D.Invoke(D.Target(1),59);
    Exit;
  B916:
    D.Release(2);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(205);
    D.ResultWord(1);
    PC := 926;
    D.Invoke(D.Target(1),47);
    Exit;
  B926:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+73;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 939;
    D.Invoke(D.Target(1),59);
    Exit;
  B939:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(195);
    D.ResultWord(1);
    PC := 949;
    D.Invoke(D.Target(1),47);
    Exit;
  B949:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+77;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 962;
    D.Invoke(D.Target(1),59);
    Exit;
  B962:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(215);
    D.ResultWord(1);
    PC := 972;
    D.Invoke(D.Target(1),47);
    Exit;
  B972:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+81;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 985;
    D.Invoke(D.Target(1),59);
    Exit;
  B985:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(213);
    D.ResultWord(1);
    PC := 995;
    D.Invoke(D.Target(1),47);
    Exit;
  B995:
    v1 := D.Reserve(7);
    v2 := D.Global(5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 9;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (10));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 140;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+85;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 1036;
    D.Invoke(D.Target(1),45);
    Exit;
  B1036:
    D.Release(7);
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+88;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1051;
    D.Invoke(D.Target(1),59);
    Exit;
  B1051:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(213);
    D.ResultWord(1);
    PC := 1061;
    D.Invoke(D.Target(1),47);
    Exit;
  B1061:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+92;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1074;
    D.Invoke(D.Target(1),59);
    Exit;
  B1074:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(211);
    D.ResultWord(1);
    PC := 1084;
    D.Invoke(D.Target(1),47);
    Exit;
  B1084:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+96;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1097;
    D.Invoke(D.Target(1),59);
    Exit;
  B1097:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(203);
    D.ResultWord(1);
    PC := 1107;
    D.Invoke(D.Target(1),47);
    Exit;
  B1107:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+100;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1120;
    D.Invoke(D.Target(1),59);
    Exit;
  B1120:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(218);
    D.ResultWord(1);
    PC := 1130;
    D.Invoke(D.Target(1),47);
    Exit;
  B1130:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+104;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1143;
    D.Invoke(D.Target(1),59);
    Exit;
  B1143:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(208);
    D.ResultWord(1);
    PC := 1153;
    D.Invoke(D.Target(1),47);
    Exit;
  B1153:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+108;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1166;
    D.Invoke(D.Target(1),59);
    Exit;
  B1166:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(210);
    D.ResultWord(1);
    PC := 1176;
    D.Invoke(D.Target(1),47);
    Exit;
  B1176:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+112;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1190;
    D.Invoke(D.Target(1),59);
    Exit;
  B1190:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(204);
    D.ResultWord(1);
    PC := 1200;
    D.Invoke(D.Target(1),47);
    Exit;
  B1200:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+117;
    v3 := -(1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1213;
    D.Invoke(D.Target(1),59);
    Exit;
  B1213:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(199);
    D.ResultWord(1);
    PC := 1223;
    D.Invoke(D.Target(1),47);
    Exit;
  B1223:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+121;
    v3 := -(1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1237;
    D.Invoke(D.Target(1),59);
    Exit;
  B1237:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(194);
    D.ResultWord(1);
    PC := 1247;
    D.Invoke(D.Target(1),47);
    Exit;
  B1247:
    v1 := D.Reserve(7);
    v2 := D.Global(7);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 7;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 120;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+126;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 1288;
    D.Invoke(D.Target(1),45);
    Exit;
  B1288:
    D.Release(7);
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+128;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1303;
    D.Invoke(D.Target(1),59);
    Exit;
  B1303:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(218);
    D.ResultWord(1);
    PC := 1313;
    D.Invoke(D.Target(1),47);
    Exit;
  B1313:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+132;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1326;
    D.Invoke(D.Target(1),59);
    Exit;
  B1326:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(222);
    D.ResultWord(1);
    PC := 1336;
    D.Invoke(D.Target(1),47);
    Exit;
  B1336:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+136;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1349;
    D.Invoke(D.Target(1),59);
    Exit;
  B1349:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(205);
    D.ResultWord(1);
    PC := 1359;
    D.Invoke(D.Target(1),47);
    Exit;
  B1359:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+140;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1372;
    D.Invoke(D.Target(1),59);
    Exit;
  B1372:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(203);
    D.ResultWord(1);
    PC := 1382;
    D.Invoke(D.Target(1),47);
    Exit;
  B1382:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+144;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1395;
    D.Invoke(D.Target(1),59);
    Exit;
  B1395:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(215);
    D.ResultWord(1);
    PC := 1405;
    D.Invoke(D.Target(1),47);
    Exit;
  B1405:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+148;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1419;
    D.Invoke(D.Target(1),59);
    Exit;
  B1419:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(200);
    D.ResultWord(1);
    PC := 1429;
    D.Invoke(D.Target(1),47);
    Exit;
  B1429:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+153;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1442;
    D.Invoke(D.Target(1),59);
    Exit;
  B1442:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(208);
    D.ResultWord(1);
    PC := 1452;
    D.Invoke(D.Target(1),47);
    Exit;
  B1452:
    v1 := D.Reserve(7);
    v2 := D.Global(3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (7));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 95;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+156;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 1494;
    D.Invoke(D.Target(1),45);
    Exit;
  B1494:
    D.Release(7);
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+159;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1509;
    D.Invoke(D.Target(1),59);
    Exit;
  B1509:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(195);
    D.ResultWord(1);
    PC := 1519;
    D.Invoke(D.Target(1),47);
    Exit;
  B1519:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+162;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1532;
    D.Invoke(D.Target(1),59);
    Exit;
  B1532:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(212);
    D.ResultWord(1);
    PC := 1542;
    D.Invoke(D.Target(1),47);
    Exit;
  B1542:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+165;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1555;
    D.Invoke(D.Target(1),59);
    Exit;
  B1555:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(219);
    D.ResultWord(1);
    PC := 1565;
    D.Invoke(D.Target(1),47);
    Exit;
  B1565:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+168;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1578;
    D.Invoke(D.Target(1),59);
    Exit;
  B1578:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(211);
    D.ResultWord(1);
    PC := 1588;
    D.Invoke(D.Target(1),47);
    Exit;
  B1588:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+171;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1601;
    D.Invoke(D.Target(1),59);
    Exit;
  B1601:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(204);
    D.ResultWord(1);
    PC := 1611;
    D.Invoke(D.Target(1),47);
    Exit;
  end;
  procedure Routine5_1;
  label B1611, B1624, B1634, B1676, B1691, B1701, B1714, B1724, B1737, B1747, B1760, B1770, B1783, B1793, B1806, B1816, B1821, B1826, B1831, B1873, B1888, B1898, B1911, B1921, B1934, B1944, B1957, B1967, B1980, B1990;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1624: goto B1624;
      1634: goto B1634;
      1676: goto B1676;
      1691: goto B1691;
      1701: goto B1701;
      1714: goto B1714;
      1724: goto B1724;
      1737: goto B1737;
      1747: goto B1747;
      1760: goto B1760;
      1770: goto B1770;
      1783: goto B1783;
      1793: goto B1793;
      1806: goto B1806;
      1816: goto B1816;
      1821: goto B1821;
      1826: goto B1826;
      1831: goto B1831;
      1873: goto B1873;
      1888: goto B1888;
      1898: goto B1898;
      1911: goto B1911;
      1921: goto B1921;
      1934: goto B1934;
      1944: goto B1944;
      1957: goto B1957;
      1967: goto B1967;
      1980: goto B1980;
      1990: goto B1990;
    else D.Trap('invalid continuation') end;
  B1611:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+174;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1624;
    D.Invoke(D.Target(1),59);
    Exit;
  B1624:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(101);
    D.ResultWord(1);
    PC := 1634;
    D.Invoke(D.Target(1),47);
    Exit;
  B1634:
    v1 := D.Reserve(7);
    v2 := D.Global(4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (7));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 125;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+177;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 1676;
    D.Invoke(D.Target(1),45);
    Exit;
  B1676:
    D.Release(7);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+180;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1691;
    D.Invoke(D.Target(1),59);
    Exit;
  B1691:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(199);
    D.ResultWord(1);
    PC := 1701;
    D.Invoke(D.Target(1),47);
    Exit;
  B1701:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+184;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1714;
    D.Invoke(D.Target(1),59);
    Exit;
  B1714:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(215);
    D.ResultWord(1);
    PC := 1724;
    D.Invoke(D.Target(1),47);
    Exit;
  B1724:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+188;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1737;
    D.Invoke(D.Target(1),59);
    Exit;
  B1737:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(210);
    D.ResultWord(1);
    PC := 1747;
    D.Invoke(D.Target(1),47);
    Exit;
  B1747:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+192;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1760;
    D.Invoke(D.Target(1),59);
    Exit;
  B1760:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(196);
    D.ResultWord(1);
    PC := 1770;
    D.Invoke(D.Target(1),47);
    Exit;
  B1770:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+196;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1783;
    D.Invoke(D.Target(1),59);
    Exit;
  B1783:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(213);
    D.ResultWord(1);
    PC := 1793;
    D.Invoke(D.Target(1),47);
    Exit;
  B1793:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+200;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1806;
    D.Invoke(D.Target(1),59);
    Exit;
  B1806:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(206);
    D.ResultWord(1);
    PC := 1816;
    D.Invoke(D.Target(1),47);
    Exit;
  B1816:
    begin D.Step(1821); goto B1821 end;
  B1821:
    begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1831;
    D.Invoke(D.Target(1),57);
    Exit;
  B1831:
    v1 := D.Reserve(7);
    v2 := D.Global(8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 5;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (6));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 115;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+204;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 1873;
    D.Invoke(D.Target(1),45);
    Exit;
  B1873:
    D.Release(7);
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+206;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1888;
    D.Invoke(D.Target(1),59);
    Exit;
  B1888:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(205);
    D.ResultWord(1);
    PC := 1898;
    D.Invoke(D.Target(1),47);
    Exit;
  B1898:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+210;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1911;
    D.Invoke(D.Target(1),59);
    Exit;
  B1911:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(208);
    D.ResultWord(1);
    PC := 1921;
    D.Invoke(D.Target(1),47);
    Exit;
  B1921:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+214;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1934;
    D.Invoke(D.Target(1),59);
    Exit;
  B1934:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(218);
    D.ResultWord(1);
    PC := 1944;
    D.Invoke(D.Target(1),47);
    Exit;
  B1944:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+218;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1957;
    D.Invoke(D.Target(1),59);
    Exit;
  B1957:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(211);
    D.ResultWord(1);
    PC := 1967;
    D.Invoke(D.Target(1),47);
    Exit;
  B1967:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+222;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1980;
    D.Invoke(D.Target(1),59);
    Exit;
  B1980:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(196);
    D.ResultWord(1);
    PC := 1990;
    D.Invoke(D.Target(1),47);
    Exit;
  B1990:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1991, B2009, B2022, B2035, B2048, B2061, B2074, B2087, B2116, B2126, B2134, B2142, B2150, B2158, B2166, B2174, B2180, B2184, B2196, B2227, B2268, B2283, B2293, B2306, B2316, B2329, B2339, B2352, B2362, B2375, B2385, B2398, B2408, B2421, B2431, B2444, B2454, B2495, B2510, B2520, B2533, B2543, B2556, B2566, B2589, B2599, B2612, B2622, B2635, B2645, B2658, B2668, B2709, B2724, B2734, B2747, B2757, B2770, B2780, B2793, B2803, B2816, B2826, B2839, B2849, B2862, B2872, B2885, B2895, B2908, B2918, B2959, B2974, B2984, B2997, B3007, B3020, B3030, B3043, B3053, B3066, B3076, B3089, B3099, B3112, B3122, B3164, B3179, B3189, B3202, B3212, B3225, B3235, B3248, B3258, B3271;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1991: goto B1991;
      2009: goto B2009;
      2022: goto B2022;
      2035: goto B2035;
      2048: goto B2048;
      2061: goto B2061;
      2074: goto B2074;
      2087: goto B2087;
      2116: goto B2116;
      2126: goto B2126;
      2134: goto B2134;
      2142: goto B2142;
      2150: goto B2150;
      2158: goto B2158;
      2166: goto B2166;
      2174: goto B2174;
      2180: goto B2180;
      2184: goto B2184;
      2196: goto B2196;
      2227: goto B2227;
      2268: goto B2268;
      2283: goto B2283;
      2293: goto B2293;
      2306: goto B2306;
      2316: goto B2316;
      2329: goto B2329;
      2339: goto B2339;
      2352: goto B2352;
      2362: goto B2362;
      2375: goto B2375;
      2385: goto B2385;
      2398: goto B2398;
      2408: goto B2408;
      2421: goto B2421;
      2431: goto B2431;
      2444: goto B2444;
      2454: goto B2454;
      2495: goto B2495;
      2510: goto B2510;
      2520: goto B2520;
      2533: goto B2533;
      2543: goto B2543;
      2556: goto B2556;
      2566: goto B2566;
      2589: goto B2589;
      2599: goto B2599;
      2612: goto B2612;
      2622: goto B2622;
      2635: goto B2635;
      2645: goto B2645;
      2658: goto B2658;
      2668: goto B2668;
      2709: goto B2709;
      2724: goto B2724;
      2734: goto B2734;
      2747: goto B2747;
      2757: goto B2757;
      2770: goto B2770;
      2780: goto B2780;
      2793: goto B2793;
      2803: goto B2803;
      2816: goto B2816;
      2826: goto B2826;
      2839: goto B2839;
      2849: goto B2849;
      2862: goto B2862;
      2872: goto B2872;
      2885: goto B2885;
      2895: goto B2895;
      2908: goto B2908;
      2918: goto B2918;
      2959: goto B2959;
      2974: goto B2974;
      2984: goto B2984;
      2997: goto B2997;
      3007: goto B3007;
      3020: goto B3020;
      3030: goto B3030;
      3043: goto B3043;
      3053: goto B3053;
      3066: goto B3066;
      3076: goto B3076;
      3089: goto B3089;
      3099: goto B3099;
      3112: goto B3112;
      3122: goto B3122;
      3164: goto B3164;
      3179: goto B3179;
      3189: goto B3189;
      3202: goto B3202;
      3212: goto B3212;
      3225: goto B3225;
      3235: goto B3235;
      3248: goto B3248;
      3258: goto B3258;
      3271: goto B3271;
    else D.Trap('invalid continuation') end;
  B1991:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+226;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2009;
    D.Invoke(D.Target(1),6);
    Exit;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Pool()+228;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2022;
    D.Invoke(D.Target(1),6);
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Pool()+230;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2035;
    D.Invoke(D.Target(1),6);
    Exit;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Pool()+232;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2048;
    D.Invoke(D.Target(1),6);
    Exit;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Pool()+234;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2061;
    D.Invoke(D.Target(1),6);
    Exit;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Pool()+237;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2074;
    D.Invoke(D.Target(1),6);
    Exit;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Pool()+240;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2087;
    D.Invoke(D.Target(1),6);
    Exit;
  B2087:
    v1 := D.Reserve(5);
    v2 := D.Global(12);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Pool()+242;
    v7 := -(1);
    D.ResultWord(16);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 2116;
    D.Invoke(D.Target(1),66);
    Exit;
  B2116:
    D.Release(5);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(112);
    D.ResultWord(1);
    PC := 2126;
    D.Invoke(D.Target(1),68);
    Exit;
  B2126:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(101);
    D.ResultWord(1);
    PC := 2134;
    D.Invoke(D.Target(1),68);
    Exit;
  B2134:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(118);
    D.ResultWord(1);
    PC := 2142;
    D.Invoke(D.Target(1),68);
    Exit;
  B2142:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(102);
    D.ResultWord(1);
    PC := 2150;
    D.Invoke(D.Target(1),68);
    Exit;
  B2150:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 2158;
    D.Invoke(D.Target(1),68);
    Exit;
  B2158:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 2166;
    D.Invoke(D.Target(1),68);
    Exit;
  B2166:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(109);
    D.ResultWord(1);
    PC := 2174;
    D.Invoke(D.Target(1),68);
    Exit;
  B2174:
    v1 := D.Words[D.Global(12)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2180;
    D.Invoke(D.Target(1),82);
    Exit;
  B2180:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 6;
    begin D.Step(2184); goto B2184 end;
  B2184:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2196;
    D.Invoke(D.Target(1),83);
    Exit;
  B2196:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+23)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(Int64(v4)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2227); goto B2227 end;
  B2227:
    v1 := D.Reserve(7);
    v2 := D.Global(2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 8;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (9));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 80;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+243;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 2268;
    D.Invoke(D.Target(1),45);
    Exit;
  B2268:
    D.Release(7);
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+246;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2283;
    D.Invoke(D.Target(1),59);
    Exit;
  B2283:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(108);
    D.ResultWord(1);
    PC := 2293;
    D.Invoke(D.Target(1),47);
    Exit;
  B2293:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+248;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2306;
    D.Invoke(D.Target(1),59);
    Exit;
  B2306:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(99);
    D.ResultWord(1);
    PC := 2316;
    D.Invoke(D.Target(1),47);
    Exit;
  B2316:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+250;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2329;
    D.Invoke(D.Target(1),59);
    Exit;
  B2329:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 2339;
    D.Invoke(D.Target(1),47);
    Exit;
  B2339:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+252;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2352;
    D.Invoke(D.Target(1),59);
    Exit;
  B2352:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(112);
    D.ResultWord(1);
    PC := 2362;
    D.Invoke(D.Target(1),47);
    Exit;
  B2362:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+254;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2375;
    D.Invoke(D.Target(1),59);
    Exit;
  B2375:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(98);
    D.ResultWord(1);
    PC := 2385;
    D.Invoke(D.Target(1),47);
    Exit;
  B2385:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+256;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2398;
    D.Invoke(D.Target(1),59);
    Exit;
  B2398:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(116);
    D.ResultWord(1);
    PC := 2408;
    D.Invoke(D.Target(1),47);
    Exit;
  B2408:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+258;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2421;
    D.Invoke(D.Target(1),59);
    Exit;
  B2421:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(104);
    D.ResultWord(1);
    PC := 2431;
    D.Invoke(D.Target(1),47);
    Exit;
  B2431:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Pool()+260;
    v3 := -(1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2444;
    D.Invoke(D.Target(1),59);
    Exit;
  B2444:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 2454;
    D.Invoke(D.Target(1),47);
    Exit;
  B2454:
    v1 := D.Reserve(7);
    v2 := D.Global(6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 7;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 100;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+262;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 2495;
    D.Invoke(D.Target(1),45);
    Exit;
  B2495:
    D.Release(7);
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+264;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2510;
    D.Invoke(D.Target(1),59);
    Exit;
  B2510:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 2520;
    D.Invoke(D.Target(1),47);
    Exit;
  B2520:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+268;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2533;
    D.Invoke(D.Target(1),59);
    Exit;
  B2533:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 2543;
    D.Invoke(D.Target(1),47);
    Exit;
  B2543:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+272;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2556;
    D.Invoke(D.Target(1),59);
    Exit;
  B2556:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 2566;
    D.Invoke(D.Target(1),47);
    Exit;
  B2566:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+276;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.ExternalWord(D.Target(8),14);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2589;
    D.Invoke(D.Target(1),59);
    Exit;
  B2589:
    D.Release(2);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 2599;
    D.Invoke(D.Target(1),47);
    Exit;
  B2599:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+279;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2612;
    D.Invoke(D.Target(1),59);
    Exit;
  B2612:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(99);
    D.ResultWord(1);
    PC := 2622;
    D.Invoke(D.Target(1),47);
    Exit;
  B2622:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+283;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2635;
    D.Invoke(D.Target(1),59);
    Exit;
  B2635:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(110);
    D.ResultWord(1);
    PC := 2645;
    D.Invoke(D.Target(1),47);
    Exit;
  B2645:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Pool()+287;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2658;
    D.Invoke(D.Target(1),59);
    Exit;
  B2658:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(117);
    D.ResultWord(1);
    PC := 2668;
    D.Invoke(D.Target(1),47);
    Exit;
  B2668:
    v1 := D.Reserve(7);
    v2 := D.Global(5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 9;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (10));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 90;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+291;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 2709;
    D.Invoke(D.Target(1),45);
    Exit;
  B2709:
    D.Release(7);
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+293;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2724;
    D.Invoke(D.Target(1),59);
    Exit;
  B2724:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 2734;
    D.Invoke(D.Target(1),47);
    Exit;
  B2734:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+297;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2747;
    D.Invoke(D.Target(1),59);
    Exit;
  B2747:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 2757;
    D.Invoke(D.Target(1),47);
    Exit;
  B2757:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+301;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2770;
    D.Invoke(D.Target(1),59);
    Exit;
  B2770:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(99);
    D.ResultWord(1);
    PC := 2780;
    D.Invoke(D.Target(1),47);
    Exit;
  B2780:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+305;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2793;
    D.Invoke(D.Target(1),59);
    Exit;
  B2793:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(109);
    D.ResultWord(1);
    PC := 2803;
    D.Invoke(D.Target(1),47);
    Exit;
  B2803:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+309;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2816;
    D.Invoke(D.Target(1),59);
    Exit;
  B2816:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(116);
    D.ResultWord(1);
    PC := 2826;
    D.Invoke(D.Target(1),47);
    Exit;
  B2826:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+313;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2839;
    D.Invoke(D.Target(1),59);
    Exit;
  B2839:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 2849;
    D.Invoke(D.Target(1),47);
    Exit;
  B2849:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+317;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2862;
    D.Invoke(D.Target(1),59);
    Exit;
  B2862:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(112);
    D.ResultWord(1);
    PC := 2872;
    D.Invoke(D.Target(1),47);
    Exit;
  B2872:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+321;
    v3 := -(1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2885;
    D.Invoke(D.Target(1),59);
    Exit;
  B2885:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(103);
    D.ResultWord(1);
    PC := 2895;
    D.Invoke(D.Target(1),47);
    Exit;
  B2895:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+325;
    v3 := -(1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2908;
    D.Invoke(D.Target(1),59);
    Exit;
  B2908:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(111);
    D.ResultWord(1);
    PC := 2918;
    D.Invoke(D.Target(1),47);
    Exit;
  B2918:
    v1 := D.Reserve(7);
    v2 := D.Global(7);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 7;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 90;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+329;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 2959;
    D.Invoke(D.Target(1),45);
    Exit;
  B2959:
    D.Release(7);
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+331;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2974;
    D.Invoke(D.Target(1),59);
    Exit;
  B2974:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 2984;
    D.Invoke(D.Target(1),47);
    Exit;
  B2984:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+334;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2997;
    D.Invoke(D.Target(1),59);
    Exit;
  B2997:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 3007;
    D.Invoke(D.Target(1),47);
    Exit;
  B3007:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+337;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3020;
    D.Invoke(D.Target(1),59);
    Exit;
  B3020:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(109);
    D.ResultWord(1);
    PC := 3030;
    D.Invoke(D.Target(1),47);
    Exit;
  B3030:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+340;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3043;
    D.Invoke(D.Target(1),59);
    Exit;
  B3043:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(108);
    D.ResultWord(1);
    PC := 3053;
    D.Invoke(D.Target(1),47);
    Exit;
  B3053:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+343;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3066;
    D.Invoke(D.Target(1),59);
    Exit;
  B3066:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(101);
    D.ResultWord(1);
    PC := 3076;
    D.Invoke(D.Target(1),47);
    Exit;
  B3076:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+346;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3089;
    D.Invoke(D.Target(1),59);
    Exit;
  B3089:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(113);
    D.ResultWord(1);
    PC := 3099;
    D.Invoke(D.Target(1),47);
    Exit;
  B3099:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Pool()+349;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3112;
    D.Invoke(D.Target(1),59);
    Exit;
  B3112:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(112);
    D.ResultWord(1);
    PC := 3122;
    D.Invoke(D.Target(1),47);
    Exit;
  B3122:
    v1 := D.Reserve(7);
    v2 := D.Global(3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (7));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 80;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+353;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 3164;
    D.Invoke(D.Target(1),45);
    Exit;
  B3164:
    D.Release(7);
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+356;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3179;
    D.Invoke(D.Target(1),59);
    Exit;
  B3179:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(99);
    D.ResultWord(1);
    PC := 3189;
    D.Invoke(D.Target(1),47);
    Exit;
  B3189:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+359;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3202;
    D.Invoke(D.Target(1),59);
    Exit;
  B3202:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(116);
    D.ResultWord(1);
    PC := 3212;
    D.Invoke(D.Target(1),47);
    Exit;
  B3212:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+362;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3225;
    D.Invoke(D.Target(1),59);
    Exit;
  B3225:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 3235;
    D.Invoke(D.Target(1),47);
    Exit;
  B3235:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+365;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3248;
    D.Invoke(D.Target(1),59);
    Exit;
  B3248:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(103);
    D.ResultWord(1);
    PC := 3258;
    D.Invoke(D.Target(1),47);
    Exit;
  B3258:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+368;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3271;
    D.Invoke(D.Target(1),59);
    Exit;
  B3271:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(108);
    D.ResultWord(1);
    PC := 3281;
    D.Invoke(D.Target(1),47);
    Exit;
  end;
  procedure Routine6_1;
  label B3281, B3294, B3304, B3346, B3361, B3371, B3384, B3394, B3407, B3417, B3430, B3440, B3453, B3463, B3476, B3486, B3491, B3496, B3501, B3543, B3558, B3568, B3581, B3591, B3604, B3614, B3627, B3637, B3650, B3660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3281: goto B3281;
      3294: goto B3294;
      3304: goto B3304;
      3346: goto B3346;
      3361: goto B3361;
      3371: goto B3371;
      3384: goto B3384;
      3394: goto B3394;
      3407: goto B3407;
      3417: goto B3417;
      3430: goto B3430;
      3440: goto B3440;
      3453: goto B3453;
      3463: goto B3463;
      3476: goto B3476;
      3486: goto B3486;
      3491: goto B3491;
      3496: goto B3496;
      3501: goto B3501;
      3543: goto B3543;
      3558: goto B3558;
      3568: goto B3568;
      3581: goto B3581;
      3591: goto B3591;
      3604: goto B3604;
      3614: goto B3614;
      3627: goto B3627;
      3637: goto B3637;
      3650: goto B3650;
      3660: goto B3660;
    else D.Trap('invalid continuation') end;
  B3281:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Pool()+371;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3294;
    D.Invoke(D.Target(1),59);
    Exit;
  B3294:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(210);
    D.ResultWord(1);
    PC := 3304;
    D.Invoke(D.Target(1),47);
    Exit;
  B3304:
    v1 := D.Reserve(7);
    v2 := D.Global(4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (7));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 85;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+374;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 3346;
    D.Invoke(D.Target(1),45);
    Exit;
  B3346:
    D.Release(7);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+377;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3361;
    D.Invoke(D.Target(1),59);
    Exit;
  B3361:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(104);
    D.ResultWord(1);
    PC := 3371;
    D.Invoke(D.Target(1),47);
    Exit;
  B3371:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+380;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3384;
    D.Invoke(D.Target(1),59);
    Exit;
  B3384:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(118);
    D.ResultWord(1);
    PC := 3394;
    D.Invoke(D.Target(1),47);
    Exit;
  B3394:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+383;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3407;
    D.Invoke(D.Target(1),59);
    Exit;
  B3407:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 3417;
    D.Invoke(D.Target(1),47);
    Exit;
  B3417:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+386;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3430;
    D.Invoke(D.Target(1),59);
    Exit;
  B3430:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 3440;
    D.Invoke(D.Target(1),47);
    Exit;
  B3440:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+389;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3453;
    D.Invoke(D.Target(1),59);
    Exit;
  B3453:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 3463;
    D.Invoke(D.Target(1),47);
    Exit;
  B3463:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Pool()+392;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3476;
    D.Invoke(D.Target(1),59);
    Exit;
  B3476:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(111);
    D.ResultWord(1);
    PC := 3486;
    D.Invoke(D.Target(1),47);
    Exit;
  B3486:
    begin D.Step(3491); goto B3491 end;
  B3491:
    begin D.Step(3496); goto B3496 end;
  B3496:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3501;
    D.Invoke(D.Target(1),57);
    Exit;
  B3501:
    v1 := D.Reserve(7);
    v2 := D.Global(8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 5;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(Int64(v6) * (6));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    D.Words[D.Check(Int64(v1)+5)] := 95;
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+6)] := v9;
    v10 := D.Pool()+395;
    v11 := -(1);
    D.ResultWord(17);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 3543;
    D.Invoke(D.Target(1),45);
    Exit;
  B3543:
    D.Release(7);
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+397;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3558;
    D.Invoke(D.Target(1),59);
    Exit;
  B3558:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(109);
    D.ResultWord(1);
    PC := 3568;
    D.Invoke(D.Target(1),47);
    Exit;
  B3568:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+401;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3581;
    D.Invoke(D.Target(1),59);
    Exit;
  B3581:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 3591;
    D.Invoke(D.Target(1),47);
    Exit;
  B3591:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+405;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3604;
    D.Invoke(D.Target(1),59);
    Exit;
  B3604:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 3614;
    D.Invoke(D.Target(1),47);
    Exit;
  B3614:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+409;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3627;
    D.Invoke(D.Target(1),59);
    Exit;
  B3627:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 3637;
    D.Invoke(D.Target(1),47);
    Exit;
  B3637:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+413;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3650;
    D.Invoke(D.Target(1),59);
    Exit;
  B3650:
    D.Release(1);
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 3660;
    D.Invoke(D.Target(1),47);
    Exit;
  B3660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3661, B3666, B3667, B3669, B3670, B3674;
  var v1, v2: LongInt;
  begin
    case PC of
      3661: goto B3661;
      3666: goto B3666;
      3667: goto B3667;
      3669: goto B3669;
      3670: goto B3670;
      3674: goto B3674;
    else D.Trap('invalid continuation') end;
  B3661:
    v1 := D.ExternalWord(D.Target(8),13);
    if v1=0 then begin D.Step(3669); goto B3669 end else begin D.Step(3666); goto B3666 end;
  B3666:
    PC := 3667;
    D.Enter(5,D.Frame^);
    Exit;
  B3667:
    begin D.Step(3670); goto B3670 end;
  B3669:
    PC := 3670;
    D.Enter(6,D.Frame^);
    Exit;
  B3670:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 3674;
    D.Invoke(D.Target(1),70);
    Exit;
  B3674:
    v1 := D.ExternalWord(D.Target(8),13);
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(8),13)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3682, B3693, B3697, B3700, B3701, B3705, B3708, B3720, B3728, B3732, B3733, B3737, B3742, B3745, B3747, B3750, B3752, B3754, B3756, B3759, B3761, B3763, B3765, B3768, B3770, B3772, B3774, B3777, B3779, B3781, B3783, B3786, B3788, B3790, B3792, B3795, B3797, B3799, B3801, B3804, B3806, B3808, B3814, B3816, B3817, B3821;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3682: goto B3682;
      3693: goto B3693;
      3697: goto B3697;
      3700: goto B3700;
      3701: goto B3701;
      3705: goto B3705;
      3708: goto B3708;
      3720: goto B3720;
      3728: goto B3728;
      3732: goto B3732;
      3733: goto B3733;
      3737: goto B3737;
      3742: goto B3742;
      3745: goto B3745;
      3747: goto B3747;
      3750: goto B3750;
      3752: goto B3752;
      3754: goto B3754;
      3756: goto B3756;
      3759: goto B3759;
      3761: goto B3761;
      3763: goto B3763;
      3765: goto B3765;
      3768: goto B3768;
      3770: goto B3770;
      3772: goto B3772;
      3774: goto B3774;
      3777: goto B3777;
      3779: goto B3779;
      3781: goto B3781;
      3783: goto B3783;
      3786: goto B3786;
      3788: goto B3788;
      3790: goto B3790;
      3792: goto B3792;
      3795: goto B3795;
      3797: goto B3797;
      3799: goto B3799;
      3801: goto B3801;
      3804: goto B3804;
      3806: goto B3806;
      3808: goto B3808;
      3814: goto B3814;
      3816: goto B3816;
      3817: goto B3817;
      3821: goto B3821;
    else D.Trap('invalid continuation') end;
  B3682:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+417;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v3);
    PC := 3693;
    D.Invoke(D.Target(1),49);
    Exit;
  B3693:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3697;
    D.Invoke(D.Target(1),51);
    Exit;
  B3697:
    PC := 3700;
    D.Invoke(D.Target(8),65);
    Exit;
  B3700:
    PC := 3701;
    D.Enter(4,D.Frame^);
    Exit;
  B3701:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3705;
    D.Invoke(D.Target(1),52);
    Exit;
  B3705:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3733); goto B3733 end else begin D.Step(3708); goto B3708 end;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3720;
    D.Invoke(D.Target(1),74);
    Exit;
  B3720:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3728;
    D.Invoke(D.Target(1),75);
    Exit;
  B3728:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3732;
    D.Invoke(D.Target(1),50);
    Exit;
  B3732:
    D.ReturnFrame();
    Exit;
  B3733:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3737;
    D.Invoke(D.Target(1),56);
    Exit;
  B3737:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3816); goto B3816 end else begin D.Step(3742); goto B3742 end;
  B3742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3745:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3747;
    D.Enter(1,D.Frame^);
    Exit;
  B3747:
    PC := 3750;
    D.Invoke(D.Target(6),1);
    Exit;
  B3750:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3752;
    D.Enter(2,D.Frame^);
    Exit;
  B3752:
    begin D.Step(3817); goto B3817 end;
  B3754:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3756;
    D.Enter(1,D.Frame^);
    Exit;
  B3756:
    PC := 3759;
    D.Invoke(D.Target(6),2);
    Exit;
  B3759:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3761;
    D.Enter(2,D.Frame^);
    Exit;
  B3761:
    begin D.Step(3817); goto B3817 end;
  B3763:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3765;
    D.Enter(1,D.Frame^);
    Exit;
  B3765:
    PC := 3768;
    D.Invoke(D.Target(6),3);
    Exit;
  B3768:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3770;
    D.Enter(2,D.Frame^);
    Exit;
  B3770:
    begin D.Step(3817); goto B3817 end;
  B3772:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3774;
    D.Enter(1,D.Frame^);
    Exit;
  B3774:
    PC := 3777;
    D.Invoke(D.Target(6),5);
    Exit;
  B3777:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3779;
    D.Enter(2,D.Frame^);
    Exit;
  B3779:
    begin D.Step(3817); goto B3817 end;
  B3781:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3783;
    D.Enter(1,D.Frame^);
    Exit;
  B3783:
    PC := 3786;
    D.Invoke(D.Target(6),6);
    Exit;
  B3786:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3788;
    D.Enter(2,D.Frame^);
    Exit;
  B3788:
    begin D.Step(3817); goto B3817 end;
  B3790:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3792;
    D.Enter(1,D.Frame^);
    Exit;
  B3792:
    PC := 3795;
    D.Invoke(D.Target(6),9);
    Exit;
  B3795:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3797;
    D.Enter(2,D.Frame^);
    Exit;
  B3797:
    begin D.Step(3817); goto B3817 end;
  B3799:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3801;
    D.Enter(1,D.Frame^);
    Exit;
  B3801:
    PC := 3804;
    D.Invoke(D.Target(6),10);
    Exit;
  B3804:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3806;
    D.Enter(2,D.Frame^);
    Exit;
  B3806:
    begin D.Step(3817); goto B3817 end;
  B3808:
    v1 := D.ExternalWord(D.Target(8),14);
    D.ResultWord(v1);
    PC := 3814;
    D.Invoke(D.Target(8),56);
    Exit;
  B3814:
    begin D.Step(3817); goto B3817 end;
  B3816:
    v1 := D.Argument();
    begin D.Step(3817); goto B3817 end;
  B3817:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3821;
    D.Invoke(D.Target(1),55);
    Exit;
  B3821:
    begin D.Step(3693); goto B3693 end;
  end;
  procedure Routine9;
  label B3823, B3834, B3838, B3842, B3845, B3857, B3865, B3869, B3870, B3874, B3879, B3882, B3884, B3887, B3889, B3891, B3893, B3896, B3898, B3900, B3902, B3905, B3907, B3909, B3911, B3914, B3916, B3918, B3920, B3923, B3925, B3927, B3933, B3935, B3937, B3940, B3942, B3944, B3946, B3949, B3951, B3953, B3955, B3958, B3960, B3962, B3963, B3967;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3823: goto B3823;
      3834: goto B3834;
      3838: goto B3838;
      3842: goto B3842;
      3845: goto B3845;
      3857: goto B3857;
      3865: goto B3865;
      3869: goto B3869;
      3870: goto B3870;
      3874: goto B3874;
      3879: goto B3879;
      3882: goto B3882;
      3884: goto B3884;
      3887: goto B3887;
      3889: goto B3889;
      3891: goto B3891;
      3893: goto B3893;
      3896: goto B3896;
      3898: goto B3898;
      3900: goto B3900;
      3902: goto B3902;
      3905: goto B3905;
      3907: goto B3907;
      3909: goto B3909;
      3911: goto B3911;
      3914: goto B3914;
      3916: goto B3916;
      3918: goto B3918;
      3920: goto B3920;
      3923: goto B3923;
      3925: goto B3925;
      3927: goto B3927;
      3933: goto B3933;
      3935: goto B3935;
      3937: goto B3937;
      3940: goto B3940;
      3942: goto B3942;
      3944: goto B3944;
      3946: goto B3946;
      3949: goto B3949;
      3951: goto B3951;
      3953: goto B3953;
      3955: goto B3955;
      3958: goto B3958;
      3960: goto B3960;
      3962: goto B3962;
      3963: goto B3963;
      3967: goto B3967;
    else D.Trap('invalid continuation') end;
  B3823:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+425;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 3834;
    D.Invoke(D.Target(1),49);
    Exit;
  B3834:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3838;
    D.Invoke(D.Target(1),51);
    Exit;
  B3838:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3842;
    D.Invoke(D.Target(1),52);
    Exit;
  B3842:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3870); goto B3870 end else begin D.Step(3845); goto B3845 end;
  B3845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3857;
    D.Invoke(D.Target(1),74);
    Exit;
  B3857:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3865;
    D.Invoke(D.Target(1),75);
    Exit;
  B3865:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3869;
    D.Invoke(D.Target(1),50);
    Exit;
  B3869:
    D.ReturnFrame();
    Exit;
  B3870:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3874;
    D.Invoke(D.Target(1),56);
    Exit;
  B3874:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=8));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3962); goto B3962 end else begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3882:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3884;
    D.Enter(1,D.Frame^);
    Exit;
  B3884:
    PC := 3887;
    D.Invoke(D.Target(12),1);
    Exit;
  B3887:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3889;
    D.Enter(2,D.Frame^);
    Exit;
  B3889:
    begin D.Step(3963); goto B3963 end;
  B3891:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3893;
    D.Enter(1,D.Frame^);
    Exit;
  B3893:
    PC := 3896;
    D.Invoke(D.Target(12),2);
    Exit;
  B3896:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3898;
    D.Enter(2,D.Frame^);
    Exit;
  B3898:
    begin D.Step(3963); goto B3963 end;
  B3900:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3902;
    D.Enter(1,D.Frame^);
    Exit;
  B3902:
    PC := 3905;
    D.Invoke(D.Target(12),3);
    Exit;
  B3905:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3907;
    D.Enter(2,D.Frame^);
    Exit;
  B3907:
    begin D.Step(3963); goto B3963 end;
  B3909:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3911;
    D.Enter(1,D.Frame^);
    Exit;
  B3911:
    PC := 3914;
    D.Invoke(D.Target(12),4);
    Exit;
  B3914:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3916;
    D.Enter(2,D.Frame^);
    Exit;
  B3916:
    begin D.Step(3963); goto B3963 end;
  B3918:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3920;
    D.Enter(1,D.Frame^);
    Exit;
  B3920:
    PC := 3923;
    D.Invoke(D.Target(12),5);
    Exit;
  B3923:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3925;
    D.Enter(2,D.Frame^);
    Exit;
  B3925:
    begin D.Step(3963); goto B3963 end;
  B3927:
    v1 := D.ExternalWord(D.Target(8),14);
    D.ResultWord(v1);
    PC := 3933;
    D.Invoke(D.Target(8),56);
    Exit;
  B3933:
    begin D.Step(3963); goto B3963 end;
  B3935:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3937;
    D.Enter(1,D.Frame^);
    Exit;
  B3937:
    PC := 3940;
    D.Invoke(D.Target(12),10);
    Exit;
  B3940:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3942;
    D.Enter(2,D.Frame^);
    Exit;
  B3942:
    begin D.Step(3963); goto B3963 end;
  B3944:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3946;
    D.Enter(1,D.Frame^);
    Exit;
  B3946:
    PC := 3949;
    D.Invoke(D.Target(12),21);
    Exit;
  B3949:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3951;
    D.Enter(2,D.Frame^);
    Exit;
  B3951:
    begin D.Step(3963); goto B3963 end;
  B3953:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3955;
    D.Enter(1,D.Frame^);
    Exit;
  B3955:
    PC := 3958;
    D.Invoke(D.Target(12),22);
    Exit;
  B3958:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3960;
    D.Enter(2,D.Frame^);
    Exit;
  B3960:
    begin D.Step(3963); goto B3963 end;
  B3962:
    v1 := D.Argument();
    begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3967;
    D.Invoke(D.Target(1),55);
    Exit;
  B3967:
    begin D.Step(3834); goto B3834 end;
  end;
  procedure Routine10;
  label B3969, B3980, B3984, B3988, B3991, B4003, B4011, B4015, B4016, B4020, B4025, B4028, B4038, B4040, B4050, B4052, B4064, B4066, B4076, B4078, B4088, B4090, B4091, B4092, B4096, B4097, B4101;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3969: goto B3969;
      3980: goto B3980;
      3984: goto B3984;
      3988: goto B3988;
      3991: goto B3991;
      4003: goto B4003;
      4011: goto B4011;
      4015: goto B4015;
      4016: goto B4016;
      4020: goto B4020;
      4025: goto B4025;
      4028: goto B4028;
      4038: goto B4038;
      4040: goto B4040;
      4050: goto B4050;
      4052: goto B4052;
      4064: goto B4064;
      4066: goto B4066;
      4076: goto B4076;
      4078: goto B4078;
      4088: goto B4088;
      4090: goto B4090;
      4091: goto B4091;
      4092: goto B4092;
      4096: goto B4096;
      4097: goto B4097;
      4101: goto B4101;
    else D.Trap('invalid continuation') end;
  B3969:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+434;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    PC := 3980;
    D.Invoke(D.Target(1),49);
    Exit;
  B3980:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 3984;
    D.Invoke(D.Target(1),51);
    Exit;
  B3984:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 3988;
    D.Invoke(D.Target(1),52);
    Exit;
  B3988:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4016); goto B4016 end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4003;
    D.Invoke(D.Target(1),74);
    Exit;
  B4003:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4011;
    D.Invoke(D.Target(1),75);
    Exit;
  B4011:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4015;
    D.Invoke(D.Target(1),50);
    Exit;
  B4015:
    D.ReturnFrame();
    Exit;
  B4016:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4020;
    D.Invoke(D.Target(1),56);
    Exit;
  B4020:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4096); goto B4096 end else begin D.Step(4025); goto B4025 end;
  B4025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4028:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (36));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4038;
    D.Invoke(D.Target(13),3);
    Exit;
  B4038:
    begin D.Step(4097); goto B4097 end;
  B4040:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (36));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4050;
    D.Invoke(D.Target(13),2);
    Exit;
  B4050:
    begin D.Step(4097); goto B4097 end;
  B4052:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v4) - (40));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4064;
    D.Invoke(D.Target(13),5);
    Exit;
  B4064:
    begin D.Step(4097); goto B4097 end;
  B4066:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (50));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4076;
    D.Invoke(D.Target(13),4);
    Exit;
  B4076:
    begin D.Step(4097); goto B4097 end;
  B4078:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (50));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4088;
    D.Invoke(D.Target(13),1);
    Exit;
  B4088:
    begin D.Step(4097); goto B4097 end;
  B4090:
    PC := 4091;
    D.Enter(3,D.Frame^);
    Exit;
  B4091:
    PC := 4092;
    D.Enter(7,D.Frame^);
    Exit;
  B4092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4096:
    v1 := D.Argument();
    begin D.Step(4097); goto B4097 end;
  B4097:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4101;
    D.Invoke(D.Target(1),55);
    Exit;
  B4101:
    begin D.Step(3980); goto B3980 end;
  end;
  procedure Routine11;
  label B4103, B4126, B4130, B4134, B4137, B4149, B4157, B4161, B4162, B4166, B4171, B4174, B4179, B4181, B4186, B4188, B4191, B4193, B4195, B4200, B4202, B4204, B4206, B4211, B4213, B4216, B4218, B4220, B4233, B4235, B4248, B4250, B4255, B4257, B4258, B4262;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4103: goto B4103;
      4126: goto B4126;
      4130: goto B4130;
      4134: goto B4134;
      4137: goto B4137;
      4149: goto B4149;
      4157: goto B4157;
      4161: goto B4161;
      4162: goto B4162;
      4166: goto B4166;
      4171: goto B4171;
      4174: goto B4174;
      4179: goto B4179;
      4181: goto B4181;
      4186: goto B4186;
      4188: goto B4188;
      4191: goto B4191;
      4193: goto B4193;
      4195: goto B4195;
      4200: goto B4200;
      4202: goto B4202;
      4204: goto B4204;
      4206: goto B4206;
      4211: goto B4211;
      4213: goto B4213;
      4216: goto B4216;
      4218: goto B4218;
      4220: goto B4220;
      4233: goto B4233;
      4235: goto B4235;
      4248: goto B4248;
      4250: goto B4250;
      4255: goto B4255;
      4257: goto B4257;
      4258: goto B4258;
      4262: goto B4262;
    else D.Trap('invalid continuation') end;
  B4103:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+440;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) + (10));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := LongInt(Int64(v7) - (15));
    v9 := D.Words[D.Global(10)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(7)];
    D.ResultWord(v11);
    PC := 4126;
    D.Invoke(D.Target(1),49);
    Exit;
  B4126:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4130;
    D.Invoke(D.Target(1),51);
    Exit;
  B4130:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4134;
    D.Invoke(D.Target(1),52);
    Exit;
  B4134:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4162); goto B4162 end else begin D.Step(4137); goto B4137 end;
  B4137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4149;
    D.Invoke(D.Target(1),74);
    Exit;
  B4149:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4157;
    D.Invoke(D.Target(1),75);
    Exit;
  B4157:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4161;
    D.Invoke(D.Target(1),50);
    Exit;
  B4161:
    D.ReturnFrame();
    Exit;
  B4162:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4166;
    D.Invoke(D.Target(1),56);
    Exit;
  B4166:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4257); goto B4257 end else begin D.Step(4171); goto B4171 end;
  B4171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4179;
    D.Invoke(D.Target(14),1);
    Exit;
  B4179:
    begin D.Step(4258); goto B4258 end;
  B4181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4186;
    D.Invoke(D.Target(14),2);
    Exit;
  B4186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4258); goto B4258 end else begin D.Step(4188); goto B4188 end;
  B4188:
    PC := 4191;
    D.Invoke(D.Target(8),57);
    Exit;
  B4191:
    begin D.Step(4258); goto B4258 end;
  B4193:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4195;
    D.Enter(1,D.Frame^);
    Exit;
  B4195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4200;
    D.Invoke(D.Target(14),3);
    Exit;
  B4200:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4202;
    D.Enter(2,D.Frame^);
    Exit;
  B4202:
    begin D.Step(4258); goto B4258 end;
  B4204:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4206;
    D.Enter(1,D.Frame^);
    Exit;
  B4206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4211;
    D.Invoke(D.Target(14),4);
    Exit;
  B4211:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4216); goto B4216 end else begin D.Step(4213); goto B4213 end;
  B4213:
    PC := 4216;
    D.Invoke(D.Target(8),57);
    Exit;
  B4216:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4218;
    D.Enter(2,D.Frame^);
    Exit;
  B4218:
    begin D.Step(4258); goto B4258 end;
  B4220:
    v1 := D.ExternalWord(D.Target(8),17);
    v2 := SarLongInt(v1,1 and 31);
    v3 := D.ExternalWord(D.Target(8),18);
    v4 := SarLongInt(v3,1 and 31);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4233;
    D.Invoke(D.Target(14),5);
    Exit;
  B4233:
    begin D.Step(4258); goto B4258 end;
  B4235:
    v1 := D.ExternalWord(D.Target(8),17);
    v2 := SarLongInt(v1,1 and 31);
    v3 := D.ExternalWord(D.Target(8),18);
    v4 := SarLongInt(v3,1 and 31);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4248;
    D.Invoke(D.Target(14),6);
    Exit;
  B4248:
    begin D.Step(4258); goto B4258 end;
  B4250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4255;
    D.Invoke(D.Target(14),9);
    Exit;
  B4255:
    begin D.Step(4258); goto B4258 end;
  B4257:
    v1 := D.Argument();
    begin D.Step(4258); goto B4258 end;
  B4258:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4262;
    D.Invoke(D.Target(1),55);
    Exit;
  B4262:
    begin D.Step(4126); goto B4126 end;
  end;
  procedure Routine12;
  label B4264, B4285, B4305, B4323, B4349, B4355, B4359, B4363, B4366, B4378, B4386, B4390, B4391, B4399, B4404, B4407, B4409, B4412, B4436, B4440, B4442, B4445, B4469, B4473, B4475, B4478, B4502, B4506, B4508, B4511, B4535, B4539, B4541, B4544, B4546, B4550, B4552, B4555, B4559, B4561, B4564, B4566, B4567, B4571;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4264: goto B4264;
      4285: goto B4285;
      4305: goto B4305;
      4323: goto B4323;
      4349: goto B4349;
      4355: goto B4355;
      4359: goto B4359;
      4363: goto B4363;
      4366: goto B4366;
      4378: goto B4378;
      4386: goto B4386;
      4390: goto B4390;
      4391: goto B4391;
      4399: goto B4399;
      4404: goto B4404;
      4407: goto B4407;
      4409: goto B4409;
      4412: goto B4412;
      4436: goto B4436;
      4440: goto B4440;
      4442: goto B4442;
      4445: goto B4445;
      4469: goto B4469;
      4473: goto B4473;
      4475: goto B4475;
      4478: goto B4478;
      4502: goto B4502;
      4506: goto B4506;
      4508: goto B4508;
      4511: goto B4511;
      4535: goto B4535;
      4539: goto B4539;
      4541: goto B4541;
      4544: goto B4544;
      4546: goto B4546;
      4550: goto B4550;
      4552: goto B4552;
      4555: goto B4555;
      4559: goto B4559;
      4561: goto B4561;
      4564: goto B4564;
      4566: goto B4566;
      4567: goto B4567;
      4571: goto B4571;
    else D.Trap('invalid continuation') end;
  B4264:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+483;
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.ExternalWord(D.Target(8),13);
    if v6=0 then begin D.Step(4305); goto B4305 end else begin D.Step(4285); goto B4285 end;
  B4285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+447;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+449;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Pool()+453;
    D.ForwardWords(v5,v6,5);
    begin D.Step(4323); goto B4323 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+458;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+460;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Pool()+464;
    D.ForwardWords(v5,v6,4);
    begin D.Step(4323); goto B4323 end;
  B4323:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+468;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(8),14);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 4349;
    D.Invoke(D.Target(1),59);
    Exit;
  B4349:
    D.Release(3);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4355;
    D.Invoke(D.Target(1),49);
    Exit;
  B4355:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4359;
    D.Invoke(D.Target(1),51);
    Exit;
  B4359:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4363;
    D.Invoke(D.Target(1),52);
    Exit;
  B4363:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4391); goto B4391 end else begin D.Step(4366); goto B4366 end;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4378;
    D.Invoke(D.Target(1),74);
    Exit;
  B4378:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4386;
    D.Invoke(D.Target(1),75);
    Exit;
  B4386:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4390;
    D.Invoke(D.Target(1),50);
    Exit;
  B4390:
    D.ReturnFrame();
    Exit;
  B4391:
    v1 := D.ExternalWord(D.Target(8),14);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    PC := 4399;
    D.Invoke(D.Target(1),56);
    Exit;
  B4399:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4566); goto B4566 end else begin D.Step(4404); goto B4404 end;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4407:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4409;
    D.Enter(1,D.Frame^);
    Exit;
  B4409:
    PC := 4412;
    D.Invoke(D.Target(12),7);
    Exit;
  B4412:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+471;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 4436;
    D.Invoke(D.Target(1),59);
    Exit;
  B4436:
    D.Release(3);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4440;
    D.Enter(2,D.Frame^);
    Exit;
  B4440:
    begin D.Step(4567); goto B4567 end;
  B4442:
    PC := 4445;
    D.Invoke(D.Target(12),8);
    Exit;
  B4445:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+474;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 4469;
    D.Invoke(D.Target(1),59);
    Exit;
  B4469:
    D.Release(3);
    begin D.Step(4567); goto B4567 end;
  B4473:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4475;
    D.Enter(1,D.Frame^);
    Exit;
  B4475:
    PC := 4478;
    D.Invoke(D.Target(12),9);
    Exit;
  B4478:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+477;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 4502;
    D.Invoke(D.Target(1),59);
    Exit;
  B4502:
    D.Release(3);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4506;
    D.Enter(2,D.Frame^);
    Exit;
  B4506:
    begin D.Step(4567); goto B4567 end;
  B4508:
    PC := 4511;
    D.Invoke(D.Target(12),6);
    Exit;
  B4511:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Pool()+480;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 4535;
    D.Invoke(D.Target(1),59);
    Exit;
  B4535:
    D.Release(3);
    begin D.Step(4567); goto B4567 end;
  B4539:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4541;
    D.Enter(1,D.Frame^);
    Exit;
  B4541:
    PC := 4544;
    D.Invoke(D.Target(12),11);
    Exit;
  B4544:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4546;
    D.Enter(2,D.Frame^);
    Exit;
  B4546:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4550;
    D.Invoke(D.Target(1),55);
    Exit;
  B4550:
    begin D.Step(4567); goto B4567 end;
  B4552:
    PC := 4555;
    D.Invoke(D.Target(8),64);
    Exit;
  B4555:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4559;
    D.Invoke(D.Target(1),61);
    Exit;
  B4559:
    begin D.Step(4567); goto B4567 end;
  B4561:
    PC := 4564;
    D.Invoke(D.Target(8),66);
    Exit;
  B4564:
    begin D.Step(4567); goto B4567 end;
  B4566:
    v1 := D.Argument();
    begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 4571;
    D.Invoke(D.Target(1),55);
    Exit;
  B4571:
    begin D.Step(4355); goto B4355 end;
  end;
  procedure Routine13;
  label B4573, B4598, B4602, B4606, B4609, B4621, B4629, B4633, B4634, B4638, B4643, B4646, B4654, B4658, B4660, B4665, B4667, B4677, B4679, B4689, B4691, B4701, B4703, B4704, B4708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4573: goto B4573;
      4598: goto B4598;
      4602: goto B4602;
      4606: goto B4606;
      4609: goto B4609;
      4621: goto B4621;
      4629: goto B4629;
      4633: goto B4633;
      4634: goto B4634;
      4638: goto B4638;
      4643: goto B4643;
      4646: goto B4646;
      4654: goto B4654;
      4658: goto B4658;
      4660: goto B4660;
      4665: goto B4665;
      4667: goto B4667;
      4677: goto B4677;
      4679: goto B4679;
      4689: goto B4689;
      4691: goto B4691;
      4701: goto B4701;
      4703: goto B4703;
      4704: goto B4704;
      4708: goto B4708;
    else D.Trap('invalid continuation') end;
  B4573:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+490;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    v5 := LongInt(Int64(v4) + (10));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(Int64(v6)+25)];
    v8 := LongInt(Int64(v7) - (15));
    v9 := D.Words[D.Global(10)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(8)];
    D.ResultWord(v11);
    PC := 4598;
    D.Invoke(D.Target(1),49);
    Exit;
  B4598:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4602;
    D.Invoke(D.Target(1),51);
    Exit;
  B4602:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4606;
    D.Invoke(D.Target(1),52);
    Exit;
  B4606:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4634); goto B4634 end else begin D.Step(4609); goto B4609 end;
  B4609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4621;
    D.Invoke(D.Target(1),74);
    Exit;
  B4621:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4629;
    D.Invoke(D.Target(1),75);
    Exit;
  B4629:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4633;
    D.Invoke(D.Target(1),50);
    Exit;
  B4633:
    D.ReturnFrame();
    Exit;
  B4634:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4638;
    D.Invoke(D.Target(1),56);
    Exit;
  B4638:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4703); goto B4703 end else begin D.Step(4643); goto B4643 end;
  B4643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (40));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4654;
    D.Invoke(D.Target(14),13);
    Exit;
  B4654:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4658;
    D.Invoke(D.Target(1),61);
    Exit;
  B4658:
    begin D.Step(4704); goto B4704 end;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4665;
    D.Invoke(D.Target(14),10);
    Exit;
  B4665:
    begin D.Step(4704); goto B4704 end;
  B4667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (40));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4677;
    D.Invoke(D.Target(14),11);
    Exit;
  B4677:
    begin D.Step(4704); goto B4704 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (40));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4689;
    D.Invoke(D.Target(14),12);
    Exit;
  B4689:
    begin D.Step(4704); goto B4704 end;
  B4691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (40));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4701;
    D.Invoke(D.Target(14),14);
    Exit;
  B4701:
    begin D.Step(4704); goto B4704 end;
  B4703:
    v1 := D.Argument();
    begin D.Step(4704); goto B4704 end;
  B4704:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 4708;
    D.Invoke(D.Target(1),55);
    Exit;
  B4708:
    begin D.Step(4598); goto B4598 end;
  end;
  procedure Routine14;
  label B4710, B4721, B4725, B4729, B4732, B4744, B4752, B4756, B4757, B4761, B4766, B4769, B4771, B4774, B4776, B4778, B4780, B4783, B4785, B4787, B4789, B4792, B4794, B4796, B4798, B4801, B4803, B4805, B4807, B4810, B4812, B4814, B4815, B4819;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4710: goto B4710;
      4721: goto B4721;
      4725: goto B4725;
      4729: goto B4729;
      4732: goto B4732;
      4744: goto B4744;
      4752: goto B4752;
      4756: goto B4756;
      4757: goto B4757;
      4761: goto B4761;
      4766: goto B4766;
      4769: goto B4769;
      4771: goto B4771;
      4774: goto B4774;
      4776: goto B4776;
      4778: goto B4778;
      4780: goto B4780;
      4783: goto B4783;
      4785: goto B4785;
      4787: goto B4787;
      4789: goto B4789;
      4792: goto B4792;
      4794: goto B4794;
      4796: goto B4796;
      4798: goto B4798;
      4801: goto B4801;
      4803: goto B4803;
      4805: goto B4805;
      4807: goto B4807;
      4810: goto B4810;
      4812: goto B4812;
      4814: goto B4814;
      4815: goto B4815;
      4819: goto B4819;
    else D.Trap('invalid continuation') end;
  B4710:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+495;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 4721;
    D.Invoke(D.Target(1),49);
    Exit;
  B4721:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4725;
    D.Invoke(D.Target(1),51);
    Exit;
  B4725:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4729;
    D.Invoke(D.Target(1),52);
    Exit;
  B4729:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4757); goto B4757 end else begin D.Step(4732); goto B4732 end;
  B4732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(1),14);
    v4 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4744;
    D.Invoke(D.Target(1),74);
    Exit;
  B4744:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4752;
    D.Invoke(D.Target(1),75);
    Exit;
  B4752:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4756;
    D.Invoke(D.Target(1),50);
    Exit;
  B4756:
    D.ReturnFrame();
    Exit;
  B4757:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4761;
    D.Invoke(D.Target(1),56);
    Exit;
  B4761:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4814); goto B4814 end else begin D.Step(4766); goto B4766 end;
  B4766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4769:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4771;
    D.Enter(1,D.Frame^);
    Exit;
  B4771:
    PC := 4774;
    D.Invoke(D.Target(15),1);
    Exit;
  B4774:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4776;
    D.Enter(2,D.Frame^);
    Exit;
  B4776:
    begin D.Step(4815); goto B4815 end;
  B4778:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4780;
    D.Enter(1,D.Frame^);
    Exit;
  B4780:
    PC := 4783;
    D.Invoke(D.Target(15),2);
    Exit;
  B4783:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4785;
    D.Enter(2,D.Frame^);
    Exit;
  B4785:
    begin D.Step(4815); goto B4815 end;
  B4787:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4789;
    D.Enter(1,D.Frame^);
    Exit;
  B4789:
    PC := 4792;
    D.Invoke(D.Target(15),3);
    Exit;
  B4792:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4794;
    D.Enter(2,D.Frame^);
    Exit;
  B4794:
    begin D.Step(4815); goto B4815 end;
  B4796:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4798;
    D.Enter(1,D.Frame^);
    Exit;
  B4798:
    PC := 4801;
    D.Invoke(D.Target(15),4);
    Exit;
  B4801:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4803;
    D.Enter(2,D.Frame^);
    Exit;
  B4803:
    begin D.Step(4815); goto B4815 end;
  B4805:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4807;
    D.Enter(1,D.Frame^);
    Exit;
  B4807:
    PC := 4810;
    D.Invoke(D.Target(15),5);
    Exit;
  B4810:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4812;
    D.Enter(2,D.Frame^);
    Exit;
  B4812:
    begin D.Step(4815); goto B4815 end;
  B4814:
    v1 := D.Argument();
    begin D.Step(4815); goto B4815 end;
  B4815:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4819;
    D.Invoke(D.Target(1),55);
    Exit;
  B4819:
    begin D.Step(4721); goto B4721 end;
  end;
  procedure Routine15;
  label B4821, B4834, B4840, B4844, B4848, B4851, B4852, B4854, B4859, B4863, B4865, B4869, B4874, B4877, B4880, B4882, B4885, B4887, B4890, B4892, B4895, B4897, B4900, B4902, B4905, B4907, B4910, B4912, B4917, B4920, B4924;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4821: goto B4821;
      4834: goto B4834;
      4840: goto B4840;
      4844: goto B4844;
      4848: goto B4848;
      4851: goto B4851;
      4852: goto B4852;
      4854: goto B4854;
      4859: goto B4859;
      4863: goto B4863;
      4865: goto B4865;
      4869: goto B4869;
      4874: goto B4874;
      4877: goto B4877;
      4880: goto B4880;
      4882: goto B4882;
      4885: goto B4885;
      4887: goto B4887;
      4890: goto B4890;
      4892: goto B4892;
      4895: goto B4895;
      4897: goto B4897;
      4900: goto B4900;
      4902: goto B4902;
      4905: goto B4905;
      4907: goto B4907;
      4910: goto B4910;
      4912: goto B4912;
      4917: goto B4917;
      4920: goto B4920;
      4924: goto B4924;
    else D.Trap('invalid continuation') end;
  B4821:
    D.Reserve(2);
    v1 := D.Pool()+501;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    PC := 4834;
    D.Invoke(D.Target(1),70);
    Exit;
  B4834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4854); goto B4854 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4844;
    D.Invoke(D.Target(1),76);
    Exit;
  B4844:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4848;
    D.Invoke(D.Target(1),72);
    Exit;
  B4848:
    PC := 4851;
    D.Invoke(D.Target(8),65);
    Exit;
  B4851:
    PC := 4852;
    D.Enter(4,D.Frame^);
    Exit;
  B4852:
    begin D.Step(4859); goto B4859 end;
  B4854:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4859;
    D.Invoke(D.Target(1),75);
    Exit;
  B4859:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4863;
    D.Invoke(D.Target(1),73);
    Exit;
  B4863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4920); goto B4920 end else begin D.Step(4865); goto B4865 end;
  B4865:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4869;
    D.Invoke(D.Target(1),77);
    Exit;
  B4869:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4912); goto B4912 end else begin D.Step(4874); goto B4874 end;
  B4874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4877:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4880;
    D.Enter(8,D.Frame^);
    Exit;
  B4880:
    begin D.Step(4920); goto B4920 end;
  B4882:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4885;
    D.Enter(9,D.Frame^);
    Exit;
  B4885:
    begin D.Step(4920); goto B4920 end;
  B4887:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4890;
    D.Enter(12,D.Frame^);
    Exit;
  B4890:
    begin D.Step(4920); goto B4920 end;
  B4892:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4895;
    D.Enter(11,D.Frame^);
    Exit;
  B4895:
    begin D.Step(4920); goto B4920 end;
  B4897:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4900;
    D.Enter(10,D.Frame^);
    Exit;
  B4900:
    begin D.Step(4920); goto B4920 end;
  B4902:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4905;
    D.Enter(14,D.Frame^);
    Exit;
  B4905:
    begin D.Step(4920); goto B4920 end;
  B4907:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4910;
    D.Enter(13,D.Frame^);
    Exit;
  B4910:
    begin D.Step(4920); goto B4920 end;
  B4912:
    v1 := D.Argument();
    v2 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    PC := 4917;
    D.Invoke(D.Target(1),76);
    Exit;
  B4917:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4920); goto B4920 end;
  B4920:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4924;
    D.Invoke(D.Target(1),80);
    Exit;
  B4924:
    begin D.Step(4834); goto B4834 end;
  end;
  procedure Routine0;
  label B4926, B4959, B4964;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4926: goto B4926;
      4959: goto B4959;
      4964: goto B4964;
    else D.Trap('invalid continuation') end;
  B4926:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (6));
    D.Words[D.Global(11)] := v3;
    v4 := D.ExternalWord(D.Target(8),18);
    v5 := D.Words[D.Global(11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Global(10)] := v6;
    D.Words[D.Global(9)] := 50;
    PC := 4959;
    D.Enter(6,D.Frame^);
    Exit;
  B4959:
    D.Words[D.ExternalAddress(D.Target(8),13)] := 1;
    PC := 4964;
    D.Enter(15,D.Frame^);
    Exit;
  B4964:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..73: Routine1;
    74..83: Routine2;
    84..119: Routine3;
    120..317: Routine4;
    318..1601: Routine5;
    1611..1990: Routine5_1;
    1991..3271: Routine6;
    3281..3660: Routine6_1;
    3661..3674: Routine7;
    3682..3821: Routine8;
    3823..3967: Routine9;
    3969..4101: Routine10;
    4103..4262: Routine11;
    4264..4571: Routine12;
    4573..4708: Routine13;
    4710..4819: Routine14;
    4821..4924: Routine15;
    4926..4964: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

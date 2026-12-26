unit ExAot96_labtam;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/labtam.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init96(var Image: TCodeModule);
procedure Run96(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init96(var Image: TCodeModule);
  const DataBytes: array[0..1691] of Byte = (
    108,97,98,116,97,109,0,0,0,0,0,0,70,79,78,84,32,37,115,92,110,0,0,0,37,115,32,102,105,108,101,32,
    34,37,115,34,32,37,37,115,92,110,0,0,99,97,110,39,116,32,99,108,111,115,101,0,99,97,110,39,116,32,103,101,
    116,32,101,116,99,32,112,97,116,104,115,0,114,0,0,0,99,97,110,39,116,32,108,111,111,107,117,112,0,0,0,0,
    99,97,110,39,116,32,99,108,111,115,101,32,112,97,116,104,115,0,0,0,99,97,110,39,116,32,114,101,97,100,0,0,
    105,108,108,101,103,97,108,32,102,111,110,116,32,115,105,122,101,32,91,37,100,120,37,100,93,32,34,37,115,34,92,110,
    0,0,0,0,99,97,110,39,116,32,114,101,97,100,0,0,27,91,32,68,27,91,57,59,57,32,68,27,91,56,59,56,
    32,68,27,41,56,0,0,0,27,40,57,0,27,40,48,0,27,63,50,48,59,56,59,37,100,59,37,100,59,37,100,59,
    37,100,59,51,50,59,49,50,55,59,49,84,27,63,50,48,84,0,0,0,62,44,51,50,0,0,0,0,27,92,0,0,
    27,63,50,48,59,57,59,37,100,59,37,100,59,37,100,59,37,100,59,51,50,59,49,50,55,59,49,84,27,63,50,48,
    84,0,0,0,62,44,51,50,0,0,0,0,27,92,0,0,27,63,52,52,59,49,84,27,63,52,49,59,55,50,51,84,
    27,63,52,50,59,49,84,0,27,63,56,84,27,40,48,27,41,48,27,32,68,0,0,0,108,97,98,116,97,109,46,102,
    110,116,0,0,195,4,0,0,49,0,4,14,6,17,159,80,33,0,80,205,43,2,124,198,8,103,28,13,32,245,17,0,
    0,33,0,128,205,43,2,205,242,1,27,91,49,59,49,32,67,27,91,65,27,91,51,51,109,75,114,111,110,111,115,50,
    46,53,32,56,56,27,91,75,13,255,17,0,104,33,0,4,1,0,24,126,18,35,19,11,121,176,32,247,1,0,0,11,
    121,176,32,251,205,242,1,27,91,49,59,49,32,67,40,75,82,71,41,27,91,51,50,109,13,255,205,93,1,33,244,87,
    54,0,35,54,68,35,54,11,35,54,0,35,14,12,54,0,35,13,32,250,205,133,1,33,0,88,78,12,13,40,21,13,
    6,0,33,240,128,9,54,0,33,248,128,126,50,4,88,62,0,50,0,88,205,93,1,33,248,87,78,35,70,35,94,35,
    86,205,133,1,121,176,179,178,40,205,213,197,205,242,1,13,75,114,111,110,111,115,45,80,50,46,53,32,113,117,105,116,
    101,100,46,13,80,114,111,99,101,115,115,32,255,193,225,205,186,1,105,96,205,186,1,205,242,1,44,32,99,97,117,115,
    101,32,255,42,252,87,205,186,1,205,242,1,58,32,116,121,112,101,32,71,32,116,111,32,99,111,110,116,105,110,117,101,
    32,111,114,32,94,67,32,116,111,32,114,101,98,111,111,116,46,13,255,205,9,2,254,3,202,4,0,230,223,254,71,32,
    242,205,93,1,42,248,87,34,244,87,42,250,87,34,246,87,33,248,87,14,8,54,0,35,13,32,250,205,133,1,195,147,
    0,243,245,229,213,197,17,255,127,123,178,40,37,27,33,240,87,219,120,230,7,203,231,211,40,78,54,0,203,167,211,40,
    12,13,40,229,193,209,225,241,201,229,33,240,87,54,1,225,251,201,251,205,242,1,13,78,111,32,75,114,111,110,111,115,
    45,80,50,46,53,32,99,111,110,116,114,111,108,32,98,108,111,99,107,13,255,243,62,95,211,89,62,15,251,118,229,245,
    197,6,4,175,14,4,41,143,13,32,251,254,10,56,2,198,7,198,48,79,205,247,1,5,32,233,193,241,225,201,245,126,
    35,254,255,40,15,79,254,13,32,5,205,247,1,14,10,205,247,1,24,235,241,201,225,205,218,1,233,213,197,6,0,30,
    255,243,62,95,211,89,62,0,251,118,193,209,201,213,197,6,2,30,255,243,62,95,211,89,62,0,251,118,230,127,193,209,
    201,175,71,79,237,82,56,3,3,24,249,25,80,89,201,245,197,14,120,237,120,230,7,71,124,230,248,176,71,14,16,237,
    89,14,24,237,81,193,241,201,37,115,32,102,105,108,101,32,34,37,115,34,32,37,37,115,92,110,0,0,111,112,101,110,
    95,112,97,116,104,0,0,0,114,0,0,0,99,97,110,39,116,32,108,111,111,107,117,112,0,0,0,0,99,97,110,39,
    116,32,99,108,111,115,101,32,112,97,116,104,115,0,0,0,99,97,110,39,116,32,103,101,116,32,101,111,102,32,0,0,
    34,37,115,34,32,108,111,110,103,101,114,32,116,104,101,110,32,37,100,75,66,0,0,0,99,97,110,39,116,32,114,101,
    97,100,32,0,99,97,110,39,116,32,99,108,111,115,101,32,0,0,0,0,98,111,111,116,115,116,114,97,112,32,103,108,
    111,98,97,108,115,43,115,116,97,99,107,32,116,111,111,32,108,111,110,103,0,0,0,0,37,115,40,34,37,115,34,41,
    32,37,37,115,92,110,0,0,103,101,116,95,115,112,101,99,0,0,0,0,115,101,116,95,115,112,101,99,0,0,0,0,
    99,88,0,0,111,112,101,110,0,0,0,0,120,100,37,48,51,104,37,48,50,104,37,49,104,37,49,104,37,48,50,104,
    32,0,0,0,98,111,111,116,115,116,114,97,112,32,40,37,100,75,66,43,37,100,41,32,108,111,110,103,101,114,32,116,
    104,101,110,32,114,101,115,101,114,118,101,100,32,97,114,101,97,32,40,37,100,75,66,43,37,100,41,0,99,88,0,0,
    111,112,101,110,0,0,0,0,98,111,111,116,115,116,114,97,112,32,102,111,114,32,90,56,48,32,119,114,105,116,101,110,
    92,110,0,0,119,114,105,116,101,32,98,111,111,116,0,0,99,108,111,115,101,0,0,0,92,110,92,110,92,110,0,0,
    32,108,97,98,116,97,109,32,103,101,116,32,116,105,109,101,32,32,45,45,32,103,101,116,32,116,105,109,101,32,102,114,
    111,109,32,76,65,66,84,65,77,32,51,48,88,88,32,99,108,111,99,107,92,110,0,0,32,108,97,98,116,97,109,32,
    112,117,116,32,116,105,109,101,32,32,45,45,32,112,117,116,32,116,105,109,101,32,116,111,32,32,32,76,65,66,84,65,
    77,32,51,48,88,88,32,99,108,111,99,107,92,110,0,0,32,108,97,98,116,97,109,32,116,116,121,32,32,32,32,32,
    32,32,45,45,32,112,114,111,103,114,97,109,32,116,101,114,109,105,110,97,108,92,110,0,32,108,97,98,116,97,109,32,
    122,56,48,32,47,100,101,118,47,100,107,32,115,121,115,50,53,98,111,111,92,110,0,0,92,110,92,110,92,110,0,0,
    112,117,116,0,116,105,109,101,0,0,0,0,103,101,116,0,116,105,109,101,0,0,0,0,116,116,121,0,122,56,48,0,
    0,0,0,0,115,121,115,50,53,98,111,111,0,0,0,0,37,115,46,99,111,100,0,0,0,0,0,0,118,9,0,0,
    88,0,0,0,177,1,0,0,137,0,0,0,206,0,0,0,190,0,0,0,64,1,0,0,43,1,0,0,206,1,0,0,
    51,2,0,0,124,2,0,0,70,2,0,0,109,2,0,0,11,5,0,0,211,7,0,0,255,5,0,0,79,5,0,0,
    33,5,0,0,107,7,0,0,141,7,0,0,179,7,0,0,50,9,0,0,7,0,0,0,16,0,0,0,6,0,0,0,
    16,0,0,0,5,0,0,0,16,0,0,0,4,0,0,0,0,4,0,0,3,0,0,0,3,16,0,0);

  begin with Image do begin
    Name := 'labtam'; Path := Name+'.pas';
    Pool := 391; Procs := 22; Code := Procs;
    Multi := 5; Extra := 5171;
    Globals := 23; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 34;
    Imports[2].Target := 46;
    Imports[3].Target := 6;
    Imports[4].Target := 7;
    Imports[5].Target := 36;
    Imports[6].Target := 8;
    Imports[7].Target := 45;
    Imports[8].Target := 43;
    Imports[9].Target := 58;
    Imports[10].Target := 56;
    Imports[11].Target := 54;
    Imports[12].Target := 55;
  end end;

procedure Run96(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B88, B99, B120, B124;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      88: goto B88;
      99: goto B99;
      120: goto B120;
      124: goto B124;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.ExternalWord(D.Target(6),3);
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(124); goto B124 end else begin D.Step(99); goto B99 end;
  B99:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(6),2);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(2)];
    v5 := D.ExternalWord(D.Target(6),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 120;
    D.Invoke(D.Target(12),3);
    Exit;
  B120:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B137, B171, B174;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      137: goto B137;
      171: goto B171;
      174: goto B174;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(1015824) + (v3));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(524288) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (65535);
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := v9 and (3);
    if v10=0 then begin D.Step(174); goto B174 end else begin D.Step(171); goto B171 end;
  B171:
    D.Trap('TRAP 72');
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(770048) + (v3));
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+6)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      190: goto B190;
    else D.Trap('invalid continuation') end;
  B190:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Int64(v5) * (10));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (15);
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v3)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B206, B240, B247, B254, B261, B268, B275, B291, B298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      206: goto B206;
      240: goto B240;
      247: goto B247;
      254: goto B254;
      261: goto B261;
      268: goto B268;
      275: goto B275;
      291: goto B291;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(9);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v10)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v14;
    v15 := D.Check(D.Frame^+4);
    v16 := D.Words[D.Check(D.Frame^+12)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Bytes[D.ByteIndex(v16,3)];
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 240;
    D.Enter(5,D.Frame^);
    Exit;
  B240:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Bytes[D.ByteIndex(v2,7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 247;
    D.Enter(5,D.Frame^);
    Exit;
  B247:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Bytes[D.ByteIndex(v2,4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 254;
    D.Enter(5,D.Frame^);
    Exit;
  B254:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Bytes[D.ByteIndex(v2,8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 261;
    D.Enter(5,D.Frame^);
    Exit;
  B261:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Bytes[D.ByteIndex(v2,5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 268;
    D.Enter(5,D.Frame^);
    Exit;
  B268:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Bytes[D.ByteIndex(v2,9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 275;
    D.Enter(5,D.Frame^);
    Exit;
  B275:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1978);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 291;
    D.Invoke(D.Target(5),8);
    Exit;
  B291:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 298;
    D.Invoke(D.Target(5),2);
    Exit;
  B298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B299:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>9) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := KronosDivide(v6,10,kdDiv);
    v8 := LongInt(Cardinal(v7) shl (4 and 31));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,10,kdMod);
    v11 := LongInt(Int64(v8) + (v10));
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B320, B341, B363, B368, B371, B374, B377, B386, B389, B403, B407;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      320: goto B320;
      341: goto B341;
      363: goto B363;
      368: goto B368;
      371: goto B371;
      374: goto B374;
      377: goto B377;
      386: goto B386;
      389: goto B389;
      403: goto B403;
      407: goto B407;
    else D.Trap('invalid continuation') end;
  B320:
    D.Reserve(9);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    PC := 341;
    D.Invoke(D.Target(5),1);
    Exit;
  B341:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+7);
    v6 := D.Check(D.Frame^+5);
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+6);
    v9 := D.Check(D.Frame^+4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 363;
    D.Invoke(D.Target(5),9);
    Exit;
  B363:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 368;
    D.Enter(7,D.Frame^);
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 371;
    D.Enter(7,D.Frame^);
    Exit;
  B371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 374;
    D.Enter(7,D.Frame^);
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 377;
    D.Enter(7,D.Frame^);
    Exit;
  B377:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1978);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 386;
    D.Enter(7,D.Frame^);
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 389;
    D.Enter(7,D.Frame^);
    Exit;
  B389:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Bytes[D.ByteIndex(v1,1)] := Byte(128);
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v6);
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(403); goto B403 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    D.Bytes[D.ByteIndex(v15,0)] := Byte(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B433, B442, B448, B449, B450, B456, B457, B458, B461;
  var v1, v2: LongInt;
  begin
    case PC of
      433: goto B433;
      442: goto B442;
      448: goto B448;
      449: goto B449;
      450: goto B450;
      456: goto B456;
      457: goto B457;
      458: goto B458;
      461: goto B461;
    else D.Trap('invalid continuation') end;
  B433:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(4);
    PC := 442;
    D.Enter(3,D.Frame^);
    Exit;
  B442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 71);
    if v2=0 then begin D.Step(450); goto B450 end else begin D.Step(448); goto B448 end;
  B448:
    PC := 449;
    D.Enter(4,D.Frame^);
    Exit;
  B449:
    D.ReturnFrame();
    Exit;
  B450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 80);
    if v2=0 then begin D.Step(458); goto B458 end else begin D.Step(456); goto B456 end;
  B456:
    PC := 457;
    D.Enter(6,D.Frame^);
    Exit;
  B457:
    D.ReturnFrame();
    Exit;
  B458:
    D.Trap('TRAP 72');
    Exit;
  B461:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B462, B475, B487, B493, B520;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      462: goto B462;
      475: goto B475;
      487: goto B487;
      493: goto B493;
      520: goto B520;
    else D.Trap('invalid continuation') end;
  B462:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(487); goto B487 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+48);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 100);
    if v2=0 then begin D.Step(520); goto B520 end else begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := KronosDivide(v5,10,kdDiv);
    v7 := D.Check(Int64(v6)+48);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := KronosDivide(v13,10,kdMod);
    v15 := D.Check(Int64(v14)+48);
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v16)],1);
    D.ReturnFrame();
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := KronosDivide(v5,100,kdDiv);
    v7 := D.Check(Int64(v6)+48);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := KronosDivide(v13,10,kdDiv);
    v15 := KronosDivide(v14,10,kdMod);
    v16 := D.Check(Int64(v15)+48);
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := KronosDivide(v22,10,kdMod);
    v24 := D.Check(Int64(v23)+48);
    D.Bytes[D.ByteIndex(v18,v20)] := Byte(v24);
    v25 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v25)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B563, B579;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      563: goto B563;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B563:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+3;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 579;
    D.Invoke(D.Target(9),5);
    Exit;
  B579:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B582, B591, B593, B617;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      582: goto B582;
      591: goto B591;
      593: goto B593;
      617: goto B617;
    else D.Trap('invalid continuation') end;
  B582:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(8),8);
    if v3=0 then begin D.Step(593); goto B593 end else begin D.Step(591); goto B591 end;
  B591:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B593:
    v1 := D.ExternalWord(D.Target(8),9);
    v2 := D.Pool()+6;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 617;
    D.Invoke(D.Target(9),7);
    Exit;
  B617:
    D.Release(2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B621, B627, B634;
  var v1, v2: LongInt;
  begin
    case PC of
      621: goto B621;
      627: goto B627;
      634: goto B634;
    else D.Trap('invalid continuation') end;
  B621:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 627;
    D.Invoke(D.Target(8),3);
    Exit;
  B627:
    v1 := D.Pool()+11;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 634;
    D.Enter(11,v2);
    Exit;
  B634:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B636, B657, B663, B665, B666, B680, B687, B689, B690, B695, B701, B703, B704, B710, B715, B717, B718, B719, B730, B739, B741, B760, B763, B764, B782, B787, B789, B790, B791, B792, B800, B803, B810, B812, B819, B842, B859, B883, B906, B920, B939, B954, B956, B966, B973, B997, B1020, B1034, B1053, B1068, B1070, B1080, B1085, B1100, B1102, B1109, B1113, B1114, B1137, B1154, B1178, B1201, B1215, B1234, B1249, B1251, B1261, B1266, B1281, B1283, B1290;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      636: goto B636;
      657: goto B657;
      663: goto B663;
      665: goto B665;
      666: goto B666;
      680: goto B680;
      687: goto B687;
      689: goto B689;
      690: goto B690;
      695: goto B695;
      701: goto B701;
      703: goto B703;
      704: goto B704;
      710: goto B710;
      715: goto B715;
      717: goto B717;
      718: goto B718;
      719: goto B719;
      730: goto B730;
      739: goto B739;
      741: goto B741;
      760: goto B760;
      763: goto B763;
      764: goto B764;
      782: goto B782;
      787: goto B787;
      789: goto B789;
      790: goto B790;
      791: goto B791;
      792: goto B792;
      800: goto B800;
      803: goto B803;
      810: goto B810;
      812: goto B812;
      819: goto B819;
      842: goto B842;
      859: goto B859;
      883: goto B883;
      906: goto B906;
      920: goto B920;
      939: goto B939;
      954: goto B954;
      956: goto B956;
      966: goto B966;
      973: goto B973;
      997: goto B997;
      1020: goto B1020;
      1034: goto B1034;
      1053: goto B1053;
      1068: goto B1068;
      1070: goto B1070;
      1080: goto B1080;
      1085: goto B1085;
      1100: goto B1100;
      1102: goto B1102;
      1109: goto B1109;
      1113: goto B1113;
      1114: goto B1114;
      1137: goto B1137;
      1154: goto B1154;
      1178: goto B1178;
      1201: goto B1201;
      1215: goto B1215;
      1234: goto B1234;
      1249: goto B1249;
      1251: goto B1251;
      1261: goto B1261;
      1266: goto B1266;
      1281: goto B1281;
      1283: goto B1283;
      1290: goto B1290;
    else D.Trap('invalid continuation') end;
  B636:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v4 := D.Check(D.Frame^+16);
    v5 := D.ExternalWord(D.Target(11),1);
    v6 := LongInt(Int64(v5) + (9));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 657;
    D.Invoke(D.Target(8),62);
    Exit;
  B657:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 663;
    D.Enter(11,D.Frame^);
    Exit;
  B663:
    v1 := D.Argument();
    if v1=0 then begin D.Step(666); goto B666 end else begin D.Step(665); goto B665 end;
  B665:
    D.ReturnFrame();
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+19;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 680;
    D.Invoke(D.Target(8),63);
    Exit;
  B680:
    D.Release(1);
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 687;
    D.Enter(11,D.Frame^);
    Exit;
  B687:
    v1 := D.Argument();
    if v1=0 then begin D.Step(690); goto B690 end else begin D.Step(689); goto B689 end;
  B689:
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 695;
    D.Invoke(D.Target(8),61);
    Exit;
  B695:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 701;
    D.Enter(11,D.Frame^);
    Exit;
  B701:
    v1 := D.Argument();
    if v1=0 then begin D.Step(704); goto B704 end else begin D.Step(703); goto B703 end;
  B703:
    D.ReturnFrame();
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 710;
    D.Invoke(D.Target(8),30);
    Exit;
  B710:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 715;
    D.Enter(11,D.Frame^);
    Exit;
  B715:
    v1 := D.Argument();
    if v1=0 then begin D.Step(719); goto B719 end else begin D.Step(717); goto B717 end;
  B717:
    PC := 718;
    D.Enter(12,D.Frame^);
    Exit;
  B718:
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(71678) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(739); goto B739 end end else begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(131070) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Argument();
    if v1=0 then begin D.Step(764); goto B764 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Pool()+32;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 760;
    D.Invoke(D.Target(9),5);
    Exit;
  B760:
    D.Release(3);
    PC := 763;
    D.Enter(12,D.Frame^);
    Exit;
  B763:
    D.ReturnFrame();
    Exit;
  B764:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(3)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 782;
    D.Invoke(D.Target(8),30);
    Exit;
  B782:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 787;
    D.Enter(11,D.Frame^);
    Exit;
  B787:
    v1 := D.Argument();
    if v1=0 then begin D.Step(791); goto B791 end else begin D.Step(789); goto B789 end;
  B789:
    PC := 790;
    D.Enter(12,D.Frame^);
    Exit;
  B790:
    D.ReturnFrame();
    Exit;
  B791:
    PC := 792;
    D.Enter(12,D.Frame^);
    Exit;
  B792:
    v1 := D.Pool()+44;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 800;
    D.Invoke(D.Target(9),2);
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(812); goto B812 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Pool()+50;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 810;
    D.Invoke(D.Target(9),2);
    Exit;
  B810:
    begin D.Step(819); goto B819 end;
  B812:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 819;
    D.Invoke(D.Target(9),2);
    Exit;
  B819:
    v1 := D.Pool()+52;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Store(v6);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 842;
    D.Invoke(D.Target(9),5);
    Exit;
  B842:
    D.Release(4);
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+61;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+7)] := 4;
    D.Words[D.Check(D.Frame^+9)] := 128;
    D.Words[D.Check(D.Frame^+17)] := 159;
    begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) * (v4));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+15)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+18)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(920); goto B920 end else begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(59);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Check(D.Frame^+15)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v5);
    D.ResultWord(4095);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 906;
    D.Enter(8,D.Frame^);
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(883); goto B883 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(58);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 > 3839);
    if v5=0 then begin D.Step(956); goto B956 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(4095);
    PC := 954;
    D.Invoke(D.Target(9),2);
    Exit;
  B954:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(859); goto B859 end else begin D.Step(966); goto B966 end;
  B966:
    D.Words[D.Check(D.Frame^+9)] := 192;
    D.Words[D.Check(D.Frame^+17)] := 255;
    begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) * (v4));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+15)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+18)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1034); goto B1034 end else begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(59);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Check(D.Frame^+15)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v5);
    D.ResultWord(4095);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1020;
    D.Enter(8,D.Frame^);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(997); goto B997 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(58);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 > 3839);
    if v5=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(4095);
    PC := 1068;
    D.Invoke(D.Target(9),2);
    Exit;
  B1068:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(973); goto B973 end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(4095);
    PC := 1100;
    D.Invoke(D.Target(9),2);
    Exit;
  B1100:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1109;
    D.Invoke(D.Target(9),2);
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1113); goto B1113 end;
  B1113:
    D.ReturnFrame();
    Exit;
  B1114:
    v1 := D.Pool()+64;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Store(v6);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1137;
    D.Invoke(D.Target(9),5);
    Exit;
  B1137:
    D.Release(4);
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+73;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+7)] := 4;
    D.Words[D.Check(D.Frame^+9)] := 32;
    D.Words[D.Check(D.Frame^+17)] := 127;
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) * (v4));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+15)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+18)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(59);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Check(D.Frame^+15)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v5);
    D.ResultWord(4095);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1201;
    D.Enter(8,D.Frame^);
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(58);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 > 3839);
    if v5=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(4095);
    PC := 1249;
    D.Invoke(D.Target(9),2);
    Exit;
  B1249:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(4095);
    PC := 1281;
    D.Invoke(D.Target(9),2);
    Exit;
  B1281:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1290;
    D.Invoke(D.Target(9),2);
    Exit;
  B1290:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1291, B1299, B1306, B1312;
  var v1: LongInt;
  begin
    case PC of
      1291: goto B1291;
      1299: goto B1299;
      1306: goto B1306;
      1312: goto B1312;
    else D.Trap('invalid continuation') end;
  B1291:
    v1 := D.Pool()+76;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 1299;
    D.Invoke(D.Target(9),2);
    Exit;
  B1299:
    v1 := D.Pool()+82;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1306;
    D.Invoke(D.Target(9),2);
    Exit;
  B1306:
    v1 := D.Pool()+86;
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 1312;
    D.Enter(10,D.Frame^);
    Exit;
  B1312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1313, B1322, B1324, B1349, B1355, B1358;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1313: goto B1313;
      1322: goto B1322;
      1324: goto B1324;
      1349: goto B1349;
      1355: goto B1355;
      1358: goto B1358;
    else D.Trap('invalid continuation') end;
  B1313:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(8),8);
    if v3=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1322); goto B1322 end;
  B1322:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1324:
    v1 := D.ExternalWord(D.Target(8),9);
    v2 := D.Pool()+234;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1349;
    D.Invoke(D.Target(9),7);
    Exit;
  B1349:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1355:
    D.Trap('TRAP 70');
    Exit;
  B1358:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1359, B1376, B1382, B1384, B1388, B1403, B1411, B1413, B1415, B1420, B1427, B1429, B1431, B1437, B1445, B1447, B1449, B1461, B1477, B1481, B1499, B1505, B1507, B1509, B1514, B1520;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1359: goto B1359;
      1376: goto B1376;
      1382: goto B1382;
      1384: goto B1384;
      1388: goto B1388;
      1403: goto B1403;
      1411: goto B1411;
      1413: goto B1413;
      1415: goto B1415;
      1420: goto B1420;
      1427: goto B1427;
      1429: goto B1429;
      1431: goto B1431;
      1437: goto B1437;
      1445: goto B1445;
      1447: goto B1447;
      1449: goto B1449;
      1461: goto B1461;
      1477: goto B1477;
      1481: goto B1481;
      1499: goto B1499;
      1505: goto B1505;
      1507: goto B1507;
      1509: goto B1509;
      1514: goto B1514;
      1520: goto B1520;
    else D.Trap('invalid continuation') end;
  B1359:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Check(D.Frame^+6);
    v2 := D.ExternalWord(D.Target(11),1);
    v3 := LongInt(Int64(v2) + (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1376;
    D.Invoke(D.Target(8),62);
    Exit;
  B1376:
    v1 := D.Pool()+239;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1382;
    D.Enter(17,D.Frame^);
    Exit;
  B1382:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Pool()+242;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 1403;
    D.Invoke(D.Target(8),63);
    Exit;
  B1403:
    D.Release(1);
    v1 := D.Pool()+243;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1411;
    D.Enter(17,D.Frame^);
    Exit;
  B1411:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1413); goto B1413 end;
  B1413:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1415:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1420;
    D.Invoke(D.Target(8),61);
    Exit;
  B1420:
    v1 := D.Pool()+247;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1427;
    D.Enter(17,D.Frame^);
    Exit;
  B1427:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1429); goto B1429 end;
  B1429:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1431:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1437;
    D.Invoke(D.Target(8),18);
    Exit;
  B1437:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+14)] := v2;
    v4 := D.Pool()+252;
    D.ResultWord(v4);
    D.ResultWord(14);
    PC := 1445;
    D.Enter(17,D.Frame^);
    Exit;
  B1445:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1447); goto B1447 end;
  B1447:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1449:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    v5 := Ord(v4 > 1776);
    if v5=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Pool()+256;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.Store(8);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1477;
    D.Invoke(D.Target(9),5);
    Exit;
  B1477:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (272));
    D.Words[D.Check(Int64(v1)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1499;
    D.Invoke(D.Target(8),30);
    Exit;
  B1499:
    v1 := D.Pool()+262;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1505;
    D.Enter(17,D.Frame^);
    Exit;
  B1505:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1507); goto B1507 end;
  B1507:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1509:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1514;
    D.Invoke(D.Target(8),3);
    Exit;
  B1514:
    v1 := D.Pool()+265;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1520;
    D.Enter(17,D.Frame^);
    Exit;
  B1520:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(Int64(v2)+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.Words[D.Check(Int64(v7)+12)] := v9;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1535, B1547, B1550, B1552, B1737, B1743, B1774, B1787, B1798, B1800, B1823, B1829, B1875;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68: LongInt;
  begin
    case PC of
      1535: goto B1535;
      1547: goto B1547;
      1550: goto B1550;
      1552: goto B1552;
      1737: goto B1737;
      1743: goto B1743;
      1774: goto B1774;
      1787: goto B1787;
      1798: goto B1798;
      1800: goto B1800;
      1823: goto B1823;
      1829: goto B1829;
      1875: goto B1875;
    else D.Trap('invalid continuation') end;
  B1535:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    PC := 1547;
    D.Enter(16,D.Frame^);
    Exit;
  B1547:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1550); goto B1550 end;
  B1550:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1552:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Check(Int64(v9)+16);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Check(Int64(v11)+16);
    v13 := LongInt(Int64(v12) + (2));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Check(Int64(v16)+255);
    if (v17<0) or (v17>2047) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v18) + (738304));
    v20 := LongInt(Int64(v19) - (2));
    D.Words[D.Check(Int64(v15)+(v17))] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Check(Int64(v23)+254);
    if (v24<0) or (v24>2047) then D.Trap('range');
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Int64(v25) + (738304));
    D.Words[D.Check(Int64(v22)+(v24))] := v26;
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+8)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := LongInt(Int64(v29) + (256));
    if (v30<0) or (v30>2047) then D.Trap('range');
    v31 := D.Words[D.Check(D.Frame^+8)];
    v32 := LongInt(Int64(v31) + (738304));
    D.Words[D.Check(Int64(v28)+(v30))] := v32;
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+8)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := LongInt(Int64(v35) + (257));
    if (v36<0) or (v36>2047) then D.Trap('range');
    D.Words[D.Check(Int64(v34)+(v36))] := 738336;
    v37 := D.Words[D.Check(D.Frame^+7)];
    v38 := D.Words[D.Check(D.Frame^+12)];
    if v38=$7FFFFF80 then D.Trap('NIL');
    v39 := D.Words[D.Check(Int64(v38)+7)];
    v40 := LongInt(Int64(v37) + (v39));
    v41 := LongInt(Int64(v40) + (4));
    D.Words[D.Check(D.Frame^+13)] := v41;
    v42 := D.Words[D.Check(D.Frame^)];
    v43 := D.Words[D.Check(Int64(v42)+8)];
    if v43=$7FFFFF80 then D.Trap('NIL');
    v44 := LongInt(Int64(v43) + (256));
    D.Words[D.Check(D.Frame^+6)] := v44;
    if v44=$7FFFFF80 then D.Trap('NIL');
    v45 := D.Words[D.Check(D.Frame^+7)];
    v46 := LongInt(Int64(v45) + (738304));
    D.Words[D.Check(Int64(v44)+0)] := v46;
    v47 := D.Words[D.Check(D.Frame^+6)];
    if v47=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v47)+3)] := 0;
    v48 := D.Words[D.Check(D.Frame^+6)];
    if v48=$7FFFFF80 then D.Trap('NIL');
    v49 := D.Words[D.Check(D.Frame^+13)];
    v50 := LongInt(Int64(v49) + (738304));
    D.Words[D.Check(Int64(v48)+1)] := v50;
    v51 := D.Words[D.Check(D.Frame^+6)];
    if v51=$7FFFFF80 then D.Trap('NIL');
    v52 := D.Words[D.Check(D.Frame^+13)];
    v53 := LongInt(Int64(v52) + (6));
    v54 := LongInt(Int64(v53) + (738304));
    D.Words[D.Check(Int64(v51)+4)] := v54;
    v55 := D.Words[D.Check(D.Frame^+6)];
    if v55=$7FFFFF80 then D.Trap('NIL');
    v56 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v55)+2)] := v56;
    v57 := D.Words[D.Check(D.Frame^+6)];
    if v57=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v57)+5)] := 741375;
    v58 := D.Words[D.Check(D.Frame^+6)];
    if v58=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v58)+6)] := 0;
    v59 := D.Words[D.Check(D.Frame^+12)];
    if v59=$7FFFFF80 then D.Trap('NIL');
    v60 := D.Words[D.Check(Int64(v59)+10)];
    D.Words[D.Check(D.Frame^+16)] := v60;
    v61 := D.Words[D.Check(D.Frame^+11)];
    v62 := D.Check(Int64(v61)+16);
    v63 := D.Words[D.Check(D.Frame^+12)];
    if v63=$7FFFFF80 then D.Trap('NIL');
    v64 := D.Words[D.Check(Int64(v63)+4)];
    v65 := LongInt(Int64(v62) + (v64));
    v66 := D.Words[D.Check(D.Frame^+12)];
    if v66=$7FFFFF80 then D.Trap('NIL');
    v67 := D.Words[D.Check(Int64(v66)+3)];
    v68 := LongInt(Int64(v65) + (v67));
    D.Words[D.Check(D.Frame^+9)] := v68;
    begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Check(D.Frame^+17)];
    Dec(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+16)] := v11;
    begin D.Step(1737); goto B1737 end;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1024));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(1800); goto B1800 end else begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Pool()+269;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1798;
    D.Invoke(D.Target(9),5);
    Exit;
  B1798:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(Int64(v6)+16);
    v8 := D.Words[D.Check(D.Frame^+12)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+9)] := v13;
    begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (256));
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := LongInt(Int64(v10) + (v11));
    if (v12<0) or (v12>2047) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+(v12))] := v13;
    v14 := D.Check(D.Frame^+10);
    v15 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v14)],v15);
    v16 := D.Words[D.Check(D.Frame^+16)];
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Check(D.Frame^+16)] := v17;
    begin D.Step(1823); goto B1823 end;
  B1875:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (256));
    v5 := LongInt(Int64(v4) + (5));
    if (v5<0) or (v5>2047) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v5))] := 0;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(256) + (v6));
    v8 := LongInt(Int64(v7) + (5));
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1899, B1930;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1899: goto B1899;
      1930: goto B1930;
    else D.Trap('invalid continuation') end;
  B1899:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.ExternalWord(D.Target(8),9);
    v8 := D.Pool()+278;
    v9 := D.Reserve(2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v9);
    v10 := D.Take();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.Words[D.Check(Int64(v10)+1)] := v13;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 1930;
    D.Invoke(D.Target(9),7);
    Exit;
  B1930:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1933, B1939, B1951, B1957, B1964, B1970;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1933: goto B1933;
      1939: goto B1939;
      1951: goto B1951;
      1957: goto B1957;
      1964: goto B1964;
      1970: goto B1970;
    else D.Trap('invalid continuation') end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 1939;
    D.Invoke(D.Target(13),5);
    Exit;
  B1939:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 1951;
    D.Invoke(D.Target(8),69);
    Exit;
  B1951:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Pool()+282;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1964;
    D.Enter(18,v2);
    Exit;
  B1964:
    v1 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1971, B1983, B1989, B1996, B2002;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1971: goto B1971;
      1983: goto B1983;
      1989: goto B1989;
      1996: goto B1996;
      2002: goto B2002;
    else D.Trap('invalid continuation') end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 1983;
    D.Invoke(D.Target(8),69);
    Exit;
  B1983:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Pool()+285;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1996;
    D.Enter(18,v2);
    Exit;
  B1996:
    v1 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2002:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2003, B2035, B2041, B2047, B2053, B2060, B2070, B2094, B2096, B2154, B2164, B2191, B2194, B2202, B2203, B2217, B2250, B2253, B2263, B2268, B2279, B2285, B2291, B2297, B2307, B2312, B2323, B2325, B2331, B2336, B2341, B2347, B2353;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2003: goto B2003;
      2035: goto B2035;
      2041: goto B2041;
      2047: goto B2047;
      2053: goto B2053;
      2060: goto B2060;
      2070: goto B2070;
      2094: goto B2094;
      2096: goto B2096;
      2154: goto B2154;
      2164: goto B2164;
      2191: goto B2191;
      2194: goto B2194;
      2202: goto B2202;
      2203: goto B2203;
      2217: goto B2217;
      2250: goto B2250;
      2253: goto B2253;
      2263: goto B2263;
      2268: goto B2268;
      2279: goto B2279;
      2285: goto B2285;
      2291: goto B2291;
      2297: goto B2297;
      2307: goto B2307;
      2312: goto B2312;
      2323: goto B2323;
      2325: goto B2325;
      2331: goto B2331;
      2336: goto B2336;
      2341: goto B2341;
      2347: goto B2347;
      2353: goto B2353;
    else D.Trap('invalid continuation') end;
  B2003:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(2048);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+15)] := v3;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v4 := D.Check(D.Frame^+10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Pool()+288;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 2035;
    D.Invoke(D.Target(8),1);
    Exit;
  B2035:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2053); goto B2053 end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Pool()+289;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2047;
    D.Enter(18,D.Frame^);
    Exit;
  B2047:
    v1 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2053:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(2047);
    PC := 2060;
    D.Invoke(D.Target(13),5);
    Exit;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 144;
    begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Pool()+89;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>144) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2070); goto B2070 end else begin D.Step(2094); goto B2094 end;
  B2094:
    PC := 2096;
    D.Enter(19,D.Frame^);
    Exit;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 12;
    v5 := D.Pool()+291;
    D.ResultWord(v5);
    D.ResultWord(21);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v6)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+18)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    D.Words[D.Check(Int64(v6)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v6)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+18)];
    v20 := D.Words[D.Check(Int64(v19)+11)];
    D.Words[D.Check(Int64(v6)+4)] := v20;
    D.RestoreValues(v6);
    D.ResultWord(4);
    PC := 2154;
    D.Invoke(D.Target(12),4);
    Exit;
  B2154:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 11;
    begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(53) + (v2));
    if (v3<0) or (v3>511) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>12) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2194;
    D.Enter(15,D.Frame^);
    Exit;
  B2194:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2203); goto B2203 end else begin D.Step(2202); goto B2202 end;
  B2202:
    D.ReturnFrame();
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2253); goto B2253 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Pool()+297;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := SarLongInt(v3,10 and 31);
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := v5 and (1023);
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := SarLongInt(v7,10 and 31);
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := v9 and (1023);
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2250;
    D.Invoke(D.Target(9),5);
    Exit;
  B2250:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    PC := 2263;
    D.Enter(20,D.Frame^);
    Exit;
  B2263:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 2268;
    D.Invoke(D.Target(8),3);
    Exit;
  B2268:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+311;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 2279;
    D.Invoke(D.Target(8),1);
    Exit;
  B2279:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2285); goto B2285 end;
  B2285:
    v1 := D.Pool()+312;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2291;
    D.Enter(18,D.Frame^);
    Exit;
  B2291:
    v1 := D.ExternalWord(D.Target(8),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 2307;
    D.Invoke(D.Target(8),35);
    Exit;
  B2307:
    v1 := D.ExternalWord(D.Target(8),8);
    if v1=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Pool()+314;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2323;
    D.Invoke(D.Target(9),5);
    Exit;
  B2323:
    begin D.Step(2331); goto B2331 end;
  B2325:
    v1 := D.Pool()+321;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2331;
    D.Enter(18,D.Frame^);
    Exit;
  B2331:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    PC := 2336;
    D.Enter(20,D.Frame^);
    Exit;
  B2336:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 2341;
    D.Invoke(D.Target(8),3);
    Exit;
  B2341:
    v1 := D.ExternalWord(D.Target(8),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2353); goto B2353 end else begin D.Step(2347); goto B2347 end;
  B2347:
    v1 := D.Pool()+324;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2353;
    D.Enter(18,D.Frame^);
    Exit;
  B2353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2354, B2364, B2375, B2386, B2397, B2408, B2418, B2421;
  var v1, v2: LongInt;
  begin
    case PC of
      2354: goto B2354;
      2364: goto B2364;
      2375: goto B2375;
      2386: goto B2386;
      2397: goto B2397;
      2408: goto B2408;
      2418: goto B2418;
      2421: goto B2421;
    else D.Trap('invalid continuation') end;
  B2354:
    v1 := D.Pool()+326;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2364;
    D.Invoke(D.Target(9),5);
    Exit;
  B2364:
    v1 := D.Pool()+328;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2375;
    D.Invoke(D.Target(9),5);
    Exit;
  B2375:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2386;
    D.Invoke(D.Target(9),5);
    Exit;
  B2386:
    v1 := D.Pool()+356;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2397;
    D.Invoke(D.Target(9),5);
    Exit;
  B2397:
    v1 := D.Pool()+366;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2408;
    D.Invoke(D.Target(9),5);
    Exit;
  B2408:
    v1 := D.Pool()+374;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2418;
    D.Invoke(D.Target(9),5);
    Exit;
  B2418:
    D.Finished^ := True;
    Exit;
  B2421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2422, B2431, B2433, B2438, B2440, B2442, B2446, B2458, B2462, B2470, B2473, B2475, B2483, B2487, B2495, B2498, B2500, B2508, B2509, B2511, B2519, B2523, B2527, B2535, B2541, B2566, B2575, B2577, B2586, B2588, B2591, B2593;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2422: goto B2422;
      2431: goto B2431;
      2433: goto B2433;
      2438: goto B2438;
      2440: goto B2440;
      2442: goto B2442;
      2446: goto B2446;
      2458: goto B2458;
      2462: goto B2462;
      2470: goto B2470;
      2473: goto B2473;
      2475: goto B2475;
      2483: goto B2483;
      2487: goto B2487;
      2495: goto B2495;
      2498: goto B2498;
      2500: goto B2500;
      2508: goto B2508;
      2509: goto B2509;
      2511: goto B2511;
      2519: goto B2519;
      2523: goto B2523;
      2527: goto B2527;
      2535: goto B2535;
      2541: goto B2541;
      2566: goto B2566;
      2575: goto B2575;
      2577: goto B2577;
      2586: goto B2586;
      2588: goto B2588;
      2591: goto B2591;
      2593: goto B2593;
    else D.Trap('invalid continuation') end;
  B2422:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 2431;
    D.Invoke(D.Target(6),3);
    Exit;
  B2431:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2438); goto B2438 end end else begin D.Step(2433); goto B2433 end;
  B2433:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2440); goto B2440 end;
  B2440:
    PC := 2442;
    D.Enter(21,D.Frame^);
    Exit;
  B2442:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2446;
    D.Enter(1,D.Frame^);
    Exit;
  B2446:
    v1 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v1,4)] := Byte(0);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+376;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2475); goto B2475 end else begin D.Step(2458); goto B2458 end;
  B2458:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2462;
    D.Enter(1,D.Frame^);
    Exit;
  B2462:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+377;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2470); goto B2470 end;
  B2470:
    D.ResultWord(80);
    PC := 2473;
    D.Enter(2,D.Frame^);
    Exit;
  B2473:
    begin D.Step(2442); goto B2442 end;
  B2475:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+379;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2483); goto B2483 end;
  B2483:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2487;
    D.Enter(1,D.Frame^);
    Exit;
  B2487:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+380;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2495); goto B2495 end;
  B2495:
    D.ResultWord(71);
    PC := 2498;
    D.Enter(2,D.Frame^);
    Exit;
  B2498:
    begin D.Step(2442); goto B2442 end;
  B2500:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+382;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2511); goto B2511 end else begin D.Step(2508); goto B2508 end;
  B2508:
    PC := 2509;
    D.Enter(13,D.Frame^);
    Exit;
  B2509:
    begin D.Step(2442); goto B2442 end;
  B2511:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+383;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2523;
    D.Enter(1,D.Frame^);
    Exit;
  B2523:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 2527;
    D.Enter(1,D.Frame^);
    Exit;
  B2527:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+384;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2541); goto B2541 end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+385;
    D.ForwardWords(v1,v2,3);
    begin D.Step(2541); goto B2541 end;
  B2541:
    v1 := D.Reserve(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+388;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2566;
    D.Invoke(D.Target(12),4);
    Exit;
  B2566:
    D.Release(3);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 2575;
    D.Enter(14,D.Frame^);
    Exit;
  B2575:
    begin D.Step(2442); goto B2442 end;
  B2577:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+390;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2586); goto B2586 end;
  B2586:
    PC := 2588;
    D.Enter(21,D.Frame^);
    Exit;
  B2588:
    D.Finished^ := True;
    Exit;
  B2591:
    begin D.Step(2442); goto B2442 end;
  B2593:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    88..124: Routine1;
    137..174: Routine3;
    190..190: Routine5;
    206..298: Routine4;
    299..299: Routine7;
    320..407: Routine6;
    433..461: Routine2;
    462..520: Routine8;
    563..579: Routine9;
    582..617: Routine11;
    621..634: Routine12;
    636..1290: Routine10;
    1291..1312: Routine13;
    1313..1358: Routine17;
    1359..1520: Routine16;
    1535..1875: Routine15;
    1899..1930: Routine18;
    1933..1970: Routine19;
    1971..2002: Routine20;
    2003..2353: Routine14;
    2354..2421: Routine21;
    2422..2593: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

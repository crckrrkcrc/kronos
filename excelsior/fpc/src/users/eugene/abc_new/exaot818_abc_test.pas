unit ExAot818_abc_test;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc_new/abc_test.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init818(var Image: TCodeModule);
procedure Run818(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init818(var Image: TCodeModule);
  const DataBytes: array[0..1287] of Byte = (
    97,98,99,95,116,101,115,116,0,0,0,0,37,115,92,110,0,0,0,0,37,115,92,110,0,0,0,0,37,115,92,110,
    0,0,0,0,37,115,92,110,0,0,0,0,37,115,36,92,110,0,0,0,37,115,92,110,0,0,0,0,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,32,112,114,101,115,115,32,97,110,121,32,107,101,121,32,102,111,114,32,99,
    111,110,116,105,110,117,101,32,0,0,0,0,92,114,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,114,0,0,0,0,
    92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,42,32,42,32,42,
    32,42,32,42,32,42,92,110,92,110,0,0,74,97,110,32,70,101,98,32,77,97,114,32,65,112,114,32,77,97,121,32,
    74,117,110,32,74,117,108,32,65,117,103,32,83,101,112,32,79,99,116,32,78,111,118,32,68,101,99,32,0,0,0,0,
    37,50,100,45,37,115,45,37,48,50,100,32,37,50,100,58,37,48,50,100,46,37,48,50,100,32,0,0,0,0,0,0,
    37,115,92,110,0,0,0,0,0,0,0,0,92,110,37,115,92,110,0,0,92,110,32,32,68,111,32,121,111,117,32,119,
    97,110,116,32,102,105,114,115,116,32,116,114,97,110,115,108,97,116,105,111,110,63,0,0,37,99,92,110,0,0,0,0,
    37,100,92,114,0,0,0,0,37,115,32,37,52,100,32,119,111,114,100,115,92,110,0,0,68,105,99,116,105,111,110,97,
    114,121,32,37,115,32,110,111,116,32,102,111,117,110,100,46,92,110,0,0,78,111,116,32,102,111,117,110,100,32,119,111,
    114,100,115,32,99,111,109,112,97,114,101,100,32,119,105,116,104,32,34,37,115,34,46,92,110,0,0,0,87,111,114,100,
    32,34,37,115,34,32,110,111,116,32,102,111,117,110,100,44,32,101,110,116,101,114,32,116,114,97,110,115,108,97,116,105,
    111,110,58,92,110,0,0,0,0,0,0,0,0,0,0,0,92,110,0,0,92,114,0,0,0,0,0,0,65,66,67,62,
    32,0,0,0,92,110,0,0,0,0,0,0,73,108,108,101,103,97,108,32,107,101,121,32,34,37,99,34,46,92,110,0,
    0,0,0,0,0,0,0,0,68,101,108,101,116,101,32,119,111,114,100,32,34,37,115,34,44,32,97,114,101,32,121,111,
    117,32,115,117,114,101,63,0,37,99,92,110,0,0,0,0,87,111,114,100,32,34,37,115,34,32,110,111,116,32,102,111,
    117,110,100,46,92,110,0,0,69,110,116,101,114,32,110,101,119,32,116,114,97,110,115,108,97,116,105,111,110,58,92,110,
    0,0,0,0,0,0,0,0,0,0,0,0,92,110,0,0,92,114,0,0,87,111,114,100,32,34,37,115,34,32,110,111,
    116,32,102,111,117,110,100,46,92,110,0,0,156,5,0,0,152,5,0,0,161,5,0,0,161,5,0,0,161,5,0,0,
    161,5,0,0,161,5,0,0,161,5,0,0,161,5,0,0,161,5,0,0,161,5,0,0,161,5,0,0,161,5,0,0,
    148,5,0,0,97,98,99,32,45,109,32,123,100,105,99,116,105,111,110,97,114,121,32,110,97,109,101,125,92,110,0,0,
    32,32,32,208,207,208,207,204,206,197,206,201,197,32,211,204,207,215,207,210,209,32,201,218,32,196,210,213,199,201,200,32,
    211,204,207,215,193,210,197,202,92,110,0,0,97,98,99,32,45,109,111,32,123,100,105,99,116,105,111,110,97,114,121,32,
    110,97,109,101,125,92,110,0,32,32,32,208,207,208,207,204,206,197,206,201,197,32,211,204,207,215,207,210,209,32,201,218,
    32,211,204,207,215,193,210,197,202,32,211,212,193,210,207,199,207,32,198,207,210,205,193,212,193,92,110,0,97,98,99,32,
    45,115,32,60,112,97,116,116,101,114,110,62,92,110,0,0,32,32,32,210,193,211,208,197,222,193,212,203,193,32,211,204,
    207,215,193,210,209,92,110,0,97,98,99,32,45,115,105,32,60,112,97,116,116,101,114,110,62,92,110,0,32,32,32,208,
    207,196,211,222,197,212,32,203,207,204,201,222,197,211,212,215,193,32,211,204,207,215,193,210,206,217,200,32,211,212,193,212,
    197,202,92,110,92,110,0,0,32,32,32,215,217,218,207,215,32,194,197,218,32,203,204,192,222,197,202,32,45,32,208,197,
    210,197,200,207,196,32,215,32,205,207,206,201,212,207,210,92,110,0,0,0,32,32,32,203,207,205,193,206,196,217,32,205,
    207,206,201,212,207,210,193,58,92,110,0,0,32,32,32,32,32,92,92,113,32,215,217,200,207,196,92,110,0,0,0,0,
    32,32,32,32,32,60,112,97,116,116,101,114,110,62,92,92,101,32,210,197,196,193,203,212,201,210,207,215,193,206,201,197,
    32,211,212,193,212,216,201,92,110,0,0,0,32,32,32,32,32,60,112,97,116,116,101,114,110,62,92,92,100,32,213,196,
    193,204,197,206,201,197,32,211,212,193,212,216,201,92,110,0,118,118,118,0,68,105,99,116,105,111,110,97,114,121,32,110,
    111,116,32,102,111,117,110,100,44,32,99,114,101,97,116,101,63,0,0,0,37,99,92,110,0,0,0,0,118,118,118,0,
    37,115,0,0,37,52,100,32,119,111,114,100,115,92,110,0,167,6,0,0,139,1,0,0,40,0,0,0,103,2,0,0,
    204,2,0,0,132,3,0,0,237,3,0,0,70,4,0,0,117,4,0,0,237,4,0,0,7,0,0,0,64,0,0,0,
    6,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'abc_test'; Path := Name+'.pas';
    Pool := 308; Procs := 10; Code := Procs;
    Multi := 2; Extra := 128;
    Globals := 27; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 43;
    Imports[2].Target := 36;
    Imports[3].Target := 41;
    Imports[4].Target := 7;
    Imports[5].Target := 6;
    Imports[6].Target := 8;
    Imports[7].Target := 45;
    Imports[8].Target := 201;
  end end;

procedure Run818(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B40, B51, B58, B84, B97, B104, B110, B117, B123, B141, B150, B156, B168, B181, B198, B226, B237, B250, B256, B274, B295, B325, B334, B346, B358, B362, B371, B377, B381;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      40: goto B40;
      51: goto B51;
      58: goto B58;
      84: goto B84;
      97: goto B97;
      104: goto B104;
      110: goto B110;
      117: goto B117;
      123: goto B123;
      141: goto B141;
      150: goto B150;
      156: goto B156;
      168: goto B168;
      181: goto B181;
      198: goto B198;
      226: goto B226;
      237: goto B237;
      250: goto B250;
      256: goto B256;
      274: goto B274;
      295: goto B295;
      325: goto B325;
      334: goto B334;
      346: goto B346;
      358: goto B358;
      362: goto B362;
      371: goto B371;
      377: goto B377;
      381: goto B381;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 > 78);
    if v4=0 then begin D.Step(371); goto B371 end else begin D.Step(51); goto B51 end;
  B51:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 < 30);
    if v3=0 then begin D.Step(156); goto B156 end else begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (7));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(0);
    v11 := D.Words[D.Global(9)];
    if v11=0 then begin D.Step(104); goto B104 end else begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 97;
    D.Invoke(D.Target(6),12);
    Exit;
  B97:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(150); goto B150 end;
  B104:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    D.ResultWord(0);
    PC := 117;
    D.Invoke(D.Target(5),5);
    Exit;
  B117:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 12;
    begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(123); goto B123 end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Bytes[D.ByteIndex(v2,11)] := Byte(124);
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+7)] := 13;
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+8)] := v2;
    begin D.Step(371); goto B371 end;
  B156:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(0);
    v5 := D.Words[D.Global(9)];
    if v5=0 then begin D.Step(237); goto B237 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 181;
    D.Invoke(D.Target(6),12);
    Exit;
  B181:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(226); goto B226 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(198); goto B198 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(334); goto B334 end;
  B237:
    v1 := D.Pool()+9;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 250;
    D.Invoke(D.Target(5),5);
    Exit;
  B250:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 12;
    begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(256); goto B256 end else begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Bytes[D.ByteIndex(v2,11)] := Byte(124);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(325); goto B325 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (13));
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v6,v11)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(295); goto B295 end else begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (12));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(334); goto B334 end;
  B334:
    D.Words[D.Check(D.Frame^+5)] := 13;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 13);
    if v4=0 then begin D.Step(371); goto B371 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(362); goto B362 end else begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(346); goto B346 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(381); goto B381 end else begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B395, B416, B424, B432, B434, B440, B442, B450, B453, B456, B458, B466, B473, B478, B483, B486, B491, B494, B497, B500, B502, B510, B517, B522, B532, B544, B548, B560, B568, B579, B584, B595, B600, B602, B613;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      395: goto B395;
      416: goto B416;
      424: goto B424;
      432: goto B432;
      434: goto B434;
      440: goto B440;
      442: goto B442;
      450: goto B450;
      453: goto B453;
      456: goto B456;
      458: goto B458;
      466: goto B466;
      473: goto B473;
      478: goto B478;
      483: goto B483;
      486: goto B486;
      491: goto B491;
      494: goto B494;
      497: goto B497;
      500: goto B500;
      502: goto B502;
      510: goto B510;
      517: goto B517;
      522: goto B522;
      532: goto B532;
      544: goto B544;
      548: goto B548;
      560: goto B560;
      568: goto B568;
      579: goto B579;
      584: goto B584;
      595: goto B595;
      600: goto B600;
      602: goto B602;
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B395:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Global(10)];
    if v10=0 then begin D.Step(434); goto B434 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(3);
    PC := 424;
    D.Invoke(D.Target(8),5);
    Exit;
  B424:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (14400));
    v4 := D.Argument();
    v5 := Ord(v4 < v3);
    if v5=0 then begin D.Step(434); goto B434 end else begin D.Step(432); goto B432 end;
  B432:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B434:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    if v2=0 then begin D.Step(442); goto B442 end else begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B442:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    if v2=0 then begin D.Step(456); goto B456 end else begin D.Step(450); goto B450 end;
  B450:
    D.ResultWord(32);
    PC := 453;
    D.Enter(2,D.Frame^);
    Exit;
  B453:
    D.ResultWord(32);
    PC := 456;
    D.Enter(2,D.Frame^);
    Exit;
  B456:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(478); goto B478 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 473;
    D.Enter(2,D.Frame^);
    Exit;
  B473:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(458); goto B458 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(491); goto B491 end else begin D.Step(483); goto B483 end;
  B483:
    D.ResultWord(32);
    PC := 486;
    D.Enter(2,D.Frame^);
    Exit;
  B486:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(478); goto B478 end;
  B491:
    D.ResultWord(32);
    PC := 494;
    D.Enter(2,D.Frame^);
    Exit;
  B494:
    D.ResultWord(61);
    PC := 497;
    D.Enter(2,D.Frame^);
    Exit;
  B497:
    D.ResultWord(32);
    PC := 500;
    D.Enter(2,D.Frame^);
    Exit;
  B500:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(522); goto B522 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 517;
    D.Enter(2,D.Frame^);
    Exit;
  B517:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(502); goto B502 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(9)];
    if v3=0 then begin D.Step(548); goto B548 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 544;
    D.Invoke(D.Target(6),12);
    Exit;
  B544:
    D.Release(1);
    begin D.Step(613); goto B613 end;
  B548:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 560;
    D.Invoke(D.Target(5),5);
    Exit;
  B560:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (15);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(613); goto B613 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 579;
    D.Invoke(D.Target(5),5);
    Exit;
  B579:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 584;
    D.Invoke(D.Target(4),1);
    Exit;
  B584:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 595;
    D.Invoke(D.Target(5),5);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(602); goto B602 end else begin D.Step(600); goto B600 end;
  B600:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B602:
    v1 := D.Pool()+40;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 613;
    D.Invoke(D.Target(5),5);
    Exit;
  B613:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B615, B644, B667, B713;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      615: goto B615;
      644: goto B644;
      667: goto B667;
      713: goto B713;
    else D.Trap('invalid continuation') end;
  B615:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Check(D.Frame^+8);
    v9 := D.Check(D.Frame^+9);
    v10 := D.Check(D.Frame^+10);
    v11 := D.Check(D.Frame^+11);
    v12 := D.Check(D.Frame^+12);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 644;
    D.Invoke(D.Target(8),9);
    Exit;
  B644:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Pool()+51;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v3);
    D.ResultWord(48);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 667;
    D.Invoke(D.Target(9),10);
    Exit;
  B667:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+64;
    D.ResultWord(v5);
    D.ResultWord(26);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (1900));
    D.Words[D.Check(Int64(v6)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+5)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(5);
    PC := 713;
    D.Invoke(D.Target(9),5);
    Exit;
  B713:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B716, B740, B742, B748, B751, B755, B770, B782, B787, B799, B811, B816, B828, B833, B839, B843, B845, B857, B866, B870, B872, B875, B881, B896, B898;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      716: goto B716;
      740: goto B740;
      742: goto B742;
      748: goto B748;
      751: goto B751;
      755: goto B755;
      770: goto B770;
      782: goto B782;
      787: goto B787;
      799: goto B799;
      811: goto B811;
      816: goto B816;
      828: goto B828;
      833: goto B833;
      839: goto B839;
      843: goto B843;
      845: goto B845;
      857: goto B857;
      866: goto B866;
      870: goto B870;
      872: goto B872;
      875: goto B875;
      881: goto B881;
      896: goto B896;
      898: goto B898;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(7)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 740;
    D.Invoke(D.Target(1),5);
    Exit;
  B740:
    v1 := D.Argument();
    if v1=0 then begin D.Step(870); goto B870 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(866); goto B866 end else begin D.Step(748); goto B748 end;
  B748:
    PC := 751;
    D.Invoke(D.Target(5),9);
    Exit;
  B751:
    D.ResultWord(0);
    PC := 755;
    D.Invoke(D.Target(5),12);
    Exit;
  B755:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+71;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    PC := 770;
    D.Enter(3,D.Frame^);
    Exit;
  B770:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 782;
    D.Invoke(D.Target(5),5);
    Exit;
  B782:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 787;
    D.Enter(1,D.Frame^);
    Exit;
  B787:
    v1 := D.Argument();
    v2 := D.Words[D.Global(6)];
    v3 := D.Pool()+74;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    PC := 799;
    D.Enter(3,D.Frame^);
    Exit;
  B799:
    v1 := D.Pool()+75;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 811;
    D.Invoke(D.Target(5),5);
    Exit;
  B811:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 816;
    D.Enter(1,D.Frame^);
    Exit;
  B816:
    v1 := D.Argument();
    v2 := D.Pool()+77;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 828;
    D.Invoke(D.Target(5),5);
    Exit;
  B828:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 833;
    D.Invoke(D.Target(4),1);
    Exit;
  B833:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(843); goto B843 end end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Argument();
    if v1=0 then begin D.Step(828); goto B828 end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 857;
    D.Invoke(D.Target(5),5);
    Exit;
  B857:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 110);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(872); goto B872 end;
  B866:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(872); goto B872 end;
  B870:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(898); goto B898 end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 881;
    D.Invoke(D.Target(1),6);
    Exit;
  B881:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+88;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 896;
    D.Invoke(D.Target(5),5);
    Exit;
  B896:
    D.Release(1);
    begin D.Step(898); goto B898 end;
  B898:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B900, B901, B908, B930, B932, B939, B944, B969, B973, B997, B999, B1004;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      900: goto B900;
      901: goto B901;
      908: goto B908;
      930: goto B930;
      932: goto B932;
      939: goto B939;
      944: goto B944;
      969: goto B969;
      973: goto B973;
      997: goto B997;
      999: goto B999;
      1004: goto B1004;
    else D.Trap('invalid continuation') end;
  B900:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1004); goto B1004 end else begin D.Step(908); goto B908 end;
  B908:
    D.Words[D.Global(3)] := 0;
    v1 := D.Global(5);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(2),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 930;
    D.Invoke(D.Target(1),1);
    Exit;
  B930:
    v1 := D.Argument();
    if v1=0 then begin D.Step(973); goto B973 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Global(5)];
    v2 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 939;
    D.Invoke(D.Target(1),8);
    Exit;
  B939:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 944;
    D.Invoke(D.Target(1),3);
    Exit;
  B944:
    v1 := D.Pool()+90;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(2),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Store(v8);
    v9 := D.Words[D.Global(3)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 969;
    D.Invoke(D.Target(5),5);
    Exit;
  B969:
    D.Release(2);
    begin D.Step(999); goto B999 end;
  B973:
    v1 := D.Pool()+94;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(2),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 997;
    D.Invoke(D.Target(5),5);
    Exit;
  B997:
    D.Release(1);
    begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(901); goto B901 end;
  B1004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1005, B1010, B1018, B1023, B1028, B1041, B1053, B1061, B1063, B1091, B1093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1005: goto B1005;
      1010: goto B1010;
      1018: goto B1018;
      1023: goto B1023;
      1028: goto B1028;
      1041: goto B1041;
      1053: goto B1053;
      1061: goto B1061;
      1063: goto B1063;
      1091: goto B1091;
      1093: goto B1093;
    else D.Trap('invalid continuation') end;
  B1005:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1010); goto B1010 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(1023); goto B1023 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1061); goto B1061 end;
  B1061:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v8,v10)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1091); goto B1091 end;
  B1091:
    begin D.Step(1053); goto B1053 end;
  B1093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1094, B1104, B1110, B1112, B1121, B1123, B1134, B1136;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1094: goto B1094;
      1104: goto B1104;
      1110: goto B1110;
      1112: goto B1112;
      1121: goto B1121;
      1123: goto B1123;
      1134: goto B1134;
      1136: goto B1136;
    else D.Trap('invalid continuation') end;
  B1094:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 63+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1110); goto B1110 end;
  B1110:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1121); goto B1121 end;
  B1121:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 42);
    if v4=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1136:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1104); goto B1104 end;
  end;
  procedure Routine8;
  label B1141, B1163, B1167, B1169, B1171, B1184, B1187, B1200, B1221, B1225, B1233, B1243, B1249, B1250, B1260;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1141: goto B1141;
      1163: goto B1163;
      1167: goto B1167;
      1169: goto B1169;
      1171: goto B1171;
      1184: goto B1184;
      1187: goto B1187;
      1200: goto B1200;
      1221: goto B1221;
      1225: goto B1225;
      1233: goto B1233;
      1243: goto B1243;
      1249: goto B1249;
      1250: goto B1250;
      1260: goto B1260;
    else D.Trap('invalid continuation') end;
  B1141:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 63+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Global(2)] := 0;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Token(0,1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1163;
    D.Invoke(D.Target(1),4);
    Exit;
  B1163:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1169;
    D.Enter(7,D.Frame^);
    Exit;
  B1169:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1187); goto B1187 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Pool()+101;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1184;
    D.Invoke(D.Target(5),5);
    Exit;
  B1184:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1187:
    v1 := D.Pool()+111;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1200;
    D.Invoke(D.Target(5),5);
    Exit;
  B1200:
    D.Release(1);
    v1 := D.Reserve(2);
    v2 := D.Pool()+122;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(11)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1221;
    D.Invoke(D.Target(3),1);
    Exit;
  B1221:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1225;
    D.Enter(6,D.Frame^);
    Exit;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+123;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1250); goto B1250 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Pool()+124;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1243;
    D.Invoke(D.Target(5),5);
    Exit;
  B1243:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1249;
    D.Invoke(D.Target(1),6);
    Exit;
  B1249:
    D.ReturnFrame();
    Exit;
  B1250:
    v1 := D.Pool()+125;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1260;
    D.Invoke(D.Target(5),5);
    Exit;
  B1260:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1261, B1293, B1296, B1315, B1327, B1329, B1337, B1350, B1356, B1364, B1375, B1386, B1392, B1403, B1411, B1425, B1428, B1432, B1436, B1440, B1441, B1459, B1461, B1474, B1479, B1481, B1488, B1503, B1506, B1510, B1516, B1518, B1531, B1533, B1538, B1544, B1548, B1550, B1562, B1570, B1575, B1577, B1590, B1594, B1597, B1603, B1605, B1616, B1635, B1639, B1647, B1657, B1663, B1665, B1675, B1677, B1690, B1694, B1696, B1698, B1702;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1261: goto B1261;
      1293: goto B1293;
      1296: goto B1296;
      1315: goto B1315;
      1327: goto B1327;
      1329: goto B1329;
      1337: goto B1337;
      1350: goto B1350;
      1356: goto B1356;
      1364: goto B1364;
      1375: goto B1375;
      1386: goto B1386;
      1392: goto B1392;
      1403: goto B1403;
      1411: goto B1411;
      1425: goto B1425;
      1428: goto B1428;
      1432: goto B1432;
      1436: goto B1436;
      1440: goto B1440;
      1441: goto B1441;
      1459: goto B1459;
      1461: goto B1461;
      1474: goto B1474;
      1479: goto B1479;
      1481: goto B1481;
      1488: goto B1488;
      1503: goto B1503;
      1506: goto B1506;
      1510: goto B1510;
      1516: goto B1516;
      1518: goto B1518;
      1531: goto B1531;
      1533: goto B1533;
      1538: goto B1538;
      1544: goto B1544;
      1548: goto B1548;
      1550: goto B1550;
      1562: goto B1562;
      1570: goto B1570;
      1575: goto B1575;
      1577: goto B1577;
      1590: goto B1590;
      1594: goto B1594;
      1597: goto B1597;
      1603: goto B1603;
      1605: goto B1605;
      1616: goto B1616;
      1635: goto B1635;
      1639: goto B1639;
      1647: goto B1647;
      1657: goto B1657;
      1663: goto B1663;
      1665: goto B1665;
      1675: goto B1675;
      1677: goto B1677;
      1690: goto B1690;
      1694: goto B1694;
      1696: goto B1696;
      1698: goto B1698;
      1702: goto B1702;
    else D.Trap('invalid continuation') end;
  B1261:
    D.Reserve(10);
    v1 := D.Pool()+171;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+126;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.ResultWord(0);
    PC := 1293;
    D.Invoke(D.Target(4),11);
    Exit;
  B1293:
    PC := 1296;
    D.Invoke(D.Target(1),9);
    Exit;
  B1296:
    v1 := D.Reserve(2);
    v2 := D.Pool()+127;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(12)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1315;
    D.Invoke(D.Target(3),1);
    Exit;
  B1315:
    D.Release(2);
    v1 := D.Pool()+129;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1327;
    D.Invoke(D.Target(5),5);
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1329;
    D.Enter(6,D.Frame^);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+130;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1337); goto B1337 end;
  B1337:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,64);
    begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 47);
    if v4=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1411); goto B1411 end;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(v3) - (100));
    v5 := Ord((v4>=0) and (v4<=13));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1428:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1461); goto B1461 end;
  B1432:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1461); goto B1461 end;
  B1436:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(1461); goto B1461 end;
  B1440:
    v1 := D.Argument();
    begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Pool()+131;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1459;
    D.Invoke(D.Target(5),5);
    Exit;
  B1459:
    D.Release(1);
    begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1386); goto B1386 end;
  B1474:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1350); goto B1350 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1481;
    D.Enter(6,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1488;
    D.Enter(6,D.Frame^);
    Exit;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+136;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+137;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1516;
    D.Invoke(D.Target(1),5);
    Exit;
  B1516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Pool()+138;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1531;
    D.Invoke(D.Target(5),5);
    Exit;
  B1531:
    D.Release(1);
    begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 1538;
    D.Invoke(D.Target(4),1);
    Exit;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1548); goto B1548 end end else begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Pool()+146;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1562;
    D.Invoke(D.Target(5),5);
    Exit;
  B1562:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1575;
    D.Invoke(D.Target(1),7);
    Exit;
  B1575:
    begin D.Step(1481); goto B1481 end;
  B1577:
    v1 := D.Pool()+148;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1590;
    D.Invoke(D.Target(5),5);
    Exit;
  B1590:
    D.Release(1);
    begin D.Step(1481); goto B1481 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1603;
    D.Invoke(D.Target(1),5);
    Exit;
  B1603:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Pool()+154;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1616;
    D.Invoke(D.Target(5),5);
    Exit;
  B1616:
    v1 := D.Reserve(2);
    v2 := D.Pool()+161;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(11)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1635;
    D.Invoke(D.Target(3),1);
    Exit;
  B1635:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1639;
    D.Enter(6,D.Frame^);
    Exit;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+162;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1647); goto B1647 end;
  B1647:
    v1 := D.Pool()+163;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1657;
    D.Invoke(D.Target(5),5);
    Exit;
  B1657:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1663;
    D.Invoke(D.Target(1),6);
    Exit;
  B1663:
    begin D.Step(1481); goto B1481 end;
  B1665:
    v1 := D.Pool()+164;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1675;
    D.Invoke(D.Target(5),5);
    Exit;
  B1675:
    begin D.Step(1481); goto B1481 end;
  B1677:
    v1 := D.Pool()+165;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1690;
    D.Invoke(D.Target(5),5);
    Exit;
  B1690:
    D.Release(1);
    begin D.Step(1481); goto B1481 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1696;
    D.Enter(8,D.Frame^);
    Exit;
  B1696:
    begin D.Step(1481); goto B1481 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1702); goto B1702 end;
  B1702:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1703, B1717, B1723, B1730, B1732, B1743, B1754, B1765, B1776, B1787, B1798, B1809, B1820, B1831, B1842, B1853, B1864, B1875, B1878, B1893, B1896, B1907, B1912, B1918, B1922, B1924, B1936, B1944, B1947, B1956, B1963, B1965, B1972, B1974, B1979, B1981, B1988, B1990, B1995, B1997, B1999, B2001, B2008, B2010, B2017, B2025, B2033, B2047, B2085, B2095, B2104, B2116, B2120, B2121, B2126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1703: goto B1703;
      1717: goto B1717;
      1723: goto B1723;
      1730: goto B1730;
      1732: goto B1732;
      1743: goto B1743;
      1754: goto B1754;
      1765: goto B1765;
      1776: goto B1776;
      1787: goto B1787;
      1798: goto B1798;
      1809: goto B1809;
      1820: goto B1820;
      1831: goto B1831;
      1842: goto B1842;
      1853: goto B1853;
      1864: goto B1864;
      1875: goto B1875;
      1878: goto B1878;
      1893: goto B1893;
      1896: goto B1896;
      1907: goto B1907;
      1912: goto B1912;
      1918: goto B1918;
      1922: goto B1922;
      1924: goto B1924;
      1936: goto B1936;
      1944: goto B1944;
      1947: goto B1947;
      1956: goto B1956;
      1963: goto B1963;
      1965: goto B1965;
      1972: goto B1972;
      1974: goto B1974;
      1979: goto B1979;
      1981: goto B1981;
      1988: goto B1988;
      1990: goto B1990;
      1995: goto B1995;
      1997: goto B1997;
      1999: goto B1999;
      2001: goto B2001;
      2008: goto B2008;
      2010: goto B2010;
      2017: goto B2017;
      2025: goto B2025;
      2033: goto B2033;
      2047: goto B2047;
      2085: goto B2085;
      2095: goto B2095;
      2104: goto B2104;
      2116: goto B2116;
      2120: goto B2120;
      2121: goto B2121;
      2126: goto B2126;
    else D.Trap('invalid continuation') end;
  B1703:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1717;
    D.Invoke(D.Target(3),3);
    Exit;
  B1717:
    v1 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1723;
    D.Invoke(D.Target(3),3);
    Exit;
  B1723:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 1730;
    D.Invoke(D.Target(2),3);
    Exit;
  B1730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Pool()+185;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1743;
    D.Invoke(D.Target(5),5);
    Exit;
  B1743:
    v1 := D.Pool()+192;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1754;
    D.Invoke(D.Target(5),5);
    Exit;
  B1754:
    v1 := D.Pool()+203;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1765;
    D.Invoke(D.Target(5),5);
    Exit;
  B1765:
    v1 := D.Pool()+210;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1776;
    D.Invoke(D.Target(5),5);
    Exit;
  B1776:
    v1 := D.Pool()+223;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1787;
    D.Invoke(D.Target(5),5);
    Exit;
  B1787:
    v1 := D.Pool()+228;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1798;
    D.Invoke(D.Target(5),5);
    Exit;
  B1798:
    v1 := D.Pool()+234;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1809;
    D.Invoke(D.Target(5),5);
    Exit;
  B1809:
    v1 := D.Pool()+239;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1820;
    D.Invoke(D.Target(5),5);
    Exit;
  B1820:
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1831;
    D.Invoke(D.Target(5),5);
    Exit;
  B1831:
    v1 := D.Pool()+261;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1842;
    D.Invoke(D.Target(5),5);
    Exit;
  B1842:
    v1 := D.Pool()+267;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1853;
    D.Invoke(D.Target(5),5);
    Exit;
  B1853:
    v1 := D.Pool()+272;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1864;
    D.Invoke(D.Target(5),5);
    Exit;
  B1864:
    v1 := D.Pool()+283;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1875;
    D.Invoke(D.Target(5),5);
    Exit;
  B1875:
    D.Finished^ := True;
    Exit;
  B1878:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(9)] := 0;
    v1 := D.Global(4);
    v2 := D.Pool()+292;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1893;
    D.Invoke(D.Target(1),1);
    Exit;
  B1893:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1956); goto B1956 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Pool()+293;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1907;
    D.Invoke(D.Target(5),5);
    Exit;
  B1907:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 1912;
    D.Invoke(D.Target(4),1);
    Exit;
  B1912:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1922); goto B1922 end end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Pool()+301;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1936;
    D.Invoke(D.Target(5),5);
    Exit;
  B1936:
    D.Release(1);
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1944); goto B1944 end;
  B1944:
    D.Finished^ := True;
    Exit;
  B1947:
    v1 := D.Global(4);
    v2 := D.Pool()+303;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1956;
    D.Invoke(D.Target(1),2);
    Exit;
  B1956:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 1963;
    D.Invoke(D.Target(2),3);
    Exit;
  B1963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2001); goto B2001 end else begin D.Step(1965); goto B1965 end;
  B1965:
    D.ResultWord(45);
    D.ResultWord(111);
    PC := 1972;
    D.Invoke(D.Target(2),3);
    Exit;
  B1972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1974); goto B1974 end;
  B1974:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1979:
    begin D.Step(2121); goto B2121 end;
  B1981:
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 1988;
    D.Invoke(D.Target(2),3);
    Exit;
  B1988:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1990); goto B1990 end;
  B1990:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1995:
    begin D.Step(2121); goto B2121 end;
  B1997:
    D.ResultWord(0);
    PC := 1999;
    D.Enter(5,D.Frame^);
    Exit;
  B1999:
    begin D.Step(2121); goto B2121 end;
  B2001:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 2008;
    D.Invoke(D.Target(2),3);
    Exit;
  B2008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2120); goto B2120 end else begin D.Step(2010); goto B2010 end;
  B2010:
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 2017;
    D.Invoke(D.Target(2),3);
    Exit;
  B2017:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 2025;
    D.Invoke(D.Target(2),3);
    Exit;
  B2025:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 2033;
    D.Invoke(D.Target(2),3);
    Exit;
  B2033:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(14)] := 0;
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Global(15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Reserve(1);
    D.Words[D.Global(16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+304;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Global(16)];
    v6 := D.ExternalWord(D.Target(2),2);
    v7 := D.Words[D.Global(14)];
    v8 := D.ExternalWord(D.Target(2),3);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2085;
    D.Invoke(D.Target(9),4);
    Exit;
  B2085:
    D.Release(3);
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Token(0,1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2095;
    D.Invoke(D.Target(1),4);
    Exit;
  B2095:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Pool()+305;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2116;
    D.Invoke(D.Target(5),5);
    Exit;
  B2116:
    D.Release(1);
    begin D.Step(2121); goto B2121 end;
  B2120:
    PC := 2121;
    D.Enter(9,D.Frame^);
    Exit;
  B2121:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 2126;
    D.Invoke(D.Target(1),3);
    Exit;
  B2126:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..381: Routine2;
    395..613: Routine1;
    615..713: Routine3;
    716..898: Routine4;
    900..1004: Routine5;
    1005..1093: Routine6;
    1094..1136: Routine7;
    1141..1260: Routine8;
    1261..1702: Routine9;
    1703..2126: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

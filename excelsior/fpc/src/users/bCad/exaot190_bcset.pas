unit ExAot190_bcSet;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/bcSet.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init190(var Image: TCodeModule);
procedure Run190(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init190(var Image: TCodeModule);
  const DataBytes: array[0..1019] of Byte = (
    98,99,83,101,116,0,0,0,78,111,32,109,101,109,111,114,121,0,0,0,206,197,212,32,208,193,205,209,212,201,0,0,
    32,0,0,0,105,110,118,105,115,105,98,108,101,0,0,0,118,105,115,105,98,108,101,32,32,0,0,0,32,32,87,79,
    82,75,32,32,32,0,0,0,206,197,215,201,196,201,205,217,202,0,0,0,215,201,196,201,205,217,202,32,32,0,0,0,
    212,197,203,213,221,201,202,32,32,0,0,0,252,1,0,0,16,2,0,0,36,2,0,0,175,1,0,0,195,1,0,0,
    215,1,0,0,83,116,97,116,101,0,0,0,73,110,118,105,115,116,105,98,108,101,0,0,32,32,86,105,115,105,98,108,
    101,32,0,0,32,32,87,79,82,75,32,32,32,0,0,0,243,212,193,212,213,211,0,0,238,197,215,201,196,201,205,217,
    202,0,0,0,32,247,201,196,201,205,217,202,32,0,0,0,32,244,197,203,213,221,201,202,32,0,0,0,78,97,109,101,
    32,108,97,121,101,114,58,0,233,205,209,32,211,204,207,209,58,0,0,0,37,115,37,99,0,0,0,0,37,115,0,0,
    37,115,0,0,32,32,32,32,32,32,32,67,114,101,97,116,101,32,110,101,119,32,108,97,121,101,114,0,32,32,32,32,
    32,32,32,250,193,215,197,211,212,201,32,206,207,215,217,202,32,211,204,207,202,0,0,0,84,104,105,115,32,110,97,109,
    101,32,97,108,108,114,101,97,100,121,32,101,120,105,115,116,32,33,0,0,244,193,203,207,197,32,201,205,209,32,213,214,
    197,32,197,211,212,216,33,0,78,97,109,101,32,32,108,97,121,101,114,32,32,32,32,32,37,115,32,0,83,116,97,116,
    101,32,108,97,121,101,114,32,32,37,115,32,32,0,0,0,233,205,209,32,211,204,207,209,32,32,32,32,32,32,37,115,
    32,0,0,0,243,212,193,212,213,211,32,211,204,207,209,32,32,32,37,115,32,0,0,0,69,100,105,116,32,108,97,121,
    101,114,32,58,0,0,0,0,240,193,210,193,205,197,212,210,217,32,211,204,207,209,58,0,177,6,0,0,210,6,0,0,
    32,32,32,32,32,76,97,121,101,114,0,0,32,32,32,32,32,243,204,207,201,0,0,0,120,32,120,0,120,32,120,0,
    115,116,101,112,0,0,0,0,71,114,105,100,32,111,110,32,32,32,32,32,0,0,0,0,71,114,105,100,32,111,102,102,
    32,32,32,32,0,0,0,0,32,32,32,71,114,105,100,0,219,193,199,32,208,207,0,0,243,197,212,203,193,32,215,203,
    204,46,32,32,32,32,32,0,243,197,212,203,193,32,215,217,203,204,46,0,32,243,197,212,203,193,0,0,37,115,32,89,
    32,37,102,0,37,115,32,88,32,37,102,0,37,115,32,89,32,37,102,0,37,115,32,88,32,37,102,0,194,9,0,0,
    245,9,0,0,33,10,0,0,115,116,101,112,0,0,0,0,83,116,101,112,32,111,110,32,32,32,32,32,0,0,0,0,
    83,116,101,112,32,111,102,102,32,32,32,32,0,0,0,0,115,116,101,112,32,98,121,32,71,114,105,100,0,0,0,0,
    32,32,32,83,116,101,112,0,219,193,199,32,208,207,0,0,219,193,199,32,208,207,32,243,197,212,203,197,0,0,0,0,
    251,193,199,32,215,203,204,46,32,32,32,32,32,0,0,0,251,193,199,32,215,217,203,204,46,0,0,0,32,251,193,199,
    32,0,0,0,37,115,32,89,32,37,102,0,37,115,32,88,32,37,102,0,37,115,32,89,32,37,102,0,37,115,32,32,
    32,0,0,0,37,115,32,88,32,37,102,0,37,115,32,32,32,0,0,0,245,11,0,0,31,12,0,0,107,12,0,0,
    32,32,32,67,111,108,111,114,0,0,0,0,32,84,121,112,101,32,108,105,110,101,0,0,37,99,0,0,77,111,100,101,
    108,115,0,0,98,99,83,112,101,99,46,102,110,116,0,0,253,253,253,253,253,253,253,253,253,253,253,253,253,253,253,253,
    95,0,0,0,206,197,215,201,196,201,205,217,202,95,0,0,151,15,0,0,128,7,0,0,196,12,0,0,66,13,0,0,
    117,8,0,0,153,10,0,0,146,15,0,0,77,13,0,0,0,13,0,0,108,0,0,0,115,0,0,0,134,0,0,0,
    152,0,0,0,209,0,0,0,148,1,0,0,64,2,0,0,85,3,0,0,151,3,0,0,206,4,0,0,6,6,0,0,
    45,5,0,0,10,7,0,0,50,8,0,0,251,12,0,0,34,14,0,0,0,14,0,0,80,15,0,0);

  begin with Image do begin
    Name := 'bcSet'; Path := Name+'.pas';
    Pool := 228; Procs := 27; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 32; SetLength(Imports,17);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 129;
    Imports[2].Target := 56;
    Imports[3].Target := 37;
    Imports[4].Target := 74;
    Imports[5].Target := 34;
    Imports[6].Target := 185;
    Imports[7].Target := 36;
    Imports[8].Target := 189;
    Imports[9].Target := 187;
    Imports[10].Target := 67;
    Imports[11].Target := 68;
    Imports[12].Target := 134;
    Imports[13].Target := 191;
    Imports[14].Target := 188;
    Imports[15].Target := 183;
    Imports[16].Target := 182;
  end end;

procedure Run190(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B108;
  var v1: LongInt;
  begin
    case PC of
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B108:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(14),3);
    D.Words[D.Global(2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B115, B121, B124, B132, B133;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      115: goto B115;
      121: goto B121;
      124: goto B124;
      132: goto B132;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B115:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    begin D.Step(121); goto B121 end;
  B121:
    PC := 124;
    D.Invoke(D.Target(14),4);
    Exit;
  B124:
    v1 := D.ExternalWord(D.Target(14),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(133); goto B133 end else begin D.Step(132); goto B132 end;
  B132:
    PC := 133;
    D.Enter(9,D.Frame^);
    Exit;
  B133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B134, B142, B150, B151;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      134: goto B134;
      142: goto B142;
      150: goto B150;
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B134:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 142;
    D.Invoke(D.Target(14),6);
    Exit;
  B142:
    v1 := D.ExternalWord(D.Target(14),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(151); goto B151 end else begin D.Step(150); goto B150 end;
  B150:
    PC := 151;
    D.Enter(9,D.Frame^);
    Exit;
  B151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B152, B161, B182, B185, B201, B202, B206;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      152: goto B152;
      161: goto B161;
      182: goto B182;
      185: goto B185;
      201: goto B201;
      202: goto B202;
      206: goto B206;
    else D.Trap('invalid continuation') end;
  B152:
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),13);
    if v1=0 then begin D.Step(185); goto B185 end else begin D.Step(161); goto B161 end;
  B161:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := SarLongInt(v1,1 and 31);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(1),18);
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Pool()+2;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 182;
    D.Invoke(D.Target(9),15);
    Exit;
  B182:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B185:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := SarLongInt(v1,1 and 31);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(1),18);
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    begin D.Step(201); goto B201 end;
  B201:
    D.ResultWord(1);
    begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 206;
    D.Invoke(D.Target(9),15);
    Exit;
  B206:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B209, B231, B247, B255, B264, B281, B306, B310, B315, B322, B329, B342, B350, B359, B376, B401, B403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      209: goto B209;
      231: goto B231;
      247: goto B247;
      255: goto B255;
      264: goto B264;
      281: goto B281;
      306: goto B306;
      310: goto B310;
      315: goto B315;
      322: goto B322;
      329: goto B329;
      342: goto B342;
      350: goto B350;
      359: goto B359;
      376: goto B376;
      401: goto B401;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B209:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.ExternalWord(D.Target(9),17);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 231;
    D.Invoke(D.Target(5),52);
    Exit;
  B231:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.ExternalWord(D.Target(9),17);
    v6 := D.Pool()+8;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 247;
    D.Invoke(D.Target(5),52);
    Exit;
  B247:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    if v2=0 then D.Trap('division by zero');
    v4 := KronosDivide(v3,v2,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(310); goto B310 end else begin D.Step(255); goto B255 end;
  B255:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(281); goto B281 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(264); goto B264 end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := -(1);
    D.ResultWord(v7);
    D.ResultWord(127);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 306;
    D.Invoke(D.Target(12),5);
    Exit;
  B306:
    D.Release(2);
    begin D.Step(329); goto B329 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(329); goto B329 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 322;
    D.Invoke(D.Target(12),1);
    Exit;
  B322:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Argument();
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(0);
    begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),17);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 342;
    D.Invoke(D.Target(5),52);
    Exit;
  B342:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(403); goto B403 end else begin D.Step(350); goto B350 end;
  B350:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(31);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(359); goto B359 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := -(1);
    D.ResultWord(v7);
    D.ResultWord(127);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 401;
    D.Invoke(D.Target(12),5);
    Exit;
  B401:
    D.Release(2);
    begin D.Step(403); goto B403 end;
  B403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B404, B422, B428, B431, B448, B451, B468, B471, B488, B491, B499, B505, B508, B525, B528, B545, B548, B565, B568;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      404: goto B404;
      422: goto B422;
      428: goto B428;
      431: goto B431;
      448: goto B448;
      451: goto B451;
      468: goto B468;
      471: goto B471;
      488: goto B488;
      491: goto B491;
      499: goto B499;
      505: goto B505;
      508: goto B508;
      525: goto B525;
      528: goto B528;
      545: goto B545;
      548: goto B548;
      565: goto B565;
      568: goto B568;
    else D.Trap('invalid continuation') end;
  B404:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+27;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.ExternalWord(D.Target(1),13);
    if v6=0 then begin D.Step(499); goto B499 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(491); goto B491 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B431:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+9;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 448;
    D.Invoke(D.Target(12),4);
    Exit;
  B448:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B451:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+12;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 468;
    D.Invoke(D.Target(12),4);
    Exit;
  B468:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B471:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+15;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 488;
    D.Invoke(D.Target(12),4);
    Exit;
  B488:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B491:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(568); goto B568 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B508:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+18;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 525;
    D.Invoke(D.Target(12),4);
    Exit;
  B525:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B528:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+21;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 545;
    D.Invoke(D.Target(12),4);
    Exit;
  B545:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B548:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+24;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 565;
    D.Invoke(D.Target(12),4);
    Exit;
  B565:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B568:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B576, B587, B631, B646, B656, B669, B679, B692, B702, B704, B748, B763, B773, B786, B796, B809, B819, B823, B827, B831, B834, B839, B841, B845, B851;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      576: goto B576;
      587: goto B587;
      631: goto B631;
      646: goto B646;
      656: goto B656;
      669: goto B669;
      679: goto B679;
      692: goto B692;
      702: goto B702;
      704: goto B704;
      748: goto B748;
      763: goto B763;
      773: goto B773;
      786: goto B786;
      796: goto B796;
      809: goto B809;
      819: goto B819;
      823: goto B823;
      827: goto B827;
      831: goto B831;
      834: goto B834;
      839: goto B839;
      841: goto B841;
      845: goto B845;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B576:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),13);
    if v3=0 then begin D.Step(704); goto B704 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Reserve(7);
    v2 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 3;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (60));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.Words[D.Check(Int64(v1)+5)] := 75;
    v6 := D.ExternalWord(D.Target(9),17);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (5));
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Pool()+33;
    v10 := -(1);
    D.ResultWord(16);
    D.ResultWord(v9);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 631;
    D.Invoke(D.Target(9),45);
    Exit;
  B631:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+35;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 646;
    D.Invoke(D.Target(9),59);
    Exit;
  B646:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(105);
    D.ResultWord(1);
    PC := 656;
    D.Invoke(D.Target(9),47);
    Exit;
  B656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+38;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 669;
    D.Invoke(D.Target(9),59);
    Exit;
  B669:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(118);
    D.ResultWord(1);
    PC := 679;
    D.Invoke(D.Target(9),47);
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+41;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 692;
    D.Invoke(D.Target(9),59);
    Exit;
  B692:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 702;
    D.Invoke(D.Target(9),47);
    Exit;
  B702:
    begin D.Step(819); goto B819 end;
  B704:
    v1 := D.Reserve(7);
    v2 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 3;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (60));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.Words[D.Check(Int64(v1)+5)] := 85;
    v6 := D.ExternalWord(D.Target(9),17);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (5));
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Pool()+44;
    v10 := -(1);
    D.ResultWord(16);
    D.ResultWord(v9);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 748;
    D.Invoke(D.Target(9),45);
    Exit;
  B748:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+46;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 763;
    D.Invoke(D.Target(9),59);
    Exit;
  B763:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(206);
    D.ResultWord(1);
    PC := 773;
    D.Invoke(D.Target(9),47);
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+49;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 786;
    D.Invoke(D.Target(9),59);
    Exit;
  B786:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(215);
    D.ResultWord(1);
    PC := 796;
    D.Invoke(D.Target(9),47);
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+52;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 809;
    D.Invoke(D.Target(9),59);
    Exit;
  B809:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(212);
    D.ResultWord(1);
    PC := 819;
    D.Invoke(D.Target(9),47);
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 823;
    D.Invoke(D.Target(9),49);
    Exit;
  B823:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 827;
    D.Invoke(D.Target(9),51);
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 831;
    D.Invoke(D.Target(9),52);
    Exit;
  B831:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(841); goto B841 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 839;
    D.Invoke(D.Target(9),46);
    Exit;
  B839:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 845;
    D.Invoke(D.Target(9),56);
    Exit;
  B845:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 851;
    D.Invoke(D.Target(9),46);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B853, B859, B886, B889, B916;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      853: goto B853;
      859: goto B859;
      886: goto B886;
      889: goto B889;
      916: goto B916;
    else D.Trap('invalid continuation') end;
  B853:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(1),13);
    if v1=0 then begin D.Step(889); goto B889 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 120;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Pool()+55;
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 886;
    D.Invoke(D.Target(9),17);
    Exit;
  B886:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B889:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 120;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Pool()+58;
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 916;
    D.Invoke(D.Target(9),17);
    Exit;
  B916:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B919, B953, B964, B982, B1028, B1035, B1070, B1088, B1093, B1128, B1143, B1161, B1166, B1195, B1198, B1227;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      919: goto B919;
      953: goto B953;
      964: goto B964;
      982: goto B982;
      1028: goto B1028;
      1035: goto B1035;
      1070: goto B1070;
      1088: goto B1088;
      1093: goto B1093;
      1128: goto B1128;
      1143: goto B1143;
      1161: goto B1161;
      1166: goto B1166;
      1195: goto B1195;
      1198: goto B1198;
      1227: goto B1227;
    else D.Trap('invalid continuation') end;
  B919:
    D.Reserve(5);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Global(6);
    v4 := D.Global(7);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := D.Words[D.Check(Int64(v7)+72)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v11);
    D.ResultWord(8);
    PC := 953;
    D.Enter(11,D.Frame^);
    Exit;
  B953:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1143); goto B1143 end else begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(128);
    D.ResultWord(1);
    PC := 982;
    D.Enter(11,D.Frame^);
    Exit;
  B982:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    D.Bytes[D.ByteIndex(v7,0)] := Byte(0);
    v8 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 127;
    v11 := D.Pool()+61;
    D.ResultWord(v11);
    D.ResultWord(4);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+16)];
    v15 := D.Words[D.Check(Int64(v14)+72)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Words[D.Check(Int64(v18)+(v16))];
    D.Words[D.Check(Int64(v12)+0)] := v19;
    D.Words[D.Check(Int64(v12)+1)] := 0;
    D.RestoreValues(v12);
    D.ResultWord(1);
    PC := 1028;
    D.Invoke(D.Target(12),5);
    Exit;
  B1028:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 1035;
    D.Enter(13,D.Frame^);
    Exit;
  B1035:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v9);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v10 := D.Take();
    D.Words[D.Check(Int64(v2)+0)] := v10;
    v11 := D.Pool()+63;
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 1070;
    D.Invoke(D.Target(12),5);
    Exit;
  B1070:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(127);
    PC := 1088;
    D.Enter(14,D.Frame^);
    Exit;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 1093;
    D.Enter(13,D.Frame^);
    Exit;
  B1093:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v9);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v10 := D.Take();
    D.Words[D.Check(Int64(v2)+0)] := v10;
    v11 := D.Pool()+64;
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 1128;
    D.Invoke(D.Target(12),5);
    Exit;
  B1128:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(964); goto B964 end else begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    D.ResultWord(1);
    PC := 1161;
    D.Enter(11,D.Frame^);
    Exit;
  B1161:
    v1 := D.ExternalWord(D.Target(1),13);
    if v1=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v3) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v7);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v8 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Pool()+65;
    v10 := -(1);
    D.ResultWord(v9);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 1195;
    D.Invoke(D.Target(12),4);
    Exit;
  B1195:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1198:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v3) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v7);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v8 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Pool()+71;
    v10 := -(1);
    D.ResultWord(v9);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 1227;
    D.Invoke(D.Target(12),4);
    Exit;
  B1227:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1230, B1254, B1269, B1274, B1290, B1294, B1310, B1312, B1314, B1323;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1230: goto B1230;
      1254: goto B1254;
      1269: goto B1269;
      1274: goto B1274;
      1290: goto B1290;
      1294: goto B1294;
      1310: goto B1310;
      1312: goto B1312;
      1314: goto B1314;
      1323: goto B1323;
    else D.Trap('invalid continuation') end;
  B1230:
    D.Reserve(4);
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
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.ExternalWord(D.Target(1),14);
    v8 := D.Words[D.Check(Int64(v7)+16)];
    v9 := D.Words[D.Check(Int64(v8)+72)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v7,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.ExternalWord(D.Target(1),13);
    if v1=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1274); goto B1274 end;
  B1274:
    D.Store(240);
    v1 := D.Pool()+78;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1290;
    D.Invoke(D.Target(9),15);
    Exit;
  B1290:
    D.Release(1);
    begin D.Step(1312); goto B1312 end;
  B1294:
    D.Store(240);
    v1 := D.Pool()+85;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1310;
    D.Invoke(D.Target(9),15);
    Exit;
  B1310:
    D.Release(1);
    begin D.Step(1312); goto B1312 end;
  B1312:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1323); goto B1323 end;
  B1323:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1325, B1337, B1342, B1373, B1384, B1398, B1421, B1432, B1434, B1465, B1476, B1490, B1513, B1524, B1535, B1541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1325: goto B1325;
      1337: goto B1337;
      1342: goto B1342;
      1373: goto B1373;
      1384: goto B1384;
      1398: goto B1398;
      1421: goto B1421;
      1432: goto B1432;
      1434: goto B1434;
      1465: goto B1465;
      1476: goto B1476;
      1490: goto B1490;
      1513: goto B1513;
      1524: goto B1524;
      1535: goto B1535;
      1541: goto B1541;
    else D.Trap('invalid continuation') end;
  B1325:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1337;
    D.Invoke(D.Target(9),58);
    Exit;
  B1337:
    v1 := D.ExternalWord(D.Target(1),13);
    if v1=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Store(v3);
    v4 := D.Pool()+90;
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(19);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := D.Words[D.Check(Int64(v7)+72)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Check(v8);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Words[D.Check(Int64(v13)+(v11))];
    D.Words[D.Check(Int64(v5)+0)] := v14;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1373;
    D.Invoke(D.Target(9),59);
    Exit;
  B1373:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(110);
    D.ResultWord(1);
    PC := 1384;
    D.Invoke(D.Target(9),47);
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(11);
    PC := 1398;
    D.Enter(14,D.Frame^);
    Exit;
  B1398:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Store(v3);
    v4 := D.Pool()+95;
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1421;
    D.Invoke(D.Target(9),59);
    Exit;
  B1421:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 1432;
    D.Invoke(D.Target(9),47);
    Exit;
  B1432:
    begin D.Step(1524); goto B1524 end;
  B1434:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Store(v3);
    v4 := D.Pool()+100;
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := D.Words[D.Check(Int64(v7)+72)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Check(v8);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Words[D.Check(Int64(v13)+(v11))];
    D.Words[D.Check(Int64(v5)+0)] := v14;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1465;
    D.Invoke(D.Target(9),59);
    Exit;
  B1465:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(201);
    D.ResultWord(1);
    PC := 1476;
    D.Invoke(D.Target(9),47);
    Exit;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(11);
    PC := 1490;
    D.Enter(14,D.Frame^);
    Exit;
  B1490:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Store(v3);
    v4 := D.Pool()+105;
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1513;
    D.Invoke(D.Target(9),59);
    Exit;
  B1513:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(211);
    D.ResultWord(1);
    PC := 1524;
    D.Invoke(D.Target(9),47);
    Exit;
  B1524:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1535); goto B1535 end;
  B1535:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1541;
    D.Invoke(D.Target(9),57);
    Exit;
  B1541:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1542, B1574, B1575, B1584, B1628, B1632, B1676, B1678, B1680, B1684, B1688, B1692, B1695, B1700, B1701, B1705, B1710, B1713, B1724, B1728, B1730, B1744, B1746, B1764, B1777, B1791, B1793, B1795, B1796, B1800;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1542: goto B1542;
      1574: goto B1574;
      1575: goto B1575;
      1584: goto B1584;
      1628: goto B1628;
      1632: goto B1632;
      1676: goto B1676;
      1678: goto B1678;
      1680: goto B1680;
      1684: goto B1684;
      1688: goto B1688;
      1692: goto B1692;
      1695: goto B1695;
      1700: goto B1700;
      1701: goto B1701;
      1705: goto B1705;
      1710: goto B1710;
      1713: goto B1713;
      1724: goto B1724;
      1728: goto B1728;
      1730: goto B1730;
      1744: goto B1744;
      1746: goto B1746;
      1764: goto B1764;
      1777: goto B1777;
      1791: goto B1791;
      1793: goto B1793;
      1795: goto B1795;
      1796: goto B1796;
      1800: goto B1800;
    else D.Trap('invalid continuation') end;
  B1542:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+118;
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.ExternalWord(D.Target(1),14);
    v8 := D.Words[D.Check(Int64(v7)+16)];
    v9 := D.Words[D.Check(Int64(v8)+72)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Check(v9);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Words[D.Check(Int64(v13)+(v11))];
    v15 := Ord(v14 = 2147483520);
    if v15=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(1),13);
    if v2=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Reserve(7);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (45));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.Words[D.Check(Int64(v1)+5)] := 200;
    v6 := D.ExternalWord(D.Target(9),17);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (6));
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Pool()+110;
    v10 := -(1);
    D.ResultWord(16);
    D.ResultWord(v9);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 1628;
    D.Invoke(D.Target(9),45);
    Exit;
  B1628:
    D.Release(7);
    begin D.Step(1678); goto B1678 end;
  B1632:
    v1 := D.Reserve(7);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (45));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.Words[D.Check(Int64(v1)+5)] := 200;
    v6 := D.ExternalWord(D.Target(9),17);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (6));
    D.Words[D.Check(Int64(v1)+6)] := v8;
    v9 := D.Pool()+114;
    v10 := -(1);
    D.ResultWord(16);
    D.ResultWord(v9);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 1676;
    D.Invoke(D.Target(9),45);
    Exit;
  B1676:
    D.Release(7);
    begin D.Step(1678); goto B1678 end;
  B1678:
    PC := 1680;
    D.Enter(20,D.Frame^);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1684;
    D.Invoke(D.Target(9),49);
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1688;
    D.Invoke(D.Target(9),51);
    Exit;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1692;
    D.Invoke(D.Target(9),52);
    Exit;
  B1692:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1695); goto B1695 end;
  B1695:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1700;
    D.Invoke(D.Target(9),46);
    Exit;
  B1700:
    D.ReturnFrame();
    Exit;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1705;
    D.Invoke(D.Target(9),56);
    Exit;
  B1705:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+60);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (24));
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1724;
    D.Enter(16,D.Frame^);
    Exit;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1728;
    D.Enter(18,D.Frame^);
    Exit;
  B1728:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1730); goto B1730 end;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v8,v9,4);
    PC := 1744;
    D.Enter(20,D.Frame^);
    Exit;
  B1744:
    begin D.Step(1796); goto B1796 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    D.ResultWord(v7);
    D.ResultWord(v5);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (12));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (12));
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1764;
    D.Enter(15,D.Frame^);
    Exit;
  B1764:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    v12 := Ord(v11 = 2);
    if v12=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Words[D.Check(Int64(v6)+(v4))] := 1;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+18)] := v9;
    begin D.Step(1791); goto B1791 end;
  B1791:
    PC := 1793;
    D.Enter(20,D.Frame^);
    Exit;
  B1793:
    begin D.Step(1796); goto B1796 end;
  B1795:
    v1 := D.Argument();
    begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1800;
    D.Invoke(D.Target(9),55);
    Exit;
  B1800:
    begin D.Step(1684); goto B1684 end;
  end;
  procedure Routine21;
  label B1802, B1815, B1821, B1825, B1826, B1828, B1829, B1848, B1852, B1853, B1854, B1873, B1879, B1880, B1899, B1900, B1901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1802: goto B1802;
      1815: goto B1815;
      1821: goto B1821;
      1825: goto B1825;
      1826: goto B1826;
      1828: goto B1828;
      1829: goto B1829;
      1848: goto B1848;
      1852: goto B1852;
      1853: goto B1853;
      1854: goto B1854;
      1873: goto B1873;
      1879: goto B1879;
      1880: goto B1880;
      1899: goto B1899;
      1900: goto B1900;
      1901: goto B1901;
    else D.Trap('invalid continuation') end;
  B1802:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1815;
    D.Enter(16,D.Frame^);
    Exit;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1826); goto B1826 end end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1825;
    D.Enter(18,D.Frame^);
    Exit;
  B1825:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1828); goto B1828 end;
  B1828:
    D.ReturnFrame();
    Exit;
  B1829:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(Int64(v2)+16);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1848;
    D.Enter(11,D.Frame^);
    Exit;
  B1848:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1854); goto B1854 end else begin D.Step(1852); goto B1852 end;
  B1852:
    PC := 1853;
    D.Enter(12,D.Frame^);
    Exit;
  B1853:
    D.ReturnFrame();
    Exit;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Words[D.Check(Int64(v6)+(v4))] := 1;
    v7 := D.ExternalWord(D.Target(1),14);
    v8 := D.Words[D.Check(Int64(v7)+16)];
    v9 := D.Words[D.Check(Int64(v8)+72)];
    D.ResultWord(v9);
    PC := 1873;
    D.Invoke(D.Target(3),11);
    Exit;
  B1873:
    v1 := D.ExternalWord(D.Target(3),36);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1901); goto B1901 end else begin D.Step(1879); goto B1879 end;
  B1879:
    PC := 1880;
    D.Enter(12,D.Frame^);
    Exit;
  B1880:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Check(Int64(v2)+16);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.ExternalWord(D.Target(1),14);
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1899;
    D.Enter(11,D.Frame^);
    Exit;
  B1899:
    PC := 1900;
    D.Enter(12,D.Frame^);
    Exit;
  B1900:
    D.ReturnFrame();
    Exit;
  B1901:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+72)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v9,v10,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1920, B1931, B1964, B1968, B2001, B2003, B2005, B2013, B2024, B2028, B2032, B2036, B2039, B2044, B2045, B2049, B2055, B2063, B2065, B2073, B2075, B2086, B2088, B2096;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1920: goto B1920;
      1931: goto B1931;
      1964: goto B1964;
      1968: goto B1968;
      2001: goto B2001;
      2003: goto B2003;
      2005: goto B2005;
      2013: goto B2013;
      2024: goto B2024;
      2028: goto B2028;
      2032: goto B2032;
      2036: goto B2036;
      2039: goto B2039;
      2044: goto B2044;
      2045: goto B2045;
      2049: goto B2049;
      2055: goto B2055;
      2063: goto B2063;
      2065: goto B2065;
      2073: goto B2073;
      2075: goto B2075;
      2086: goto B2086;
      2088: goto B2088;
      2096: goto B2096;
    else D.Trap('invalid continuation') end;
  B1920:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),13);
    if v3=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1931); goto B1931 end;
  B1931:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (180));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 225;
    D.Words[D.Check(Int64(v1)+4)] := 140;
    v6 := D.Pool()+120;
    v7 := -(1);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 1964;
    D.Invoke(D.Target(9),19);
    Exit;
  B1964:
    D.Release(5);
    begin D.Step(2003); goto B2003 end;
  B1968:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (180));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 225;
    D.Words[D.Check(Int64(v1)+4)] := 140;
    v6 := D.Pool()+123;
    v7 := -(1);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 2001;
    D.Invoke(D.Target(9),19);
    Exit;
  B2001:
    D.Release(5);
    begin D.Step(2003); goto B2003 end;
  B2003:
    PC := 2005;
    D.Enter(17,D.Frame^);
    Exit;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2013;
    D.Invoke(D.Target(9),21);
    Exit;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),14);
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2024;
    D.Invoke(D.Target(9),28);
    Exit;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2028;
    D.Invoke(D.Target(9),24);
    Exit;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2032;
    D.Invoke(D.Target(9),26);
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2036;
    D.Invoke(D.Target(9),27);
    Exit;
  B2036:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2044;
    D.Invoke(D.Target(9),20);
    Exit;
  B2044:
    D.ReturnFrame();
    Exit;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2049;
    D.Invoke(D.Target(9),29);
    Exit;
  B2049:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2075); goto B2075 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2063;
    D.Enter(21,D.Frame^);
    Exit;
  B2063:
    PC := 2065;
    D.Enter(17,D.Frame^);
    Exit;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2073;
    D.Invoke(D.Target(9),21);
    Exit;
  B2073:
    begin D.Step(2028); goto B2028 end;
  B2075:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+30);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (45));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2086;
    D.Enter(19,D.Frame^);
    Exit;
  B2086:
    PC := 2088;
    D.Enter(17,D.Frame^);
    Exit;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2096;
    D.Invoke(D.Target(9),21);
    Exit;
  B2096:
    begin D.Step(2028); goto B2028 end;
  end;
  procedure Routine22;
  label B2098, B2141, B2151, B2153, B2163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2098: goto B2098;
      2141: goto B2141;
      2151: goto B2151;
      2153: goto B2153;
      2163: goto B2163;
    else D.Trap('invalid continuation') end;
  B2098:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Pool()+126;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v8 := D.Reserve(5);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.Words[D.Check(Int64(v8)+2)] := 150;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+4)] := v11;
    D.Words[D.Check(Int64(v8)+3)] := 7;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := -(1);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(2147483520);
    D.ResultWord(v14);
    PC := 2141;
    D.Invoke(D.Target(9),17);
    Exit;
  B2141:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+127;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2153); goto B2153 end else begin D.Step(2151); goto B2151 end;
  B2151:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2163;
    D.Invoke(D.Target(12),16);
    Exit;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2165, B2204, B2269, B2273, B2338, B2340, B2346, B2362, B2366, B2377, B2381, B2392, B2394, B2401, B2425, B2435, B2459, B2469, B2473, B2477, B2481, B2485, B2489, B2494, B2498, B2502, B2508, B2519, B2523, B2529, B2540, B2542, B2549, B2562, B2564, B2589, B2593, B2606, B2608, B2633, B2637, B2638, B2642, B2644, B2648, B2655, B2660, B2662, B2666, B2672, B2684, B2688, B2698, B2707, B2712;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2165: goto B2165;
      2204: goto B2204;
      2269: goto B2269;
      2273: goto B2273;
      2338: goto B2338;
      2340: goto B2340;
      2346: goto B2346;
      2362: goto B2362;
      2366: goto B2366;
      2377: goto B2377;
      2381: goto B2381;
      2392: goto B2392;
      2394: goto B2394;
      2401: goto B2401;
      2425: goto B2425;
      2435: goto B2435;
      2459: goto B2459;
      2469: goto B2469;
      2473: goto B2473;
      2477: goto B2477;
      2481: goto B2481;
      2485: goto B2485;
      2489: goto B2489;
      2494: goto B2494;
      2498: goto B2498;
      2502: goto B2502;
      2508: goto B2508;
      2519: goto B2519;
      2523: goto B2523;
      2529: goto B2529;
      2540: goto B2540;
      2542: goto B2542;
      2549: goto B2549;
      2562: goto B2562;
      2564: goto B2564;
      2589: goto B2589;
      2593: goto B2593;
      2606: goto B2606;
      2608: goto B2608;
      2633: goto B2633;
      2637: goto B2637;
      2638: goto B2638;
      2642: goto B2642;
      2644: goto B2644;
      2648: goto B2648;
      2655: goto B2655;
      2660: goto B2660;
      2662: goto B2662;
      2666: goto B2666;
      2672: goto B2672;
      2684: goto B2684;
      2688: goto B2688;
      2698: goto B2698;
      2707: goto B2707;
      2712: goto B2712;
    else D.Trap('invalid continuation') end;
  B2165:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+159;
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v6;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v7 := D.ExternalWord(D.Target(1),14);
    v8 := D.Words[D.Check(Int64(v7)+17)];
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.ExternalWord(D.Target(1),13);
    if v12=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2204); goto B2204 end;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+128;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+12)] := 103;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Pool()+130;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Pool()+134;
    D.ForwardWords(v5,v6,4);
    v7 := D.Reserve(7);
    v8 := D.Check(D.Frame^+13);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v7)+1)] := 1;
    D.Words[D.Check(Int64(v7)+2)] := 3;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (60));
    D.Words[D.Check(Int64(v7)+4)] := v11;
    D.Words[D.Check(Int64(v7)+5)] := 100;
    v12 := D.ExternalWord(D.Target(9),17);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (5));
    D.Words[D.Check(Int64(v7)+6)] := v14;
    v15 := D.Pool()+138;
    v16 := -(1);
    D.ResultWord(16);
    D.ResultWord(v15);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v16);
    PC := 2269;
    D.Invoke(D.Target(9),45);
    Exit;
  B2269:
    D.Release(7);
    begin D.Step(2340); goto B2340 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+140;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+12)] := 211;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Pool()+142;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Pool()+146;
    D.ForwardWords(v5,v6,3);
    v7 := D.Reserve(7);
    v8 := D.Check(D.Frame^+13);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v7)+1)] := 1;
    D.Words[D.Check(Int64(v7)+2)] := 3;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (60));
    D.Words[D.Check(Int64(v7)+4)] := v11;
    D.Words[D.Check(Int64(v7)+5)] := 100;
    v12 := D.ExternalWord(D.Target(9),17);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (5));
    D.Words[D.Check(Int64(v7)+6)] := v14;
    v15 := D.Pool()+149;
    v16 := -(1);
    D.ResultWord(16);
    D.ResultWord(v15);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v16);
    PC := 2338;
    D.Invoke(D.Target(9),45);
    Exit;
  B2338:
    D.Release(7);
    begin D.Step(2340); goto B2340 end;
  B2340:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2346;
    D.Invoke(D.Target(9),63);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 2362;
    D.Invoke(D.Target(9),48);
    Exit;
  B2362:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2377;
    D.Invoke(D.Target(9),59);
    Exit;
  B2377:
    D.Release(1);
    begin D.Step(2394); goto B2394 end;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2392;
    D.Invoke(D.Target(9),59);
    Exit;
  B2392:
    D.Release(1);
    begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2401;
    D.Invoke(D.Target(9),47);
    Exit;
  B2401:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+151;
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2425;
    D.Invoke(D.Target(9),59);
    Exit;
  B2425:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(121);
    D.ResultWord(1);
    PC := 2435;
    D.Invoke(D.Target(9),47);
    Exit;
  B2435:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+153;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2459;
    D.Invoke(D.Target(9),59);
    Exit;
  B2459:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(120);
    D.ResultWord(1);
    PC := 2469;
    D.Invoke(D.Target(9),47);
    Exit;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2473;
    D.Invoke(D.Target(9),49);
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2477;
    D.Invoke(D.Target(9),51);
    Exit;
  B2477:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2481;
    D.Invoke(D.Target(9),52);
    Exit;
  B2481:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2644); goto B2644 end else begin D.Step(2485); goto B2485 end;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2489;
    D.Invoke(D.Target(9),56);
    Exit;
  B2489:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2494); goto B2494 end;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2498:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(2523); goto B2523 end else begin D.Step(2502); goto B2502 end;
  B2502:
    v1 := D.ExternalWord(D.Target(1),14);
    D.ResultWord(v1);
    PC := 2508;
    D.Invoke(D.Target(1),54);
    Exit;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2519;
    D.Invoke(D.Target(9),59);
    Exit;
  B2519:
    D.Release(1);
    begin D.Step(2542); goto B2542 end;
  B2523:
    v1 := D.ExternalWord(D.Target(1),14);
    D.ResultWord(v1);
    PC := 2529;
    D.Invoke(D.Target(1),53);
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2540;
    D.Invoke(D.Target(9),59);
    Exit;
  B2540:
    D.Release(1);
    begin D.Step(2542); goto B2542 end;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+13)] := v3;
    begin D.Step(2638); goto B2638 end;
  B2549:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (30));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2562;
    D.Enter(22,D.Frame^);
    Exit;
  B2562:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2564); goto B2564 end;
  B2564:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+155;
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2589;
    D.Invoke(D.Target(9),59);
    Exit;
  B2589:
    D.Release(3);
    begin D.Step(2638); goto B2638 end;
  B2593:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (40));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2606;
    D.Enter(22,D.Frame^);
    Exit;
  B2606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2608); goto B2608 end;
  B2608:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+157;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2633;
    D.Invoke(D.Target(9),59);
    Exit;
  B2633:
    D.Release(3);
    begin D.Step(2638); goto B2638 end;
  B2637:
    v1 := D.Argument();
    begin D.Step(2638); goto B2638 end;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2642;
    D.Invoke(D.Target(9),55);
    Exit;
  B2642:
    begin D.Step(2473); goto B2473 end;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(2688); goto B2688 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v3)));
    v5 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v3)));
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2660); goto B2660 end end else begin D.Step(2655); goto B2655 end;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v3)));
    v5 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v3)));
    v6 := Ord(v4 <> v5);
    D.ResultWord(v6);
    begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2688); goto B2688 end else begin D.Step(2662); goto B2662 end;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2666;
    D.Invoke(D.Target(9),50);
    Exit;
  B2666:
    v1 := D.ExternalWord(D.Target(1),14);
    D.ResultWord(v1);
    PC := 2672;
    D.Invoke(D.Target(1),54);
    Exit;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.ExternalWord(D.Target(1),14);
    D.ResultWord(v5);
    PC := 2684;
    D.Invoke(D.Target(1),53);
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2688;
    D.Invoke(D.Target(9),49);
    Exit;
  B2688:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    if v6=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2698); goto B2698 end;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    PC := 2707;
    D.Invoke(D.Target(1),32);
    Exit;
  B2707:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 2712;
    D.Invoke(D.Target(9),46);
    Exit;
  B2712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2713, B2743, B2817, B2821, B2895, B2897, B2903, B2919, B2929, B2940, B2944, B2955, B2957, B2964, B2988, B2998, B3022, B3032, B3036, B3040, B3044, B3048, B3052, B3057, B3061, B3069, B3073, B3084, B3088, B3099, B3103, B3117, B3119, B3145, B3169, B3177, B3179, B3193, B3195, B3221, B3245, B3253, B3255, B3256, B3260, B3262, B3267;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2713: goto B2713;
      2743: goto B2743;
      2817: goto B2817;
      2821: goto B2821;
      2895: goto B2895;
      2897: goto B2897;
      2903: goto B2903;
      2919: goto B2919;
      2929: goto B2929;
      2940: goto B2940;
      2944: goto B2944;
      2955: goto B2955;
      2957: goto B2957;
      2964: goto B2964;
      2988: goto B2988;
      2998: goto B2998;
      3022: goto B3022;
      3032: goto B3032;
      3036: goto B3036;
      3040: goto B3040;
      3044: goto B3044;
      3048: goto B3048;
      3052: goto B3052;
      3057: goto B3057;
      3061: goto B3061;
      3069: goto B3069;
      3073: goto B3073;
      3084: goto B3084;
      3088: goto B3088;
      3099: goto B3099;
      3103: goto B3103;
      3117: goto B3117;
      3119: goto B3119;
      3145: goto B3145;
      3169: goto B3169;
      3177: goto B3177;
      3179: goto B3179;
      3193: goto B3193;
      3195: goto B3195;
      3221: goto B3221;
      3245: goto B3245;
      3253: goto B3253;
      3255: goto B3255;
      3256: goto B3256;
      3260: goto B3260;
      3262: goto B3262;
      3267: goto B3267;
    else D.Trap('invalid continuation') end;
  B2713:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+205;
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v7 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v7;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v8 := D.ExternalWord(D.Target(1),13);
    if v8=0 then begin D.Step(2821); goto B2821 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+162;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+10)] := 103;
    D.Words[D.Check(D.Frame^+9)] := 115;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Pool()+164;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Pool()+168;
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Pool()+172;
    D.ForwardWords(v7,v8,4);
    v9 := D.Reserve(7);
    v10 := D.Check(D.Frame^+13);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v9)+1)] := 1;
    D.Words[D.Check(Int64(v9)+2)] := 4;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) - (70));
    D.Words[D.Check(Int64(v9)+4)] := v13;
    D.Words[D.Check(Int64(v9)+5)] := 100;
    v14 := D.ExternalWord(D.Target(9),17);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) + (5));
    D.Words[D.Check(Int64(v9)+6)] := v16;
    v17 := D.Pool()+176;
    v18 := -(1);
    D.ResultWord(16);
    D.ResultWord(v17);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v18);
    PC := 2817;
    D.Invoke(D.Target(9),45);
    Exit;
  B2817:
    D.Release(7);
    begin D.Step(2897); goto B2897 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+178;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+10)] := 199;
    D.Words[D.Check(D.Frame^+9)] := 219;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+180;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Pool()+184;
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Pool()+188;
    D.ForwardWords(v7,v8,3);
    v9 := D.Reserve(7);
    v10 := D.Check(D.Frame^+13);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v9)+1)] := 1;
    D.Words[D.Check(Int64(v9)+2)] := 3;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) - (70));
    D.Words[D.Check(Int64(v9)+4)] := v13;
    D.Words[D.Check(Int64(v9)+5)] := 100;
    v14 := D.ExternalWord(D.Target(9),17);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) + (5));
    D.Words[D.Check(Int64(v9)+6)] := v16;
    v17 := D.Pool()+191;
    v18 := -(1);
    D.ResultWord(16);
    D.ResultWord(v17);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v18);
    PC := 2895;
    D.Invoke(D.Target(9),45);
    Exit;
  B2895:
    D.Release(7);
    begin D.Step(2897); goto B2897 end;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2903;
    D.Invoke(D.Target(9),63);
    Exit;
  B2903:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 2919;
    D.Invoke(D.Target(9),48);
    Exit;
  B2919:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+14)];
    if v3=0 then begin D.Step(2944); goto B2944 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2940;
    D.Invoke(D.Target(9),59);
    Exit;
  B2940:
    D.Release(1);
    begin D.Step(2957); goto B2957 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2955;
    D.Invoke(D.Target(9),59);
    Exit;
  B2955:
    D.Release(1);
    begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2964;
    D.Invoke(D.Target(9),47);
    Exit;
  B2964:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+193;
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2988;
    D.Invoke(D.Target(9),59);
    Exit;
  B2988:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(121);
    D.ResultWord(1);
    PC := 2998;
    D.Invoke(D.Target(9),47);
    Exit;
  B2998:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+195;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 3022;
    D.Invoke(D.Target(9),59);
    Exit;
  B3022:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(120);
    D.ResultWord(1);
    PC := 3032;
    D.Invoke(D.Target(9),47);
    Exit;
  B3032:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3036;
    D.Invoke(D.Target(9),49);
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3040;
    D.Invoke(D.Target(9),51);
    Exit;
  B3040:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3044;
    D.Invoke(D.Target(9),52);
    Exit;
  B3044:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3262); goto B3262 end else begin D.Step(3048); goto B3048 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3052;
    D.Invoke(D.Target(9),56);
    Exit;
  B3052:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3255); goto B3255 end else begin D.Step(3057); goto B3057 end;
  B3057:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3061:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+14)] := v3;
    PC := 3069;
    D.Invoke(D.Target(1),32);
    Exit;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(3088); goto B3088 end else begin D.Step(3073); goto B3073 end;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3084;
    D.Invoke(D.Target(9),59);
    Exit;
  B3084:
    D.Release(1);
    begin D.Step(3256); goto B3256 end;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3099;
    D.Invoke(D.Target(9),59);
    Exit;
  B3099:
    D.Release(1);
    begin D.Step(3256); goto B3256 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+20);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (30));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3117;
    D.Enter(22,D.Frame^);
    Exit;
  B3117:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+197;
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 3145;
    D.Invoke(D.Target(9),59);
    Exit;
  B3145:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+199;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3169;
    D.Invoke(D.Target(9),59);
    Exit;
  B3169:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+15)] := 0;
    PC := 3177;
    D.Invoke(D.Target(1),32);
    Exit;
  B3177:
    begin D.Step(3256); goto B3256 end;
  B3179:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+20);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (40));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3193;
    D.Enter(22,D.Frame^);
    Exit;
  B3193:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3195); goto B3195 end;
  B3195:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+201;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 3221;
    D.Invoke(D.Target(9),59);
    Exit;
  B3221:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Pool()+203;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3245;
    D.Invoke(D.Target(9),59);
    Exit;
  B3245:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+15)] := 0;
    PC := 3253;
    D.Invoke(D.Target(1),32);
    Exit;
  B3253:
    begin D.Step(3256); goto B3256 end;
  B3255:
    v1 := D.Argument();
    begin D.Step(3256); goto B3256 end;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3260;
    D.Invoke(D.Target(9),55);
    Exit;
  B3260:
    begin D.Step(3036); goto B3036 end;
  B3262:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 3267;
    D.Invoke(D.Target(9),46);
    Exit;
  B3267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3268, B3281, B3287, B3303, B3307, B3311, B3315, B3319;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3268: goto B3268;
      3281: goto B3281;
      3287: goto B3287;
      3303: goto B3303;
      3307: goto B3307;
      3311: goto B3311;
      3315: goto B3315;
      3319: goto B3319;
    else D.Trap('invalid continuation') end;
  B3268:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(9)];
    v4 := D.ExternalWord(D.Target(11),3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3281;
    D.Invoke(D.Target(9),54);
    Exit;
  B3281:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3287;
    D.Invoke(D.Target(9),63);
    Exit;
  B3287:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 3303;
    D.Invoke(D.Target(9),48);
    Exit;
  B3303:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 3307;
    D.Invoke(D.Target(9),49);
    Exit;
  B3307:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 3311;
    D.Invoke(D.Target(9),51);
    Exit;
  B3311:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 3315;
    D.Invoke(D.Target(9),50);
    Exit;
  B3315:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 3319;
    D.Invoke(D.Target(9),56);
    Exit;
  B3319:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(11),3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3323;
  var v1, v2: LongInt;
  begin
    case PC of
      3323: goto B3323;
    else D.Trap('invalid continuation') end;
  B3323:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3328, B3343, B3349, B3365, B3369, B3373, B3377, B3379, B3385, B3389, B3393;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3328: goto B3328;
      3343: goto B3343;
      3349: goto B3349;
      3365: goto B3365;
      3369: goto B3369;
      3373: goto B3373;
      3377: goto B3377;
      3379: goto B3379;
      3385: goto B3385;
      3389: goto B3389;
      3393: goto B3393;
    else D.Trap('invalid continuation') end;
  B3328:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 3343;
    D.Invoke(D.Target(9),54);
    Exit;
  B3343:
    v1 := D.Words[D.Global(10)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3349;
    D.Invoke(D.Target(9),63);
    Exit;
  B3349:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 3365;
    D.Invoke(D.Target(9),48);
    Exit;
  B3365:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 3369;
    D.Invoke(D.Target(9),49);
    Exit;
  B3369:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 3373;
    D.Invoke(D.Target(9),51);
    Exit;
  B3373:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 3377;
    D.Invoke(D.Target(9),52);
    Exit;
  B3377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3389); goto B3389 end else begin D.Step(3379); goto B3379 end;
  B3379:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    PC := 3385;
    D.Invoke(D.Target(9),56);
    Exit;
  B3385:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+0)] := v3;
    begin D.Step(3389); goto B3389 end;
  B3389:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 3393;
    D.Invoke(D.Target(9),50);
    Exit;
  B3393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3394, B3404;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3394: goto B3394;
      3404: goto B3404;
    else D.Trap('invalid continuation') end;
  B3394:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalAddress(D.Target(11),4);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3404;
    D.Enter(8,D.Frame^);
    Exit;
  B3404:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3405, B3419, B3430, B3439, B3457, B3466, B3475, B3510, B3521, B3527, B3543, B3551, B3557, B3561, B3565, B3567, B3576, B3583;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3405: goto B3405;
      3419: goto B3419;
      3430: goto B3430;
      3439: goto B3439;
      3457: goto B3457;
      3466: goto B3466;
      3475: goto B3475;
      3510: goto B3510;
      3521: goto B3521;
      3527: goto B3527;
      3543: goto B3543;
      3551: goto B3551;
      3557: goto B3557;
      3561: goto B3561;
      3565: goto B3565;
      3567: goto B3567;
      3576: goto B3576;
      3583: goto B3583;
    else D.Trap('invalid continuation') end;
  B3405:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(13)];
    v5 := D.ExternalWord(D.Target(1),16);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(3466); goto B3466 end else begin D.Step(3419); goto B3419 end;
  B3419:
    v1 := D.Global(12);
    v2 := D.Global(13);
    v3 := D.ExternalWord(D.Target(1),16);
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 3430;
    D.Enter(11,D.Frame^);
    Exit;
  B3430:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3466); goto B3466 end else begin D.Step(3439); goto B3439 end;
  B3439:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.ResultWord(1);
    PC := 3457;
    D.Enter(11,D.Frame^);
    Exit;
  B3457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3439); goto B3439 end else begin D.Step(3466); goto B3466 end;
  B3466:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3521); goto B3521 end else begin D.Step(3475); goto B3475 end;
  B3475:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(13)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.Store(v8);
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v9 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.ExternalWord(D.Target(1),15);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.ExternalWord(D.Target(1),16);
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v10)+(v11))];
    v14 := -(1);
    D.ResultWord(v13);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v14);
    PC := 3510;
    D.Invoke(D.Target(12),4);
    Exit;
  B3510:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3475); goto B3475 end else begin D.Step(3521); goto B3521 end;
  B3521:
    v1 := D.Words[D.Global(11)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3527;
    D.Invoke(D.Target(9),31);
    Exit;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 3543;
    D.Invoke(D.Target(5),5);
    Exit;
  B3543:
    v1 := D.Words[D.Global(11)];
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3551;
    D.Invoke(D.Target(9),21);
    Exit;
  B3551:
    v1 := D.Words[D.Global(11)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3557;
    D.Invoke(D.Target(9),28);
    Exit;
  B3557:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 3561;
    D.Invoke(D.Target(9),26);
    Exit;
  B3561:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 3565;
    D.Invoke(D.Target(9),27);
    Exit;
  B3565:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3583); goto B3583 end else begin D.Step(3567); goto B3567 end;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v3);
    PC := 3576;
    D.Invoke(D.Target(9),29);
    Exit;
  B3576:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.ExternalWord(D.Target(1),16);
    v3 := D.Argument();
    if (v3<0) or (v3>v2) then D.Trap('range');
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(v3))];
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    begin D.Step(3583); goto B3583 end;
  B3583:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3584, B3615;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      3584: goto B3584;
      3615: goto B3615;
    else D.Trap('invalid continuation') end;
  B3584:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v18);
    D.ResultWord(v23);
    PC := 3615;
    D.Invoke(D.Target(5),38);
    Exit;
  B3615:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3618, B3667, B3675, B3691, B3702, B3723, B3732, B3738, B3777, B3785, B3811, B3817, B3865, B3876, B3906;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3618: goto B3618;
      3667: goto B3667;
      3675: goto B3675;
      3691: goto B3691;
      3702: goto B3702;
      3723: goto B3723;
      3732: goto B3732;
      3738: goto B3738;
      3777: goto B3777;
      3785: goto B3785;
      3811: goto B3811;
      3817: goto B3817;
      3865: goto B3865;
      3876: goto B3876;
      3906: goto B3906;
    else D.Trap('invalid continuation') end;
  B3618:
    D.Reserve(6);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(7);
    v4 := D.Global(10);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v3)+1)] := 7;
    D.Words[D.Check(Int64(v3)+2)] := 1;
    D.Words[D.Check(Int64(v3)+3)] := 50;
    D.Words[D.Check(Int64(v3)+4)] := 50;
    D.Words[D.Check(Int64(v3)+5)] := 28;
    D.Words[D.Check(Int64(v3)+6)] := 28;
    v5 := D.Pool()+208;
    v6 := -(1);
    D.ResultWord(16);
    D.ResultWord(v5);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3667;
    D.Invoke(D.Target(9),45);
    Exit;
  B3667:
    D.Release(7);
    v1 := D.Words[D.Global(10)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3675;
    D.Invoke(D.Target(9),63);
    Exit;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := 15;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 6;
    begin D.Step(3691); goto B3691 end;
  B3691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3702;
    D.Invoke(D.Target(9),64);
    Exit;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],2);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    PC := 3723;
    D.Enter(25,D.Frame^);
    Exit;
  B3723:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3732); goto B3732 end;
  B3732:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3738;
    D.Enter(25,D.Frame^);
    Exit;
  B3738:
    v1 := D.Reserve(7);
    v2 := D.Global(9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.Words[D.Check(Int64(v1)+3)] := 50;
    D.Words[D.Check(Int64(v1)+4)] := 50;
    D.Words[D.Check(Int64(v1)+5)] := 28;
    D.Words[D.Check(Int64(v1)+6)] := 28;
    v3 := D.Pool()+211;
    v4 := -(1);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3777;
    D.Invoke(D.Target(9),45);
    Exit;
  B3777:
    D.Release(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3785;
    D.Invoke(D.Target(9),63);
    Exit;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := 15;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(3811); goto B3811 end;
  B3811:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3817;
    D.Invoke(D.Target(9),64);
    Exit;
  B3817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v5)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(Int64(v5)+3)] := v13;
    v14 := D.ExternalWord(D.Target(9),19);
    v15 := D.Pool()+214;
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(2);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(16) + (v17));
    D.Words[D.Check(Int64(v16)+0)] := v18;
    D.RestoreValues(v16);
    D.ResultWord(0);
    PC := 3865;
    D.Invoke(D.Target(5),47);
    Exit;
  B3865:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3811); goto B3811 end else begin D.Step(3876); goto B3876 end;
  B3876:
    v1 := D.Reserve(5);
    v2 := D.Global(11);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    D.Words[D.Check(Int64(v1)+4)] := 90;
    v3 := D.Pool()+215;
    v4 := -(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3906;
    D.Invoke(D.Target(9),19);
    Exit;
  B3906:
    D.Release(5);
    v1 := D.Global(12);
    v2 := D.Global(13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3920, B3930, B3936, B3939, B3945, B3951, B3954, B3968, B3982, B3985;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3920: goto B3920;
      3930: goto B3930;
      3936: goto B3936;
      3939: goto B3939;
      3945: goto B3945;
      3951: goto B3951;
      3954: goto B3954;
      3968: goto B3968;
      3982: goto B3982;
      3985: goto B3985;
    else D.Trap('invalid continuation') end;
  B3920:
    v1 := D.ExternalAddress(D.Target(9),19);
    v2 := D.Pool()+217;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 3930;
    D.Invoke(D.Target(16),3);
    Exit;
  B3930:
    v1 := D.ExternalWord(D.Target(16),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3939); goto B3939 end else begin D.Step(3936); goto B3936 end;
  B3936:
    D.Trap('TRAP 72');
    Exit;
  B3939:
    v1 := D.ExternalWord(D.Target(9),19);
    D.ResultWord(v1);
    PC := 3945;
    D.Invoke(D.Target(16),6);
    Exit;
  B3945:
    v1 := D.ExternalWord(D.Target(16),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3954); goto B3954 end else begin D.Step(3951); goto B3951 end;
  B3951:
    D.Trap('TRAP 72');
    Exit;
  B3954:
    v1 := D.ExternalWord(D.Target(9),17);
    v2 := D.Pool()+220;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3968;
    D.Invoke(D.Target(5),52);
    Exit;
  B3968:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(9),17);
    v3 := D.Pool()+225;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3982;
    D.Invoke(D.Target(5),52);
    Exit;
  B3982:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    PC := 3985;
    D.Enter(24,D.Frame^);
    Exit;
  B3985:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3986;
  var v1, v2: LongInt;
  begin
    case PC of
      3986: goto B3986;
    else D.Trap('invalid continuation') end;
  B3986:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3991, B4009;
  var v1, v2: LongInt;
  begin
    case PC of
      3991: goto B3991;
      4009: goto B4009;
    else D.Trap('invalid continuation') end;
  B3991:
    D.Words[D.Global(6)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(7)] := v1;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(13)] := v2;
    PC := 4009;
    D.Enter(26,D.Frame^);
    Exit;
  B4009:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..108: Routine9;
    115..133: Routine10;
    134..151: Routine11;
    152..206: Routine12;
    209..403: Routine13;
    404..568: Routine14;
    576..851: Routine15;
    853..916: Routine16;
    919..1227: Routine17;
    1230..1323: Routine18;
    1325..1541: Routine20;
    1542..1800: Routine19;
    1802..1901: Routine21;
    1920..2096: Routine1;
    2098..2163: Routine22;
    2165..2712: Routine4;
    2713..3267: Routine5;
    3268..3319: Routine2;
    3323..3323: Routine23;
    3328..3393: Routine8;
    3394..3404: Routine3;
    3405..3583: Routine7;
    3584..3615: Routine25;
    3618..3906: Routine24;
    3920..3985: Routine26;
    3986..3986: Routine6;
    3991..4009: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

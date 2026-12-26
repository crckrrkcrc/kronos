unit ExAot169_mas;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/mas.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init169(var Image: TCodeModule);
procedure Run169(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init169(var Image: TCodeModule);
  const DataBytes: array[0..1467] of Byte = (
    109,97,115,0,42,42,42,32,117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111,102,32,116,101,120,116,92,110,
    0,0,0,0,114,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,37,45,49,54,46,49,54,115,32,37,100,92,
    110,0,0,0,114,111,109,58,32,37,115,92,110,0,0,0,119,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,
    34,37,115,34,32,37,37,115,92,110,0,0,37,45,50,52,46,50,50,115,37,48,52,104,32,32,37,48,53,98,92,110,
    0,0,0,0,108,105,115,116,58,32,37,115,92,110,0,0,119,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,
    34,37,115,34,32,37,37,115,92,110,0,0,37,115,0,0,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
    2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,0,0,0,2,2,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,2,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,2,2,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
    2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
    2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,117,110,107,110,111,119,110,32,115,121,109,98,111,108,58,32,
    37,104,0,0,89,4,0,0,97,4,0,0,114,4,0,0,97,4,0,0,97,4,0,0,97,4,0,0,76,4,0,0,
    80,4,0,0,97,4,0,0,97,4,0,0,39,4,0,0,39,4,0,0,76,4,0,0,97,4,0,0,97,4,0,0,
    97,4,0,0,97,4,0,0,97,4,0,0,72,4,0,0,72,4,0,0,72,4,0,0,72,4,0,0,72,4,0,0,
    72,4,0,0,72,4,0,0,72,4,0,0,72,4,0,0,72,4,0,0,76,4,0,0,97,4,0,0,39,4,0,0,
    76,4,0,0,39,4,0,0,97,4,0,0,76,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,
    39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,
    39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,
    39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,76,4,0,0,97,4,0,0,
    76,4,0,0,76,4,0,0,97,4,0,0,97,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,
    39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,
    39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,
    39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,39,4,0,0,76,4,0,0,97,4,0,0,
    76,4,0,0,92,110,0,0,37,51,100,58,32,37,115,92,110,0,0,0,37,115,32,45,45,32,37,115,92,110,0,0,
    101,120,112,101,99,116,101,100,32,34,37,99,34,0,0,0,101,120,112,101,99,116,101,100,32,105,100,101,110,116,0,0,
    101,120,112,101,99,116,101,100,32,110,117,109,98,101,114,0,100,111,117,98,108,101,32,100,101,99,108,97,114,97,116,105,
    111,110,0,0,105,110,118,105,115,105,98,108,101,32,111,98,106,101,99,116,32,45,45,32,0,0,0,0,101,120,112,101,
    99,116,101,100,32,118,97,108,117,101,0,0,105,108,108,101,103,97,108,32,98,105,116,32,110,117,109,98,101,114,0,0,
    101,120,112,101,99,116,101,100,32,70,73,69,76,68,32,111,114,32,71,69,78,69,82,73,67,0,0,0,70,73,69,76,
    68,0,0,0,71,69,78,69,82,73,67,0,84,82,65,78,83,76,65,84,69,0,0,0,102,105,101,108,100,32,99,111,
    110,102,108,105,99,116,32,105,110,32,98,105,116,32,37,100,0,0,0,0,110,111,116,32,122,101,114,111,32,112,97,114,
    105,116,121,32,98,105,116,0,42,42,42,32,37,123,125,32,37,123,125,32,42,42,42,92,110,0,0,0,105,108,108,101,
    103,97,108,32,118,97,108,117,101,32,111,102,32,112,97,114,105,116,121,32,98,105,116,0,68,85,77,77,89,0,0,0,
    68,69,70,65,85,76,84,0,80,65,82,73,84,89,0,0,68,85,77,77,89,0,0,0,68,69,70,65,85,76,84,0,
    80,65,82,73,84,89,0,0,37,115,37,99,0,0,0,0,37,115,37,99,0,0,0,0,45,45,32,112,97,115,115,32,
    49,92,110,0,108,115,116,0,45,45,32,112,97,115,115,32,50,92,110,0,114,111,109,0,215,10,0,0,156,0,0,0,
    214,0,0,0,91,1,0,0,202,1,0,0,45,2,0,0,174,2,0,0,225,2,0,0,62,3,0,0,117,4,0,0,
    105,3,0,0,121,3,0,0,20,4,0,0,238,4,0,0,254,4,0,0,12,5,0,0,21,5,0,0,30,5,0,0,
    62,5,0,0,82,5,0,0,112,5,0,0,156,5,0,0,192,5,0,0,217,5,0,0,82,6,0,0,140,6,0,0,
    190,6,0,0,6,7,0,0,99,7,0,0,143,7,0,0,193,7,0,0,93,8,0,0,117,8,0,0,156,8,0,0,
    30,9,0,0,78,9,0,0,109,9,0,0,188,9,0,0,122,10,0,0,27,0,0,0,2,32,0,0,26,0,0,0,
    2,0,0,0,23,0,0,0,64,0,0,0,22,0,0,0,64,0,0,0,21,0,0,0,64,0,0,0,20,0,0,0,
    64,0,0,0,19,0,0,0,0,1,0,0,14,0,0,0,8,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'mas'; Path := Name+'.pas';
    Pool := 310; Procs := 39; Code := Procs;
    Multi := 9; Extra := 8780;
    Globals := 41; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 37;
    Imports[2].Target := 36;
    Imports[3].Target := 34;
    Imports[4].Target := 7;
    Imports[5].Target := 32;
  end end;

procedure Run169(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B156, B169, B171, B173, B184, B203;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      156: goto B156;
      169: goto B169;
      171: goto B171;
      173: goto B173;
      184: goto B184;
      203: goto B203;
    else D.Trap('invalid continuation') end;
  B156:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(171); goto B171 end else begin D.Step(169); goto B169 end;
  B169:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B171:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 30);
    if v4=0 then begin D.Step(203); goto B203 end else begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(3)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Global(3);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(173); goto B173 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Global(3);
    Inc(D.Words[D.Check(v4)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B214, B226, B228, B239, B243, B255, B261, B280, B288, B297, B302, B317, B322, B344;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      214: goto B214;
      226: goto B226;
      228: goto B228;
      239: goto B239;
      243: goto B243;
      255: goto B255;
      261: goto B261;
      280: goto B280;
      288: goto B288;
      297: goto B297;
      302: goto B302;
      317: goto B317;
      322: goto B322;
      344: goto B344;
    else D.Trap('invalid continuation') end;
  B214:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 226;
    D.Enter(1,D.Frame^);
    Exit;
  B226:
    v1 := D.Argument();
    if v1=0 then begin D.Step(243); goto B243 end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 239;
    D.Invoke(D.Target(2),5);
    Exit;
  B239:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B243:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 255;
    D.Invoke(D.Target(4),1);
    Exit;
  B255:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(288); goto B288 end else begin D.Step(261); goto B261 end;
  B261:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+10;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 280;
    D.Invoke(D.Target(2),7);
    Exit;
  B280:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B288:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 297;
    D.Invoke(D.Target(4),18);
    Exit;
  B297:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 302;
    D.Invoke(D.Target(5),3);
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 317;
    D.Invoke(D.Target(4),34);
    Exit;
  B317:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 322;
    D.Invoke(D.Target(4),3);
    Exit;
  B322:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 344;
    D.Invoke(D.Target(2),5);
    Exit;
  B344:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B347, B362, B377, B385, B404, B412, B419, B424, B430, B449, B457;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      347: goto B347;
      362: goto B362;
      377: goto B377;
      385: goto B385;
      404: goto B404;
      412: goto B412;
      419: goto B419;
      424: goto B424;
      430: goto B430;
      449: goto B449;
      457: goto B457;
    else D.Trap('invalid continuation') end;
  B347:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 362;
    D.Invoke(D.Target(2),5);
    Exit;
  B362:
    D.Release(1);
    v1 := D.Check(D.Frame^+9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Pool()+20;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 377;
    D.Invoke(D.Target(4),2);
    Exit;
  B377:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(412); goto B412 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+21;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 404;
    D.Invoke(D.Target(2),7);
    Exit;
  B404:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B412:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 419;
    D.Invoke(D.Target(4),35);
    Exit;
  B419:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 424;
    D.Invoke(D.Target(4),3);
    Exit;
  B424:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(457); goto B457 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+24;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 449;
    D.Invoke(D.Target(2),7);
    Exit;
  B449:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B457:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B458, B499, B503, B509, B514, B517, B522, B535, B556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      458: goto B458;
      499: goto B499;
      503: goto B503;
      509: goto B509;
      514: goto B514;
      517: goto B517;
      522: goto B522;
      535: goto B535;
      556: goto B556;
    else D.Trap('invalid continuation') end;
  B458:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 63;
    v8 := D.Pool()+27;
    D.ResultWord(v8);
    D.ResultWord(20);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+2)] := v12;
    D.RestoreValues(v9);
    D.ResultWord(2);
    PC := 499;
    D.Invoke(D.Target(3),4);
    Exit;
  B499:
    D.Release(5);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 63);
    if v2=0 then begin D.Step(556); goto B556 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Bytes[D.ByteIndex(v2,v1)];
    if v3=0 then begin D.Step(556); goto B556 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(535); goto B535 end else begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 535;
    D.Invoke(D.Target(5),3);
    Exit;
  B535:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(11)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Global(11)] := v10;
    begin D.Step(503); goto B503 end;
  B556:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B557, B575, B590, B598, B617, B625, B638, B643, B649, B668, B676, B685;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      557: goto B557;
      575: goto B575;
      590: goto B590;
      598: goto B598;
      617: goto B617;
      625: goto B625;
      638: goto B638;
      643: goto B643;
      649: goto B649;
      668: goto B668;
      676: goto B676;
      685: goto B685;
    else D.Trap('invalid continuation') end;
  B557:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Pool()+33;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 575;
    D.Invoke(D.Target(2),5);
    Exit;
  B575:
    D.Release(1);
    v1 := D.Check(D.Frame^+6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+36;
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 590;
    D.Invoke(D.Target(4),2);
    Exit;
  B590:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(625); goto B625 end else begin D.Step(598); goto B598 end;
  B598:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+37;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 617;
    D.Invoke(D.Target(2),7);
    Exit;
  B617:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 638;
    D.Invoke(D.Target(4),35);
    Exit;
  B638:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 643;
    D.Invoke(D.Target(4),3);
    Exit;
  B643:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+40;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 668;
    D.Invoke(D.Target(2),7);
    Exit;
  B668:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B676:
    v1 := D.Global(9);
    v2 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 685;
    D.Invoke(D.Target(5),3);
    Exit;
  B685:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B686, B696, B722;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      686: goto B686;
      696: goto B696;
      722: goto B722;
    else D.Trap('invalid continuation') end;
  B686:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 696;
    D.Invoke(D.Target(5),1);
    Exit;
  B696:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v5 := D.Pool()+43;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 722;
    D.Invoke(D.Target(3),4);
    Exit;
  B722:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+10)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B737, B744, B748, B754, B758, B765, B772, B779, B786, B793, B800, B802, B809, B816, B823;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      737: goto B737;
      744: goto B744;
      748: goto B748;
      754: goto B754;
      758: goto B758;
      765: goto B765;
      772: goto B772;
      779: goto B779;
      786: goto B786;
      793: goto B793;
      800: goto B800;
      802: goto B802;
      809: goto B809;
      816: goto B816;
      823: goto B823;
    else D.Trap('invalid continuation') end;
  B737:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(754); goto B754 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 748;
    D.Enter(6,D.Frame^);
    Exit;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(793); goto B793 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(786); goto B786 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 779;
    D.Enter(6,D.Frame^);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(758); goto B758 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(802); goto B802 end else begin D.Step(800); goto B800 end;
  B800:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(823); goto B823 end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 816;
    D.Enter(6,D.Frame^);
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(758); goto B758 end;
  end;
  procedure Routine8;
  label B830, B835, B841, B843, B850, B852, B859, B866;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      830: goto B830;
      835: goto B835;
      841: goto B841;
      843: goto B843;
      850: goto B850;
      852: goto B852;
      859: goto B859;
      866: goto B866;
    else D.Trap('invalid continuation') end;
  B830:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(843); goto B843 end else begin D.Step(841); goto B841 end;
  B841:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(852); goto B852 end else begin D.Step(850); goto B850 end;
  B850:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(866); goto B866 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(835); goto B835 end;
  B866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(835); goto B835 end;
  end;
  procedure Routine10;
  label B873, B878, B879;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      873: goto B873;
      878: goto B878;
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B873:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(879); goto B879 end else begin D.Step(878); goto B878 end;
  B878:
    PC := 879;
    D.Enter(2,D.Frame^);
    Exit;
  B879:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(13)] := v4;
    v5 := D.Global(6);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B889, B897, B907, B918, B927, B940, B948, B949, B951, B955, B957, B960, B964, B969, B984, B988, B992, B997, B1005, B1010, B1017, B1020, B1025, B1040;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      889: goto B889;
      897: goto B897;
      907: goto B907;
      918: goto B918;
      927: goto B927;
      940: goto B940;
      948: goto B948;
      949: goto B949;
      951: goto B951;
      955: goto B955;
      957: goto B957;
      960: goto B960;
      964: goto B964;
      969: goto B969;
      984: goto B984;
      988: goto B988;
      992: goto B992;
      997: goto B997;
      1005: goto B1005;
      1010: goto B1010;
      1017: goto B1017;
      1020: goto B1020;
      1025: goto B1025;
      1040: goto B1040;
    else D.Trap('invalid continuation') end;
  B889:
    D.Reserve(5);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(918); goto B918 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) - (48));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(951); goto B951 end;
  B918:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(63) shr (v2 and 31)));
    if v3=0 then begin D.Step(940); goto B940 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) - (65));
    v5 := LongInt(Int64(v4) + (10));
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    begin D.Step(951); goto B951 end;
  B940:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 46);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(957); goto B957 end else begin D.Step(948); goto B948 end;
  B948:
    PC := 949;
    D.Enter(10,D.Frame^);
    Exit;
  B949:
    begin D.Step(957); goto B957 end;
  B951:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 955;
    D.Enter(10,D.Frame^);
    Exit;
  B955:
    begin D.Step(897); goto B897 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(988); goto B988 end else begin D.Step(960); goto B960 end;
  B960:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(984); goto B984 end else begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(964); goto B964 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  B988:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1010); goto B1010 end else begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(992); goto B992 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 8);
    if v4=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.Trap('TRAP 65');
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1020); goto B1020 end;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1044, B1050, B1060, B1063, B1065, B1076, B1086, B1096, B1097, B1100, B1103, B1104, B1105, B1111, B1113, B1120, B1121, B1132, B1138, B1139;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1044: goto B1044;
      1050: goto B1050;
      1060: goto B1060;
      1063: goto B1063;
      1065: goto B1065;
      1076: goto B1076;
      1086: goto B1086;
      1096: goto B1096;
      1097: goto B1097;
      1100: goto B1100;
      1103: goto B1103;
      1104: goto B1104;
      1105: goto B1105;
      1111: goto B1111;
      1113: goto B1113;
      1120: goto B1120;
      1121: goto B1121;
      1132: goto B1132;
      1138: goto B1138;
      1139: goto B1139;
    else D.Trap('invalid continuation') end;
  B1044:
    D.Reserve(1);
    v1 := D.Pool()+113;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (30));
    v3 := Ord((v2>=0) and (v2<=95));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1063:
    D.Words[D.Global(15)] := 0;
    begin D.Step(1065); goto B1065 end;
  B1065:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(13)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(15);
    Inc(D.Words[D.Check(v4)],1);
    PC := 1076;
    D.Enter(10,D.Frame^);
    Exit;
  B1076:
    v1 := D.Pool()+44;
    v2 := D.Words[D.Global(13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  B1096:
    PC := 1097;
    D.Enter(11,D.Frame^);
    Exit;
  B1097:
    D.Words[D.Global(12)] := 1;
    D.ReturnFrame();
    Exit;
  B1100:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(12)] := v1;
    PC := 1103;
    D.Enter(10,D.Frame^);
    Exit;
  B1103:
    D.ReturnFrame();
    Exit;
  B1104:
    PC := 1105;
    D.Enter(10,D.Frame^);
    Exit;
  B1105:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1111); goto B1111 end;
  B1111:
    begin D.Step(1138); goto B1138 end;
  B1113:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Global(8)] := v2;
    begin D.Step(1138); goto B1138 end;
  B1120:
    v1 := D.Argument();
    begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Pool()+108;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1132;
    D.Enter(9,D.Frame^);
    Exit;
  B1132:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1138:
    PC := 1139;
    D.Enter(10,D.Frame^);
    Exit;
  B1139:
    begin D.Step(1050); goto B1050 end;
  end;
  procedure Routine9;
  label B1141, B1155, B1165, B1169, B1174, B1193, B1204, B1209, B1219, B1238, B1259;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1141: goto B1141;
      1155: goto B1155;
      1165: goto B1165;
      1169: goto B1169;
      1174: goto B1174;
      1193: goto B1193;
      1204: goto B1204;
      1209: goto B1209;
      1219: goto B1219;
      1238: goto B1238;
      1259: goto B1259;
    else D.Trap('invalid continuation') end;
  B1141:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1155;
    D.Invoke(D.Target(2),5);
    Exit;
  B1155:
    v1 := D.Pool()+209;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1165;
    D.Invoke(D.Target(2),5);
    Exit;
  B1165:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1169); goto B1169 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(36);
    v3 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 30);
    if v5=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1204); goto B1204 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Pool()+210;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Global(7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v6);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1259;
    D.Invoke(D.Target(2),5);
    Exit;
  B1259:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1262, B1275;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1262: goto B1262;
      1275: goto B1275;
    else D.Trap('invalid continuation') end;
  B1262:
    D.SaveValues();
    v1 := D.Pool()+213;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1275;
    D.Enter(9,D.Frame^);
    Exit;
  B1275:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1278, B1289;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1278: goto B1278;
      1289: goto B1289;
    else D.Trap('invalid continuation') end;
  B1278:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+216;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1289;
    D.Enter(9,D.Frame^);
    Exit;
  B1289:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1292, B1300;
  var v1, v2: LongInt;
  begin
    case PC of
      1292: goto B1292;
      1300: goto B1300;
    else D.Trap('invalid continuation') end;
  B1292:
    v1 := D.Pool()+220;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1300;
    D.Enter(9,D.Frame^);
    Exit;
  B1300:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1301, B1309;
  var v1, v2: LongInt;
  begin
    case PC of
      1301: goto B1301;
      1309: goto B1309;
    else D.Trap('invalid continuation') end;
  B1301:
    v1 := D.Pool()+224;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1309;
    D.Enter(9,D.Frame^);
    Exit;
  B1309:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1310, B1323, B1325, B1329, B1338, B1341;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1310: goto B1310;
      1323: goto B1323;
      1325: goto B1325;
      1329: goto B1329;
      1338: goto B1338;
      1341: goto B1341;
    else D.Trap('invalid continuation') end;
  B1310:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v5);
    PC := 1323;
    D.Enter(7,D.Frame^);
    Exit;
  B1323:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1329); goto B1329 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    D.ReturnFrame();
    Exit;
  B1329:
    v1 := D.Pool()+228;
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1338;
    D.Enter(13,D.Frame^);
    Exit;
  B1338:
    D.Finished^ := True;
    Exit;
  B1341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1342, B1352, B1354, B1360;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1342: goto B1342;
      1352: goto B1352;
      1354: goto B1354;
      1360: goto B1360;
    else D.Trap('invalid continuation') end;
  B1342:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 1352;
    D.Enter(8,D.Frame^);
    Exit;
  B1352:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1360:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1362, B1372, B1374, B1379, B1388, B1391;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1362: goto B1362;
      1372: goto B1372;
      1374: goto B1374;
      1379: goto B1379;
      1388: goto B1388;
      1391: goto B1391;
    else D.Trap('invalid continuation') end;
  B1362:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 1372;
    D.Enter(8,D.Frame^);
    Exit;
  B1372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1379:
    v1 := D.Pool()+233;
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1388;
    D.Enter(13,D.Frame^);
    Exit;
  B1388:
    D.Finished^ := True;
    Exit;
  B1391:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1392, B1400, B1405, B1408, B1413, B1414, B1419, B1424, B1432, B1435;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1392: goto B1392;
      1400: goto B1400;
      1405: goto B1405;
      1408: goto B1408;
      1413: goto B1413;
      1414: goto B1414;
      1419: goto B1419;
      1424: goto B1424;
      1432: goto B1432;
      1435: goto B1435;
    else D.Trap('invalid continuation') end;
  B1392:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1405;
    D.Enter(18,D.Frame^);
    Exit;
  B1405:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1413;
    D.Enter(19,D.Frame^);
    Exit;
  B1413:
    D.ReturnFrame();
    Exit;
  B1414:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1424:
    v1 := D.Pool()+239;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1432;
    D.Enter(9,D.Frame^);
    Exit;
  B1432:
    D.Finished^ := True;
    Exit;
  B1435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1436, B1438, B1444, B1447, B1448, B1451, B1452, B1457, B1459, B1462, B1467, B1468, B1470, B1471;
  var v1, v2: LongInt;
  begin
    case PC of
      1436: goto B1436;
      1438: goto B1438;
      1444: goto B1444;
      1447: goto B1447;
      1448: goto B1448;
      1451: goto B1451;
      1452: goto B1452;
      1457: goto B1457;
      1459: goto B1459;
      1462: goto B1462;
      1467: goto B1467;
      1468: goto B1468;
      1470: goto B1470;
      1471: goto B1471;
    else D.Trap('invalid continuation') end;
  B1436:
    v1 := D.Argument();
    D.Store(v1);
    PC := 1438;
    D.Enter(12,D.Frame^);
    Exit;
  B1438:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 125);
    if v2=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1444); goto B1444 end;
  B1444:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1447); goto B1447 end;
  B1447:
    PC := 1448;
    D.Enter(15,D.Frame^);
    Exit;
  B1448:
    D.Finished^ := True;
    Exit;
  B1451:
    PC := 1452;
    D.Enter(12,D.Frame^);
    Exit;
  B1452:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1457); goto B1457 end;
  B1457:
    PC := 1459;
    D.Enter(16,D.Frame^);
    Exit;
  B1459:
    D.Finished^ := True;
    Exit;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1467;
    D.Enter(17,D.Frame^);
    Exit;
  B1467:
    PC := 1468;
    D.Enter(12,D.Frame^);
    Exit;
  B1468:
    begin D.Step(1438); goto B1438 end;
  B1470:
    PC := 1471;
    D.Enter(12,D.Frame^);
    Exit;
  B1471:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1472, B1478, B1484;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1472: goto B1472;
      1478: goto B1478;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B1472:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1478;
    D.Invoke(D.Target(5),1);
    Exit;
  B1478:
    v1 := D.Global(17);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1484;
    D.Enter(17,D.Frame^);
    Exit;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1497, B1504, B1507, B1508, B1511, B1515, B1516, B1524, B1525, B1530, B1532, B1535, B1537, B1543, B1558, B1567, B1570, B1576, B1590, B1592, B1598, B1603, B1609, B1610, B1616, B1617;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1497: goto B1497;
      1504: goto B1504;
      1507: goto B1507;
      1508: goto B1508;
      1511: goto B1511;
      1515: goto B1515;
      1516: goto B1516;
      1524: goto B1524;
      1525: goto B1525;
      1530: goto B1530;
      1532: goto B1532;
      1535: goto B1535;
      1537: goto B1537;
      1543: goto B1543;
      1558: goto B1558;
      1567: goto B1567;
      1570: goto B1570;
      1576: goto B1576;
      1590: goto B1590;
      1592: goto B1592;
      1598: goto B1598;
      1603: goto B1603;
      1609: goto B1609;
      1610: goto B1610;
      1616: goto B1616;
      1617: goto B1617;
    else D.Trap('invalid continuation') end;
  B1497:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 1504;
    D.Enter(12,D.Frame^);
    Exit;
  B1504:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1507); goto B1507 end;
  B1507:
    PC := 1508;
    D.Enter(15,D.Frame^);
    Exit;
  B1508:
    D.Finished^ := True;
    Exit;
  B1511:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1515;
    D.Enter(22,D.Frame^);
    Exit;
  B1515:
    PC := 1516;
    D.Enter(12,D.Frame^);
    Exit;
  B1516:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 94);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1524); goto B1524 end;
  B1524:
    PC := 1525;
    D.Enter(12,D.Frame^);
    Exit;
  B1525:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1530); goto B1530 end;
  B1530:
    PC := 1532;
    D.Enter(16,D.Frame^);
    Exit;
  B1532:
    D.Finished^ := True;
    Exit;
  B1535:
    begin D.Step(1543); goto B1543 end;
  B1537:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 > 63);
    if v4=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Pool()+243;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1567;
    D.Enter(9,D.Frame^);
    Exit;
  B1567:
    D.Finished^ := True;
    Exit;
  B1570:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1576;
    D.Invoke(D.Target(5),1);
    Exit;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    PC := 1590;
    D.Enter(12,D.Frame^);
    Exit;
  B1590:
    begin D.Step(1516); goto B1516 end;
  B1592:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 123);
    if v2=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1603;
    D.Enter(21,D.Frame^);
    Exit;
  B1603:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1609); goto B1609 end;
  B1609:
    PC := 1610;
    D.Enter(12,D.Frame^);
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1616;
    D.Enter(20,D.Frame^);
    Exit;
  B1616:
    PC := 1617;
    D.Enter(12,D.Frame^);
    Exit;
  B1617:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1618, B1625, B1628, B1629, B1632, B1636, B1637, B1640, B1641, B1644, B1650, B1655, B1661, B1664, B1667, B1668, B1674, B1675;
  var v1, v2: LongInt;
  begin
    case PC of
      1618: goto B1618;
      1625: goto B1625;
      1628: goto B1628;
      1629: goto B1629;
      1632: goto B1632;
      1636: goto B1636;
      1637: goto B1637;
      1640: goto B1640;
      1641: goto B1641;
      1644: goto B1644;
      1650: goto B1650;
      1655: goto B1655;
      1661: goto B1661;
      1664: goto B1664;
      1667: goto B1667;
      1668: goto B1668;
      1674: goto B1674;
      1675: goto B1675;
    else D.Trap('invalid continuation') end;
  B1618:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 1625;
    D.Enter(12,D.Frame^);
    Exit;
  B1625:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1628); goto B1628 end;
  B1628:
    PC := 1629;
    D.Enter(15,D.Frame^);
    Exit;
  B1629:
    D.Finished^ := True;
    Exit;
  B1632:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1636;
    D.Enter(22,D.Frame^);
    Exit;
  B1636:
    PC := 1637;
    D.Enter(12,D.Frame^);
    Exit;
  B1637:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1640); goto B1640 end;
  B1640:
    PC := 1641;
    D.Enter(15,D.Frame^);
    Exit;
  B1641:
    D.Finished^ := True;
    Exit;
  B1644:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1650;
    D.Enter(19,D.Frame^);
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,3);
    PC := 1655;
    D.Enter(12,D.Frame^);
    Exit;
  B1655:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 61);
    if v2=0 then begin D.Step(1667); goto B1667 end else begin D.Step(1661); goto B1661 end;
  B1661:
    D.ResultWord(61);
    PC := 1664;
    D.Enter(14,D.Frame^);
    Exit;
  B1664:
    D.Finished^ := True;
    Exit;
  B1667:
    PC := 1668;
    D.Enter(12,D.Frame^);
    Exit;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1674;
    D.Enter(20,D.Frame^);
    Exit;
  B1674:
    PC := 1675;
    D.Enter(12,D.Frame^);
    Exit;
  B1675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1676, B1679, B1688, B1691, B1699, B1701, B1702, B1710, B1712, B1713, B1722, B1725;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1676: goto B1676;
      1679: goto B1679;
      1688: goto B1688;
      1691: goto B1691;
      1699: goto B1699;
      1701: goto B1701;
      1702: goto B1702;
      1710: goto B1710;
      1712: goto B1712;
      1713: goto B1713;
      1722: goto B1722;
      1725: goto B1725;
    else D.Trap('invalid continuation') end;
  B1676:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Pool()+248;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1688;
    D.Enter(9,D.Frame^);
    Exit;
  B1688:
    D.Finished^ := True;
    Exit;
  B1691:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+255;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1699); goto B1699 end;
  B1699:
    PC := 1701;
    D.Enter(23,D.Frame^);
    Exit;
  B1701:
    D.ReturnFrame();
    Exit;
  B1702:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+257;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1710); goto B1710 end;
  B1710:
    PC := 1712;
    D.Enter(24,D.Frame^);
    Exit;
  B1712:
    D.ReturnFrame();
    Exit;
  B1713:
    v1 := D.Pool()+248;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1722;
    D.Enter(9,D.Frame^);
    Exit;
  B1722:
    D.Finished^ := True;
    Exit;
  B1725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1726, B1735, B1741, B1743, B1744, B1745, B1747, B1752, B1764, B1766, B1771, B1776, B1797;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1726: goto B1726;
      1735: goto B1735;
      1741: goto B1741;
      1743: goto B1743;
      1744: goto B1744;
      1745: goto B1745;
      1747: goto B1747;
      1752: goto B1752;
      1764: goto B1764;
      1766: goto B1766;
      1771: goto B1771;
      1776: goto B1776;
      1797: goto B1797;
    else D.Trap('invalid continuation') end;
  B1726:
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1741); goto B1741 end end else begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+259;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1741); goto B1741 end;
  B1741:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1743); goto B1743 end;
  B1743:
    D.ReturnFrame();
    Exit;
  B1744:
    PC := 1745;
    D.Enter(12,D.Frame^);
    Exit;
  B1745:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    PC := 1764;
    D.Enter(12,D.Frame^);
    Exit;
  B1764:
    begin D.Step(1747); goto B1747 end;
  B1766:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1797); goto B1797 end else begin D.Step(1776); goto B1776 end;
  B1776:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v4))] := v5;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(1771); goto B1771 end;
  B1797:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1798, B1802, B1807, B1811, B1818, B1822, B1834, B1846, B1858, B1863, B1890;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1798: goto B1798;
      1802: goto B1802;
      1807: goto B1807;
      1811: goto B1811;
      1818: goto B1818;
      1822: goto B1822;
      1834: goto B1834;
      1846: goto B1846;
      1858: goto B1858;
      1863: goto B1863;
      1890: goto B1890;
    else D.Trap('invalid continuation') end;
  B1798:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1890); goto B1890 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(1818); goto B1818 end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1822); goto B1822 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1822); goto B1822 end;
  B1822:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v1 <> v5);
    if v6=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1846); goto B1846 end;
  B1846:
    v1 := D.Pool()+262;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1858;
    D.Enter(9,D.Frame^);
    Exit;
  B1858:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1863:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Global(23)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>63) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 1;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.Words[D.Check(D.Frame^+5)] := v11;
    begin D.Step(1802); goto B1802 end;
  B1890:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1891, B1898, B1899, B1902, B1908, B1909, B1915, B1921, B1922, B1923, B1928, B1933, B1934;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1891: goto B1891;
      1898: goto B1898;
      1899: goto B1899;
      1902: goto B1902;
      1908: goto B1908;
      1909: goto B1909;
      1915: goto B1915;
      1921: goto B1921;
      1922: goto B1922;
      1923: goto B1923;
      1928: goto B1928;
      1933: goto B1933;
      1934: goto B1934;
    else D.Trap('invalid continuation') end;
  B1891:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1898); goto B1898 end;
  B1898:
    PC := 1899;
    D.Enter(15,D.Frame^);
    Exit;
  B1899:
    D.Finished^ := True;
    Exit;
  B1902:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1908;
    D.Enter(19,D.Frame^);
    Exit;
  B1908:
    PC := 1909;
    D.Enter(12,D.Frame^);
    Exit;
  B1909:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 61);
    if v2=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1921;
    D.Enter(27,D.Frame^);
    Exit;
  B1921:
    D.ReturnFrame();
    Exit;
  B1922:
    PC := 1923;
    D.Enter(12,D.Frame^);
    Exit;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1928;
    D.Enter(20,D.Frame^);
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1933;
    D.Enter(27,D.Frame^);
    Exit;
  B1933:
    PC := 1934;
    D.Enter(12,D.Frame^);
    Exit;
  B1934:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1935, B1951, B1957, B1958, B1959, B1961, B1967, B1970, B1973, B1974, B1980, B1982, B1984;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1935: goto B1935;
      1951: goto B1951;
      1957: goto B1957;
      1958: goto B1958;
      1959: goto B1959;
      1961: goto B1961;
      1967: goto B1967;
      1970: goto B1970;
      1973: goto B1973;
      1974: goto B1974;
      1980: goto B1980;
      1982: goto B1982;
      1984: goto B1984;
    else D.Trap('invalid continuation') end;
  B1935:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(21)];
    D.ForwardWords(v3,v4,64);
    begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1957); goto B1957 end;
  B1957:
    PC := 1958;
    D.Enter(12,D.Frame^);
    Exit;
  B1958:
    PC := 1959;
    D.Enter(12,D.Frame^);
    Exit;
  B1959:
    begin D.Step(1951); goto B1951 end;
  B1961:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 91);
    if v2=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1967); goto B1967 end;
  B1967:
    D.ResultWord(91);
    PC := 1970;
    D.Enter(14,D.Frame^);
    Exit;
  B1970:
    D.Finished^ := True;
    Exit;
  B1973:
    PC := 1974;
    D.Enter(12,D.Frame^);
    Exit;
  B1974:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 93);
    if v2=0 then begin D.Step(1984); goto B1984 end else begin D.Step(1980); goto B1980 end;
  B1980:
    PC := 1982;
    D.Enter(28,D.Frame^);
    Exit;
  B1982:
    begin D.Step(1974); goto B1974 end;
  B1984:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1985, B1992, B2004, B2013, B2018, B2037, B2049, B2056, B2077, B2088, B2109, B2119, B2121, B2138, B2140;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1985: goto B1985;
      1992: goto B1992;
      2004: goto B2004;
      2013: goto B2013;
      2018: goto B2018;
      2037: goto B2037;
      2049: goto B2049;
      2056: goto B2056;
      2077: goto B2077;
      2088: goto B2088;
      2109: goto B2109;
      2119: goto B2119;
      2121: goto B2121;
      2138: goto B2138;
      2140: goto B2140;
    else D.Trap('invalid continuation') end;
  B1985:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(24)];
    if v2=0 then begin D.Step(2049); goto B2049 end else begin D.Step(1992); goto B1992 end;
  B1992:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2004); goto B2004 end;
  B2004:
    v1 := D.Pool()+269;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2013;
    D.Enter(9,D.Frame^);
    Exit;
  B2013:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 63;
    begin D.Step(2018); goto B2018 end;
  B2018:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2018); goto B2018 end else begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    begin D.Step(2049); goto B2049 end;
  B2049:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 31;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(2056); goto B2056 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 63;
    D.Words[D.Check(D.Frame^+8)] := 32;
    begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(2088); goto B2088 end else begin D.Step(2109); goto B2109 end;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 2119;
    D.Invoke(D.Target(6),3);
    Exit;
  B2119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Pool()+274;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2138;
    D.Invoke(D.Target(2),5);
    Exit;
  B2138:
    D.Release(2);
    begin D.Step(2140); goto B2140 end;
  B2140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2141, B2142, B2148, B2151, B2154, B2156, B2164;
  var v1, v2: LongInt;
  begin
    case PC of
      2141: goto B2141;
      2142: goto B2142;
      2148: goto B2148;
      2151: goto B2151;
      2154: goto B2154;
      2156: goto B2156;
      2164: goto B2164;
    else D.Trap('invalid continuation') end;
  B2141:
    PC := 2142;
    D.Enter(12,D.Frame^);
    Exit;
  B2142:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 91);
    if v2=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2148); goto B2148 end;
  B2148:
    D.ResultWord(91);
    PC := 2151;
    D.Enter(14,D.Frame^);
    Exit;
  B2151:
    D.Finished^ := True;
    Exit;
  B2154:
    PC := 2156;
    D.Enter(29,D.Frame^);
    Exit;
  B2156:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,64);
    PC := 2164;
    D.Enter(12,D.Frame^);
    Exit;
  B2164:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2165, B2166, B2171, B2173, B2176, B2190, B2199, B2202, B2203;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2165: goto B2165;
      2166: goto B2166;
      2171: goto B2171;
      2173: goto B2173;
      2176: goto B2176;
      2190: goto B2190;
      2199: goto B2199;
      2202: goto B2202;
      2203: goto B2203;
    else D.Trap('invalid continuation') end;
  B2165:
    PC := 2166;
    D.Enter(12,D.Frame^);
    Exit;
  B2166:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2171); goto B2171 end;
  B2171:
    PC := 2173;
    D.Enter(16,D.Frame^);
    Exit;
  B2173:
    D.Finished^ := True;
    Exit;
  B2176:
    D.Words[D.Global(24)] := 1;
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(25)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v2 > 63);
    if v3=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Pool()+279;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2199;
    D.Enter(9,D.Frame^);
    Exit;
  B2199:
    D.Finished^ := True;
    Exit;
  B2202:
    PC := 2203;
    D.Enter(12,D.Frame^);
    Exit;
  B2203:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2204, B2210, B2218, B2219, B2224, B2226, B2229, B2235, B2240, B2242, B2245, B2251, B2255, B2264, B2287, B2297, B2320, B2333;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2204: goto B2204;
      2210: goto B2210;
      2218: goto B2218;
      2219: goto B2219;
      2224: goto B2224;
      2226: goto B2226;
      2229: goto B2229;
      2235: goto B2235;
      2240: goto B2240;
      2242: goto B2242;
      2245: goto B2245;
      2251: goto B2251;
      2255: goto B2255;
      2264: goto B2264;
      2287: goto B2287;
      2297: goto B2297;
      2320: goto B2320;
      2333: goto B2333;
    else D.Trap('invalid continuation') end;
  B2204:
    D.Reserve(3);
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+286;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2218); goto B2218 end;
  B2218:
    PC := 2219;
    D.Enter(12,D.Frame^);
    Exit;
  B2219:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2224); goto B2224 end;
  B2224:
    PC := 2226;
    D.Enter(16,D.Frame^);
    Exit;
  B2226:
    D.Finished^ := True;
    Exit;
  B2229:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 2235;
    D.Enter(12,D.Frame^);
    Exit;
  B2235:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2245); goto B2245 end else begin D.Step(2240); goto B2240 end;
  B2240:
    PC := 2242;
    D.Enter(16,D.Frame^);
    Exit;
  B2242:
    D.Finished^ := True;
    Exit;
  B2245:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    PC := 2251;
    D.Enter(12,D.Frame^);
    Exit;
  B2251:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2255); goto B2255 end;
  B2255:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 31;
    begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2264); goto B2264 end else begin D.Step(2287); goto B2287 end;
  B2287:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 32;
    D.Words[D.Check(D.Frame^+6)] := 63;
    begin D.Step(2297); goto B2297 end;
  B2297:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(26)];
    D.ResultWord(v3);
    PC := 2333;
    D.Enter(30,D.Frame^);
    Exit;
  B2333:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2334, B2337, B2338, B2346, B2347, B2353, B2354, B2356, B2364, B2365, B2366, B2368, B2376, B2377, B2378, B2379, B2381;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2334: goto B2334;
      2337: goto B2337;
      2338: goto B2338;
      2346: goto B2346;
      2347: goto B2347;
      2353: goto B2353;
      2354: goto B2354;
      2356: goto B2356;
      2364: goto B2364;
      2365: goto B2365;
      2366: goto B2366;
      2368: goto B2368;
      2376: goto B2376;
      2377: goto B2377;
      2378: goto B2378;
      2379: goto B2379;
      2381: goto B2381;
    else D.Trap('invalid continuation') end;
  B2334:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2338); goto B2338 end else begin D.Step(2337); goto B2337 end;
  B2337:
    D.ReturnFrame();
    Exit;
  B2338:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+288;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2356); goto B2356 end else begin D.Step(2346); goto B2346 end;
  B2346:
    PC := 2347;
    D.Enter(12,D.Frame^);
    Exit;
  B2347:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 93);
    if v2=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2353); goto B2353 end;
  B2353:
    PC := 2354;
    D.Enter(12,D.Frame^);
    Exit;
  B2354:
    begin D.Step(2334); goto B2334 end;
  B2356:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+290;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2364); goto B2364 end;
  B2364:
    PC := 2365;
    D.Enter(12,D.Frame^);
    Exit;
  B2365:
    PC := 2366;
    D.Enter(12,D.Frame^);
    Exit;
  B2366:
    begin D.Step(2334); goto B2334 end;
  B2368:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+292;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2376); goto B2376 end;
  B2376:
    PC := 2377;
    D.Enter(12,D.Frame^);
    Exit;
  B2377:
    PC := 2378;
    D.Enter(12,D.Frame^);
    Exit;
  B2378:
    PC := 2379;
    D.Enter(12,D.Frame^);
    Exit;
  B2379:
    begin D.Step(2334); goto B2334 end;
  B2381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2382, B2386, B2394, B2396, B2398, B2406, B2408, B2410, B2412;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2382: goto B2382;
      2386: goto B2386;
      2394: goto B2394;
      2396: goto B2396;
      2398: goto B2398;
      2406: goto B2406;
      2408: goto B2408;
      2410: goto B2410;
      2412: goto B2412;
    else D.Trap('invalid continuation') end;
  B2382:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+294;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2398); goto B2398 end else begin D.Step(2394); goto B2394 end;
  B2394:
    PC := 2396;
    D.Enter(31,D.Frame^);
    Exit;
  B2396:
    begin D.Step(2382); goto B2382 end;
  B2398:
    v1 := D.Words[D.Global(14)];
    v2 := D.Pool()+296;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2406); goto B2406 end;
  B2406:
    PC := 2408;
    D.Enter(32,D.Frame^);
    Exit;
  B2408:
    begin D.Step(2382); goto B2382 end;
  B2410:
    PC := 2412;
    D.Enter(33,D.Frame^);
    Exit;
  B2412:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2413, B2415, B2421, B2422, B2424, B2425, B2427, B2431, B2437, B2438, B2444, B2445, B2448, B2449, B2452, B2457, B2462, B2463, B2465, B2474, B2477, B2480, B2486, B2487, B2489, B2490;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2413: goto B2413;
      2415: goto B2415;
      2421: goto B2421;
      2422: goto B2422;
      2424: goto B2424;
      2425: goto B2425;
      2427: goto B2427;
      2431: goto B2431;
      2437: goto B2437;
      2438: goto B2438;
      2444: goto B2444;
      2445: goto B2445;
      2448: goto B2448;
      2449: goto B2449;
      2452: goto B2452;
      2457: goto B2457;
      2462: goto B2462;
      2463: goto B2463;
      2465: goto B2465;
      2474: goto B2474;
      2477: goto B2477;
      2480: goto B2480;
      2486: goto B2486;
      2487: goto B2487;
      2489: goto B2489;
      2490: goto B2490;
    else D.Trap('invalid continuation') end;
  B2413:
    D.Reserve(1);
    begin D.Step(2415); goto B2415 end;
  B2415:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(2424); goto B2424 end else begin D.Step(2421); goto B2421 end;
  B2421:
    PC := 2422;
    D.Enter(12,D.Frame^);
    Exit;
  B2422:
    begin D.Step(2415); goto B2415 end;
  B2424:
    PC := 2425;
    D.Enter(12,D.Frame^);
    Exit;
  B2425:
    PC := 2427;
    D.Enter(34,D.Frame^);
    Exit;
  B2427:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Global(11)] := 0;
    begin D.Step(2431); goto B2431 end;
  B2431:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(2438); goto B2438 end else begin D.Step(2437); goto B2437 end;
  B2437:
    D.ReturnFrame();
    Exit;
  B2438:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(2465); goto B2465 end else begin D.Step(2444); goto B2444 end;
  B2444:
    PC := 2445;
    D.Enter(12,D.Frame^);
    Exit;
  B2445:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2448); goto B2448 end;
  B2448:
    PC := 2449;
    D.Enter(15,D.Frame^);
    Exit;
  B2449:
    D.Finished^ := True;
    Exit;
  B2452:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 2457;
    D.Enter(4,D.Frame^);
    Exit;
  B2457:
    v1 := D.Global(18);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2462;
    D.Enter(17,D.Frame^);
    Exit;
  B2462:
    PC := 2463;
    D.Enter(12,D.Frame^);
    Exit;
  B2463:
    begin D.Step(2431); goto B2431 end;
  B2465:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v2 <> 91);
    if v3=0 then begin D.Step(2480); goto B2480 end else begin D.Step(2474); goto B2474 end;
  B2474:
    D.ResultWord(91);
    PC := 2477;
    D.Enter(14,D.Frame^);
    Exit;
  B2477:
    D.Finished^ := True;
    Exit;
  B2480:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 93);
    if v2=0 then begin D.Step(2489); goto B2489 end else begin D.Step(2486); goto B2486 end;
  B2486:
    PC := 2487;
    D.Enter(12,D.Frame^);
    Exit;
  B2487:
    begin D.Step(2480); goto B2480 end;
  B2489:
    PC := 2490;
    D.Enter(12,D.Frame^);
    Exit;
  B2490:
    begin D.Step(2431); goto B2431 end;
  end;
  procedure Routine37;
  label B2492, B2499, B2516, B2518, B2524, B2526, B2528, B2529, B2534, B2551, B2570, B2573, B2579, B2593, B2599, B2600, B2601, B2603, B2609, B2612, B2615, B2616, B2622, B2623, B2629, B2632, B2635, B2652, B2658, B2660, B2662, B2675, B2676, B2681;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2492: goto B2492;
      2499: goto B2499;
      2516: goto B2516;
      2518: goto B2518;
      2524: goto B2524;
      2526: goto B2526;
      2528: goto B2528;
      2529: goto B2529;
      2534: goto B2534;
      2551: goto B2551;
      2570: goto B2570;
      2573: goto B2573;
      2579: goto B2579;
      2593: goto B2593;
      2599: goto B2599;
      2600: goto B2600;
      2601: goto B2601;
      2603: goto B2603;
      2609: goto B2609;
      2612: goto B2612;
      2615: goto B2615;
      2616: goto B2616;
      2622: goto B2622;
      2623: goto B2623;
      2629: goto B2629;
      2632: goto B2632;
      2635: goto B2635;
      2652: goto B2652;
      2658: goto B2658;
      2660: goto B2660;
      2662: goto B2662;
      2675: goto B2675;
      2676: goto B2676;
      2681: goto B2681;
    else D.Trap('invalid continuation') end;
  B2492:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(2499); goto B2499 end;
  B2499:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2499); goto B2499 end else begin D.Step(2516); goto B2516 end;
  B2516:
    PC := 2518;
    D.Enter(26,D.Frame^);
    Exit;
  B2518:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(2528); goto B2528 end else begin D.Step(2524); goto B2524 end;
  B2524:
    PC := 2526;
    D.Enter(25,D.Frame^);
    Exit;
  B2526:
    begin D.Step(2518); goto B2518 end;
  B2528:
    PC := 2529;
    D.Enter(12,D.Frame^);
    Exit;
  B2529:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2534); goto B2534 end;
  B2534:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2534); goto B2534 end else begin D.Step(2551); goto B2551 end;
  B2551:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(21)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(26)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(26)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    PC := 2570;
    D.Enter(35,D.Frame^);
    Exit;
  B2570:
    D.Words[D.Global(28)] := 0;
    begin D.Step(2573); goto B2573 end;
  B2573:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2579); goto B2579 end;
  B2579:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(21)];
    D.ForwardWords(v3,v4,64);
    begin D.Step(2593); goto B2593 end;
  B2593:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(2603); goto B2603 end else begin D.Step(2599); goto B2599 end;
  B2599:
    PC := 2600;
    D.Enter(12,D.Frame^);
    Exit;
  B2600:
    PC := 2601;
    D.Enter(12,D.Frame^);
    Exit;
  B2601:
    begin D.Step(2593); goto B2593 end;
  B2603:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 91);
    if v2=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2609); goto B2609 end;
  B2609:
    D.ResultWord(91);
    PC := 2612;
    D.Enter(14,D.Frame^);
    Exit;
  B2612:
    D.Finished^ := True;
    Exit;
  B2615:
    PC := 2616;
    D.Enter(12,D.Frame^);
    Exit;
  B2616:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(2652); goto B2652 end else begin D.Step(2622); goto B2622 end;
  B2622:
    PC := 2623;
    D.Enter(12,D.Frame^);
    Exit;
  B2623:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 93);
    if v2=0 then begin D.Step(2635); goto B2635 end else begin D.Step(2629); goto B2629 end;
  B2629:
    D.ResultWord(93);
    PC := 2632;
    D.Enter(14,D.Frame^);
    Exit;
  B2632:
    D.Finished^ := True;
    Exit;
  B2635:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(28)];
    if (v2<0) or (v2>4096) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(26)];
    D.ForwardWords(v4,v5,2);
    begin D.Step(2675); goto B2675 end;
  B2652:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 93);
    if v2=0 then begin D.Step(2662); goto B2662 end else begin D.Step(2658); goto B2658 end;
  B2658:
    PC := 2660;
    D.Enter(28,D.Frame^);
    Exit;
  B2660:
    begin D.Step(2652); goto B2652 end;
  B2662:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(28)];
    if (v2<0) or (v2>4096) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 2675;
    D.Enter(30,D.Frame^);
    Exit;
  B2675:
    PC := 2676;
    D.Enter(12,D.Frame^);
    Exit;
  B2676:
    v1 := D.Global(28);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2573); goto B2573 end;
  B2681:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2682, B2690, B2695, B2702, B2712, B2714, B2719, B2724, B2733, B2738, B2743, B2750, B2768;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2682: goto B2682;
      2690: goto B2690;
      2695: goto B2695;
      2702: goto B2702;
      2712: goto B2712;
      2714: goto B2714;
      2719: goto B2719;
      2724: goto B2724;
      2733: goto B2733;
      2738: goto B2738;
      2743: goto B2743;
      2750: goto B2750;
      2768: goto B2768;
    else D.Trap('invalid continuation') end;
  B2682:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2690); goto B2690 end;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2719); goto B2719 end else begin D.Step(2695); goto B2695 end;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2719); goto B2719 end else begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2712); goto B2712 end;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2714); goto B2714 end;
  B2714:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2690); goto B2690 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2733); goto B2733 end else begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2750); goto B2750 end;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(2738); goto B2738 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2775, B2805, B2808, B2812, B2833, B2866, B2888, B2920, B2935, B2978, B2992, B3002, B3005, B3006, B3007, B3009, B3019, B3024, B3034, B3037, B3038, B3039, B3041, B3051, B3065;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2775: goto B2775;
      2805: goto B2805;
      2808: goto B2808;
      2812: goto B2812;
      2833: goto B2833;
      2866: goto B2866;
      2888: goto B2888;
      2920: goto B2920;
      2935: goto B2935;
      2978: goto B2978;
      2992: goto B2992;
      3002: goto B3002;
      3005: goto B3005;
      3006: goto B3006;
      3007: goto B3007;
      3009: goto B3009;
      3019: goto B3019;
      3024: goto B3024;
      3034: goto B3034;
      3037: goto B3037;
      3038: goto B3038;
      3039: goto B3039;
      3041: goto B3041;
      3051: goto B3051;
      3065: goto B3065;
    else D.Trap('invalid continuation') end;
  B2775:
    D.Words[D.Global(4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(9)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(10)] := v2;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(31)] := v3;
    v4 := D.ExternalWord(D.Target(6),3);
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(2808); goto B2808 end else begin D.Step(2805); goto B2805 end;
  B2805:
    D.Finished^ := True;
    Exit;
  B2808:
    D.ResultWord(1);
    PC := 2812;
    D.Invoke(D.Target(4),29);
    Exit;
  B2812:
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(1);
    PC := 2833;
    D.Invoke(D.Target(5),3);
    Exit;
  B2833:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Global(30);
    v5 := D.Global(31);
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 2866;
    D.Invoke(D.Target(5),3);
    Exit;
  B2866:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2888;
    D.Invoke(D.Target(3),3);
    Exit;
  B2888:
    v1 := D.Reserve(2);
    D.Words[D.Global(32)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+298;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Global(32)];
    v6 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v5)+1)] := 30;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2920;
    D.Invoke(D.Target(3),4);
    Exit;
  B2920:
    D.Release(4);
    D.Words[D.Global(29)] := 1;
    v1 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Global(32)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2992); goto B2992 end else begin D.Step(2935); goto B2935 end;
  B2935:
    v1 := D.Reserve(2);
    D.Words[D.Global(33)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+300;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Global(33)];
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := D.Words[D.Global(29)];
    v8 := D.ExternalWord(D.Target(6),3);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v11;
    D.Words[D.Check(Int64(v5)+1)] := 30;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2978;
    D.Invoke(D.Target(3),5);
    Exit;
  B2978:
    D.Release(4);
    v1 := D.Words[D.Global(29)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(29)] := v2;
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2935); goto B2935 end else begin D.Step(2992); goto B2992 end;
  B2992:
    v1 := D.Pool()+302;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3002;
    D.Invoke(D.Target(2),5);
    Exit;
  B3002:
    D.Words[D.Global(3)] := 0;
    PC := 3005;
    D.Enter(2,D.Frame^);
    Exit;
  B3005:
    PC := 3006;
    D.Enter(10,D.Frame^);
    Exit;
  B3006:
    PC := 3007;
    D.Enter(12,D.Frame^);
    Exit;
  B3007:
    PC := 3009;
    D.Enter(36,D.Frame^);
    Exit;
  B3009:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Pool()+305;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3019;
    D.Enter(38,D.Frame^);
    Exit;
  B3019:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3024;
    D.Enter(5,D.Frame^);
    Exit;
  B3024:
    v1 := D.Pool()+306;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3034;
    D.Invoke(D.Target(2),5);
    Exit;
  B3034:
    D.Words[D.Global(3)] := 0;
    PC := 3037;
    D.Enter(2,D.Frame^);
    Exit;
  B3037:
    PC := 3038;
    D.Enter(10,D.Frame^);
    Exit;
  B3038:
    PC := 3039;
    D.Enter(12,D.Frame^);
    Exit;
  B3039:
    PC := 3041;
    D.Enter(37,D.Frame^);
    Exit;
  B3041:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Pool()+309;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3051;
    D.Enter(38,D.Frame^);
    Exit;
  B3051:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Global(28)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8193);
    D.ResultWord(v5);
    PC := 3065;
    D.Enter(3,D.Frame^);
    Exit;
  B3065:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    156..203: Routine1;
    214..344: Routine2;
    347..457: Routine3;
    458..556: Routine4;
    557..685: Routine5;
    686..722: Routine6;
    737..823: Routine7;
    830..866: Routine8;
    873..879: Routine10;
    889..1040: Routine11;
    1044..1139: Routine12;
    1141..1259: Routine9;
    1262..1275: Routine13;
    1278..1289: Routine14;
    1292..1300: Routine15;
    1301..1309: Routine16;
    1310..1341: Routine17;
    1342..1360: Routine18;
    1362..1391: Routine19;
    1392..1435: Routine20;
    1436..1471: Routine21;
    1472..1484: Routine22;
    1497..1617: Routine23;
    1618..1675: Routine24;
    1676..1725: Routine25;
    1726..1797: Routine26;
    1798..1890: Routine27;
    1891..1934: Routine28;
    1935..1984: Routine29;
    1985..2140: Routine30;
    2141..2164: Routine31;
    2165..2203: Routine32;
    2204..2333: Routine33;
    2334..2381: Routine34;
    2382..2412: Routine35;
    2413..2490: Routine36;
    2492..2681: Routine37;
    2682..2768: Routine38;
    2775..3065: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

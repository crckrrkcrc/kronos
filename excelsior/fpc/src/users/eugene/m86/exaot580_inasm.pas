unit ExAot580_inAsm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inAsm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init580(var Image: TCodeModule);
procedure Run580(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init580(var Image: TCodeModule);
  const DataBytes: array[0..1631] of Byte = (
    105,110,65,115,109,0,0,0,37,115,32,45,32,37,115,0,34,37,115,34,32,104,97,115,32,117,110,115,117,105,116,97,
    98,108,101,32,97,99,99,101,115,115,32,109,111,100,101,0,79,70,83,0,108,97,98,101,108,32,34,37,115,34,32,110,
    111,116,32,102,111,117,110,100,0,0,0,0,66,89,84,69,0,0,0,0,87,79,82,68,0,0,0,0,65,68,82,0,
    34,37,115,34,32,104,97,115,32,117,110,115,117,105,116,97,98,108,101,32,97,99,99,101,115,115,32,109,111,100,101,0,
    97,108,0,0,99,108,0,0,100,108,0,0,98,108,0,0,97,104,0,0,99,104,0,0,100,104,0,0,98,104,0,0,
    97,120,0,0,99,120,0,0,100,120,0,0,98,120,0,0,115,112,0,0,98,112,0,0,115,105,0,0,100,105,0,0,
    101,115,0,0,99,115,0,0,115,115,0,0,100,115,0,0,102,97,114,0,108,97,98,101,108,32,34,37,115,34,32,110,
    111,116,32,102,111,117,110,100,0,0,0,0,102,97,114,0,108,97,98,101,108,32,34,37,115,34,32,110,111,116,32,102,
    111,117,110,100,0,0,0,0,114,101,116,0,102,97,114,0,105,110,112,0,97,120,0,0,97,108,0,0,97,120,0,0,
    100,120,0,0,97,108,0,0,100,120,0,0,111,117,116,0,97,120,0,0,97,108,0,0,97,120,0,0,100,120,0,0,
    97,108,0,0,100,120,0,0,100,98,0,0,98,97,100,32,101,120,112,114,101,115,115,105,111,110,0,0,98,97,100,32,
    101,120,112,114,101,115,115,105,111,110,0,0,105,108,108,101,103,97,108,32,105,110,115,116,114,117,99,116,105,111,110,0,
    97,97,97,0,97,97,100,0,97,97,109,0,97,97,115,0,97,100,99,0,97,100,99,0,97,100,99,0,97,100,99,0,
    97,100,100,0,97,100,100,0,97,100,100,0,97,100,100,0,97,110,100,0,97,110,100,0,97,110,100,0,97,110,100,0,
    99,97,108,108,0,0,0,0,99,97,108,108,0,0,0,0,99,97,108,108,0,0,0,0,99,98,119,0,99,108,99,0,
    99,108,100,0,99,108,105,0,99,109,99,0,99,109,112,0,99,109,112,0,99,109,112,0,99,109,112,0,99,119,100,0,
    99,109,112,115,0,0,0,0,99,109,112,115,119,0,0,0,99,97,108,108,0,0,0,0,100,97,97,0,100,97,115,0,
    100,101,99,0,100,101,99,0,100,105,118,0,104,97,108,116,0,0,0,0,105,100,105,118,0,0,0,0,105,109,117,108,
    0,0,0,0,105,110,99,0,105,110,99,0,105,114,101,116,0,0,0,0,105,110,116,0,105,110,116,111,0,0,0,0,
    106,97,0,0,106,97,101,0,106,98,0,0,106,98,101,0,106,99,0,0,106,101,0,0,106,103,0,0,106,103,101,0,
    106,108,0,0,106,108,101,0,106,110,97,0,106,110,97,101,0,0,0,0,106,110,98,0,106,110,98,101,0,0,0,0,
    106,110,99,0,106,110,101,0,106,110,103,0,106,110,103,101,0,0,0,0,106,110,108,0,106,110,108,101,0,0,0,0,
    106,110,111,0,106,110,112,0,106,110,115,0,106,110,122,0,106,111,0,0,106,112,0,0,106,112,101,0,106,112,111,0,
    106,115,0,0,106,122,0,0,106,99,120,122,0,0,0,0,106,109,112,0,106,109,112,0,106,109,112,0,106,109,112,0,
    106,109,112,0,108,97,104,102,0,0,0,0,108,100,115,0,108,101,115,0,108,101,97,0,108,111,99,107,0,0,0,0,
    108,111,111,112,101,0,0,0,108,111,111,112,110,101,0,0,108,111,111,112,122,0,0,0,108,111,111,112,110,122,0,0,
    108,111,111,112,0,0,0,0,108,111,100,115,0,0,0,0,108,111,100,115,119,0,0,0,108,109,115,119,0,0,0,0,
    108,108,100,116,0,0,0,0,108,103,100,116,0,0,0,0,108,105,100,116,0,0,0,0,109,111,118,0,109,111,118,0,
    109,111,118,0,109,111,118,0,109,111,118,0,109,117,108,0,109,111,118,115,0,0,0,0,109,111,118,115,119,0,0,0,
    110,101,103,0,110,111,112,0,110,111,116,0,111,114,0,0,111,114,0,0,111,114,0,0,111,114,0,0,112,111,112,0,
    112,117,115,104,0,0,0,0,112,111,112,0,112,111,112,0,112,117,115,104,0,0,0,0,112,117,115,104,0,0,0,0,
    112,111,112,102,0,0,0,0,112,117,115,104,102,0,0,0,112,117,115,104,0,0,0,0,114,99,108,0,114,99,114,0,
    114,111,108,0,114,111,114,0,114,101,112,0,114,101,112,101,0,0,0,0,114,101,112,122,0,0,0,0,114,101,112,110,
    101,0,0,0,114,101,112,110,122,0,0,0,115,97,104,102,0,0,0,0,115,101,103,0,115,97,108,0,115,104,108,0,
    115,97,114,0,115,104,114,0,115,98,98,0,115,98,98,0,115,98,98,0,115,98,98,0,115,116,99,0,115,116,100,0,
    115,116,105,0,115,117,98,0,115,117,98,0,115,117,98,0,115,117,98,0,115,99,97,115,0,0,0,0,115,99,97,115,
    119,0,0,0,115,116,111,115,0,0,0,0,115,116,111,115,119,0,0,0,115,109,115,119,0,0,0,0,115,103,100,116,
    0,0,0,0,115,105,100,116,0,0,0,0,115,108,100,116,0,0,0,0,116,101,115,116,0,0,0,0,116,101,115,116,
    0,0,0,0,116,101,115,116,0,0,0,0,116,101,115,116,0,0,0,0,119,97,105,116,0,0,0,0,120,99,104,103,
    0,0,0,0,120,108,97,116,0,0,0,0,120,108,97,116,98,0,0,0,120,99,104,103,0,0,0,0,120,99,104,103,
    0,0,0,0,120,111,114,0,120,111,114,0,120,111,114,0,120,111,114,0,86,22,0,0,213,30,0,0,26,23,0,0,
    227,23,0,0,213,30,0,0,213,30,0,0,213,30,0,0,49,24,0,0,63,24,0,0,170,24,0,0,213,30,0,0,
    100,26,0,0,54,27,0,0,158,27,0,0,206,27,0,0,4,28,0,0,213,30,0,0,122,28,0,0,234,28,0,0,
    39,30,0,0,213,30,0,0,213,30,0,0,89,30,0,0,102,30,0,0,54,31,0,0,222,30,0,0,220,0,0,0,
    21,1,0,0,89,1,0,0,117,1,0,0,157,1,0,0,181,1,0,0,249,1,0,0,161,2,0,0,251,2,0,0,
    73,3,0,0,218,3,0,0,181,3,0,0,52,4,0,0,75,4,0,0,157,4,0,0,248,4,0,0,3,6,0,0,
    153,6,0,0,47,7,0,0,88,7,0,0,174,7,0,0,49,9,0,0,69,9,0,0,84,9,0,0,99,9,0,0,
    203,9,0,0,240,9,0,0,32,10,0,0,189,10,0,0,84,11,0,0,241,11,0,0,138,12,0,0,33,13,0,0,
    183,13,0,0,70,14,0,0,121,14,0,0,208,14,0,0,246,15,0,0,131,16,0,0,94,16,0,0,211,16,0,0,
    78,17,0,0,122,17,0,0,194,17,0,0,240,17,0,0,182,18,0,0,56,19,0,0,107,19,0,0,147,19,0,0,
    145,20,0,0,143,21,0,0,209,21,0,0,199,21,0,0,9,0,0,0,4,0,0,0,5,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'inAsm'; Path := Name+'.pas';
    Pool := 349; Procs := 55; Code := Procs;
    Multi := 2; Extra := 260;
    Globals := 21; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 862;
    Imports[4].Target := 591;
    Imports[5].Target := 34;
    Imports[6].Target := 227;
    Imports[7].Target := 232;
  end end;

procedure Run580(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B220, B242, B269, B276;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      220: goto B220;
      242: goto B242;
      269: goto B269;
      276: goto B276;
    else D.Trap('invalid continuation') end;
  B220:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 242;
    D.Invoke(D.Target(3),4);
    Exit;
  B242:
    D.Release(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Store(0);
    v2 := D.Pool()+2;
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.RestoreValues(v3);
    v6 := D.ExternalWord(D.Target(2),10);
    D.Store(v6);
    D.ResultWord(1);
    PC := 269;
    D.IndirectCall();
    Exit;
  B269:
    D.Release(3);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B277, B281, B286, B296, B306, B313, B328, B333;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      277: goto B277;
      281: goto B281;
      286: goto B286;
      296: goto B296;
      306: goto B306;
      313: goto B313;
      328: goto B328;
      333: goto B333;
    else D.Trap('invalid continuation') end;
  B277:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(333); goto B333 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(333); goto B333 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 37);
    if v5=0 then begin D.Step(333); goto B333 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 1023);
    if v2=0 then begin D.Step(328); goto B328 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(281); goto B281 end;
  B333:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B345, B352, B366;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      345: goto B345;
      352: goto B352;
      366: goto B366;
    else D.Trap('invalid continuation') end;
  B345:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(366); goto B366 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(20);
    PC := 366;
    D.Invoke(D.Target(6),10);
    Exit;
  B366:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B373, B388, B399, B401, B410;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      373: goto B373;
      388: goto B388;
      399: goto B399;
      401: goto B401;
      410: goto B410;
    else D.Trap('invalid continuation') end;
  B373:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(410); goto B410 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(401); goto B401 end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(388); goto B388 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B413, B426, B436;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      413: goto B413;
      426: goto B426;
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B413:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 >= 48);
    if v5=0 then begin D.ResultWord(0); begin D.Step(436); goto B436 end end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    D.ResultWord(v4);
    begin D.Step(436); goto B436 end;
  B436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B437, B444, B456, B461, B463, B466, B468, B471, B497, B500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      437: goto B437;
      444: goto B444;
      456: goto B456;
      461: goto B461;
      463: goto B463;
      466: goto B466;
      468: goto B468;
      471: goto B471;
      497: goto B497;
      500: goto B500;
    else D.Trap('invalid continuation') end;
  B437:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(461); goto B461 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(444); goto B444 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 463;
    D.Enter(6,D.Frame^);
    Exit;
  B463:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(468); goto B468 end else begin D.Step(466); goto B466 end;
  B466:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := LongInt(Int64(v4) - (48));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) * (10));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := v9 and (65535);
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v12);
    PC := 497;
    D.Enter(6,D.Frame^);
    Exit;
  B497:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(471); goto B471 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B505, B512, B524, B529, B531, B534, B536, B547, B553, B570, B583, B600, B606, B613, B619, B623, B625, B631, B635, B637, B649, B659, B661, B671;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      505: goto B505;
      512: goto B512;
      524: goto B524;
      529: goto B529;
      531: goto B531;
      534: goto B534;
      536: goto B536;
      547: goto B547;
      553: goto B553;
      570: goto B570;
      583: goto B583;
      600: goto B600;
      606: goto B606;
      613: goto B613;
      619: goto B619;
      623: goto B623;
      625: goto B625;
      631: goto B631;
      635: goto B635;
      637: goto B637;
      649: goto B649;
      659: goto B659;
      661: goto B661;
      671: goto B671;
    else D.Trap('invalid continuation') end;
  B505:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(529); goto B529 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(512); goto B512 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 531;
    D.Enter(6,D.Frame^);
    Exit;
  B531:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(536); goto B536 end else begin D.Step(534); goto B534 end;
  B534:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B536:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(570); goto B570 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (97));
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := v6 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(583); goto B583 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := v5 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 65);
    if v5=0 then begin D.Step(613); goto B613 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := D.Check(Int64(v2)+97);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 48);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(623); goto B623 end end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 57);
    D.ResultWord(v2);
    begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(547); goto B547 end else begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 97);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(635); goto B635 end end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 102);
    D.ResultWord(v2);
    begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Argument();
    if v1=0 then begin D.Step(547); goto B547 end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 104);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(659); goto B659 end end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 72);
    D.ResultWord(v4);
    begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Argument();
    if v1=0 then begin D.Step(671); goto B671 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B671:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B673, B686, B698, B700, B712, B724, B726, B738, B740, B752, B762;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      673: goto B673;
      686: goto B686;
      698: goto B698;
      700: goto B700;
      712: goto B712;
      724: goto B724;
      726: goto B726;
      738: goto B738;
      740: goto B740;
      752: goto B752;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B673:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 >= 65);
    if v5=0 then begin D.Step(700); goto B700 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 90);
    if v4=0 then begin D.Step(700); goto B700 end else begin D.Step(698); goto B698 end;
  B698:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 97);
    if v4=0 then begin D.Step(726); goto B726 end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 122);
    if v4=0 then begin D.Step(726); goto B726 end else begin D.Step(724); goto B724 end;
  B724:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 192);
    if v4=0 then begin D.Step(740); goto B740 end else begin D.Step(738); goto B738 end;
  B738:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B740:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 63);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(762); goto B762 end end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 95);
    D.ResultWord(v4);
    begin D.Step(762); goto B762 end;
  B762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B763, B771, B783, B788, B790, B793, B795, B797, B802, B817, B822, B825, B827, B830;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      763: goto B763;
      771: goto B771;
      783: goto B783;
      788: goto B788;
      790: goto B790;
      793: goto B793;
      795: goto B795;
      797: goto B797;
      802: goto B802;
      817: goto B817;
      822: goto B822;
      825: goto B825;
      827: goto B827;
      830: goto B830;
    else D.Trap('invalid continuation') end;
  B763:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(788); goto B788 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(771); goto B771 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 790;
    D.Enter(9,D.Frame^);
    Exit;
  B790:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(795); goto B795 end else begin D.Step(793); goto B793 end;
  B793:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B795:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(817); goto B817 end else begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>1023) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 822;
    D.Enter(9,D.Frame^);
    Exit;
  B822:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 827;
    D.Enter(6,D.Frame^);
    Exit;
  B827:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B841, B854, B857, B859, B866, B872, B876, B878, B880, B897, B912, B914, B931, B942, B947;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      841: goto B841;
      854: goto B854;
      857: goto B857;
      859: goto B859;
      866: goto B866;
      872: goto B872;
      876: goto B876;
      878: goto B878;
      880: goto B880;
      897: goto B897;
      912: goto B912;
      914: goto B914;
      931: goto B931;
      942: goto B942;
      947: goto B947;
    else D.Trap('invalid continuation') end;
  B841:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(15);
    PC := 854;
    D.Enter(10,D.Frame^);
    Exit;
  B854:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(859); goto B859 end else begin D.Step(857); goto B857 end;
  B857:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B859:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 866;
    D.IndirectCall();
    Exit;
  B866:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(876); goto B876 end end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 7);
    D.ResultWord(v3);
    begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Argument();
    if v1=0 then begin D.Step(880); goto B880 end else begin D.Step(878); goto B878 end;
  B878:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B880:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 8);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(912); goto B912 end end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 3);
    D.ResultWord(v8);
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Argument();
    if v1=0 then begin D.Step(931); goto B931 end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),9);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(4),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    begin D.Step(947); goto B947 end;
  B931:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 942;
    D.Enter(2,D.Frame^);
    Exit;
  B942:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(947); goto B947 end;
  B947:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B949, B950, B963, B967, B980, B984;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      949: goto B949;
      950: goto B950;
      963: goto B963;
      967: goto B967;
      980: goto B980;
      984: goto B984;
    else D.Trap('invalid continuation') end;
  B949:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(967); goto B967 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(950); goto B950 end;
  B967:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 39);
    if v5=0 then begin D.Step(984); goto B984 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B984:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B986, B1004, B1006, B1009, B1011, B1016, B1018, B1024, B1027, B1029, B1035, B1038, B1044, B1055, B1062, B1071;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      986: goto B986;
      1004: goto B1004;
      1006: goto B1006;
      1009: goto B1009;
      1011: goto B1011;
      1016: goto B1016;
      1018: goto B1018;
      1024: goto B1024;
      1027: goto B1027;
      1029: goto B1029;
      1035: goto B1035;
      1038: goto B1038;
      1044: goto B1044;
      1055: goto B1055;
      1062: goto B1062;
      1071: goto B1071;
    else D.Trap('invalid continuation') end;
  B986:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Check(D.Frame^+6);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(15);
    PC := 1004;
    D.Enter(10,D.Frame^);
    Exit;
  B1004:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1024); goto B1024 end end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1009;
    D.Enter(13,D.Frame^);
    Exit;
  B1009:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1024); goto B1024 end end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1016;
    D.Enter(10,D.Frame^);
    Exit;
  B1016:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1024); goto B1024 end end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+12;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1029); goto B1029 end else begin D.Step(1027); goto B1027 end;
  B1027:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1038;
    D.Enter(5,D.Frame^);
    Exit;
  B1038:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1055;
    D.Enter(2,D.Frame^);
    Exit;
  B1055:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1071); goto B1071 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*5);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1076, B1083, B1085, B1088, B1090, B1093, B1095, B1098;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1076: goto B1076;
      1083: goto B1083;
      1085: goto B1085;
      1088: goto B1088;
      1090: goto B1090;
      1093: goto B1093;
      1095: goto B1095;
      1098: goto B1098;
    else D.Trap('invalid continuation') end;
  B1076:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1083;
    D.Enter(8,D.Frame^);
    Exit;
  B1083:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1098); goto B1098 end end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1088;
    D.Enter(7,D.Frame^);
    Exit;
  B1088:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1098); goto B1098 end end else begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1093;
    D.Enter(12,D.Frame^);
    Exit;
  B1093:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1098); goto B1098 end end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1098;
    D.Enter(11,D.Frame^);
    Exit;
  B1098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1099, B1106, B1109, B1111, B1114, B1128, B1136, B1139, B1151, B1159, B1163, B1168, B1179;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1099: goto B1099;
      1106: goto B1106;
      1109: goto B1109;
      1111: goto B1111;
      1114: goto B1114;
      1128: goto B1128;
      1136: goto B1136;
      1139: goto B1139;
      1151: goto B1151;
      1159: goto B1159;
      1163: goto B1163;
      1168: goto B1168;
      1179: goto B1179;
    else D.Trap('invalid continuation') end;
  B1099:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1106;
    D.Enter(14,D.Frame^);
    Exit;
  B1106:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1109); goto B1109 end;
  B1109:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1114); goto B1114 end;
  B1114:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 43);
    if v4=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1136;
    D.Enter(14,D.Frame^);
    Exit;
  B1136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1163); goto B1163 end;
  B1139:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 45);
    if v4=0 then begin D.Step(1179); goto B1179 end else begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1159;
    D.Enter(14,D.Frame^);
    Exit;
  B1159:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1179); goto B1179 end else begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    begin D.Step(1114); goto B1114 end;
  B1179:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1181, B1188, B1200, B1205, B1219, B1227, B1230, B1242, B1250, B1254, B1259, B1270;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1181: goto B1181;
      1188: goto B1188;
      1200: goto B1200;
      1205: goto B1205;
      1219: goto B1219;
      1227: goto B1227;
      1230: goto B1230;
      1242: goto B1242;
      1250: goto B1250;
      1254: goto B1254;
      1259: goto B1259;
      1270: goto B1270;
    else D.Trap('invalid continuation') end;
  B1181:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1188); goto B1188 end;
  B1205:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 43);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1227;
    D.Enter(14,D.Frame^);
    Exit;
  B1227:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1254); goto B1254 end;
  B1230:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 45);
    if v4=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1250;
    D.Enter(14,D.Frame^);
    Exit;
  B1250:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    begin D.Step(1205); goto B1205 end;
  B1270:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1272, B1287, B1292, B1295, B1303, B1311, B1317, B1323, B1325, B1330, B1338, B1344, B1350, B1352, B1357, B1367, B1372, B1375, B1377, B1384, B1390, B1394, B1396, B1398, B1402, B1419, B1436, B1451, B1453, B1469, B1472, B1489, B1505, B1516, B1520, B1526, B1529, B1531;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1272: goto B1272;
      1287: goto B1287;
      1292: goto B1292;
      1295: goto B1295;
      1303: goto B1303;
      1311: goto B1311;
      1317: goto B1317;
      1323: goto B1323;
      1325: goto B1325;
      1330: goto B1330;
      1338: goto B1338;
      1344: goto B1344;
      1350: goto B1350;
      1352: goto B1352;
      1357: goto B1357;
      1367: goto B1367;
      1372: goto B1372;
      1375: goto B1375;
      1377: goto B1377;
      1384: goto B1384;
      1390: goto B1390;
      1394: goto B1394;
      1396: goto B1396;
      1398: goto B1398;
      1402: goto B1402;
      1419: goto B1419;
      1436: goto B1436;
      1451: goto B1451;
      1453: goto B1453;
      1469: goto B1469;
      1472: goto B1472;
      1489: goto B1489;
      1505: goto B1505;
      1516: goto B1516;
      1520: goto B1520;
      1526: goto B1526;
      1529: goto B1529;
      1531: goto B1531;
    else D.Trap('invalid continuation') end;
  B1272:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1292;
    D.Enter(10,D.Frame^);
    Exit;
  B1292:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1303); goto B1303 end else begin D.Step(1295); goto B1295 end;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+19;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1323); goto B1323 end;
  B1323:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1287); goto B1287 end;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+21;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1350); goto B1350 end;
  B1350:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1287); goto B1287 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+23;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    if v5=0 then begin D.Step(1377); goto B1377 end else begin D.Step(1367); goto B1367 end;
  B1367:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1372;
    D.Enter(10,D.Frame^);
    Exit;
  B1372:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1377); goto B1377 end else begin D.Step(1375); goto B1375 end;
  B1375:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1377:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1384;
    D.IndirectCall();
    Exit;
  B1384:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1394); goto B1394 end end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    D.ResultWord(v3);
    begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1396); goto B1396 end;
  B1396:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 5);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1451); goto B1451 end end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 8);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1451); goto B1451 end end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 6);
    D.ResultWord(v8);
    begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1453); goto B1453 end;
  B1453:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(1520); goto B1520 end;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 10);
    if v8=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(1520); goto B1520 end;
  B1505:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1516;
    D.Enter(2,D.Frame^);
    Exit;
  B1516:
    D.Release(1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1526;
    D.Enter(16,D.Frame^);
    Exit;
  B1526:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1531); goto B1531 end else begin D.Step(1529); goto B1529 end;
  B1529:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1539, B1554, B1557, B1559, B1567, B1575, B1583, B1591, B1599, B1607, B1615, B1623, B1631, B1639, B1647, B1655, B1663, B1671, B1679, B1687;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1539: goto B1539;
      1554: goto B1554;
      1557: goto B1557;
      1559: goto B1559;
      1567: goto B1567;
      1575: goto B1575;
      1583: goto B1583;
      1591: goto B1591;
      1599: goto B1599;
      1607: goto B1607;
      1615: goto B1615;
      1623: goto B1623;
      1631: goto B1631;
      1639: goto B1639;
      1647: goto B1647;
      1655: goto B1655;
      1663: goto B1663;
      1671: goto B1671;
      1679: goto B1679;
      1687: goto B1687;
    else D.Trap('invalid continuation') end;
  B1539:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(15);
    PC := 1554;
    D.Enter(10,D.Frame^);
    Exit;
  B1554:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1557); goto B1557 end;
  B1557:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+32;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+33;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1583); goto B1583 end;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+34;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+35;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+36;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+37;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1647); goto B1647 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+38;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+39;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1687:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1689, B1704, B1707, B1709, B1717, B1725, B1733, B1741, B1749, B1757, B1765, B1773, B1781, B1789, B1797, B1805, B1813, B1821, B1829, B1837;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1689: goto B1689;
      1704: goto B1704;
      1707: goto B1707;
      1709: goto B1709;
      1717: goto B1717;
      1725: goto B1725;
      1733: goto B1733;
      1741: goto B1741;
      1749: goto B1749;
      1757: goto B1757;
      1765: goto B1765;
      1773: goto B1773;
      1781: goto B1781;
      1789: goto B1789;
      1797: goto B1797;
      1805: goto B1805;
      1813: goto B1813;
      1821: goto B1821;
      1829: goto B1829;
      1837: goto B1837;
    else D.Trap('invalid continuation') end;
  B1689:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(15);
    PC := 1704;
    D.Enter(10,D.Frame^);
    Exit;
  B1704:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1707); goto B1707 end;
  B1707:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+40;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+41;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+42;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+43;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+44;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1781); goto B1781 end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+45;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+46;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1837:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1839, B1850, B1854, B1856, B1861, B1867, B1871, B1873, B1878;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1839: goto B1839;
      1850: goto B1850;
      1854: goto B1854;
      1856: goto B1856;
      1861: goto B1861;
      1867: goto B1867;
      1871: goto B1871;
      1873: goto B1873;
      1878: goto B1878;
    else D.Trap('invalid continuation') end;
  B1839:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(3) shr (v5 and 31)));
    if v6=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1854;
    D.Enter(18,D.Frame^);
    Exit;
  B1854:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1856); goto B1856 end;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1867); goto B1867 end;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1871;
    D.Enter(19,D.Frame^);
    Exit;
  B1871:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1878:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1880, B1895, B1898, B1900, B1908, B1916, B1924, B1932, B1940, B1948, B1956, B1964;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1880: goto B1880;
      1895: goto B1895;
      1898: goto B1898;
      1900: goto B1900;
      1908: goto B1908;
      1916: goto B1916;
      1924: goto B1924;
      1932: goto B1932;
      1940: goto B1940;
      1948: goto B1948;
      1956: goto B1956;
      1964: goto B1964;
    else D.Trap('invalid continuation') end;
  B1880:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(15);
    PC := 1895;
    D.Enter(10,D.Frame^);
    Exit;
  B1895:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1898); goto B1898 end;
  B1898:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+48;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1916); goto B1916 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+49;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+50;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+51;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1964:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1966, B1972, B1984, B1989, B1995, B1998, B2000, B2012, B2020, B2031, B2043, B2057, B2060, B2061, B2063, B2065, B2073, B2085, B2099, B2102, B2103, B2105, B2107, B2115, B2127, B2141, B2144, B2145, B2147, B2149, B2157, B2169, B2183, B2186, B2187, B2189, B2191, B2199, B2204, B2207, B2209, B2217, B2229, B2234, B2237, B2239, B2244, B2256, B2258, B2264, B2267, B2272, B2275, B2278, B2283, B2286, B2291, B2294, B2297, B2302, B2305, B2308, B2313, B2316, B2321, B2324, B2329, B2332, B2337, B2340;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1966: goto B1966;
      1972: goto B1972;
      1984: goto B1984;
      1989: goto B1989;
      1995: goto B1995;
      1998: goto B1998;
      2000: goto B2000;
      2012: goto B2012;
      2020: goto B2020;
      2031: goto B2031;
      2043: goto B2043;
      2057: goto B2057;
      2060: goto B2060;
      2061: goto B2061;
      2063: goto B2063;
      2065: goto B2065;
      2073: goto B2073;
      2085: goto B2085;
      2099: goto B2099;
      2102: goto B2102;
      2103: goto B2103;
      2105: goto B2105;
      2107: goto B2107;
      2115: goto B2115;
      2127: goto B2127;
      2141: goto B2141;
      2144: goto B2144;
      2145: goto B2145;
      2147: goto B2147;
      2149: goto B2149;
      2157: goto B2157;
      2169: goto B2169;
      2183: goto B2183;
      2186: goto B2186;
      2187: goto B2187;
      2189: goto B2189;
      2191: goto B2191;
      2199: goto B2199;
      2204: goto B2204;
      2207: goto B2207;
      2209: goto B2209;
      2217: goto B2217;
      2229: goto B2229;
      2234: goto B2234;
      2237: goto B2237;
      2239: goto B2239;
      2244: goto B2244;
      2256: goto B2256;
      2258: goto B2258;
      2264: goto B2264;
      2267: goto B2267;
      2272: goto B2272;
      2275: goto B2275;
      2278: goto B2278;
      2283: goto B2283;
      2286: goto B2286;
      2291: goto B2291;
      2294: goto B2294;
      2297: goto B2297;
      2302: goto B2302;
      2305: goto B2305;
      2308: goto B2308;
      2313: goto B2313;
      2316: goto B2316;
      2321: goto B2321;
      2324: goto B2324;
      2329: goto B2329;
      2332: goto B2332;
      2337: goto B2337;
      2340: goto B2340;
    else D.Trap('invalid continuation') end;
  B1966:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1989); goto B1989 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1972); goto B1972 end;
  B1989:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1995;
    D.Enter(17,D.Frame^);
    Exit;
  B1995:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1998); goto B1998 end;
  B1998:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2000:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 91);
    if v4=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 8;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2020:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 120);
    if v5=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2061); goto B2061 end end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2063); goto B2063 end;
  B2063:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2065:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2217); goto B2217 end;
  B2073:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 112);
    if v5=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2103); goto B2103 end end else begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2107); goto B2107 end else begin D.Step(2105); goto B2105 end;
  B2105:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2107:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2217); goto B2217 end;
  B2115:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 115);
    if v4=0 then begin D.Step(2157); goto B2157 end else begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 105);
    if v5=0 then begin D.Step(2157); goto B2157 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2145); goto B2145 end end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(2145); goto B2145 end;
  B2145:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2147); goto B2147 end;
  B2147:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2149:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2217); goto B2217 end;
  B2157:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 100);
    if v4=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 105);
    if v5=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2183); goto B2183 end;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2187); goto B2187 end end else begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2191); goto B2191 end else begin D.Step(2189); goto B2189 end;
  B2189:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2191:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2217); goto B2217 end;
  B2199:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2204;
    D.Enter(15,D.Frame^);
    Exit;
  B2204:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2209); goto B2209 end else begin D.Step(2207); goto B2207 end;
  B2207:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2244); goto B2244 end;
  B2217:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 43);
    if v4=0 then begin D.Step(2239); goto B2239 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2234;
    D.Enter(16,D.Frame^);
    Exit;
  B2234:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2237); goto B2237 end;
  B2237:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2239:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2031); goto B2031 end;
  B2244:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 93);
    if v4=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2256); goto B2256 end;
  B2256:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2258:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2267); goto B2267 end;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2340); goto B2340 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2275); goto B2275 end;
  B2275:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(2340); goto B2340 end;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2291); goto B2291 end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(2340); goto B2340 end;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2297); goto B2297 end;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(2340); goto B2340 end;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(2340); goto B2340 end;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2321); goto B2321 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(2340); goto B2340 end;
  B2321:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2324); goto B2324 end;
  B2324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(2340); goto B2340 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(2340); goto B2340 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(2340); goto B2340 end;
  B2340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2353, B2359, B2361, B2366, B2372;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2353: goto B2353;
      2359: goto B2359;
      2361: goto B2361;
      2366: goto B2366;
      2372: goto B2372;
    else D.Trap('invalid continuation') end;
  B2353:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2359;
    D.Enter(20,D.Frame^);
    Exit;
  B2359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2366); goto B2366 end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2372;
    D.Enter(22,D.Frame^);
    Exit;
  B2372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2373, B2380, B2384, B2386;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2373: goto B2373;
      2380: goto B2380;
      2384: goto B2384;
      2386: goto B2386;
    else D.Trap('invalid continuation') end;
  B2373:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2384;
    D.Invoke(D.Target(1),1);
    Exit;
  B2384:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2386:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2388, B2395, B2399, B2401;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2388: goto B2388;
      2395: goto B2395;
      2399: goto B2399;
      2401: goto B2401;
    else D.Trap('invalid continuation') end;
  B2388:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2395); goto B2395 end;
  B2395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2399;
    D.Invoke(D.Target(1),2);
    Exit;
  B2399:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2401:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2403, B2408, B2421, B2425, B2427, B2440, B2453, B2466, B2479, B2499;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2403: goto B2403;
      2408: goto B2408;
      2421: goto B2421;
      2425: goto B2425;
      2427: goto B2427;
      2440: goto B2440;
      2453: goto B2453;
      2466: goto B2466;
      2479: goto B2479;
      2499: goto B2499;
    else D.Trap('invalid continuation') end;
  B2403:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2408); goto B2408 end;
  B2408:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2425); goto B2425 end else begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2408); goto B2408 end;
  B2425:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2427); goto B2427 end;
  B2427:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 > 32);
    if v5=0 then begin D.Step(2499); goto B2499 end else begin D.Step(2440); goto B2440 end;
  B2440:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 59);
    if v5=0 then begin D.Step(2499); goto B2499 end else begin D.Step(2453); goto B2453 end;
  B2453:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 44);
    if v5=0 then begin D.Step(2499); goto B2499 end else begin D.Step(2466); goto B2466 end;
  B2466:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 58);
    if v5=0 then begin D.Step(2499); goto B2499 end else begin D.Step(2479); goto B2479 end;
  B2479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>1023) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(2427); goto B2427 end;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2507, B2508, B2521, B2525, B2538, B2540;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2507: goto B2507;
      2508: goto B2508;
      2521: goto B2521;
      2525: goto B2525;
      2538: goto B2538;
      2540: goto B2540;
    else D.Trap('invalid continuation') end;
  B2507:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(2508); goto B2508 end;
  B2508:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2525); goto B2525 end else begin D.Step(2521); goto B2521 end;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2508); goto B2508 end;
  B2525:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 44);
    if v5=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2538); goto B2538 end;
  B2538:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2544, B2545, B2558, B2562, B2575, B2577, B2588, B2590;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2544: goto B2544;
      2545: goto B2545;
      2558: goto B2558;
      2562: goto B2562;
      2575: goto B2575;
      2577: goto B2577;
      2588: goto B2588;
      2590: goto B2590;
    else D.Trap('invalid continuation') end;
  B2544:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(2545); goto B2545 end;
  B2545:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2562); goto B2562 end else begin D.Step(2558); goto B2558 end;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2545); goto B2545 end;
  B2562:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 59);
    if v5=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2575); goto B2575 end;
  B2575:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2577:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2588); goto B2588 end;
  B2588:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2590:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2592, B2601, B2603, B2620, B2622, B2626, B2628, B2636, B2638, B2642, B2644, B2647, B2652, B2654, B2665, B2670, B2678, B2682, B2684, B2689, B2700, B2702, B2708, B2713, B2715, B2726, B2730, B2732, B2743, B2747;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2592: goto B2592;
      2601: goto B2601;
      2603: goto B2603;
      2620: goto B2620;
      2622: goto B2622;
      2626: goto B2626;
      2628: goto B2628;
      2636: goto B2636;
      2638: goto B2638;
      2642: goto B2642;
      2644: goto B2644;
      2647: goto B2647;
      2652: goto B2652;
      2654: goto B2654;
      2665: goto B2665;
      2670: goto B2670;
      2678: goto B2678;
      2682: goto B2682;
      2684: goto B2684;
      2689: goto B2689;
      2700: goto B2700;
      2702: goto B2702;
      2708: goto B2708;
      2713: goto B2713;
      2715: goto B2715;
      2726: goto B2726;
      2730: goto B2730;
      2732: goto B2732;
      2743: goto B2743;
      2747: goto B2747;
    else D.Trap('invalid continuation') end;
  B2592:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2603); goto B2603 end else begin D.Step(2601); goto B2601 end;
  B2601:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+14);
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2620;
    D.Enter(23,D.Frame^);
    Exit;
  B2620:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2647); goto B2647 end end else begin D.Step(2622); goto B2622 end;
  B2622:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2626;
    D.Enter(27,D.Frame^);
    Exit;
  B2626:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2647); goto B2647 end end else begin D.Step(2628); goto B2628 end;
  B2628:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2636;
    D.Enter(20,D.Frame^);
    Exit;
  B2636:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2647); goto B2647 end end else begin D.Step(2638); goto B2638 end;
  B2638:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2642;
    D.Enter(28,D.Frame^);
    Exit;
  B2642:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2647); goto B2647 end end else begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2654); goto B2654 end else begin D.Step(2652); goto B2652 end;
  B2652:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 2665;
    D.Invoke(D.Target(1),1);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2670); goto B2670 end;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 2678;
    D.Invoke(D.Target(1),1);
    Exit;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2682;
    D.Invoke(D.Target(1),2);
    Exit;
  B2682:
    begin D.Step(2747); goto B2747 end;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2702); goto B2702 end else begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2700;
    D.Invoke(D.Target(1),1);
    Exit;
  B2700:
    begin D.Step(2747); goto B2747 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2713); goto B2713 end end else begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(2713); goto B2713 end;
  B2713:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2715); goto B2715 end;
  B2715:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2726;
    D.Invoke(D.Target(1),1);
    Exit;
  B2726:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2730;
    D.Invoke(D.Target(1),1);
    Exit;
  B2730:
    begin D.Step(2747); goto B2747 end;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2743;
    D.Invoke(D.Target(1),1);
    Exit;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2747;
    D.Invoke(D.Target(1),2);
    Exit;
  B2747:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2749, B2758, B2760, B2777, B2779, B2783, B2785, B2791, B2793, B2797, B2799, B2802, B2807, B2809, B2816, B2821, B2829, B2833, B2835, B2840, B2851, B2853, B2859, B2864, B2866, B2877, B2881, B2883, B2894, B2898;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2749: goto B2749;
      2758: goto B2758;
      2760: goto B2760;
      2777: goto B2777;
      2779: goto B2779;
      2783: goto B2783;
      2785: goto B2785;
      2791: goto B2791;
      2793: goto B2793;
      2797: goto B2797;
      2799: goto B2799;
      2802: goto B2802;
      2807: goto B2807;
      2809: goto B2809;
      2816: goto B2816;
      2821: goto B2821;
      2829: goto B2829;
      2833: goto B2833;
      2835: goto B2835;
      2840: goto B2840;
      2851: goto B2851;
      2853: goto B2853;
      2859: goto B2859;
      2864: goto B2864;
      2866: goto B2866;
      2877: goto B2877;
      2881: goto B2881;
      2883: goto B2883;
      2894: goto B2894;
      2898: goto B2898;
    else D.Trap('invalid continuation') end;
  B2749:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2760); goto B2760 end else begin D.Step(2758); goto B2758 end;
  B2758:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+14);
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2777;
    D.Enter(23,D.Frame^);
    Exit;
  B2777:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2802); goto B2802 end end else begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2783;
    D.Enter(27,D.Frame^);
    Exit;
  B2783:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2802); goto B2802 end end else begin D.Step(2785); goto B2785 end;
  B2785:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2791;
    D.Enter(21,D.Frame^);
    Exit;
  B2791:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2802); goto B2802 end end else begin D.Step(2793); goto B2793 end;
  B2793:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2797;
    D.Enter(28,D.Frame^);
    Exit;
  B2797:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2802); goto B2802 end end else begin D.Step(2799); goto B2799 end;
  B2799:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2809); goto B2809 end else begin D.Step(2807); goto B2807 end;
  B2807:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2816;
    D.Invoke(D.Target(1),1);
    Exit;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2835); goto B2835 end else begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 2829;
    D.Invoke(D.Target(1),1);
    Exit;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2833;
    D.Invoke(D.Target(1),2);
    Exit;
  B2833:
    begin D.Step(2898); goto B2898 end;
  B2835:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2853); goto B2853 end else begin D.Step(2840); goto B2840 end;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2851;
    D.Invoke(D.Target(1),1);
    Exit;
  B2851:
    begin D.Step(2898); goto B2898 end;
  B2853:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2864); goto B2864 end end else begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(2864); goto B2864 end;
  B2864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2866); goto B2866 end;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2877;
    D.Invoke(D.Target(1),1);
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2881;
    D.Invoke(D.Target(1),1);
    Exit;
  B2881:
    begin D.Step(2898); goto B2898 end;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2894;
    D.Invoke(D.Target(1),1);
    Exit;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2898;
    D.Invoke(D.Target(1),2);
    Exit;
  B2898:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2900, B2909, B2911, B2924, B2926, B2930, B2932, B2944, B2946, B2950, B2952, B2955, B2960, B2962, B2973, B2978, B2986, B2990, B2992, B2997, B3008, B3010, B3016, B3021, B3023, B3034, B3038, B3040, B3051, B3055;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2900: goto B2900;
      2909: goto B2909;
      2911: goto B2911;
      2924: goto B2924;
      2926: goto B2926;
      2930: goto B2930;
      2932: goto B2932;
      2944: goto B2944;
      2946: goto B2946;
      2950: goto B2950;
      2952: goto B2952;
      2955: goto B2955;
      2960: goto B2960;
      2962: goto B2962;
      2973: goto B2973;
      2978: goto B2978;
      2986: goto B2986;
      2990: goto B2990;
      2992: goto B2992;
      2997: goto B2997;
      3008: goto B3008;
      3010: goto B3010;
      3016: goto B3016;
      3021: goto B3021;
      3023: goto B3023;
      3034: goto B3034;
      3038: goto B3038;
      3040: goto B3040;
      3051: goto B3051;
      3055: goto B3055;
    else D.Trap('invalid continuation') end;
  B2900:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2911); goto B2911 end else begin D.Step(2909); goto B2909 end;
  B2909:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2924;
    D.Enter(20,D.Frame^);
    Exit;
  B2924:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2955); goto B2955 end end else begin D.Step(2926); goto B2926 end;
  B2926:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2930;
    D.Enter(27,D.Frame^);
    Exit;
  B2930:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2955); goto B2955 end end else begin D.Step(2932); goto B2932 end;
  B2932:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+15);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2944;
    D.Enter(23,D.Frame^);
    Exit;
  B2944:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2955); goto B2955 end end else begin D.Step(2946); goto B2946 end;
  B2946:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2950;
    D.Enter(28,D.Frame^);
    Exit;
  B2950:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2955); goto B2955 end end else begin D.Step(2952); goto B2952 end;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2955); goto B2955 end;
  B2955:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2962); goto B2962 end else begin D.Step(2960); goto B2960 end;
  B2960:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2962:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 2973;
    D.Invoke(D.Target(1),1);
    Exit;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2992); goto B2992 end else begin D.Step(2978); goto B2978 end;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 2986;
    D.Invoke(D.Target(1),1);
    Exit;
  B2986:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2990;
    D.Invoke(D.Target(1),2);
    Exit;
  B2990:
    begin D.Step(3055); goto B3055 end;
  B2992:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3010); goto B3010 end else begin D.Step(2997); goto B2997 end;
  B2997:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3008;
    D.Invoke(D.Target(1),1);
    Exit;
  B3008:
    begin D.Step(3055); goto B3055 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3021); goto B3021 end end else begin D.Step(3016); goto B3016 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3021); goto B3021 end;
  B3021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3040); goto B3040 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3034;
    D.Invoke(D.Target(1),1);
    Exit;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3038;
    D.Invoke(D.Target(1),1);
    Exit;
  B3038:
    begin D.Step(3055); goto B3055 end;
  B3040:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3051;
    D.Invoke(D.Target(1),1);
    Exit;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3055;
    D.Invoke(D.Target(1),2);
    Exit;
  B3055:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3057, B3066, B3068, B3081, B3083, B3087, B3089, B3101, B3103, B3107, B3109, B3112, B3117, B3119, B3126, B3131, B3139, B3143, B3145, B3150, B3161, B3163, B3169, B3174, B3176, B3187, B3191, B3193, B3204, B3208;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3057: goto B3057;
      3066: goto B3066;
      3068: goto B3068;
      3081: goto B3081;
      3083: goto B3083;
      3087: goto B3087;
      3089: goto B3089;
      3101: goto B3101;
      3103: goto B3103;
      3107: goto B3107;
      3109: goto B3109;
      3112: goto B3112;
      3117: goto B3117;
      3119: goto B3119;
      3126: goto B3126;
      3131: goto B3131;
      3139: goto B3139;
      3143: goto B3143;
      3145: goto B3145;
      3150: goto B3150;
      3161: goto B3161;
      3163: goto B3163;
      3169: goto B3169;
      3174: goto B3174;
      3176: goto B3176;
      3187: goto B3187;
      3191: goto B3191;
      3193: goto B3193;
      3204: goto B3204;
      3208: goto B3208;
    else D.Trap('invalid continuation') end;
  B3057:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3068); goto B3068 end else begin D.Step(3066); goto B3066 end;
  B3066:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3081;
    D.Enter(20,D.Frame^);
    Exit;
  B3081:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3112); goto B3112 end end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3087;
    D.Enter(27,D.Frame^);
    Exit;
  B3087:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3112); goto B3112 end end else begin D.Step(3089); goto B3089 end;
  B3089:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+15);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3101;
    D.Enter(23,D.Frame^);
    Exit;
  B3101:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3112); goto B3112 end end else begin D.Step(3103); goto B3103 end;
  B3103:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3107;
    D.Enter(28,D.Frame^);
    Exit;
  B3107:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3112); goto B3112 end end else begin D.Step(3109); goto B3109 end;
  B3109:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2);
    D.ResultWord(v2);
    begin D.Step(3112); goto B3112 end;
  B3112:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3119); goto B3119 end else begin D.Step(3117); goto B3117 end;
  B3117:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 3126;
    D.Invoke(D.Target(1),1);
    Exit;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3145); goto B3145 end else begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3139;
    D.Invoke(D.Target(1),1);
    Exit;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3143;
    D.Invoke(D.Target(1),2);
    Exit;
  B3143:
    begin D.Step(3208); goto B3208 end;
  B3145:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3163); goto B3163 end else begin D.Step(3150); goto B3150 end;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3161;
    D.Invoke(D.Target(1),1);
    Exit;
  B3161:
    begin D.Step(3208); goto B3208 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3174); goto B3174 end end else begin D.Step(3169); goto B3169 end;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3174); goto B3174 end;
  B3174:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3193); goto B3193 end else begin D.Step(3176); goto B3176 end;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3187;
    D.Invoke(D.Target(1),1);
    Exit;
  B3187:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3191;
    D.Invoke(D.Target(1),1);
    Exit;
  B3191:
    begin D.Step(3208); goto B3208 end;
  B3193:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3204;
    D.Invoke(D.Target(1),1);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3208;
    D.Invoke(D.Target(1),2);
    Exit;
  B3208:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3210, B3219, B3221, B3232, B3234, B3238, B3240, B3252, B3254, B3258, B3260, B3263, B3268, B3270, B3277, B3282, B3290, B3294, B3296, B3301, B3312, B3314, B3320, B3325, B3327, B3338, B3342, B3344, B3355, B3359;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3210: goto B3210;
      3219: goto B3219;
      3221: goto B3221;
      3232: goto B3232;
      3234: goto B3234;
      3238: goto B3238;
      3240: goto B3240;
      3252: goto B3252;
      3254: goto B3254;
      3258: goto B3258;
      3260: goto B3260;
      3263: goto B3263;
      3268: goto B3268;
      3270: goto B3270;
      3277: goto B3277;
      3282: goto B3282;
      3290: goto B3290;
      3294: goto B3294;
      3296: goto B3296;
      3301: goto B3301;
      3312: goto B3312;
      3314: goto B3314;
      3320: goto B3320;
      3325: goto B3325;
      3327: goto B3327;
      3338: goto B3338;
      3342: goto B3342;
      3344: goto B3344;
      3355: goto B3355;
      3359: goto B3359;
    else D.Trap('invalid continuation') end;
  B3210:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3221); goto B3221 end else begin D.Step(3219); goto B3219 end;
  B3219:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3221:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3232;
    D.Enter(21,D.Frame^);
    Exit;
  B3232:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3263); goto B3263 end end else begin D.Step(3234); goto B3234 end;
  B3234:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3238;
    D.Enter(27,D.Frame^);
    Exit;
  B3238:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3263); goto B3263 end end else begin D.Step(3240); goto B3240 end;
  B3240:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+15);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3252;
    D.Enter(23,D.Frame^);
    Exit;
  B3252:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3263); goto B3263 end end else begin D.Step(3254); goto B3254 end;
  B3254:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3258;
    D.Enter(28,D.Frame^);
    Exit;
  B3258:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3263); goto B3263 end end else begin D.Step(3260); goto B3260 end;
  B3260:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3263); goto B3263 end;
  B3263:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3268); goto B3268 end;
  B3268:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 3277;
    D.Invoke(D.Target(1),1);
    Exit;
  B3277:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3296); goto B3296 end else begin D.Step(3282); goto B3282 end;
  B3282:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3290;
    D.Invoke(D.Target(1),1);
    Exit;
  B3290:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3294;
    D.Invoke(D.Target(1),2);
    Exit;
  B3294:
    begin D.Step(3359); goto B3359 end;
  B3296:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3314); goto B3314 end else begin D.Step(3301); goto B3301 end;
  B3301:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3312;
    D.Invoke(D.Target(1),1);
    Exit;
  B3312:
    begin D.Step(3359); goto B3359 end;
  B3314:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3325); goto B3325 end end else begin D.Step(3320); goto B3320 end;
  B3320:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3325); goto B3325 end;
  B3325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3344); goto B3344 end else begin D.Step(3327); goto B3327 end;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3338;
    D.Invoke(D.Target(1),1);
    Exit;
  B3338:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3342;
    D.Invoke(D.Target(1),1);
    Exit;
  B3342:
    begin D.Step(3359); goto B3359 end;
  B3344:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3355;
    D.Invoke(D.Target(1),1);
    Exit;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3359;
    D.Invoke(D.Target(1),2);
    Exit;
  B3359:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3361, B3370, B3372, B3379, B3383, B3385, B3397, B3399, B3403, B3405, B3408, B3413, B3415, B3427, B3432, B3440, B3444, B3446, B3451, B3462, B3464, B3470, B3475, B3477, B3488, B3492, B3494, B3505, B3509;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3361: goto B3361;
      3370: goto B3370;
      3372: goto B3372;
      3379: goto B3379;
      3383: goto B3383;
      3385: goto B3385;
      3397: goto B3397;
      3399: goto B3399;
      3403: goto B3403;
      3405: goto B3405;
      3408: goto B3408;
      3413: goto B3413;
      3415: goto B3415;
      3427: goto B3427;
      3432: goto B3432;
      3440: goto B3440;
      3444: goto B3444;
      3446: goto B3446;
      3451: goto B3451;
      3462: goto B3462;
      3464: goto B3464;
      3470: goto B3470;
      3475: goto B3475;
      3477: goto B3477;
      3488: goto B3488;
      3492: goto B3492;
      3494: goto B3494;
      3505: goto B3505;
      3509: goto B3509;
    else D.Trap('invalid continuation') end;
  B3361:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3372); goto B3372 end else begin D.Step(3370); goto B3370 end;
  B3370:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3372:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(3383); goto B3383 end else begin D.Step(3379); goto B3379 end;
  B3379:
    D.Words[D.Check(D.Frame^+11)] := 2;
    begin D.Step(3385); goto B3385 end;
  B3383:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(3385); goto B3385 end;
  B3385:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+13);
    v4 := D.Check(D.Frame^+15);
    v5 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3397;
    D.Enter(23,D.Frame^);
    Exit;
  B3397:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3408); goto B3408 end end else begin D.Step(3399); goto B3399 end;
  B3399:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3403;
    D.Enter(28,D.Frame^);
    Exit;
  B3403:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3408); goto B3408 end end else begin D.Step(3405); goto B3405 end;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3408); goto B3408 end;
  B3408:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3415); goto B3415 end else begin D.Step(3413); goto B3413 end;
  B3413:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3415:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 3427;
    D.Invoke(D.Target(1),1);
    Exit;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3446); goto B3446 end else begin D.Step(3432); goto B3432 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3440;
    D.Invoke(D.Target(1),1);
    Exit;
  B3440:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3444;
    D.Invoke(D.Target(1),2);
    Exit;
  B3444:
    begin D.Step(3509); goto B3509 end;
  B3446:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3464); goto B3464 end else begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3462;
    D.Invoke(D.Target(1),1);
    Exit;
  B3462:
    begin D.Step(3509); goto B3509 end;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3475); goto B3475 end end else begin D.Step(3470); goto B3470 end;
  B3470:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3475); goto B3475 end;
  B3475:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3494); goto B3494 end else begin D.Step(3477); goto B3477 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3488;
    D.Invoke(D.Target(1),1);
    Exit;
  B3488:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3492;
    D.Invoke(D.Target(1),1);
    Exit;
  B3492:
    begin D.Step(3509); goto B3509 end;
  B3494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3505;
    D.Invoke(D.Target(1),1);
    Exit;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3509;
    D.Invoke(D.Target(1),2);
    Exit;
  B3509:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3511, B3520, B3522, B3540, B3542, B3546, B3548, B3551, B3556, B3558, B3566, B3570, B3575, B3583, B3587, B3589, B3594, B3605, B3607, B3613, B3618, B3620, B3631, B3635, B3637, B3648, B3652;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3511: goto B3511;
      3520: goto B3520;
      3522: goto B3522;
      3540: goto B3540;
      3542: goto B3542;
      3546: goto B3546;
      3548: goto B3548;
      3551: goto B3551;
      3556: goto B3556;
      3558: goto B3558;
      3566: goto B3566;
      3570: goto B3570;
      3575: goto B3575;
      3583: goto B3583;
      3587: goto B3587;
      3589: goto B3589;
      3594: goto B3594;
      3605: goto B3605;
      3607: goto B3607;
      3613: goto B3613;
      3618: goto B3618;
      3620: goto B3620;
      3631: goto B3631;
      3635: goto B3635;
      3637: goto B3637;
      3648: goto B3648;
      3652: goto B3652;
    else D.Trap('invalid continuation') end;
  B3511:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3520); goto B3520 end;
  B3520:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3522:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+13);
    v6 := D.Check(D.Frame^+15);
    v7 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3540;
    D.Enter(23,D.Frame^);
    Exit;
  B3540:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3551); goto B3551 end end else begin D.Step(3542); goto B3542 end;
  B3542:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3546;
    D.Enter(28,D.Frame^);
    Exit;
  B3546:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3551); goto B3551 end end else begin D.Step(3548); goto B3548 end;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3551); goto B3551 end;
  B3551:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3558); goto B3558 end else begin D.Step(3556); goto B3556 end;
  B3556:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3558:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3566;
    D.Invoke(D.Target(1),1);
    Exit;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3570;
    D.Invoke(D.Target(1),1);
    Exit;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3589); goto B3589 end else begin D.Step(3575); goto B3575 end;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3583;
    D.Invoke(D.Target(1),1);
    Exit;
  B3583:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3587;
    D.Invoke(D.Target(1),2);
    Exit;
  B3587:
    begin D.Step(3652); goto B3652 end;
  B3589:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3594); goto B3594 end;
  B3594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3605;
    D.Invoke(D.Target(1),1);
    Exit;
  B3605:
    begin D.Step(3652); goto B3652 end;
  B3607:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3618); goto B3618 end end else begin D.Step(3613); goto B3613 end;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3618); goto B3618 end;
  B3618:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3637); goto B3637 end else begin D.Step(3620); goto B3620 end;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3631;
    D.Invoke(D.Target(1),1);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3635;
    D.Invoke(D.Target(1),1);
    Exit;
  B3635:
    begin D.Step(3652); goto B3652 end;
  B3637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3648;
    D.Invoke(D.Target(1),1);
    Exit;
  B3648:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3652;
    D.Invoke(D.Target(1),2);
    Exit;
  B3652:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3654, B3669, B3674, B3676, B3684, B3694, B3698, B3703;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3654: goto B3654;
      3669: goto B3669;
      3674: goto B3674;
      3676: goto B3676;
      3684: goto B3684;
      3694: goto B3694;
      3698: goto B3698;
      3703: goto B3703;
    else D.Trap('invalid continuation') end;
  B3654:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(9)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3669); goto B3669 end;
  B3669:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3674;
    D.Enter(10,D.Frame^);
    Exit;
  B3674:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3676); goto B3676 end;
  B3676:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+52;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3684); goto B3684 end;
  B3684:
    v1 := D.Check(D.Frame^+9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3694;
    D.Enter(34,D.Frame^);
    Exit;
  B3694:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3698); goto B3698 end;
  B3698:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3703:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3705, B3714, B3716, B3729, B3731, B3735, B3739, B3741, B3746, B3748, B3752, B3754, B3757, B3762, B3764, B3775, B3780, B3784, B3786, B3790;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3705: goto B3705;
      3714: goto B3714;
      3716: goto B3716;
      3729: goto B3729;
      3731: goto B3731;
      3735: goto B3735;
      3739: goto B3739;
      3741: goto B3741;
      3746: goto B3746;
      3748: goto B3748;
      3752: goto B3752;
      3754: goto B3754;
      3757: goto B3757;
      3762: goto B3762;
      3764: goto B3764;
      3775: goto B3775;
      3780: goto B3780;
      3784: goto B3784;
      3786: goto B3786;
      3790: goto B3790;
    else D.Trap('invalid continuation') end;
  B3705:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3716); goto B3716 end else begin D.Step(3714); goto B3714 end;
  B3714:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3729;
    D.Enter(20,D.Frame^);
    Exit;
  B3729:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3757); goto B3757 end end else begin D.Step(3731); goto B3731 end;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3757); goto B3757 end end else begin D.Step(3735); goto B3735 end;
  B3735:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3739;
    D.Enter(27,D.Frame^);
    Exit;
  B3739:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3757); goto B3757 end end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3746;
    D.Enter(15,D.Frame^);
    Exit;
  B3746:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3757); goto B3757 end end else begin D.Step(3748); goto B3748 end;
  B3748:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3752;
    D.Enter(28,D.Frame^);
    Exit;
  B3752:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3757); goto B3757 end end else begin D.Step(3754); goto B3754 end;
  B3754:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3764); goto B3764 end else begin D.Step(3762); goto B3762 end;
  B3762:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 3775;
    D.Invoke(D.Target(1),1);
    Exit;
  B3775:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3780); goto B3780 end;
  B3780:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3784;
    D.Invoke(D.Target(1),2);
    Exit;
  B3784:
    begin D.Step(3790); goto B3790 end;
  B3786:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3790;
    D.Invoke(D.Target(1),1);
    Exit;
  B3790:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3792, B3801, B3803, B3820, B3822, B3826, B3828, B3833, B3835, B3839, B3841, B3844, B3849, B3851, B3867, B3874, B3882, B3888, B3893, B3901, B3905, B3907, B3912, B3923, B3925, B3931, B3936, B3938, B3949, B3953, B3955, B3966, B3970, B3975, B3977, B3985, B3990, B3998, B4002, B4004, B4009, B4020, B4022, B4028, B4033, B4035, B4046, B4050, B4052, B4063, B4067, B4072, B4077, B4079, B4084;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3792: goto B3792;
      3801: goto B3801;
      3803: goto B3803;
      3820: goto B3820;
      3822: goto B3822;
      3826: goto B3826;
      3828: goto B3828;
      3833: goto B3833;
      3835: goto B3835;
      3839: goto B3839;
      3841: goto B3841;
      3844: goto B3844;
      3849: goto B3849;
      3851: goto B3851;
      3867: goto B3867;
      3874: goto B3874;
      3882: goto B3882;
      3888: goto B3888;
      3893: goto B3893;
      3901: goto B3901;
      3905: goto B3905;
      3907: goto B3907;
      3912: goto B3912;
      3923: goto B3923;
      3925: goto B3925;
      3931: goto B3931;
      3936: goto B3936;
      3938: goto B3938;
      3949: goto B3949;
      3953: goto B3953;
      3955: goto B3955;
      3966: goto B3966;
      3970: goto B3970;
      3975: goto B3975;
      3977: goto B3977;
      3985: goto B3985;
      3990: goto B3990;
      3998: goto B3998;
      4002: goto B4002;
      4004: goto B4004;
      4009: goto B4009;
      4020: goto B4020;
      4022: goto B4022;
      4028: goto B4028;
      4033: goto B4033;
      4035: goto B4035;
      4046: goto B4046;
      4050: goto B4050;
      4052: goto B4052;
      4063: goto B4063;
      4067: goto B4067;
      4072: goto B4072;
      4077: goto B4077;
      4079: goto B4079;
      4084: goto B4084;
    else D.Trap('invalid continuation') end;
  B3792:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3803); goto B3803 end else begin D.Step(3801); goto B3801 end;
  B3801:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+13);
    v6 := D.Check(D.Frame^+15);
    v7 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3820;
    D.Enter(23,D.Frame^);
    Exit;
  B3820:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3844); goto B3844 end end else begin D.Step(3822); goto B3822 end;
  B3822:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3826;
    D.Enter(27,D.Frame^);
    Exit;
  B3826:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3844); goto B3844 end end else begin D.Step(3828); goto B3828 end;
  B3828:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3833;
    D.Enter(15,D.Frame^);
    Exit;
  B3833:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3844); goto B3844 end end else begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3839;
    D.Enter(28,D.Frame^);
    Exit;
  B3839:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3844); goto B3844 end end else begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3844); goto B3844 end;
  B3844:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3851); goto B3851 end else begin D.Step(3849); goto B3849 end;
  B3849:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3851:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := v3 and (65535);
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(3977); goto B3977 end else begin D.Step(3867); goto B3867 end;
  B3867:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(3977); goto B3977 end else begin D.Step(3874); goto B3874 end;
  B3874:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 >= 65408);
    if v2=0 then begin D.Step(3977); goto B3977 end else begin D.Step(3882); goto B3882 end;
  B3882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 3888;
    D.Invoke(D.Target(1),1);
    Exit;
  B3888:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3907); goto B3907 end else begin D.Step(3893); goto B3893 end;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3901;
    D.Invoke(D.Target(1),1);
    Exit;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3905;
    D.Invoke(D.Target(1),2);
    Exit;
  B3905:
    begin D.Step(3970); goto B3970 end;
  B3907:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3925); goto B3925 end else begin D.Step(3912); goto B3912 end;
  B3912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3923;
    D.Invoke(D.Target(1),1);
    Exit;
  B3923:
    begin D.Step(3970); goto B3970 end;
  B3925:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3936); goto B3936 end end else begin D.Step(3931); goto B3931 end;
  B3931:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3936); goto B3936 end;
  B3936:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3955); goto B3955 end else begin D.Step(3938); goto B3938 end;
  B3938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3949;
    D.Invoke(D.Target(1),1);
    Exit;
  B3949:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3953;
    D.Invoke(D.Target(1),1);
    Exit;
  B3953:
    begin D.Step(3970); goto B3970 end;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3966;
    D.Invoke(D.Target(1),1);
    Exit;
  B3966:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3970;
    D.Invoke(D.Target(1),2);
    Exit;
  B3970:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3975;
    D.Invoke(D.Target(1),1);
    Exit;
  B3975:
    begin D.Step(4084); goto B4084 end;
  B3977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 = 2);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 3985;
    D.Invoke(D.Target(1),1);
    Exit;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4004); goto B4004 end else begin D.Step(3990); goto B3990 end;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3998;
    D.Invoke(D.Target(1),1);
    Exit;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4002;
    D.Invoke(D.Target(1),2);
    Exit;
  B4002:
    begin D.Step(4067); goto B4067 end;
  B4004:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(4022); goto B4022 end else begin D.Step(4009); goto B4009 end;
  B4009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4020;
    D.Invoke(D.Target(1),1);
    Exit;
  B4020:
    begin D.Step(4067); goto B4067 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4033); goto B4033 end end else begin D.Step(4028); goto B4028 end;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(4033); goto B4033 end;
  B4033:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4052); goto B4052 end else begin D.Step(4035); goto B4035 end;
  B4035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4046;
    D.Invoke(D.Target(1),1);
    Exit;
  B4046:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4050;
    D.Invoke(D.Target(1),1);
    Exit;
  B4050:
    begin D.Step(4067); goto B4067 end;
  B4052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4063;
    D.Invoke(D.Target(1),1);
    Exit;
  B4063:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4067;
    D.Invoke(D.Target(1),2);
    Exit;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4079); goto B4079 end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 4077;
    D.Invoke(D.Target(1),2);
    Exit;
  B4077:
    begin D.Step(4084); goto B4084 end;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 4084;
    D.Invoke(D.Target(1),1);
    Exit;
  B4084:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4086, B4098, B4100, B4108, B4110, B4114, B4119, B4121, B4128, B4132, B4136, B4138, B4141, B4147, B4158, B4164, B4172, B4184, B4188;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4086: goto B4086;
      4098: goto B4098;
      4100: goto B4100;
      4108: goto B4108;
      4110: goto B4110;
      4114: goto B4114;
      4119: goto B4119;
      4121: goto B4121;
      4128: goto B4128;
      4132: goto B4132;
      4136: goto B4136;
      4138: goto B4138;
      4141: goto B4141;
      4147: goto B4147;
      4158: goto B4158;
      4164: goto B4164;
      4172: goto B4172;
      4184: goto B4184;
      4188: goto B4188;
    else D.Trap('invalid continuation') end;
  B4086:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4100); goto B4100 end else begin D.Step(4098); goto B4098 end;
  B4098:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4108;
    D.Enter(10,D.Frame^);
    Exit;
  B4108:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4114); goto B4114 end end else begin D.Step(4110); goto B4110 end;
  B4110:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4114;
    D.Enter(28,D.Frame^);
    Exit;
  B4114:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4121); goto B4121 end else begin D.Step(4119); goto B4119 end;
  B4119:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4138); goto B4138 end else begin D.Step(4128); goto B4128 end;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4132;
    D.Invoke(D.Target(1),1);
    Exit;
  B4132:
    D.ResultWord(0);
    PC := 4136;
    D.Invoke(D.Target(1),2);
    Exit;
  B4136:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4141;
    D.Enter(5,D.Frame^);
    Exit;
  B4141:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4164); goto B4164 end else begin D.Step(4147); goto B4147 end;
  B4147:
    v1 := D.Pool()+53;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4158;
    D.Enter(2,D.Frame^);
    Exit;
  B4158:
    D.Release(1);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4172); goto B4172 end;
  B4164:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 4184;
    D.Invoke(D.Target(1),1);
    Exit;
  B4184:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4188;
    D.Invoke(D.Target(1),2);
    Exit;
  B4188:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4190, B4191, B4204, B4208, B4221, B4225;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4190: goto B4190;
      4191: goto B4191;
      4204: goto B4204;
      4208: goto B4208;
      4221: goto B4221;
      4225: goto B4225;
    else D.Trap('invalid continuation') end;
  B4190:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(4191); goto B4191 end;
  B4191:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(4208); goto B4208 end else begin D.Step(4204); goto B4204 end;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4191); goto B4191 end;
  B4208:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4221); goto B4221 end;
  B4221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4225:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4227, B4239, B4241, B4249, B4251, B4259, B4264, B4266, B4270, B4272, B4277, B4279, B4283, B4288, B4290, B4297, B4301, B4305;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4227: goto B4227;
      4239: goto B4239;
      4241: goto B4241;
      4249: goto B4249;
      4251: goto B4251;
      4259: goto B4259;
      4264: goto B4264;
      4266: goto B4266;
      4270: goto B4270;
      4272: goto B4272;
      4277: goto B4277;
      4279: goto B4279;
      4283: goto B4283;
      4288: goto B4288;
      4290: goto B4290;
      4297: goto B4297;
      4301: goto B4301;
      4305: goto B4305;
    else D.Trap('invalid continuation') end;
  B4227:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4241); goto B4241 end else begin D.Step(4239); goto B4239 end;
  B4239:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4249;
    D.Enter(10,D.Frame^);
    Exit;
  B4249:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4283); goto B4283 end end else begin D.Step(4251); goto B4251 end;
  B4251:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+59;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4283); goto B4283 end end else begin D.Step(4259); goto B4259 end;
  B4259:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4264;
    D.Enter(15,D.Frame^);
    Exit;
  B4264:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4283); goto B4283 end end else begin D.Step(4266); goto B4266 end;
  B4266:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4270;
    D.Enter(41,D.Frame^);
    Exit;
  B4270:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4283); goto B4283 end end else begin D.Step(4272); goto B4272 end;
  B4272:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4277;
    D.Enter(15,D.Frame^);
    Exit;
  B4277:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4283); goto B4283 end end else begin D.Step(4279); goto B4279 end;
  B4279:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4283;
    D.Enter(28,D.Frame^);
    Exit;
  B4283:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4290); goto B4290 end else begin D.Step(4288); goto B4288 end;
  B4288:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4297;
    D.Invoke(D.Target(1),1);
    Exit;
  B4297:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 4301;
    D.Invoke(D.Target(1),2);
    Exit;
  B4301:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4305;
    D.Invoke(D.Target(1),2);
    Exit;
  B4305:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4307, B4319, B4321, B4329, B4331, B4335, B4340, B4342, B4349, B4353, B4357, B4359, B4362, B4368, B4379, B4385, B4393, B4411, B4418, B4420, B4424, B4428;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4307: goto B4307;
      4319: goto B4319;
      4321: goto B4321;
      4329: goto B4329;
      4331: goto B4331;
      4335: goto B4335;
      4340: goto B4340;
      4342: goto B4342;
      4349: goto B4349;
      4353: goto B4353;
      4357: goto B4357;
      4359: goto B4359;
      4362: goto B4362;
      4368: goto B4368;
      4379: goto B4379;
      4385: goto B4385;
      4393: goto B4393;
      4411: goto B4411;
      4418: goto B4418;
      4420: goto B4420;
      4424: goto B4424;
      4428: goto B4428;
    else D.Trap('invalid continuation') end;
  B4307:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4319); goto B4319 end;
  B4319:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4321:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4329;
    D.Enter(10,D.Frame^);
    Exit;
  B4329:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4335); goto B4335 end end else begin D.Step(4331); goto B4331 end;
  B4331:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4335;
    D.Enter(28,D.Frame^);
    Exit;
  B4335:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4342); goto B4342 end else begin D.Step(4340); goto B4340 end;
  B4340:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4342:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4359); goto B4359 end else begin D.Step(4349); goto B4349 end;
  B4349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4353;
    D.Invoke(D.Target(1),1);
    Exit;
  B4353:
    D.ResultWord(0);
    PC := 4357;
    D.Invoke(D.Target(1),1);
    Exit;
  B4357:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4359:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4362;
    D.Enter(5,D.Frame^);
    Exit;
  B4362:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4385); goto B4385 end else begin D.Step(4368); goto B4368 end;
  B4368:
    v1 := D.Pool()+60;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4379;
    D.Enter(2,D.Frame^);
    Exit;
  B4379:
    D.Release(1);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4393); goto B4393 end;
  B4385:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(4393); goto B4393 end;
  B4393:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (2));
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 > 127);
    if v6=0 then begin D.Step(4420); goto B4420 end else begin D.Step(4411); goto B4411 end;
  B4411:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(4420); goto B4420 end else begin D.Step(4418); goto B4418 end;
  B4418:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4424;
    D.Invoke(D.Target(1),1);
    Exit;
  B4424:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4428;
    D.Invoke(D.Target(1),1);
    Exit;
  B4428:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4430, B4439, B4441, B4450, B4452, B4456, B4461, B4463, B4472;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4430: goto B4430;
      4439: goto B4439;
      4441: goto B4441;
      4450: goto B4450;
      4452: goto B4452;
      4456: goto B4456;
      4461: goto B4461;
      4463: goto B4463;
      4472: goto B4472;
    else D.Trap('invalid continuation') end;
  B4430:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4441); goto B4441 end else begin D.Step(4439); goto B4439 end;
  B4439:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4450;
    D.Enter(19,D.Frame^);
    Exit;
  B4450:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4456); goto B4456 end end else begin D.Step(4452); goto B4452 end;
  B4452:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4456;
    D.Enter(28,D.Frame^);
    Exit;
  B4456:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4463); goto B4463 end else begin D.Step(4461); goto B4461 end;
  B4461:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4472;
    D.Invoke(D.Target(1),1);
    Exit;
  B4472:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4474, B4483, B4485, B4494, B4496, B4500, B4502, B4508, B4510, B4514, B4516, B4520, B4522, B4527, B4529, B4533, B4535, B4544;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4474: goto B4474;
      4483: goto B4483;
      4485: goto B4485;
      4494: goto B4494;
      4496: goto B4496;
      4500: goto B4500;
      4502: goto B4502;
      4508: goto B4508;
      4510: goto B4510;
      4514: goto B4514;
      4516: goto B4516;
      4520: goto B4520;
      4522: goto B4522;
      4527: goto B4527;
      4529: goto B4529;
      4533: goto B4533;
      4535: goto B4535;
      4544: goto B4544;
    else D.Trap('invalid continuation') end;
  B4474:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4483); goto B4483 end;
  B4483:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4494;
    D.Enter(19,D.Frame^);
    Exit;
  B4494:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4522); goto B4522 end end else begin D.Step(4496); goto B4496 end;
  B4496:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4500;
    D.Enter(27,D.Frame^);
    Exit;
  B4500:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4522); goto B4522 end end else begin D.Step(4502); goto B4502 end;
  B4502:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4508;
    D.Enter(19,D.Frame^);
    Exit;
  B4508:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4522); goto B4522 end end else begin D.Step(4510); goto B4510 end;
  B4510:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4514;
    D.Enter(28,D.Frame^);
    Exit;
  B4514:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4522); goto B4522 end end else begin D.Step(4516); goto B4516 end;
  B4516:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4522); goto B4522 end end else begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(4522); goto B4522 end;
  B4522:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4529); goto B4529 end else begin D.Step(4527); goto B4527 end;
  B4527:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4535); goto B4535 end else begin D.Step(4533); goto B4533 end;
  B4533:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(4535); goto B4535 end;
  B4535:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4544;
    D.Invoke(D.Target(1),1);
    Exit;
  B4544:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4546, B4555, B4557, B4566, B4568, B4572, B4577, B4579, B4590;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4546: goto B4546;
      4555: goto B4555;
      4557: goto B4557;
      4566: goto B4566;
      4568: goto B4568;
      4572: goto B4572;
      4577: goto B4577;
      4579: goto B4579;
      4590: goto B4590;
    else D.Trap('invalid continuation') end;
  B4546:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4557); goto B4557 end else begin D.Step(4555); goto B4555 end;
  B4555:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4566;
    D.Enter(21,D.Frame^);
    Exit;
  B4566:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4572); goto B4572 end end else begin D.Step(4568); goto B4568 end;
  B4568:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4572;
    D.Enter(28,D.Frame^);
    Exit;
  B4572:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4579); goto B4579 end else begin D.Step(4577); goto B4577 end;
  B4577:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4579:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 4590;
    D.Invoke(D.Target(1),1);
    Exit;
  B4590:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4592, B4601, B4603, B4620, B4622, B4626, B4628, B4631, B4636, B4638, B4645, B4647, B4652, B4656, B4658, B4669, B4671, B4677, B4679, B4684, B4688, B4690, B4699, B4701, B4703, B4711, B4719, B4723, B4725, B4730, B4741, B4743, B4749, B4754, B4756, B4767, B4771, B4773, B4784, B4788;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4592: goto B4592;
      4601: goto B4601;
      4603: goto B4603;
      4620: goto B4620;
      4622: goto B4622;
      4626: goto B4626;
      4628: goto B4628;
      4631: goto B4631;
      4636: goto B4636;
      4638: goto B4638;
      4645: goto B4645;
      4647: goto B4647;
      4652: goto B4652;
      4656: goto B4656;
      4658: goto B4658;
      4669: goto B4669;
      4671: goto B4671;
      4677: goto B4677;
      4679: goto B4679;
      4684: goto B4684;
      4688: goto B4688;
      4690: goto B4690;
      4699: goto B4699;
      4701: goto B4701;
      4703: goto B4703;
      4711: goto B4711;
      4719: goto B4719;
      4723: goto B4723;
      4725: goto B4725;
      4730: goto B4730;
      4741: goto B4741;
      4743: goto B4743;
      4749: goto B4749;
      4754: goto B4754;
      4756: goto B4756;
      4767: goto B4767;
      4771: goto B4771;
      4773: goto B4773;
      4784: goto B4784;
      4788: goto B4788;
    else D.Trap('invalid continuation') end;
  B4592:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4603); goto B4603 end else begin D.Step(4601); goto B4601 end;
  B4601:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+14);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+11);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4620;
    D.Enter(23,D.Frame^);
    Exit;
  B4620:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4631); goto B4631 end end else begin D.Step(4622); goto B4622 end;
  B4622:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 4626;
    D.Enter(27,D.Frame^);
    Exit;
  B4626:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4631); goto B4631 end end else begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(4631); goto B4631 end;
  B4631:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4638); goto B4638 end else begin D.Step(4636); goto B4636 end;
  B4636:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4638:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4645;
    D.Enter(15,D.Frame^);
    Exit;
  B4645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4671); goto B4671 end else begin D.Step(4647); goto B4647 end;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4671); goto B4671 end else begin D.Step(4652); goto B4652 end;
  B4652:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 4656;
    D.Enter(28,D.Frame^);
    Exit;
  B4656:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4671); goto B4671 end else begin D.Step(4658); goto B4658 end;
  B4658:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v2 = 2);
    v4 := LongInt(Int64(208) + (v3));
    D.ResultWord(v4);
    PC := 4669;
    D.Invoke(D.Target(1),1);
    Exit;
  B4669:
    begin D.Step(4703); goto B4703 end;
  B4671:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4677;
    D.Enter(18,D.Frame^);
    Exit;
  B4677:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4701); goto B4701 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4701); goto B4701 end else begin D.Step(4684); goto B4684 end;
  B4684:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 4688;
    D.Enter(28,D.Frame^);
    Exit;
  B4688:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4701); goto B4701 end else begin D.Step(4690); goto B4690 end;
  B4690:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Int64(210) + (v2));
    D.ResultWord(v3);
    PC := 4699;
    D.Invoke(D.Target(1),1);
    Exit;
  B4699:
    begin D.Step(4703); goto B4703 end;
  B4701:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4703:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(4725); goto B4725 end else begin D.Step(4711); goto B4711 end;
  B4711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 4719;
    D.Invoke(D.Target(1),1);
    Exit;
  B4719:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4723;
    D.Invoke(D.Target(1),2);
    Exit;
  B4723:
    begin D.Step(4788); goto B4788 end;
  B4725:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(4743); goto B4743 end else begin D.Step(4730); goto B4730 end;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4741;
    D.Invoke(D.Target(1),1);
    Exit;
  B4741:
    begin D.Step(4788); goto B4788 end;
  B4743:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4754); goto B4754 end end else begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(4754); goto B4754 end;
  B4754:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4773); goto B4773 end else begin D.Step(4756); goto B4756 end;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4767;
    D.Invoke(D.Target(1),1);
    Exit;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4771;
    D.Invoke(D.Target(1),1);
    Exit;
  B4771:
    begin D.Step(4788); goto B4788 end;
  B4773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4784;
    D.Invoke(D.Target(1),1);
    Exit;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4788;
    D.Invoke(D.Target(1),2);
    Exit;
  B4788:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4790, B4804, B4806, B4814, B4816, B4824, B4828, B4830, B4838, B4840, B4845, B4847, B4851, B4853, B4861, B4865, B4867, B4869, B4876, B4878, B4886, B4888, B4896, B4898, B4902, B4904, B4912, B4916, B4918;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4790: goto B4790;
      4804: goto B4804;
      4806: goto B4806;
      4814: goto B4814;
      4816: goto B4816;
      4824: goto B4824;
      4828: goto B4828;
      4830: goto B4830;
      4838: goto B4838;
      4840: goto B4840;
      4845: goto B4845;
      4847: goto B4847;
      4851: goto B4851;
      4853: goto B4853;
      4861: goto B4861;
      4865: goto B4865;
      4867: goto B4867;
      4869: goto B4869;
      4876: goto B4876;
      4878: goto B4878;
      4886: goto B4886;
      4888: goto B4888;
      4896: goto B4896;
      4898: goto B4898;
      4902: goto B4902;
      4904: goto B4904;
      4912: goto B4912;
      4916: goto B4916;
      4918: goto B4918;
    else D.Trap('invalid continuation') end;
  B4790:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+66;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(4806); goto B4806 end else begin D.Step(4804); goto B4804 end;
  B4804:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4814;
    D.Enter(10,D.Frame^);
    Exit;
  B4814:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4869); goto B4869 end else begin D.Step(4816); goto B4816 end;
  B4816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+67;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4869); goto B4869 end else begin D.Step(4824); goto B4824 end;
  B4824:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4828;
    D.Enter(28,D.Frame^);
    Exit;
  B4828:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4840); goto B4840 end else begin D.Step(4830); goto B4830 end;
  B4830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(203);
    PC := 4838;
    D.Invoke(D.Target(1),1);
    Exit;
  B4838:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4840:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4845;
    D.Enter(15,D.Frame^);
    Exit;
  B4845:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4867); goto B4867 end else begin D.Step(4847); goto B4847 end;
  B4847:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4851;
    D.Enter(28,D.Frame^);
    Exit;
  B4851:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4867); goto B4867 end else begin D.Step(4853); goto B4853 end;
  B4853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(202);
    PC := 4861;
    D.Invoke(D.Target(1),1);
    Exit;
  B4861:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4865;
    D.Invoke(D.Target(1),2);
    Exit;
  B4865:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4867:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 4876;
    D.Enter(28,D.Frame^);
    Exit;
  B4876:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4888); goto B4888 end else begin D.Step(4878); goto B4878 end;
  B4878:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(195);
    PC := 4886;
    D.Invoke(D.Target(1),1);
    Exit;
  B4886:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4896;
    D.Enter(15,D.Frame^);
    Exit;
  B4896:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4898); goto B4898 end;
  B4898:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4902;
    D.Enter(28,D.Frame^);
    Exit;
  B4902:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4904); goto B4904 end;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(194);
    PC := 4912;
    D.Invoke(D.Target(1),1);
    Exit;
  B4912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4916;
    D.Invoke(D.Target(1),2);
    Exit;
  B4916:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4918:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4920, B4932, B4937, B4939, B4943, B4945, B4950, B4956, B4963, B4967, B4969;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4920: goto B4920;
      4932: goto B4932;
      4937: goto B4937;
      4939: goto B4939;
      4943: goto B4943;
      4945: goto B4945;
      4950: goto B4950;
      4956: goto B4956;
      4963: goto B4963;
      4967: goto B4967;
      4969: goto B4969;
    else D.Trap('invalid continuation') end;
  B4920:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(4969); goto B4969 end else begin D.Step(4932); goto B4932 end;
  B4932:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4937;
    D.Enter(15,D.Frame^);
    Exit;
  B4937:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4969); goto B4969 end else begin D.Step(4939); goto B4939 end;
  B4939:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4943;
    D.Enter(28,D.Frame^);
    Exit;
  B4943:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4969); goto B4969 end else begin D.Step(4945); goto B4945 end;
  B4945:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4969); goto B4969 end else begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(4969); goto B4969 end else begin D.Step(4956); goto B4956 end;
  B4956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4963;
    D.Invoke(D.Target(1),1);
    Exit;
  B4963:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4967;
    D.Invoke(D.Target(1),1);
    Exit;
  B4967:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4969:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4971, B4983, B4988, B4990, B4994, B4996, B5003, B5007, B5009;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4971: goto B4971;
      4983: goto B4983;
      4988: goto B4988;
      4990: goto B4990;
      4994: goto B4994;
      4996: goto B4996;
      5003: goto B5003;
      5007: goto B5007;
      5009: goto B5009;
    else D.Trap('invalid continuation') end;
  B4971:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(5009); goto B5009 end else begin D.Step(4983); goto B4983 end;
  B4983:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4988;
    D.Enter(15,D.Frame^);
    Exit;
  B4988:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5009); goto B5009 end else begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4994;
    D.Enter(28,D.Frame^);
    Exit;
  B4994:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5009); goto B5009 end else begin D.Step(4996); goto B4996 end;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 5003;
    D.Invoke(D.Target(1),1);
    Exit;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 5007;
    D.Invoke(D.Target(1),2);
    Exit;
  B5007:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5009:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5011, B5025, B5027, B5035, B5037, B5045, B5049, B5051, B5056, B5058, B5062, B5064, B5069, B5076, B5084, B5088, B5090, B5098, B5100, B5108, B5112, B5114, B5119, B5121, B5125, B5127, B5132, B5139, B5147, B5151, B5153, B5161, B5163, B5171, B5175, B5177, B5182, B5184, B5192, B5196, B5198, B5206, B5208, B5216, B5218, B5226, B5230, B5232, B5237, B5239, B5247, B5251, B5253, B5261, B5263;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5011: goto B5011;
      5025: goto B5025;
      5027: goto B5027;
      5035: goto B5035;
      5037: goto B5037;
      5045: goto B5045;
      5049: goto B5049;
      5051: goto B5051;
      5056: goto B5056;
      5058: goto B5058;
      5062: goto B5062;
      5064: goto B5064;
      5069: goto B5069;
      5076: goto B5076;
      5084: goto B5084;
      5088: goto B5088;
      5090: goto B5090;
      5098: goto B5098;
      5100: goto B5100;
      5108: goto B5108;
      5112: goto B5112;
      5114: goto B5114;
      5119: goto B5119;
      5121: goto B5121;
      5125: goto B5125;
      5127: goto B5127;
      5132: goto B5132;
      5139: goto B5139;
      5147: goto B5147;
      5151: goto B5151;
      5153: goto B5153;
      5161: goto B5161;
      5163: goto B5163;
      5171: goto B5171;
      5175: goto B5175;
      5177: goto B5177;
      5182: goto B5182;
      5184: goto B5184;
      5192: goto B5192;
      5196: goto B5196;
      5198: goto B5198;
      5206: goto B5206;
      5208: goto B5208;
      5216: goto B5216;
      5218: goto B5218;
      5226: goto B5226;
      5230: goto B5230;
      5232: goto B5232;
      5237: goto B5237;
      5239: goto B5239;
      5247: goto B5247;
      5251: goto B5251;
      5253: goto B5253;
      5261: goto B5261;
      5263: goto B5263;
    else D.Trap('invalid continuation') end;
  B5011:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+68;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5027); goto B5027 end else begin D.Step(5025); goto B5025 end;
  B5025:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5035;
    D.Enter(10,D.Frame^);
    Exit;
  B5035:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5037); goto B5037 end;
  B5037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+69;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5045); goto B5045 end;
  B5045:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5049;
    D.Enter(27,D.Frame^);
    Exit;
  B5049:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5051); goto B5051 end;
  B5051:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5056;
    D.Enter(15,D.Frame^);
    Exit;
  B5056:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5058); goto B5058 end;
  B5058:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5062;
    D.Enter(28,D.Frame^);
    Exit;
  B5062:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5064); goto B5064 end;
  B5064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5069); goto B5069 end;
  B5069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5090); goto B5090 end else begin D.Step(5076); goto B5076 end;
  B5076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(229);
    PC := 5084;
    D.Invoke(D.Target(1),1);
    Exit;
  B5084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5088;
    D.Invoke(D.Target(1),1);
    Exit;
  B5088:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5098;
    D.Enter(10,D.Frame^);
    Exit;
  B5098:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5100); goto B5100 end;
  B5100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+70;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5108); goto B5108 end;
  B5108:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5112;
    D.Enter(27,D.Frame^);
    Exit;
  B5112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5114); goto B5114 end;
  B5114:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5119;
    D.Enter(15,D.Frame^);
    Exit;
  B5119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5121); goto B5121 end;
  B5121:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5125;
    D.Enter(28,D.Frame^);
    Exit;
  B5125:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5127); goto B5127 end;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5139); goto B5139 end;
  B5139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(228);
    PC := 5147;
    D.Invoke(D.Target(1),1);
    Exit;
  B5147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5151;
    D.Invoke(D.Target(1),1);
    Exit;
  B5151:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5161;
    D.Enter(10,D.Frame^);
    Exit;
  B5161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5163); goto B5163 end;
  B5163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+71;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5175;
    D.Enter(27,D.Frame^);
    Exit;
  B5175:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5177); goto B5177 end;
  B5177:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5182;
    D.Enter(10,D.Frame^);
    Exit;
  B5182:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5184); goto B5184 end;
  B5184:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+72;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5192); goto B5192 end;
  B5192:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5196;
    D.Enter(28,D.Frame^);
    Exit;
  B5196:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5198); goto B5198 end;
  B5198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(237);
    PC := 5206;
    D.Invoke(D.Target(1),1);
    Exit;
  B5206:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5216;
    D.Enter(10,D.Frame^);
    Exit;
  B5216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5218); goto B5218 end;
  B5218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+73;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5226); goto B5226 end;
  B5226:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5230;
    D.Enter(27,D.Frame^);
    Exit;
  B5230:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5232); goto B5232 end;
  B5232:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5237;
    D.Enter(10,D.Frame^);
    Exit;
  B5237:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5239); goto B5239 end;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+74;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5247); goto B5247 end;
  B5247:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5251;
    D.Enter(28,D.Frame^);
    Exit;
  B5251:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5253); goto B5253 end;
  B5253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(236);
    PC := 5261;
    D.Invoke(D.Target(1),1);
    Exit;
  B5261:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5263:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5265, B5279, B5281, B5289, B5291, B5299, B5303, B5305, B5310, B5312, B5316, B5318, B5323, B5330, B5338, B5342, B5344, B5352, B5354, B5362, B5366, B5368, B5373, B5375, B5379, B5381, B5386, B5393, B5401, B5405, B5407, B5415, B5417, B5425, B5429, B5431, B5436, B5438, B5446, B5450, B5452, B5460, B5462, B5470, B5472, B5480, B5484, B5486, B5491, B5493, B5501, B5505, B5507, B5515, B5517;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5265: goto B5265;
      5279: goto B5279;
      5281: goto B5281;
      5289: goto B5289;
      5291: goto B5291;
      5299: goto B5299;
      5303: goto B5303;
      5305: goto B5305;
      5310: goto B5310;
      5312: goto B5312;
      5316: goto B5316;
      5318: goto B5318;
      5323: goto B5323;
      5330: goto B5330;
      5338: goto B5338;
      5342: goto B5342;
      5344: goto B5344;
      5352: goto B5352;
      5354: goto B5354;
      5362: goto B5362;
      5366: goto B5366;
      5368: goto B5368;
      5373: goto B5373;
      5375: goto B5375;
      5379: goto B5379;
      5381: goto B5381;
      5386: goto B5386;
      5393: goto B5393;
      5401: goto B5401;
      5405: goto B5405;
      5407: goto B5407;
      5415: goto B5415;
      5417: goto B5417;
      5425: goto B5425;
      5429: goto B5429;
      5431: goto B5431;
      5436: goto B5436;
      5438: goto B5438;
      5446: goto B5446;
      5450: goto B5450;
      5452: goto B5452;
      5460: goto B5460;
      5462: goto B5462;
      5470: goto B5470;
      5472: goto B5472;
      5480: goto B5480;
      5484: goto B5484;
      5486: goto B5486;
      5491: goto B5491;
      5493: goto B5493;
      5501: goto B5501;
      5505: goto B5505;
      5507: goto B5507;
      5515: goto B5515;
      5517: goto B5517;
    else D.Trap('invalid continuation') end;
  B5265:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+75;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5281); goto B5281 end else begin D.Step(5279); goto B5279 end;
  B5279:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5289;
    D.Enter(10,D.Frame^);
    Exit;
  B5289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5291); goto B5291 end;
  B5291:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+76;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5299); goto B5299 end;
  B5299:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5303;
    D.Enter(27,D.Frame^);
    Exit;
  B5303:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5305); goto B5305 end;
  B5305:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5310;
    D.Enter(15,D.Frame^);
    Exit;
  B5310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5312); goto B5312 end;
  B5312:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5316;
    D.Enter(28,D.Frame^);
    Exit;
  B5316:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5318); goto B5318 end;
  B5318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5323); goto B5323 end;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5330); goto B5330 end;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(231);
    PC := 5338;
    D.Invoke(D.Target(1),1);
    Exit;
  B5338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5342;
    D.Invoke(D.Target(1),1);
    Exit;
  B5342:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5352;
    D.Enter(10,D.Frame^);
    Exit;
  B5352:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5354); goto B5354 end;
  B5354:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+77;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5362); goto B5362 end;
  B5362:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5366;
    D.Enter(27,D.Frame^);
    Exit;
  B5366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5368); goto B5368 end;
  B5368:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5373;
    D.Enter(15,D.Frame^);
    Exit;
  B5373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5375); goto B5375 end;
  B5375:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5379;
    D.Enter(28,D.Frame^);
    Exit;
  B5379:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5381); goto B5381 end;
  B5381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5386); goto B5386 end;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5407); goto B5407 end else begin D.Step(5393); goto B5393 end;
  B5393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(230);
    PC := 5401;
    D.Invoke(D.Target(1),1);
    Exit;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5405;
    D.Invoke(D.Target(1),1);
    Exit;
  B5405:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5415;
    D.Enter(10,D.Frame^);
    Exit;
  B5415:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5417); goto B5417 end;
  B5417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+78;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5425); goto B5425 end;
  B5425:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5429;
    D.Enter(27,D.Frame^);
    Exit;
  B5429:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5431); goto B5431 end;
  B5431:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5436;
    D.Enter(10,D.Frame^);
    Exit;
  B5436:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5438); goto B5438 end;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+79;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5446); goto B5446 end;
  B5446:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5450;
    D.Enter(28,D.Frame^);
    Exit;
  B5450:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5452); goto B5452 end;
  B5452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(239);
    PC := 5460;
    D.Invoke(D.Target(1),1);
    Exit;
  B5460:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5470;
    D.Enter(10,D.Frame^);
    Exit;
  B5470:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5472); goto B5472 end;
  B5472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+80;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5480); goto B5480 end;
  B5480:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5484;
    D.Enter(27,D.Frame^);
    Exit;
  B5484:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5486); goto B5486 end;
  B5486:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5491;
    D.Enter(10,D.Frame^);
    Exit;
  B5491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5493); goto B5493 end;
  B5493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+81;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5501); goto B5501 end;
  B5501:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5505;
    D.Enter(28,D.Frame^);
    Exit;
  B5505:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5507); goto B5507 end;
  B5507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(238);
    PC := 5515;
    D.Invoke(D.Target(1),1);
    Exit;
  B5515:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5517:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5519, B5530, B5532, B5536, B5539, B5547, B5549, B5553, B5556, B5559, B5562, B5565, B5573;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5519: goto B5519;
      5530: goto B5530;
      5532: goto B5532;
      5536: goto B5536;
      5539: goto B5539;
      5547: goto B5547;
      5549: goto B5549;
      5553: goto B5553;
      5556: goto B5556;
      5559: goto B5559;
      5562: goto B5562;
      5565: goto B5565;
      5573: goto B5573;
    else D.Trap('invalid continuation') end;
  B5519:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Pool()+82;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5532); goto B5532 end else begin D.Step(5530); goto B5530 end;
  B5530:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5536;
    D.Enter(15,D.Frame^);
    Exit;
  B5536:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5549); goto B5549 end else begin D.Step(5539); goto B5539 end;
  B5539:
    v1 := D.Pool()+83;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5547;
    D.Enter(2,D.Frame^);
    Exit;
  B5547:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5549); goto B5549 end;
  B5549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5553;
    D.Invoke(D.Target(1),1);
    Exit;
  B5553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5556;
    D.Enter(27,D.Frame^);
    Exit;
  B5556:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5532); goto B5532 end else begin D.Step(5559); goto B5559 end;
  B5559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5562;
    D.Enter(28,D.Frame^);
    Exit;
  B5562:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5573); goto B5573 end else begin D.Step(5565); goto B5565 end;
  B5565:
    v1 := D.Pool()+87;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5573;
    D.Enter(2,D.Frame^);
    Exit;
  B5573:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5575, B5584;
  var v1, v2: LongInt;
  begin
    case PC of
      5575: goto B5575;
      5584: goto B5584;
    else D.Trap('invalid continuation') end;
  B5575:
    v1 := D.Pool()+91;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5584;
    D.Enter(2,D.Frame^);
    Exit;
  B5584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5585, B5593, B5599, B5602, B5603, B5615, B5620, B5633, B5639, B5643, B5656, B5671, B5676, B5678, B5679, B5680, B5702, B5715, B5718, B5728, B5730, B5741, B5743, B5754, B5756, B5766, B5768, B5778, B5780, B5790, B5792, B5802, B5804, B5815, B5817, B5826, B5828, B5837, B5839, B5848, B5850, B5861, B5863, B5873, B5875, B5885, B5887, B5897, B5899, B5910, B5914, B5924, B5926, B5939, B5943, B5954, B5956, B5966, B5968, B5978, B5980, B5990, B5992, B6002, B6004, B6014, B6016, B6026, B6028, B6038, B6040, B6050, B6052, B6063, B6065, B6075, B6077, B6087, B6089, B6099, B6101, B6111, B6115, B6125, B6127, B6137, B6139, B6149, B6151, B6164, B6168, B6181, B6185, B6189, B6193, B6203;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5585: goto B5585;
      5593: goto B5593;
      5599: goto B5599;
      5602: goto B5602;
      5603: goto B5603;
      5615: goto B5615;
      5620: goto B5620;
      5633: goto B5633;
      5639: goto B5639;
      5643: goto B5643;
      5656: goto B5656;
      5671: goto B5671;
      5676: goto B5676;
      5678: goto B5678;
      5679: goto B5679;
      5680: goto B5680;
      5702: goto B5702;
      5715: goto B5715;
      5718: goto B5718;
      5728: goto B5728;
      5730: goto B5730;
      5741: goto B5741;
      5743: goto B5743;
      5754: goto B5754;
      5756: goto B5756;
      5766: goto B5766;
      5768: goto B5768;
      5778: goto B5778;
      5780: goto B5780;
      5790: goto B5790;
      5792: goto B5792;
      5802: goto B5802;
      5804: goto B5804;
      5815: goto B5815;
      5817: goto B5817;
      5826: goto B5826;
      5828: goto B5828;
      5837: goto B5837;
      5839: goto B5839;
      5848: goto B5848;
      5850: goto B5850;
      5861: goto B5861;
      5863: goto B5863;
      5873: goto B5873;
      5875: goto B5875;
      5885: goto B5885;
      5887: goto B5887;
      5897: goto B5897;
      5899: goto B5899;
      5910: goto B5910;
      5914: goto B5914;
      5924: goto B5924;
      5926: goto B5926;
      5939: goto B5939;
      5943: goto B5943;
      5954: goto B5954;
      5956: goto B5956;
      5966: goto B5966;
      5968: goto B5968;
      5978: goto B5978;
      5980: goto B5980;
      5990: goto B5990;
      5992: goto B5992;
      6002: goto B6002;
      6004: goto B6004;
      6014: goto B6014;
      6016: goto B6016;
      6026: goto B6026;
      6028: goto B6028;
      6038: goto B6038;
      6040: goto B6040;
      6050: goto B6050;
      6052: goto B6052;
      6063: goto B6063;
      6065: goto B6065;
      6075: goto B6075;
      6077: goto B6077;
      6087: goto B6087;
      6089: goto B6089;
      6099: goto B6099;
      6101: goto B6101;
      6111: goto B6111;
      6115: goto B6115;
      6125: goto B6125;
      6127: goto B6127;
      6137: goto B6137;
      6139: goto B6139;
      6149: goto B6149;
      6151: goto B6151;
      6164: goto B6164;
      6168: goto B6168;
      6181: goto B6181;
      6185: goto B6185;
      6189: goto B6189;
      6193: goto B6193;
      6203: goto B6203;
    else D.Trap('invalid continuation') end;
  B5585:
    D.Reserve(4);
    v1 := D.Pool()+325;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5593); goto B5593 end;
  B5593:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 5599;
    D.Enter(26,D.Frame^);
    Exit;
  B5599:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5603); goto B5603 end else begin D.Step(5602); goto B5602 end;
  B5602:
    D.ReturnFrame();
    Exit;
  B5603:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(5620); goto B5620 end else begin D.Step(5615); goto B5615 end;
  B5615:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5603); goto B5603 end;
  B5620:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 58);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5702); goto B5702 end else begin D.Step(5633); goto B5633 end;
  B5633:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5639;
    D.Enter(5,D.Frame^);
    Exit;
  B5639:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(5671); goto B5671 end else begin D.Step(5643); goto B5643 end;
  B5643:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.ExternalWord(D.Target(1),4);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5593); goto B5593 end else begin D.Step(5656); goto B5656 end;
  B5656:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*5);
    v6 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    begin D.Step(5593); goto B5593 end;
  B5671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5679); goto B5679 end else begin D.Step(5676); goto B5676 end;
  B5676:
    PC := 5678;
    D.Enter(54,D.Frame^);
    Exit;
  B5678:
    D.ReturnFrame();
    Exit;
  B5679:
    PC := 5680;
    D.Enter(4,D.Frame^);
    Exit;
  B5680:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*5);
    v6 := D.Words[D.Global(9)];
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(7)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v8)*5);
    v11 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v10)+4)] := v11;
    begin D.Step(5593); goto B5593 end;
  B5702:
    v1 := D.Words[D.Global(9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (97));
    v4 := Ord((v3>=0) and (v3<=23));
    D.ResultWord(v3);
    if v4=0 then begin PC := 7892; Exit end else begin D.Step(5715); goto B5715 end;
  B5715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5718:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(55);
    PC := 5728;
    D.Enter(24,D.Frame^);
    Exit;
  B5728:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5730); goto B5730 end;
  B5730:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+97;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2773);
    PC := 5741;
    D.Enter(25,D.Frame^);
    Exit;
  B5741:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5743); goto B5743 end;
  B5743:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+98;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2772);
    PC := 5754;
    D.Enter(25,D.Frame^);
    Exit;
  B5754:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5756); goto B5756 end;
  B5756:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+99;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(63);
    PC := 5766;
    D.Enter(24,D.Frame^);
    Exit;
  B5766:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5768); goto B5768 end;
  B5768:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+100;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 5778;
    D.Enter(29,D.Frame^);
    Exit;
  B5778:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5780); goto B5780 end;
  B5780:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+101;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(18);
    PC := 5790;
    D.Enter(31,D.Frame^);
    Exit;
  B5790:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5792); goto B5792 end;
  B5792:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+102;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(20);
    PC := 5802;
    D.Enter(37,D.Frame^);
    Exit;
  B5802:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5804); goto B5804 end;
  B5804:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(2);
    PC := 5815;
    D.Enter(38,D.Frame^);
    Exit;
  B5815:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5817); goto B5817 end;
  B5817:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+104;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 5826;
    D.Enter(29,D.Frame^);
    Exit;
  B5826:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5828); goto B5828 end;
  B5828:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 5837;
    D.Enter(31,D.Frame^);
    Exit;
  B5837:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5839); goto B5839 end;
  B5839:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+106;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 5848;
    D.Enter(37,D.Frame^);
    Exit;
  B5848:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5850); goto B5850 end;
  B5850:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(0);
    PC := 5861;
    D.Enter(38,D.Frame^);
    Exit;
  B5861:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5863); goto B5863 end;
  B5863:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+108;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(32);
    PC := 5873;
    D.Enter(29,D.Frame^);
    Exit;
  B5873:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5875); goto B5875 end;
  B5875:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+109;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(34);
    PC := 5885;
    D.Enter(31,D.Frame^);
    Exit;
  B5885:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5887); goto B5887 end;
  B5887:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+110;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(36);
    PC := 5897;
    D.Enter(37,D.Frame^);
    Exit;
  B5897:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5910); goto B5910 end end else begin D.Step(5899); goto B5899 end;
  B5899:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(4);
    PC := 5910;
    D.Enter(38,D.Frame^);
    Exit;
  B5910:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B5914:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(232);
    PC := 5924;
    D.Enter(39,D.Frame^);
    Exit;
  B5924:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(5926); goto B5926 end;
  B5926:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+114;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(254);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 5939;
    D.Enter(34,D.Frame^);
    Exit;
  B5939:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(5943); goto B5943 end;
  B5943:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(254);
    D.ResultWord(3);
    PC := 5954;
    D.Enter(36,D.Frame^);
    Exit;
  B5954:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(5956); goto B5956 end;
  B5956:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(152);
    PC := 5966;
    D.Enter(24,D.Frame^);
    Exit;
  B5966:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(5968); goto B5968 end;
  B5968:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+119;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(248);
    PC := 5978;
    D.Enter(24,D.Frame^);
    Exit;
  B5978:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(5980); goto B5980 end;
  B5980:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+120;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(252);
    PC := 5990;
    D.Enter(24,D.Frame^);
    Exit;
  B5990:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(5992); goto B5992 end;
  B5992:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(250);
    PC := 6002;
    D.Enter(24,D.Frame^);
    Exit;
  B6002:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6004); goto B6004 end;
  B6004:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+122;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(245);
    PC := 6014;
    D.Enter(24,D.Frame^);
    Exit;
  B6014:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6016); goto B6016 end;
  B6016:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(56);
    PC := 6026;
    D.Enter(29,D.Frame^);
    Exit;
  B6026:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6028); goto B6028 end;
  B6028:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(58);
    PC := 6038;
    D.Enter(31,D.Frame^);
    Exit;
  B6038:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6040); goto B6040 end;
  B6040:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+125;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(60);
    PC := 6050;
    D.Enter(37,D.Frame^);
    Exit;
  B6050:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6052); goto B6052 end;
  B6052:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(7);
    PC := 6063;
    D.Enter(38,D.Frame^);
    Exit;
  B6063:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6065); goto B6065 end;
  B6065:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(153);
    PC := 6075;
    D.Enter(24,D.Frame^);
    Exit;
  B6075:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6077); goto B6077 end;
  B6077:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+128;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(166);
    PC := 6087;
    D.Enter(24,D.Frame^);
    Exit;
  B6087:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6089); goto B6089 end;
  B6089:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(167);
    PC := 6099;
    D.Enter(24,D.Frame^);
    Exit;
  B6099:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6111); goto B6111 end end else begin D.Step(6101); goto B6101 end;
  B6101:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(154);
    PC := 6111;
    D.Enter(40,D.Frame^);
    Exit;
  B6111:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B6115:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+134;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(39);
    PC := 6125;
    D.Enter(24,D.Frame^);
    Exit;
  B6125:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6189); goto B6189 end end else begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(47);
    PC := 6137;
    D.Enter(24,D.Frame^);
    Exit;
  B6137:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6189); goto B6189 end end else begin D.Step(6139); goto B6139 end;
  B6139:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(72);
    PC := 6149;
    D.Enter(43,D.Frame^);
    Exit;
  B6149:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6189); goto B6189 end end else begin D.Step(6151); goto B6151 end;
  B6151:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+137;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6164;
    D.Enter(34,D.Frame^);
    Exit;
  B6164:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6189); goto B6189 end end else begin D.Step(6168); goto B6168 end;
  B6168:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+138;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 6181;
    D.Enter(34,D.Frame^);
    Exit;
  B6181:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6189); goto B6189 end end else begin D.Step(6185); goto B6185 end;
  B6185:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6189;
    D.Enter(52,D.Frame^);
    Exit;
  B6189:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B6193:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(244);
    PC := 6203;
    D.Enter(24,D.Frame^);
    Exit;
  B6203:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  end;
  procedure Routine53_1;
  label B6207, B6220, B6224, B6237, B6241, B6251, B6253, B6266, B6270, B6280, B6282, B6292, B6294, B6304, B6306, B6310, B6314, B6324, B6326, B6336, B6338, B6348, B6350, B6360, B6362, B6372, B6374, B6384, B6386, B6396, B6398, B6408, B6410, B6420, B6422, B6432, B6434, B6444, B6446, B6456, B6458, B6468, B6470, B6480, B6482, B6492, B6494, B6504, B6506, B6516, B6518, B6528, B6532, B6542, B6544, B6554, B6556, B6566, B6568, B6578, B6580, B6590, B6592, B6602, B6604, B6614, B6616, B6626, B6628, B6638, B6640, B6650, B6652, B6662, B6664, B6674, B6676, B6686, B6688, B6698, B6700, B6710, B6712, B6722, B6724, B6737, B6741, B6752, B6756, B6766, B6768, B6778, B6780, B6790, B6792, B6802;
  var v1, v2: LongInt;
  begin
    case PC of
      6207: goto B6207;
      6220: goto B6220;
      6224: goto B6224;
      6237: goto B6237;
      6241: goto B6241;
      6251: goto B6251;
      6253: goto B6253;
      6266: goto B6266;
      6270: goto B6270;
      6280: goto B6280;
      6282: goto B6282;
      6292: goto B6292;
      6294: goto B6294;
      6304: goto B6304;
      6306: goto B6306;
      6310: goto B6310;
      6314: goto B6314;
      6324: goto B6324;
      6326: goto B6326;
      6336: goto B6336;
      6338: goto B6338;
      6348: goto B6348;
      6350: goto B6350;
      6360: goto B6360;
      6362: goto B6362;
      6372: goto B6372;
      6374: goto B6374;
      6384: goto B6384;
      6386: goto B6386;
      6396: goto B6396;
      6398: goto B6398;
      6408: goto B6408;
      6410: goto B6410;
      6420: goto B6420;
      6422: goto B6422;
      6432: goto B6432;
      6434: goto B6434;
      6444: goto B6444;
      6446: goto B6446;
      6456: goto B6456;
      6458: goto B6458;
      6468: goto B6468;
      6470: goto B6470;
      6480: goto B6480;
      6482: goto B6482;
      6492: goto B6492;
      6494: goto B6494;
      6504: goto B6504;
      6506: goto B6506;
      6516: goto B6516;
      6518: goto B6518;
      6528: goto B6528;
      6532: goto B6532;
      6542: goto B6542;
      6544: goto B6544;
      6554: goto B6554;
      6556: goto B6556;
      6566: goto B6566;
      6568: goto B6568;
      6578: goto B6578;
      6580: goto B6580;
      6590: goto B6590;
      6592: goto B6592;
      6602: goto B6602;
      6604: goto B6604;
      6614: goto B6614;
      6616: goto B6616;
      6626: goto B6626;
      6628: goto B6628;
      6638: goto B6638;
      6640: goto B6640;
      6650: goto B6650;
      6652: goto B6652;
      6662: goto B6662;
      6664: goto B6664;
      6674: goto B6674;
      6676: goto B6676;
      6686: goto B6686;
      6688: goto B6688;
      6698: goto B6698;
      6700: goto B6700;
      6710: goto B6710;
      6712: goto B6712;
      6722: goto B6722;
      6724: goto B6724;
      6737: goto B6737;
      6741: goto B6741;
      6752: goto B6752;
      6756: goto B6756;
      6766: goto B6766;
      6768: goto B6768;
      6778: goto B6778;
      6780: goto B6780;
      6790: goto B6790;
      6792: goto B6792;
      6802: goto B6802;
    else D.Trap('invalid continuation') end;
  B6207:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+141;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(246);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 6220;
    D.Enter(34,D.Frame^);
    Exit;
  B6220:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6224); goto B6224 end;
  B6224:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+143;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(246);
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 6237;
    D.Enter(34,D.Frame^);
    Exit;
  B6237:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6241); goto B6241 end;
  B6241:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+145;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(64);
    PC := 6251;
    D.Enter(43,D.Frame^);
    Exit;
  B6251:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6253); goto B6253 end;
  B6253:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+146;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6266;
    D.Enter(34,D.Frame^);
    Exit;
  B6266:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6270); goto B6270 end;
  B6270:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(207);
    PC := 6280;
    D.Enter(24,D.Frame^);
    Exit;
  B6280:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6282); goto B6282 end;
  B6282:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+149;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(205);
    PC := 6292;
    D.Enter(48,D.Frame^);
    Exit;
  B6292:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6294); goto B6294 end;
  B6294:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+150;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(206);
    PC := 6304;
    D.Enter(24,D.Frame^);
    Exit;
  B6304:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6310); goto B6310 end end else begin D.Step(6306); goto B6306 end;
  B6306:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6310;
    D.Enter(50,D.Frame^);
    Exit;
  B6310:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B6314:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(119);
    PC := 6324;
    D.Enter(42,D.Frame^);
    Exit;
  B6324:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6326); goto B6326 end;
  B6326:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(115);
    PC := 6336;
    D.Enter(42,D.Frame^);
    Exit;
  B6336:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6338); goto B6338 end;
  B6338:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(114);
    PC := 6348;
    D.Enter(42,D.Frame^);
    Exit;
  B6348:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6350); goto B6350 end;
  B6350:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(118);
    PC := 6360;
    D.Enter(42,D.Frame^);
    Exit;
  B6360:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6362); goto B6362 end;
  B6362:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+156;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(114);
    PC := 6372;
    D.Enter(42,D.Frame^);
    Exit;
  B6372:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6374); goto B6374 end;
  B6374:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+157;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(116);
    PC := 6384;
    D.Enter(42,D.Frame^);
    Exit;
  B6384:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6386); goto B6386 end;
  B6386:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+158;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(127);
    PC := 6396;
    D.Enter(42,D.Frame^);
    Exit;
  B6396:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6398); goto B6398 end;
  B6398:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+159;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(125);
    PC := 6408;
    D.Enter(42,D.Frame^);
    Exit;
  B6408:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6410); goto B6410 end;
  B6410:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(124);
    PC := 6420;
    D.Enter(42,D.Frame^);
    Exit;
  B6420:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6422); goto B6422 end;
  B6422:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(126);
    PC := 6432;
    D.Enter(42,D.Frame^);
    Exit;
  B6432:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+162;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(118);
    PC := 6444;
    D.Enter(42,D.Frame^);
    Exit;
  B6444:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6446); goto B6446 end;
  B6446:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+163;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(114);
    PC := 6456;
    D.Enter(42,D.Frame^);
    Exit;
  B6456:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6458); goto B6458 end;
  B6458:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+165;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(115);
    PC := 6468;
    D.Enter(42,D.Frame^);
    Exit;
  B6468:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6470); goto B6470 end;
  B6470:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(119);
    PC := 6480;
    D.Enter(42,D.Frame^);
    Exit;
  B6480:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6482); goto B6482 end;
  B6482:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(115);
    PC := 6492;
    D.Enter(42,D.Frame^);
    Exit;
  B6492:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6494); goto B6494 end;
  B6494:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+169;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(117);
    PC := 6504;
    D.Enter(42,D.Frame^);
    Exit;
  B6504:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6506); goto B6506 end;
  B6506:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+170;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(126);
    PC := 6516;
    D.Enter(42,D.Frame^);
    Exit;
  B6516:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6528); goto B6528 end end else begin D.Step(6518); goto B6518 end;
  B6518:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(124);
    PC := 6528;
    D.Enter(42,D.Frame^);
    Exit;
  B6528:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6532); goto B6532 end;
  B6532:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+173;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(125);
    PC := 6542;
    D.Enter(42,D.Frame^);
    Exit;
  B6542:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6544); goto B6544 end;
  B6544:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+174;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(127);
    PC := 6554;
    D.Enter(42,D.Frame^);
    Exit;
  B6554:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6556); goto B6556 end;
  B6556:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+176;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(113);
    PC := 6566;
    D.Enter(42,D.Frame^);
    Exit;
  B6566:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6568); goto B6568 end;
  B6568:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+177;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(123);
    PC := 6578;
    D.Enter(42,D.Frame^);
    Exit;
  B6578:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6580); goto B6580 end;
  B6580:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+178;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(121);
    PC := 6590;
    D.Enter(42,D.Frame^);
    Exit;
  B6590:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6592); goto B6592 end;
  B6592:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+179;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(117);
    PC := 6602;
    D.Enter(42,D.Frame^);
    Exit;
  B6602:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6604); goto B6604 end;
  B6604:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+180;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(112);
    PC := 6614;
    D.Enter(42,D.Frame^);
    Exit;
  B6614:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6616); goto B6616 end;
  B6616:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+181;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(122);
    PC := 6626;
    D.Enter(42,D.Frame^);
    Exit;
  B6626:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6628); goto B6628 end;
  B6628:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+182;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(122);
    PC := 6638;
    D.Enter(42,D.Frame^);
    Exit;
  B6638:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6640); goto B6640 end;
  B6640:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+183;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(123);
    PC := 6650;
    D.Enter(42,D.Frame^);
    Exit;
  B6650:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6652); goto B6652 end;
  B6652:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(120);
    PC := 6662;
    D.Enter(42,D.Frame^);
    Exit;
  B6662:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6664); goto B6664 end;
  B6664:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(116);
    PC := 6674;
    D.Enter(42,D.Frame^);
    Exit;
  B6674:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6676); goto B6676 end;
  B6676:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+186;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(227);
    PC := 6686;
    D.Enter(42,D.Frame^);
    Exit;
  B6686:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6688); goto B6688 end;
  B6688:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+188;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(235);
    PC := 6698;
    D.Enter(42,D.Frame^);
    Exit;
  B6698:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6700); goto B6700 end;
  B6700:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+189;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(233);
    PC := 6710;
    D.Enter(39,D.Frame^);
    Exit;
  B6710:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6712); goto B6712 end;
  B6712:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+190;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(234);
    PC := 6722;
    D.Enter(40,D.Frame^);
    Exit;
  B6722:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6724); goto B6724 end;
  B6724:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+191;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 6737;
    D.Enter(34,D.Frame^);
    Exit;
  B6737:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6752); goto B6752 end end else begin D.Step(6741); goto B6741 end;
  B6741:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+192;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(5);
    PC := 6752;
    D.Enter(36,D.Frame^);
    Exit;
  B6752:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B6756:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+193;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(159);
    PC := 6766;
    D.Enter(24,D.Frame^);
    Exit;
  B6766:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6962; Exit end end else begin D.Step(6768); goto B6768 end;
  B6768:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+195;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(197);
    PC := 6778;
    D.Enter(32,D.Frame^);
    Exit;
  B6778:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6962; Exit end end else begin D.Step(6780); goto B6780 end;
  B6780:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+196;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(196);
    PC := 6790;
    D.Enter(32,D.Frame^);
    Exit;
  B6790:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6962; Exit end end else begin D.Step(6792); goto B6792 end;
  B6792:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+197;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(141);
    PC := 6802;
    D.Enter(32,D.Frame^);
    Exit;
  B6802:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6962; Exit end end else begin PC := 6804; Exit end;
  end;
  procedure Routine53_2;
  label B6804, B6814, B6816, B6826, B6828, B6838, B6840, B6850, B6852, B6862, B6864, B6874, B6876, B6886, B6888, B6898, B6900, B6912, B6916, B6928, B6932, B6944, B6948, B6960, B6962, B6966, B6976, B6978, B6988, B6990, B7001, B7003, B7013, B7015, B7025, B7027, B7040, B7044, B7054, B7056, B7066, B7070, B7083, B7087, B7097, B7099, B7112, B7114, B7118, B7127, B7129, B7138, B7140, B7149, B7151, B7162, B7164, B7168, B7172, B7181, B7183, B7192, B7194, B7204, B7206, B7219, B7223, B7233, B7235, B7248, B7252, B7262, B7264, B7274, B7276, B7286, B7290, B7299, B7301, B7310, B7312, B7321, B7323, B7332, B7334, B7344, B7346, B7356, B7358, B7368, B7370, B7380, B7382, B7392, B7394, B7398;
  var v1, v2: LongInt;
  begin
    case PC of
      6804: goto B6804;
      6814: goto B6814;
      6816: goto B6816;
      6826: goto B6826;
      6828: goto B6828;
      6838: goto B6838;
      6840: goto B6840;
      6850: goto B6850;
      6852: goto B6852;
      6862: goto B6862;
      6864: goto B6864;
      6874: goto B6874;
      6876: goto B6876;
      6886: goto B6886;
      6888: goto B6888;
      6898: goto B6898;
      6900: goto B6900;
      6912: goto B6912;
      6916: goto B6916;
      6928: goto B6928;
      6932: goto B6932;
      6944: goto B6944;
      6948: goto B6948;
      6960: goto B6960;
      6962: goto B6962;
      6966: goto B6966;
      6976: goto B6976;
      6978: goto B6978;
      6988: goto B6988;
      6990: goto B6990;
      7001: goto B7001;
      7003: goto B7003;
      7013: goto B7013;
      7015: goto B7015;
      7025: goto B7025;
      7027: goto B7027;
      7040: goto B7040;
      7044: goto B7044;
      7054: goto B7054;
      7056: goto B7056;
      7066: goto B7066;
      7070: goto B7070;
      7083: goto B7083;
      7087: goto B7087;
      7097: goto B7097;
      7099: goto B7099;
      7112: goto B7112;
      7114: goto B7114;
      7118: goto B7118;
      7127: goto B7127;
      7129: goto B7129;
      7138: goto B7138;
      7140: goto B7140;
      7149: goto B7149;
      7151: goto B7151;
      7162: goto B7162;
      7164: goto B7164;
      7168: goto B7168;
      7172: goto B7172;
      7181: goto B7181;
      7183: goto B7183;
      7192: goto B7192;
      7194: goto B7194;
      7204: goto B7204;
      7206: goto B7206;
      7219: goto B7219;
      7223: goto B7223;
      7233: goto B7233;
      7235: goto B7235;
      7248: goto B7248;
      7252: goto B7252;
      7262: goto B7262;
      7264: goto B7264;
      7274: goto B7274;
      7276: goto B7276;
      7286: goto B7286;
      7290: goto B7290;
      7299: goto B7299;
      7301: goto B7301;
      7310: goto B7310;
      7312: goto B7312;
      7321: goto B7321;
      7323: goto B7323;
      7332: goto B7332;
      7334: goto B7334;
      7344: goto B7344;
      7346: goto B7346;
      7356: goto B7356;
      7358: goto B7358;
      7368: goto B7368;
      7370: goto B7370;
      7380: goto B7380;
      7382: goto B7382;
      7392: goto B7392;
      7394: goto B7394;
      7398: goto B7398;
    else D.Trap('invalid continuation') end;
  B6804:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+198;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(240);
    PC := 6814;
    D.Enter(24,D.Frame^);
    Exit;
  B6814:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6816); goto B6816 end;
  B6816:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+200;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(225);
    PC := 6826;
    D.Enter(42,D.Frame^);
    Exit;
  B6826:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6828); goto B6828 end;
  B6828:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+202;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(224);
    PC := 6838;
    D.Enter(42,D.Frame^);
    Exit;
  B6838:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6840); goto B6840 end;
  B6840:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+204;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(225);
    PC := 6850;
    D.Enter(42,D.Frame^);
    Exit;
  B6850:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6852); goto B6852 end;
  B6852:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+206;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(224);
    PC := 6862;
    D.Enter(42,D.Frame^);
    Exit;
  B6862:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6864); goto B6864 end;
  B6864:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+208;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(226);
    PC := 6874;
    D.Enter(42,D.Frame^);
    Exit;
  B6874:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6876); goto B6876 end;
  B6876:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+210;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(172);
    PC := 6886;
    D.Enter(24,D.Frame^);
    Exit;
  B6886:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6888); goto B6888 end;
  B6888:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+212;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(173);
    PC := 6898;
    D.Enter(24,D.Frame^);
    Exit;
  B6898:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6900); goto B6900 end;
  B6900:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+214;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(6);
    PC := 6912;
    D.Enter(35,D.Frame^);
    Exit;
  B6912:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6916); goto B6916 end;
  B6916:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+216;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 6928;
    D.Enter(35,D.Frame^);
    Exit;
  B6928:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6932); goto B6932 end;
  B6932:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+218;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 6944;
    D.Enter(35,D.Frame^);
    Exit;
  B6944:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6948); goto B6948 end;
  B6948:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+220;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 6960;
    D.Enter(35,D.Frame^);
    Exit;
  B6960:
    D.Release(1);
    begin D.Step(6962); goto B6962 end;
  B6962:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B6966:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+222;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(136);
    PC := 6976;
    D.Enter(29,D.Frame^);
    Exit;
  B6976:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(6978); goto B6978 end;
  B6978:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+223;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(138);
    PC := 6988;
    D.Enter(31,D.Frame^);
    Exit;
  B6988:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(6990); goto B6990 end;
  B6990:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+224;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(198);
    D.ResultWord(0);
    PC := 7001;
    D.Enter(38,D.Frame^);
    Exit;
  B7001:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(7003); goto B7003 end;
  B7003:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+225;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(140);
    PC := 7013;
    D.Enter(30,D.Frame^);
    Exit;
  B7013:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(7015); goto B7015 end;
  B7015:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+226;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(142);
    PC := 7025;
    D.Enter(33,D.Frame^);
    Exit;
  B7025:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(7027); goto B7027 end;
  B7027:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+227;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 7040;
    D.Enter(34,D.Frame^);
    Exit;
  B7040:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(7044); goto B7044 end;
  B7044:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+228;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(164);
    PC := 7054;
    D.Enter(24,D.Frame^);
    Exit;
  B7054:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7066); goto B7066 end end else begin D.Step(7056); goto B7056 end;
  B7056:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+230;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(165);
    PC := 7066;
    D.Enter(24,D.Frame^);
    Exit;
  B7066:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B7070:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+232;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 7083;
    D.Enter(34,D.Frame^);
    Exit;
  B7083:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7114); goto B7114 end end else begin D.Step(7087); goto B7087 end;
  B7087:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+233;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(144);
    PC := 7097;
    D.Enter(24,D.Frame^);
    Exit;
  B7097:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7114); goto B7114 end end else begin D.Step(7099); goto B7099 end;
  B7099:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+234;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 7112;
    D.Enter(34,D.Frame^);
    Exit;
  B7112:
    D.Release(1);
    begin D.Step(7114); goto B7114 end;
  B7114:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B7118:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+235;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(8);
    PC := 7127;
    D.Enter(29,D.Frame^);
    Exit;
  B7127:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7168); goto B7168 end end else begin D.Step(7129); goto B7129 end;
  B7129:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+236;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 7138;
    D.Enter(31,D.Frame^);
    Exit;
  B7138:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7168); goto B7168 end end else begin D.Step(7140); goto B7140 end;
  B7140:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+237;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7149;
    D.Enter(37,D.Frame^);
    Exit;
  B7149:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7168); goto B7168 end end else begin D.Step(7151); goto B7151 end;
  B7151:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+238;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(128);
    D.ResultWord(1);
    PC := 7162;
    D.Enter(38,D.Frame^);
    Exit;
  B7162:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7168); goto B7168 end end else begin D.Step(7164); goto B7164 end;
  B7164:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7168;
    D.Enter(51,D.Frame^);
    Exit;
  B7168:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B7172:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+239;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(7);
    PC := 7181;
    D.Enter(45,D.Frame^);
    Exit;
  B7181:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7183); goto B7183 end;
  B7183:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+240;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(6);
    PC := 7192;
    D.Enter(45,D.Frame^);
    Exit;
  B7192:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7194); goto B7194 end;
  B7194:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+242;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(88);
    PC := 7204;
    D.Enter(43,D.Frame^);
    Exit;
  B7204:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7206); goto B7206 end;
  B7206:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+243;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(142);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7219;
    D.Enter(34,D.Frame^);
    Exit;
  B7219:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7223); goto B7223 end;
  B7223:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+244;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(80);
    PC := 7233;
    D.Enter(43,D.Frame^);
    Exit;
  B7233:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7235); goto B7235 end;
  B7235:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+246;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(254);
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 7248;
    D.Enter(34,D.Frame^);
    Exit;
  B7248:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7252); goto B7252 end;
  B7252:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+248;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(157);
    PC := 7262;
    D.Enter(24,D.Frame^);
    Exit;
  B7262:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7264); goto B7264 end;
  B7264:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+250;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(156);
    PC := 7274;
    D.Enter(24,D.Frame^);
    Exit;
  B7274:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7286); goto B7286 end end else begin D.Step(7276); goto B7276 end;
  B7276:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+252;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(104);
    PC := 7286;
    D.Enter(49,D.Frame^);
    Exit;
  B7286:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  B7290:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+254;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 7299;
    D.Enter(46,D.Frame^);
    Exit;
  B7299:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7301); goto B7301 end;
  B7301:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+255;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 7310;
    D.Enter(46,D.Frame^);
    Exit;
  B7310:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7312); goto B7312 end;
  B7312:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+256;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 7321;
    D.Enter(46,D.Frame^);
    Exit;
  B7321:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7323); goto B7323 end;
  B7323:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+257;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 7332;
    D.Enter(46,D.Frame^);
    Exit;
  B7332:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7334); goto B7334 end;
  B7334:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+258;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(243);
    PC := 7344;
    D.Enter(24,D.Frame^);
    Exit;
  B7344:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7346); goto B7346 end;
  B7346:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+259;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(243);
    PC := 7356;
    D.Enter(24,D.Frame^);
    Exit;
  B7356:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7358); goto B7358 end;
  B7358:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+261;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(243);
    PC := 7368;
    D.Enter(24,D.Frame^);
    Exit;
  B7368:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7370); goto B7370 end;
  B7370:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+263;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(242);
    PC := 7380;
    D.Enter(24,D.Frame^);
    Exit;
  B7380:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7382); goto B7382 end;
  B7382:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+265;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(242);
    PC := 7392;
    D.Enter(24,D.Frame^);
    Exit;
  B7392:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7398); goto B7398 end end else begin D.Step(7394); goto B7394 end;
  B7394:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7398;
    D.Enter(47,D.Frame^);
    Exit;
  B7398:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7895; Exit end;
  end;
  procedure Routine53_3;
  label B7402, B7412, B7414, B7424, B7426, B7435, B7437, B7446, B7448, B7457, B7459, B7468, B7470, B7480, B7482, B7492, B7494, B7504, B7506, B7517, B7519, B7529, B7531, B7541, B7543, B7553, B7555, B7565, B7567, B7577, B7581, B7591, B7593, B7604, B7606, B7616, B7618, B7628, B7630, B7640, B7642, B7652, B7654, B7666, B7670, B7682, B7686, B7698, B7702, B7714, B7716, B7719, B7729, B7731, B7741, B7743, B7753, B7755, B7766, B7769, B7779, B7782, B7792, B7794, B7804, B7806, B7816, B7818, B7828, B7830, B7840, B7842, B7852, B7854, B7864, B7866, B7876, B7878, B7889, B7892, B7893, B7895, B7899, B7901;
  var v1, v2: LongInt;
  begin
    case PC of
      7402: goto B7402;
      7412: goto B7412;
      7414: goto B7414;
      7424: goto B7424;
      7426: goto B7426;
      7435: goto B7435;
      7437: goto B7437;
      7446: goto B7446;
      7448: goto B7448;
      7457: goto B7457;
      7459: goto B7459;
      7468: goto B7468;
      7470: goto B7470;
      7480: goto B7480;
      7482: goto B7482;
      7492: goto B7492;
      7494: goto B7494;
      7504: goto B7504;
      7506: goto B7506;
      7517: goto B7517;
      7519: goto B7519;
      7529: goto B7529;
      7531: goto B7531;
      7541: goto B7541;
      7543: goto B7543;
      7553: goto B7553;
      7555: goto B7555;
      7565: goto B7565;
      7567: goto B7567;
      7577: goto B7577;
      7581: goto B7581;
      7591: goto B7591;
      7593: goto B7593;
      7604: goto B7604;
      7606: goto B7606;
      7616: goto B7616;
      7618: goto B7618;
      7628: goto B7628;
      7630: goto B7630;
      7640: goto B7640;
      7642: goto B7642;
      7652: goto B7652;
      7654: goto B7654;
      7666: goto B7666;
      7670: goto B7670;
      7682: goto B7682;
      7686: goto B7686;
      7698: goto B7698;
      7702: goto B7702;
      7714: goto B7714;
      7716: goto B7716;
      7719: goto B7719;
      7729: goto B7729;
      7731: goto B7731;
      7741: goto B7741;
      7743: goto B7743;
      7753: goto B7753;
      7755: goto B7755;
      7766: goto B7766;
      7769: goto B7769;
      7779: goto B7779;
      7782: goto B7782;
      7792: goto B7792;
      7794: goto B7794;
      7804: goto B7804;
      7806: goto B7806;
      7816: goto B7816;
      7818: goto B7818;
      7828: goto B7828;
      7830: goto B7830;
      7840: goto B7840;
      7842: goto B7842;
      7852: goto B7852;
      7854: goto B7854;
      7864: goto B7864;
      7866: goto B7866;
      7876: goto B7876;
      7878: goto B7878;
      7889: goto B7889;
      7892: goto B7892;
      7893: goto B7893;
      7895: goto B7895;
      7899: goto B7899;
      7901: goto B7901;
    else D.Trap('invalid continuation') end;
  B7402:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+267;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(158);
    PC := 7412;
    D.Enter(24,D.Frame^);
    Exit;
  B7412:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7414); goto B7414 end;
  B7414:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+269;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(38);
    PC := 7424;
    D.Enter(45,D.Frame^);
    Exit;
  B7424:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7426); goto B7426 end;
  B7426:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+270;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 7435;
    D.Enter(46,D.Frame^);
    Exit;
  B7435:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7437); goto B7437 end;
  B7437:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+271;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 7446;
    D.Enter(46,D.Frame^);
    Exit;
  B7446:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7448); goto B7448 end;
  B7448:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+272;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(7);
    PC := 7457;
    D.Enter(46,D.Frame^);
    Exit;
  B7457:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7459); goto B7459 end;
  B7459:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+273;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(5);
    PC := 7468;
    D.Enter(46,D.Frame^);
    Exit;
  B7468:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7470); goto B7470 end;
  B7470:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+274;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(24);
    PC := 7480;
    D.Enter(29,D.Frame^);
    Exit;
  B7480:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7482); goto B7482 end;
  B7482:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(26);
    PC := 7492;
    D.Enter(31,D.Frame^);
    Exit;
  B7492:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7494); goto B7494 end;
  B7494:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(28);
    PC := 7504;
    D.Enter(37,D.Frame^);
    Exit;
  B7504:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7506); goto B7506 end;
  B7506:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+277;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(3);
    PC := 7517;
    D.Enter(38,D.Frame^);
    Exit;
  B7517:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7519); goto B7519 end;
  B7519:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(249);
    PC := 7529;
    D.Enter(24,D.Frame^);
    Exit;
  B7529:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7531); goto B7531 end;
  B7531:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+279;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(253);
    PC := 7541;
    D.Enter(24,D.Frame^);
    Exit;
  B7541:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7543); goto B7543 end;
  B7543:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+280;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(251);
    PC := 7553;
    D.Enter(24,D.Frame^);
    Exit;
  B7553:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7555); goto B7555 end;
  B7555:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+281;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(40);
    PC := 7565;
    D.Enter(29,D.Frame^);
    Exit;
  B7565:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7577); goto B7577 end end else begin D.Step(7567); goto B7567 end;
  B7567:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+282;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(42);
    PC := 7577;
    D.Enter(31,D.Frame^);
    Exit;
  B7577:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7581); goto B7581 end;
  B7581:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+283;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(44);
    PC := 7591;
    D.Enter(37,D.Frame^);
    Exit;
  B7591:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7593); goto B7593 end;
  B7593:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+284;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(5);
    PC := 7604;
    D.Enter(38,D.Frame^);
    Exit;
  B7604:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7606); goto B7606 end;
  B7606:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+285;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(174);
    PC := 7616;
    D.Enter(24,D.Frame^);
    Exit;
  B7616:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7618); goto B7618 end;
  B7618:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+287;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(175);
    PC := 7628;
    D.Enter(24,D.Frame^);
    Exit;
  B7628:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7630); goto B7630 end;
  B7630:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+289;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(170);
    PC := 7640;
    D.Enter(24,D.Frame^);
    Exit;
  B7640:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7642); goto B7642 end;
  B7642:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+291;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(171);
    PC := 7652;
    D.Enter(24,D.Frame^);
    Exit;
  B7652:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7654); goto B7654 end;
  B7654:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+293;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 7666;
    D.Enter(35,D.Frame^);
    Exit;
  B7666:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7670); goto B7670 end;
  B7670:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+295;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7682;
    D.Enter(35,D.Frame^);
    Exit;
  B7682:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7686); goto B7686 end;
  B7686:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+297;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 7698;
    D.Enter(35,D.Frame^);
    Exit;
  B7698:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7716); goto B7716 end end else begin D.Step(7702); goto B7702 end;
  B7702:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+299;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 7714;
    D.Enter(35,D.Frame^);
    Exit;
  B7714:
    D.Release(1);
    begin D.Step(7716); goto B7716 end;
  B7716:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7895); goto B7895 end;
  B7719:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+301;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(132);
    PC := 7729;
    D.Enter(29,D.Frame^);
    Exit;
  B7729:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7766); goto B7766 end end else begin D.Step(7731); goto B7731 end;
  B7731:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+303;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(132);
    PC := 7741;
    D.Enter(31,D.Frame^);
    Exit;
  B7741:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7766); goto B7766 end end else begin D.Step(7743); goto B7743 end;
  B7743:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+305;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(168);
    PC := 7753;
    D.Enter(37,D.Frame^);
    Exit;
  B7753:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7766); goto B7766 end end else begin D.Step(7755); goto B7755 end;
  B7755:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+307;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(246);
    D.ResultWord(0);
    PC := 7766;
    D.Enter(38,D.Frame^);
    Exit;
  B7766:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7895); goto B7895 end;
  B7769:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+309;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(155);
    PC := 7779;
    D.Enter(24,D.Frame^);
    Exit;
  B7779:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7895); goto B7895 end;
  B7782:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+311;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(144);
    PC := 7792;
    D.Enter(44,D.Frame^);
    Exit;
  B7792:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7794); goto B7794 end;
  B7794:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+313;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(215);
    PC := 7804;
    D.Enter(24,D.Frame^);
    Exit;
  B7804:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7806); goto B7806 end;
  B7806:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+315;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(215);
    PC := 7816;
    D.Enter(24,D.Frame^);
    Exit;
  B7816:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7818); goto B7818 end;
  B7818:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+317;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(134);
    PC := 7828;
    D.Enter(31,D.Frame^);
    Exit;
  B7828:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7830); goto B7830 end;
  B7830:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+319;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(134);
    PC := 7840;
    D.Enter(29,D.Frame^);
    Exit;
  B7840:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7842); goto B7842 end;
  B7842:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+321;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(48);
    PC := 7852;
    D.Enter(29,D.Frame^);
    Exit;
  B7852:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7854); goto B7854 end;
  B7854:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(50);
    PC := 7864;
    D.Enter(31,D.Frame^);
    Exit;
  B7864:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7866); goto B7866 end;
  B7866:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+323;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(52);
    PC := 7876;
    D.Enter(37,D.Frame^);
    Exit;
  B7876:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7889); goto B7889 end end else begin D.Step(7878); goto B7878 end;
  B7878:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+324;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(6);
    PC := 7889;
    D.Enter(38,D.Frame^);
    Exit;
  B7889:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7895); goto B7895 end;
  B7892:
    v1 := D.Argument();
    begin D.Step(7893); goto B7893 end;
  B7893:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7895); goto B7895 end;
  B7895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7901); goto B7901 end else begin D.Step(7899); goto B7899 end;
  B7899:
    PC := 7901;
    D.Enter(54,D.Frame^);
    Exit;
  B7901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B7902, B7931, B7936, B7943, B7944, B7946, B7948, B7958, B7963, B7970, B7971, B7973, B7975, B7979, B7989;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7902: goto B7902;
      7931: goto B7931;
      7936: goto B7936;
      7943: goto B7943;
      7944: goto B7944;
      7946: goto B7946;
      7948: goto B7948;
      7958: goto B7958;
      7963: goto B7963;
      7970: goto B7970;
      7971: goto B7971;
      7973: goto B7973;
      7975: goto B7975;
      7979: goto B7979;
      7989: goto B7989;
    else D.Trap('invalid continuation') end;
  B7902:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v4;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(8)] := 0;
    v5 := D.Global(6);
    v6 := D.Global(7);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.Words[D.Global(11)] := 0;
    begin D.Step(7931); goto B7931 end;
  B7931:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7948); goto B7948 end else begin D.Step(7936); goto B7936 end;
  B7936:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7948); goto B7948 end else begin D.Step(7943); goto B7943 end;
  B7943:
    PC := 7944;
    D.Enter(3,D.Frame^);
    Exit;
  B7944:
    PC := 7946;
    D.Enter(53,D.Frame^);
    Exit;
  B7946:
    begin D.Step(7931); goto B7931 end;
  B7948:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(1),4)] := v1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 1;
    begin D.Step(7958); goto B7958 end;
  B7958:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7975); goto B7975 end else begin D.Step(7963); goto B7963 end;
  B7963:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7975); goto B7975 end else begin D.Step(7970); goto B7970 end;
  B7970:
    PC := 7971;
    D.Enter(3,D.Frame^);
    Exit;
  B7971:
    PC := 7973;
    D.Enter(53,D.Frame^);
    Exit;
  B7973:
    begin D.Step(7958); goto B7958 end;
  B7975:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7948); goto B7948 end else begin D.Step(7979); goto B7979 end;
  B7979:
    v1 := D.Global(6);
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(20);
    PC := 7989;
    D.Invoke(D.Target(6),10);
    Exit;
  B7989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7990;
  var v1, v2: LongInt;
  begin
    case PC of
      7990: goto B7990;
    else D.Trap('invalid continuation') end;
  B7990:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    220..276: Routine2;
    277..333: Routine3;
    345..366: Routine4;
    373..410: Routine5;
    413..436: Routine6;
    437..500: Routine7;
    505..671: Routine8;
    673..762: Routine9;
    763..830: Routine10;
    841..947: Routine11;
    949..984: Routine13;
    986..1071: Routine12;
    1076..1098: Routine14;
    1099..1179: Routine15;
    1181..1270: Routine16;
    1272..1531: Routine17;
    1539..1687: Routine18;
    1689..1837: Routine19;
    1839..1878: Routine20;
    1880..1964: Routine21;
    1966..2340: Routine22;
    2353..2372: Routine23;
    2373..2386: Routine24;
    2388..2401: Routine25;
    2403..2499: Routine26;
    2507..2540: Routine27;
    2544..2590: Routine28;
    2592..2747: Routine29;
    2749..2898: Routine30;
    2900..3055: Routine31;
    3057..3208: Routine32;
    3210..3359: Routine33;
    3361..3509: Routine34;
    3511..3652: Routine35;
    3654..3703: Routine36;
    3705..3790: Routine37;
    3792..4084: Routine38;
    4086..4188: Routine39;
    4190..4225: Routine41;
    4227..4305: Routine40;
    4307..4428: Routine42;
    4430..4472: Routine43;
    4474..4544: Routine44;
    4546..4590: Routine45;
    4592..4788: Routine46;
    4790..4918: Routine47;
    4920..4969: Routine48;
    4971..5009: Routine49;
    5011..5263: Routine50;
    5265..5517: Routine51;
    5519..5573: Routine52;
    5575..5584: Routine54;
    5585..6203: Routine53;
    6207..6802: Routine53_1;
    6804..7398: Routine53_2;
    7402..7901: Routine53_3;
    7902..7989: Routine1;
    7990..7990: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

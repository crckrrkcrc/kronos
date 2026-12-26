unit ExAot205_inAsm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inAsm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init205(var Image: TCodeModule);
procedure Run205(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init205(var Image: TCodeModule);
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
    0,0,0,0,120,111,114,0,120,111,114,0,120,111,114,0,120,111,114,0,105,22,0,0,232,30,0,0,45,23,0,0,
    246,23,0,0,232,30,0,0,232,30,0,0,232,30,0,0,68,24,0,0,82,24,0,0,189,24,0,0,232,30,0,0,
    119,26,0,0,73,27,0,0,177,27,0,0,225,27,0,0,23,28,0,0,232,30,0,0,141,28,0,0,253,28,0,0,
    58,30,0,0,232,30,0,0,232,30,0,0,108,30,0,0,121,30,0,0,77,31,0,0,241,30,0,0,220,0,0,0,
    34,1,0,0,105,1,0,0,133,1,0,0,173,1,0,0,197,1,0,0,9,2,0,0,177,2,0,0,11,3,0,0,
    89,3,0,0,234,3,0,0,197,3,0,0,68,4,0,0,91,4,0,0,173,4,0,0,8,5,0,0,19,6,0,0,
    169,6,0,0,63,7,0,0,104,7,0,0,190,7,0,0,65,9,0,0,85,9,0,0,100,9,0,0,115,9,0,0,
    219,9,0,0,0,10,0,0,48,10,0,0,205,10,0,0,100,11,0,0,1,12,0,0,154,12,0,0,49,13,0,0,
    199,13,0,0,86,14,0,0,137,14,0,0,224,14,0,0,6,16,0,0,147,16,0,0,110,16,0,0,227,16,0,0,
    97,17,0,0,141,17,0,0,213,17,0,0,3,18,0,0,201,18,0,0,75,19,0,0,126,19,0,0,166,19,0,0,
    164,20,0,0,162,21,0,0,228,21,0,0,218,21,0,0,9,0,0,0,4,0,0,0,5,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'inAsm'; Path := Name+'.pas';
    Pool := 349; Procs := 55; Code := Procs;
    Multi := 2; Extra := 260;
    Globals := 24; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 234;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 233;
    Imports[4].Target := 216;
    Imports[5].Target := 34;
    Imports[6].Target := 227;
    Imports[7].Target := 232;
  end end;

procedure Run205(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B220, B242, B250, B262, B287;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      220: goto B220;
      242: goto B242;
      250: goto B250;
      262: goto B262;
      287: goto B287;
    else D.Trap('invalid continuation') end;
  B220:
    D.SaveValues();
    D.Reserve(2);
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
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(262); goto B262 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (4095);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(12)];
    v5 := LongInt(Cardinal(v4) shl (12 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v2);
    v3 := D.Pool()+2;
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    v7 := D.ExternalWord(D.Target(2),10);
    D.Store(v7);
    D.ResultWord(1);
    PC := 287;
    D.IndirectCall();
    Exit;
  B287:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B290, B294, B299, B309, B319, B326, B341, B346;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      290: goto B290;
      294: goto B294;
      299: goto B299;
      309: goto B309;
      319: goto B319;
      326: goto B326;
      341: goto B341;
      346: goto B346;
    else D.Trap('invalid continuation') end;
  B290:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(346); goto B346 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(346); goto B346 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 37);
    if v5=0 then begin D.Step(346); goto B346 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 1023);
    if v2=0 then begin D.Step(341); goto B341 end else begin D.Step(326); goto B326 end;
  B326:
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
    begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(294); goto B294 end;
  B346:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Global(12);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B361, B368, B382;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      361: goto B361;
      368: goto B368;
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B361:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(382); goto B382 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(20);
    PC := 382;
    D.Invoke(D.Target(6),10);
    Exit;
  B382:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B389, B404, B415, B417, B426;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      389: goto B389;
      404: goto B404;
      415: goto B415;
      417: goto B417;
      426: goto B426;
    else D.Trap('invalid continuation') end;
  B389:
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
    if v5=0 then begin D.Step(426); goto B426 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(417); goto B417 end else begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(404); goto B404 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B429, B442, B452;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      429: goto B429;
      442: goto B442;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B429:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 >= 48);
    if v5=0 then begin D.ResultWord(0); begin D.Step(452); goto B452 end end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    D.ResultWord(v4);
    begin D.Step(452); goto B452 end;
  B452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B453, B460, B472, B477, B479, B482, B484, B487, B513, B516;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      453: goto B453;
      460: goto B460;
      472: goto B472;
      477: goto B477;
      479: goto B479;
      482: goto B482;
      484: goto B484;
      487: goto B487;
      513: goto B513;
      516: goto B516;
    else D.Trap('invalid continuation') end;
  B453:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(477); goto B477 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(460); goto B460 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 479;
    D.Enter(6,D.Frame^);
    Exit;
  B479:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(482); goto B482 end;
  B482:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(487); goto B487 end;
  B487:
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
    PC := 513;
    D.Enter(6,D.Frame^);
    Exit;
  B513:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(487); goto B487 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B521, B528, B540, B545, B547, B550, B552, B563, B569, B586, B599, B616, B622, B629, B635, B639, B641, B647, B651, B653, B665, B675, B677, B687;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      521: goto B521;
      528: goto B528;
      540: goto B540;
      545: goto B545;
      547: goto B547;
      550: goto B550;
      552: goto B552;
      563: goto B563;
      569: goto B569;
      586: goto B586;
      599: goto B599;
      616: goto B616;
      622: goto B622;
      629: goto B629;
      635: goto B635;
      639: goto B639;
      641: goto B641;
      647: goto B647;
      651: goto B651;
      653: goto B653;
      665: goto B665;
      675: goto B675;
      677: goto B677;
      687: goto B687;
    else D.Trap('invalid continuation') end;
  B521:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(545); goto B545 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(528); goto B528 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 547;
    D.Enter(6,D.Frame^);
    Exit;
  B547:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(552); goto B552 end else begin D.Step(550); goto B550 end;
  B550:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B552:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(586); goto B586 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (97));
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := v6 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(599); goto B599 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := v5 and (65535);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 65);
    if v5=0 then begin D.Step(629); goto B629 end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(629); goto B629 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := D.Check(Int64(v2)+97);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 48);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(639); goto B639 end end else begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 57);
    D.ResultWord(v2);
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Argument();
    if v1=0 then begin D.Step(563); goto B563 end else begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 97);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 102);
    D.ResultWord(v2);
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Argument();
    if v1=0 then begin D.Step(563); goto B563 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 104);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(675); goto B675 end end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 72);
    D.ResultWord(v4);
    begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Argument();
    if v1=0 then begin D.Step(687); goto B687 end else begin D.Step(677); goto B677 end;
  B677:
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
  B687:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B689, B702, B714, B716, B728, B740, B742, B754, B756, B768, B778;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      689: goto B689;
      702: goto B702;
      714: goto B714;
      716: goto B716;
      728: goto B728;
      740: goto B740;
      742: goto B742;
      754: goto B754;
      756: goto B756;
      768: goto B768;
      778: goto B778;
    else D.Trap('invalid continuation') end;
  B689:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 >= 65);
    if v5=0 then begin D.Step(716); goto B716 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 90);
    if v4=0 then begin D.Step(716); goto B716 end else begin D.Step(714); goto B714 end;
  B714:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 97);
    if v4=0 then begin D.Step(742); goto B742 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 122);
    if v4=0 then begin D.Step(742); goto B742 end else begin D.Step(740); goto B740 end;
  B740:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B742:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 192);
    if v4=0 then begin D.Step(756); goto B756 end else begin D.Step(754); goto B754 end;
  B754:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B756:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 63);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(778); goto B778 end end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 95);
    D.ResultWord(v4);
    begin D.Step(778); goto B778 end;
  B778:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B779, B787, B799, B804, B806, B809, B811, B813, B818, B833, B838, B841, B843, B846;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      779: goto B779;
      787: goto B787;
      799: goto B799;
      804: goto B804;
      806: goto B806;
      809: goto B809;
      811: goto B811;
      813: goto B813;
      818: goto B818;
      833: goto B833;
      838: goto B838;
      841: goto B841;
      843: goto B843;
      846: goto B846;
    else D.Trap('invalid continuation') end;
  B779:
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
    begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(804); goto B804 end else begin D.Step(799); goto B799 end;
  B799:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(787); goto B787 end;
  B804:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 806;
    D.Enter(9,D.Frame^);
    Exit;
  B806:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(811); goto B811 end else begin D.Step(809); goto B809 end;
  B809:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B811:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(833); goto B833 end else begin D.Step(818); goto B818 end;
  B818:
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
    begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 838;
    D.Enter(9,D.Frame^);
    Exit;
  B838:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(813); goto B813 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 843;
    D.Enter(6,D.Frame^);
    Exit;
  B843:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(813); goto B813 end else begin D.Step(846); goto B846 end;
  B846:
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
  label B857, B870, B873, B875, B882, B888, B892, B894, B896, B913, B928, B930, B947, B958, B963;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      857: goto B857;
      870: goto B870;
      873: goto B873;
      875: goto B875;
      882: goto B882;
      888: goto B888;
      892: goto B892;
      894: goto B894;
      896: goto B896;
      913: goto B913;
      928: goto B928;
      930: goto B930;
      947: goto B947;
      958: goto B958;
      963: goto B963;
    else D.Trap('invalid continuation') end;
  B857:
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
    PC := 870;
    D.Enter(10,D.Frame^);
    Exit;
  B870:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(875); goto B875 end else begin D.Step(873); goto B873 end;
  B873:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 882;
    D.IndirectCall();
    Exit;
  B882:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(892); goto B892 end end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 7);
    D.ResultWord(v3);
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Argument();
    if v1=0 then begin D.Step(896); goto B896 end else begin D.Step(894); goto B894 end;
  B894:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B896:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 8);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(928); goto B928 end end else begin D.Step(913); goto B913 end;
  B913:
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
    begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Argument();
    if v1=0 then begin D.Step(947); goto B947 end else begin D.Step(930); goto B930 end;
  B930:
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
    begin D.Step(963); goto B963 end;
  B947:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 958;
    D.Enter(2,D.Frame^);
    Exit;
  B958:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(963); goto B963 end;
  B963:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B965, B966, B979, B983, B996, B1000;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      965: goto B965;
      966: goto B966;
      979: goto B979;
      983: goto B983;
      996: goto B996;
      1000: goto B1000;
    else D.Trap('invalid continuation') end;
  B965:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(983); goto B983 end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(966); goto B966 end;
  B983:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 39);
    if v5=0 then begin D.Step(1000); goto B1000 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1000:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1002, B1020, B1022, B1025, B1027, B1032, B1034, B1040, B1043, B1045, B1051, B1054, B1060, B1071, B1078, B1087;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1002: goto B1002;
      1020: goto B1020;
      1022: goto B1022;
      1025: goto B1025;
      1027: goto B1027;
      1032: goto B1032;
      1034: goto B1034;
      1040: goto B1040;
      1043: goto B1043;
      1045: goto B1045;
      1051: goto B1051;
      1054: goto B1054;
      1060: goto B1060;
      1071: goto B1071;
      1078: goto B1078;
      1087: goto B1087;
    else D.Trap('invalid continuation') end;
  B1002:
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
    PC := 1020;
    D.Enter(10,D.Frame^);
    Exit;
  B1020:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1040); goto B1040 end end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1025;
    D.Enter(13,D.Frame^);
    Exit;
  B1025:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1040); goto B1040 end end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1032;
    D.Enter(10,D.Frame^);
    Exit;
  B1032:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(1040); goto B1040 end end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+12;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1043); goto B1043 end;
  B1043:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1054;
    D.Enter(5,D.Frame^);
    Exit;
  B1054:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1071;
    D.Enter(2,D.Frame^);
    Exit;
  B1071:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1087); goto B1087 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*5);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1092, B1099, B1101, B1104, B1106, B1109, B1111, B1114;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1092: goto B1092;
      1099: goto B1099;
      1101: goto B1101;
      1104: goto B1104;
      1106: goto B1106;
      1109: goto B1109;
      1111: goto B1111;
      1114: goto B1114;
    else D.Trap('invalid continuation') end;
  B1092:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1099;
    D.Enter(8,D.Frame^);
    Exit;
  B1099:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1114); goto B1114 end end else begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1104;
    D.Enter(7,D.Frame^);
    Exit;
  B1104:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1114); goto B1114 end end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1109;
    D.Enter(12,D.Frame^);
    Exit;
  B1109:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1114); goto B1114 end end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1114;
    D.Enter(11,D.Frame^);
    Exit;
  B1114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1115, B1122, B1125, B1127, B1130, B1144, B1152, B1155, B1167, B1175, B1179, B1184, B1195;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1122: goto B1122;
      1125: goto B1125;
      1127: goto B1127;
      1130: goto B1130;
      1144: goto B1144;
      1152: goto B1152;
      1155: goto B1155;
      1167: goto B1167;
      1175: goto B1175;
      1179: goto B1179;
      1184: goto B1184;
      1195: goto B1195;
    else D.Trap('invalid continuation') end;
  B1115:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1122;
    D.Enter(14,D.Frame^);
    Exit;
  B1122:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1125); goto B1125 end;
  B1125:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1130); goto B1130 end;
  B1130:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 43);
    if v4=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1152;
    D.Enter(14,D.Frame^);
    Exit;
  B1152:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1179); goto B1179 end;
  B1155:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 45);
    if v4=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1175;
    D.Enter(14,D.Frame^);
    Exit;
  B1175:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    begin D.Step(1130); goto B1130 end;
  B1195:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1197, B1204, B1216, B1221, B1235, B1243, B1246, B1258, B1266, B1270, B1275, B1286;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1197: goto B1197;
      1204: goto B1204;
      1216: goto B1216;
      1221: goto B1221;
      1235: goto B1235;
      1243: goto B1243;
      1246: goto B1246;
      1258: goto B1258;
      1266: goto B1266;
      1270: goto B1270;
      1275: goto B1275;
      1286: goto B1286;
    else D.Trap('invalid continuation') end;
  B1197:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1204); goto B1204 end;
  B1221:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 43);
    if v4=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1243;
    D.Enter(14,D.Frame^);
    Exit;
  B1243:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1270); goto B1270 end;
  B1246:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 45);
    if v4=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1266;
    D.Enter(14,D.Frame^);
    Exit;
  B1266:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1270); goto B1270 end;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    begin D.Step(1221); goto B1221 end;
  B1286:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1288, B1303, B1308, B1311, B1319, B1327, B1333, B1339, B1341, B1346, B1354, B1360, B1366, B1368, B1373, B1383, B1388, B1391, B1393, B1400, B1406, B1410, B1412, B1414, B1418, B1435, B1452, B1467, B1469, B1485, B1488, B1505, B1521, B1532, B1536, B1542, B1545, B1547;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1303: goto B1303;
      1308: goto B1308;
      1311: goto B1311;
      1319: goto B1319;
      1327: goto B1327;
      1333: goto B1333;
      1339: goto B1339;
      1341: goto B1341;
      1346: goto B1346;
      1354: goto B1354;
      1360: goto B1360;
      1366: goto B1366;
      1368: goto B1368;
      1373: goto B1373;
      1383: goto B1383;
      1388: goto B1388;
      1391: goto B1391;
      1393: goto B1393;
      1400: goto B1400;
      1406: goto B1406;
      1410: goto B1410;
      1412: goto B1412;
      1414: goto B1414;
      1418: goto B1418;
      1435: goto B1435;
      1452: goto B1452;
      1467: goto B1467;
      1469: goto B1469;
      1485: goto B1485;
      1488: goto B1488;
      1505: goto B1505;
      1521: goto B1521;
      1532: goto B1532;
      1536: goto B1536;
      1542: goto B1542;
      1545: goto B1545;
      1547: goto B1547;
    else D.Trap('invalid continuation') end;
  B1288:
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
    begin D.Step(1303); goto B1303 end;
  B1303:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1308;
    D.Enter(10,D.Frame^);
    Exit;
  B1308:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+19;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1327); goto B1327 end;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1341); goto B1341 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1341); goto B1341 end else begin D.Step(1339); goto B1339 end;
  B1339:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1303); goto B1303 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+21;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1366); goto B1366 end;
  B1366:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1303); goto B1303 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+23;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    if v5=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1388;
    D.Enter(10,D.Frame^);
    Exit;
  B1388:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1391); goto B1391 end;
  B1391:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1393:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1400;
    D.IndirectCall();
    Exit;
  B1400:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1410); goto B1410 end end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    D.ResultWord(v3);
    begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1412); goto B1412 end;
  B1412:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 5);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1467); goto B1467 end end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 8);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1467); goto B1467 end end else begin D.Step(1452); goto B1452 end;
  B1452:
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
    begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(1536); goto B1536 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 10);
    if v8=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(4),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(1536); goto B1536 end;
  B1521:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1532;
    D.Enter(2,D.Frame^);
    Exit;
  B1532:
    D.Release(1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1542;
    D.Enter(16,D.Frame^);
    Exit;
  B1542:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1545); goto B1545 end;
  B1545:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1547:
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
  label B1555, B1570, B1573, B1575, B1583, B1591, B1599, B1607, B1615, B1623, B1631, B1639, B1647, B1655, B1663, B1671, B1679, B1687, B1695, B1703;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1555: goto B1555;
      1570: goto B1570;
      1573: goto B1573;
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
      1695: goto B1695;
      1703: goto B1703;
    else D.Trap('invalid continuation') end;
  B1555:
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
    PC := 1570;
    D.Enter(10,D.Frame^);
    Exit;
  B1570:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+32;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1583); goto B1583 end;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+33;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+34;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+35;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+36;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1647); goto B1647 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+37;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+38;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+39;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1695); goto B1695 end;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1703:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1705, B1720, B1723, B1725, B1733, B1741, B1749, B1757, B1765, B1773, B1781, B1789, B1797, B1805, B1813, B1821, B1829, B1837, B1845, B1853;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1705: goto B1705;
      1720: goto B1720;
      1723: goto B1723;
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
      1845: goto B1845;
      1853: goto B1853;
    else D.Trap('invalid continuation') end;
  B1705:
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
    PC := 1720;
    D.Enter(10,D.Frame^);
    Exit;
  B1720:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1723); goto B1723 end;
  B1723:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+40;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+41;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+42;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+43;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1789); goto B1789 end else begin D.Step(1781); goto B1781 end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+44;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+45;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+46;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1853); goto B1853 end else begin D.Step(1845); goto B1845 end;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1853:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1855, B1866, B1870, B1872, B1877, B1883, B1887, B1889, B1894;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1855: goto B1855;
      1866: goto B1866;
      1870: goto B1870;
      1872: goto B1872;
      1877: goto B1877;
      1883: goto B1883;
      1887: goto B1887;
      1889: goto B1889;
      1894: goto B1894;
    else D.Trap('invalid continuation') end;
  B1855:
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
    if v6=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1870;
    D.Enter(18,D.Frame^);
    Exit;
  B1870:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1887;
    D.Enter(19,D.Frame^);
    Exit;
  B1887:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1889); goto B1889 end;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1894:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1896, B1911, B1914, B1916, B1924, B1932, B1940, B1948, B1956, B1964, B1972, B1980;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1896: goto B1896;
      1911: goto B1911;
      1914: goto B1914;
      1916: goto B1916;
      1924: goto B1924;
      1932: goto B1932;
      1940: goto B1940;
      1948: goto B1948;
      1956: goto B1956;
      1964: goto B1964;
      1972: goto B1972;
      1980: goto B1980;
    else D.Trap('invalid continuation') end;
  B1896:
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
    PC := 1911;
    D.Enter(10,D.Frame^);
    Exit;
  B1911:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1916); goto B1916 end else begin D.Step(1914); goto B1914 end;
  B1914:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+48;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+49;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+50;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+51;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1980); goto B1980 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1980:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1982, B1988, B2000, B2005, B2011, B2014, B2016, B2028, B2036, B2047, B2059, B2073, B2076, B2077, B2079, B2081, B2089, B2101, B2115, B2118, B2119, B2121, B2123, B2131, B2143, B2157, B2160, B2161, B2163, B2165, B2173, B2185, B2199, B2202, B2203, B2205, B2207, B2215, B2220, B2223, B2225, B2233, B2245, B2250, B2253, B2255, B2260, B2272, B2274, B2280, B2283, B2288, B2291, B2294, B2299, B2302, B2307, B2310, B2313, B2318, B2321, B2324, B2329, B2332, B2337, B2340, B2345, B2348, B2353, B2356;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1982: goto B1982;
      1988: goto B1988;
      2000: goto B2000;
      2005: goto B2005;
      2011: goto B2011;
      2014: goto B2014;
      2016: goto B2016;
      2028: goto B2028;
      2036: goto B2036;
      2047: goto B2047;
      2059: goto B2059;
      2073: goto B2073;
      2076: goto B2076;
      2077: goto B2077;
      2079: goto B2079;
      2081: goto B2081;
      2089: goto B2089;
      2101: goto B2101;
      2115: goto B2115;
      2118: goto B2118;
      2119: goto B2119;
      2121: goto B2121;
      2123: goto B2123;
      2131: goto B2131;
      2143: goto B2143;
      2157: goto B2157;
      2160: goto B2160;
      2161: goto B2161;
      2163: goto B2163;
      2165: goto B2165;
      2173: goto B2173;
      2185: goto B2185;
      2199: goto B2199;
      2202: goto B2202;
      2203: goto B2203;
      2205: goto B2205;
      2207: goto B2207;
      2215: goto B2215;
      2220: goto B2220;
      2223: goto B2223;
      2225: goto B2225;
      2233: goto B2233;
      2245: goto B2245;
      2250: goto B2250;
      2253: goto B2253;
      2255: goto B2255;
      2260: goto B2260;
      2272: goto B2272;
      2274: goto B2274;
      2280: goto B2280;
      2283: goto B2283;
      2288: goto B2288;
      2291: goto B2291;
      2294: goto B2294;
      2299: goto B2299;
      2302: goto B2302;
      2307: goto B2307;
      2310: goto B2310;
      2313: goto B2313;
      2318: goto B2318;
      2321: goto B2321;
      2324: goto B2324;
      2329: goto B2329;
      2332: goto B2332;
      2337: goto B2337;
      2340: goto B2340;
      2345: goto B2345;
      2348: goto B2348;
      2353: goto B2353;
      2356: goto B2356;
    else D.Trap('invalid continuation') end;
  B1982:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1988); goto B1988 end;
  B1988:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(2005); goto B2005 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1988); goto B1988 end;
  B2005:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2011;
    D.Enter(17,D.Frame^);
    Exit;
  B2011:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2016); goto B2016 end else begin D.Step(2014); goto B2014 end;
  B2014:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2016:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 91);
    if v4=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 8;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2036:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 120);
    if v5=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2077); goto B2077 end end else begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2079); goto B2079 end;
  B2079:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2081:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2233); goto B2233 end;
  B2089:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 98);
    if v4=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 112);
    if v5=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2119); goto B2119 end end else begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2121); goto B2121 end;
  B2121:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2123:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2233); goto B2233 end;
  B2131:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 115);
    if v4=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 105);
    if v5=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2157); goto B2157 end;
  B2157:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2161); goto B2161 end end else begin D.Step(2160); goto B2160 end;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2165); goto B2165 end else begin D.Step(2163); goto B2163 end;
  B2163:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2165:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2233); goto B2233 end;
  B2173:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 100);
    if v4=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 105);
    if v5=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2203); goto B2203 end end else begin D.Step(2202); goto B2202 end;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2207); goto B2207 end else begin D.Step(2205); goto B2205 end;
  B2205:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2207:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2233); goto B2233 end;
  B2215:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2220;
    D.Enter(15,D.Frame^);
    Exit;
  B2220:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2223); goto B2223 end;
  B2223:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2260); goto B2260 end;
  B2233:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 43);
    if v4=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2250;
    D.Enter(16,D.Frame^);
    Exit;
  B2250:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2260); goto B2260 end else begin D.Step(2253); goto B2253 end;
  B2253:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2255:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2047); goto B2047 end;
  B2260:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 93);
    if v4=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2272); goto B2272 end;
  B2272:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2274:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2283); goto B2283 end;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2356); goto B2356 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2291); goto B2291 end;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(2356); goto B2356 end;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2307); goto B2307 end else begin D.Step(2302); goto B2302 end;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(2356); goto B2356 end;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2318); goto B2318 end else begin D.Step(2310); goto B2310 end;
  B2310:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2318); goto B2318 end else begin D.Step(2313); goto B2313 end;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(2356); goto B2356 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2321); goto B2321 end;
  B2321:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2324); goto B2324 end;
  B2324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(2356); goto B2356 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(2356); goto B2356 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2340); goto B2340 end;
  B2340:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(2356); goto B2356 end;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2353); goto B2353 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(2356); goto B2356 end;
  B2353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(2356); goto B2356 end;
  B2356:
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
  label B2369, B2375, B2377, B2382, B2388;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2369: goto B2369;
      2375: goto B2375;
      2377: goto B2377;
      2382: goto B2382;
      2388: goto B2388;
    else D.Trap('invalid continuation') end;
  B2369:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2375;
    D.Enter(20,D.Frame^);
    Exit;
  B2375:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2388;
    D.Enter(22,D.Frame^);
    Exit;
  B2388:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2389, B2396, B2400, B2402;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2389: goto B2389;
      2396: goto B2396;
      2400: goto B2400;
      2402: goto B2402;
    else D.Trap('invalid continuation') end;
  B2389:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2402); goto B2402 end else begin D.Step(2396); goto B2396 end;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2400;
    D.Invoke(D.Target(1),1);
    Exit;
  B2400:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2402:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2404, B2411, B2415, B2417;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2404: goto B2404;
      2411: goto B2411;
      2415: goto B2415;
      2417: goto B2417;
    else D.Trap('invalid continuation') end;
  B2404:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2417); goto B2417 end else begin D.Step(2411); goto B2411 end;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2415;
    D.Invoke(D.Target(1),2);
    Exit;
  B2415:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2417:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2419, B2424, B2437, B2441, B2443, B2456, B2469, B2482, B2495, B2515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2419: goto B2419;
      2424: goto B2424;
      2437: goto B2437;
      2441: goto B2441;
      2443: goto B2443;
      2456: goto B2456;
      2469: goto B2469;
      2482: goto B2482;
      2495: goto B2495;
      2515: goto B2515;
    else D.Trap('invalid continuation') end;
  B2419:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2424); goto B2424 end;
  B2424:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2441); goto B2441 end else begin D.Step(2437); goto B2437 end;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2424); goto B2424 end;
  B2441:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 > 32);
    if v5=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2456); goto B2456 end;
  B2456:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 59);
    if v5=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 44);
    if v5=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 58);
    if v5=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2495); goto B2495 end;
  B2495:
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
    begin D.Step(2443); goto B2443 end;
  B2515:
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
  label B2523, B2524, B2537, B2541, B2554, B2556;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2523: goto B2523;
      2524: goto B2524;
      2537: goto B2537;
      2541: goto B2541;
      2554: goto B2554;
      2556: goto B2556;
    else D.Trap('invalid continuation') end;
  B2523:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2541); goto B2541 end else begin D.Step(2537); goto B2537 end;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2524); goto B2524 end;
  B2541:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 <> 44);
    if v5=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2554); goto B2554 end;
  B2554:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2560, B2561, B2574, B2578, B2591, B2593, B2604, B2606;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2560: goto B2560;
      2561: goto B2561;
      2574: goto B2574;
      2578: goto B2578;
      2591: goto B2591;
      2593: goto B2593;
      2604: goto B2604;
      2606: goto B2606;
    else D.Trap('invalid continuation') end;
  B2560:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(2561); goto B2561 end;
  B2561:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2561); goto B2561 end;
  B2578:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 59);
    if v5=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2591); goto B2591 end;
  B2591:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2593:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2606); goto B2606 end else begin D.Step(2604); goto B2604 end;
  B2604:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2606:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2608, B2617, B2619, B2636, B2638, B2642, B2644, B2652, B2654, B2658, B2660, B2663, B2668, B2670, B2681, B2686, B2694, B2698, B2700, B2705, B2716, B2718, B2724, B2729, B2731, B2742, B2746, B2748, B2759, B2763;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2608: goto B2608;
      2617: goto B2617;
      2619: goto B2619;
      2636: goto B2636;
      2638: goto B2638;
      2642: goto B2642;
      2644: goto B2644;
      2652: goto B2652;
      2654: goto B2654;
      2658: goto B2658;
      2660: goto B2660;
      2663: goto B2663;
      2668: goto B2668;
      2670: goto B2670;
      2681: goto B2681;
      2686: goto B2686;
      2694: goto B2694;
      2698: goto B2698;
      2700: goto B2700;
      2705: goto B2705;
      2716: goto B2716;
      2718: goto B2718;
      2724: goto B2724;
      2729: goto B2729;
      2731: goto B2731;
      2742: goto B2742;
      2746: goto B2746;
      2748: goto B2748;
      2759: goto B2759;
      2763: goto B2763;
    else D.Trap('invalid continuation') end;
  B2608:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2617); goto B2617 end;
  B2617:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2619:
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
    PC := 2636;
    D.Enter(23,D.Frame^);
    Exit;
  B2636:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2663); goto B2663 end end else begin D.Step(2638); goto B2638 end;
  B2638:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2642;
    D.Enter(27,D.Frame^);
    Exit;
  B2642:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2663); goto B2663 end end else begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2652;
    D.Enter(20,D.Frame^);
    Exit;
  B2652:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2663); goto B2663 end end else begin D.Step(2654); goto B2654 end;
  B2654:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2658;
    D.Enter(28,D.Frame^);
    Exit;
  B2658:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2663); goto B2663 end end else begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2663); goto B2663 end;
  B2663:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2668); goto B2668 end;
  B2668:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 2681;
    D.Invoke(D.Target(1),1);
    Exit;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2686); goto B2686 end;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 2694;
    D.Invoke(D.Target(1),1);
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2698;
    D.Invoke(D.Target(1),2);
    Exit;
  B2698:
    begin D.Step(2763); goto B2763 end;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2716;
    D.Invoke(D.Target(1),1);
    Exit;
  B2716:
    begin D.Step(2763); goto B2763 end;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2729); goto B2729 end end else begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2748); goto B2748 end else begin D.Step(2731); goto B2731 end;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2742;
    D.Invoke(D.Target(1),1);
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2746;
    D.Invoke(D.Target(1),1);
    Exit;
  B2746:
    begin D.Step(2763); goto B2763 end;
  B2748:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2759;
    D.Invoke(D.Target(1),1);
    Exit;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2763;
    D.Invoke(D.Target(1),2);
    Exit;
  B2763:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2765, B2774, B2776, B2793, B2795, B2799, B2801, B2807, B2809, B2813, B2815, B2818, B2823, B2825, B2832, B2837, B2845, B2849, B2851, B2856, B2867, B2869, B2875, B2880, B2882, B2893, B2897, B2899, B2910, B2914;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2765: goto B2765;
      2774: goto B2774;
      2776: goto B2776;
      2793: goto B2793;
      2795: goto B2795;
      2799: goto B2799;
      2801: goto B2801;
      2807: goto B2807;
      2809: goto B2809;
      2813: goto B2813;
      2815: goto B2815;
      2818: goto B2818;
      2823: goto B2823;
      2825: goto B2825;
      2832: goto B2832;
      2837: goto B2837;
      2845: goto B2845;
      2849: goto B2849;
      2851: goto B2851;
      2856: goto B2856;
      2867: goto B2867;
      2869: goto B2869;
      2875: goto B2875;
      2880: goto B2880;
      2882: goto B2882;
      2893: goto B2893;
      2897: goto B2897;
      2899: goto B2899;
      2910: goto B2910;
      2914: goto B2914;
    else D.Trap('invalid continuation') end;
  B2765:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2776); goto B2776 end else begin D.Step(2774); goto B2774 end;
  B2774:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2776:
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
    PC := 2793;
    D.Enter(23,D.Frame^);
    Exit;
  B2793:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2818); goto B2818 end end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2799;
    D.Enter(27,D.Frame^);
    Exit;
  B2799:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2818); goto B2818 end end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2807;
    D.Enter(21,D.Frame^);
    Exit;
  B2807:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2818); goto B2818 end end else begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2813;
    D.Enter(28,D.Frame^);
    Exit;
  B2813:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2818); goto B2818 end end else begin D.Step(2815); goto B2815 end;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2818); goto B2818 end;
  B2818:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2823); goto B2823 end;
  B2823:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2832;
    D.Invoke(D.Target(1),1);
    Exit;
  B2832:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2837); goto B2837 end;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 2845;
    D.Invoke(D.Target(1),1);
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2849;
    D.Invoke(D.Target(1),2);
    Exit;
  B2849:
    begin D.Step(2914); goto B2914 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2869); goto B2869 end else begin D.Step(2856); goto B2856 end;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2867;
    D.Invoke(D.Target(1),1);
    Exit;
  B2867:
    begin D.Step(2914); goto B2914 end;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2880); goto B2880 end end else begin D.Step(2875); goto B2875 end;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(2880); goto B2880 end;
  B2880:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2899); goto B2899 end else begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2893;
    D.Invoke(D.Target(1),1);
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2897;
    D.Invoke(D.Target(1),1);
    Exit;
  B2897:
    begin D.Step(2914); goto B2914 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2910;
    D.Invoke(D.Target(1),1);
    Exit;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2914;
    D.Invoke(D.Target(1),2);
    Exit;
  B2914:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2916, B2925, B2927, B2940, B2942, B2946, B2948, B2960, B2962, B2966, B2968, B2971, B2976, B2978, B2989, B2994, B3002, B3006, B3008, B3013, B3024, B3026, B3032, B3037, B3039, B3050, B3054, B3056, B3067, B3071;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2916: goto B2916;
      2925: goto B2925;
      2927: goto B2927;
      2940: goto B2940;
      2942: goto B2942;
      2946: goto B2946;
      2948: goto B2948;
      2960: goto B2960;
      2962: goto B2962;
      2966: goto B2966;
      2968: goto B2968;
      2971: goto B2971;
      2976: goto B2976;
      2978: goto B2978;
      2989: goto B2989;
      2994: goto B2994;
      3002: goto B3002;
      3006: goto B3006;
      3008: goto B3008;
      3013: goto B3013;
      3024: goto B3024;
      3026: goto B3026;
      3032: goto B3032;
      3037: goto B3037;
      3039: goto B3039;
      3050: goto B3050;
      3054: goto B3054;
      3056: goto B3056;
      3067: goto B3067;
      3071: goto B3071;
    else D.Trap('invalid continuation') end;
  B2916:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2927); goto B2927 end else begin D.Step(2925); goto B2925 end;
  B2925:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2927:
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
    PC := 2940;
    D.Enter(20,D.Frame^);
    Exit;
  B2940:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2971); goto B2971 end end else begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2946;
    D.Enter(27,D.Frame^);
    Exit;
  B2946:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2971); goto B2971 end end else begin D.Step(2948); goto B2948 end;
  B2948:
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
    PC := 2960;
    D.Enter(23,D.Frame^);
    Exit;
  B2960:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2971); goto B2971 end end else begin D.Step(2962); goto B2962 end;
  B2962:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2966;
    D.Enter(28,D.Frame^);
    Exit;
  B2966:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2971); goto B2971 end end else begin D.Step(2968); goto B2968 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2978); goto B2978 end else begin D.Step(2976); goto B2976 end;
  B2976:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 2989;
    D.Invoke(D.Target(1),1);
    Exit;
  B2989:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3008); goto B3008 end else begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3002;
    D.Invoke(D.Target(1),1);
    Exit;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3006;
    D.Invoke(D.Target(1),2);
    Exit;
  B3006:
    begin D.Step(3071); goto B3071 end;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3026); goto B3026 end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3024;
    D.Invoke(D.Target(1),1);
    Exit;
  B3024:
    begin D.Step(3071); goto B3071 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3037); goto B3037 end end else begin D.Step(3032); goto B3032 end;
  B3032:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3056); goto B3056 end else begin D.Step(3039); goto B3039 end;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3050;
    D.Invoke(D.Target(1),1);
    Exit;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3054;
    D.Invoke(D.Target(1),1);
    Exit;
  B3054:
    begin D.Step(3071); goto B3071 end;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3067;
    D.Invoke(D.Target(1),1);
    Exit;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3071;
    D.Invoke(D.Target(1),2);
    Exit;
  B3071:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3073, B3082, B3084, B3097, B3099, B3103, B3105, B3117, B3119, B3123, B3125, B3128, B3133, B3135, B3142, B3147, B3155, B3159, B3161, B3166, B3177, B3179, B3185, B3190, B3192, B3203, B3207, B3209, B3220, B3224;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3073: goto B3073;
      3082: goto B3082;
      3084: goto B3084;
      3097: goto B3097;
      3099: goto B3099;
      3103: goto B3103;
      3105: goto B3105;
      3117: goto B3117;
      3119: goto B3119;
      3123: goto B3123;
      3125: goto B3125;
      3128: goto B3128;
      3133: goto B3133;
      3135: goto B3135;
      3142: goto B3142;
      3147: goto B3147;
      3155: goto B3155;
      3159: goto B3159;
      3161: goto B3161;
      3166: goto B3166;
      3177: goto B3177;
      3179: goto B3179;
      3185: goto B3185;
      3190: goto B3190;
      3192: goto B3192;
      3203: goto B3203;
      3207: goto B3207;
      3209: goto B3209;
      3220: goto B3220;
      3224: goto B3224;
    else D.Trap('invalid continuation') end;
  B3073:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3084); goto B3084 end else begin D.Step(3082); goto B3082 end;
  B3082:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3084:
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
    PC := 3097;
    D.Enter(20,D.Frame^);
    Exit;
  B3097:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3128); goto B3128 end end else begin D.Step(3099); goto B3099 end;
  B3099:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3103;
    D.Enter(27,D.Frame^);
    Exit;
  B3103:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3128); goto B3128 end end else begin D.Step(3105); goto B3105 end;
  B3105:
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
    PC := 3117;
    D.Enter(23,D.Frame^);
    Exit;
  B3117:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3128); goto B3128 end end else begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3123;
    D.Enter(28,D.Frame^);
    Exit;
  B3123:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3128); goto B3128 end end else begin D.Step(3125); goto B3125 end;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2);
    D.ResultWord(v2);
    begin D.Step(3128); goto B3128 end;
  B3128:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3135); goto B3135 end else begin D.Step(3133); goto B3133 end;
  B3133:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 3142;
    D.Invoke(D.Target(1),1);
    Exit;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3161); goto B3161 end else begin D.Step(3147); goto B3147 end;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3155;
    D.Invoke(D.Target(1),1);
    Exit;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3159;
    D.Invoke(D.Target(1),2);
    Exit;
  B3159:
    begin D.Step(3224); goto B3224 end;
  B3161:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3179); goto B3179 end else begin D.Step(3166); goto B3166 end;
  B3166:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3177;
    D.Invoke(D.Target(1),1);
    Exit;
  B3177:
    begin D.Step(3224); goto B3224 end;
  B3179:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3190); goto B3190 end end else begin D.Step(3185); goto B3185 end;
  B3185:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3190); goto B3190 end;
  B3190:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3209); goto B3209 end else begin D.Step(3192); goto B3192 end;
  B3192:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3203;
    D.Invoke(D.Target(1),1);
    Exit;
  B3203:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3207;
    D.Invoke(D.Target(1),1);
    Exit;
  B3207:
    begin D.Step(3224); goto B3224 end;
  B3209:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3220;
    D.Invoke(D.Target(1),1);
    Exit;
  B3220:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3224;
    D.Invoke(D.Target(1),2);
    Exit;
  B3224:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3226, B3235, B3237, B3248, B3250, B3254, B3256, B3268, B3270, B3274, B3276, B3279, B3284, B3286, B3293, B3298, B3306, B3310, B3312, B3317, B3328, B3330, B3336, B3341, B3343, B3354, B3358, B3360, B3371, B3375;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3226: goto B3226;
      3235: goto B3235;
      3237: goto B3237;
      3248: goto B3248;
      3250: goto B3250;
      3254: goto B3254;
      3256: goto B3256;
      3268: goto B3268;
      3270: goto B3270;
      3274: goto B3274;
      3276: goto B3276;
      3279: goto B3279;
      3284: goto B3284;
      3286: goto B3286;
      3293: goto B3293;
      3298: goto B3298;
      3306: goto B3306;
      3310: goto B3310;
      3312: goto B3312;
      3317: goto B3317;
      3328: goto B3328;
      3330: goto B3330;
      3336: goto B3336;
      3341: goto B3341;
      3343: goto B3343;
      3354: goto B3354;
      3358: goto B3358;
      3360: goto B3360;
      3371: goto B3371;
      3375: goto B3375;
    else D.Trap('invalid continuation') end;
  B3226:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3237); goto B3237 end else begin D.Step(3235); goto B3235 end;
  B3235:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3248;
    D.Enter(21,D.Frame^);
    Exit;
  B3248:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3279); goto B3279 end end else begin D.Step(3250); goto B3250 end;
  B3250:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3254;
    D.Enter(27,D.Frame^);
    Exit;
  B3254:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3279); goto B3279 end end else begin D.Step(3256); goto B3256 end;
  B3256:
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
    PC := 3268;
    D.Enter(23,D.Frame^);
    Exit;
  B3268:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3279); goto B3279 end end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3274;
    D.Enter(28,D.Frame^);
    Exit;
  B3274:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3279); goto B3279 end end else begin D.Step(3276); goto B3276 end;
  B3276:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3286); goto B3286 end else begin D.Step(3284); goto B3284 end;
  B3284:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 3293;
    D.Invoke(D.Target(1),1);
    Exit;
  B3293:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3312); goto B3312 end else begin D.Step(3298); goto B3298 end;
  B3298:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3306;
    D.Invoke(D.Target(1),1);
    Exit;
  B3306:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3310;
    D.Invoke(D.Target(1),2);
    Exit;
  B3310:
    begin D.Step(3375); goto B3375 end;
  B3312:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3330); goto B3330 end else begin D.Step(3317); goto B3317 end;
  B3317:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3328;
    D.Invoke(D.Target(1),1);
    Exit;
  B3328:
    begin D.Step(3375); goto B3375 end;
  B3330:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3341); goto B3341 end end else begin D.Step(3336); goto B3336 end;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3341); goto B3341 end;
  B3341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3343); goto B3343 end;
  B3343:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3354;
    D.Invoke(D.Target(1),1);
    Exit;
  B3354:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3358;
    D.Invoke(D.Target(1),1);
    Exit;
  B3358:
    begin D.Step(3375); goto B3375 end;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3371;
    D.Invoke(D.Target(1),1);
    Exit;
  B3371:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3375;
    D.Invoke(D.Target(1),2);
    Exit;
  B3375:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3377, B3386, B3388, B3395, B3399, B3401, B3413, B3415, B3419, B3421, B3424, B3429, B3431, B3443, B3448, B3456, B3460, B3462, B3467, B3478, B3480, B3486, B3491, B3493, B3504, B3508, B3510, B3521, B3525;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3377: goto B3377;
      3386: goto B3386;
      3388: goto B3388;
      3395: goto B3395;
      3399: goto B3399;
      3401: goto B3401;
      3413: goto B3413;
      3415: goto B3415;
      3419: goto B3419;
      3421: goto B3421;
      3424: goto B3424;
      3429: goto B3429;
      3431: goto B3431;
      3443: goto B3443;
      3448: goto B3448;
      3456: goto B3456;
      3460: goto B3460;
      3462: goto B3462;
      3467: goto B3467;
      3478: goto B3478;
      3480: goto B3480;
      3486: goto B3486;
      3491: goto B3491;
      3493: goto B3493;
      3504: goto B3504;
      3508: goto B3508;
      3510: goto B3510;
      3521: goto B3521;
      3525: goto B3525;
    else D.Trap('invalid continuation') end;
  B3377:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3386); goto B3386 end;
  B3386:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3388:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(3399); goto B3399 end else begin D.Step(3395); goto B3395 end;
  B3395:
    D.Words[D.Check(D.Frame^+11)] := 2;
    begin D.Step(3401); goto B3401 end;
  B3399:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(3401); goto B3401 end;
  B3401:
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
    PC := 3413;
    D.Enter(23,D.Frame^);
    Exit;
  B3413:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3424); goto B3424 end end else begin D.Step(3415); goto B3415 end;
  B3415:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3419;
    D.Enter(28,D.Frame^);
    Exit;
  B3419:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3424); goto B3424 end end else begin D.Step(3421); goto B3421 end;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3431); goto B3431 end else begin D.Step(3429); goto B3429 end;
  B3429:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3431:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 3443;
    D.Invoke(D.Target(1),1);
    Exit;
  B3443:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3462); goto B3462 end else begin D.Step(3448); goto B3448 end;
  B3448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3456;
    D.Invoke(D.Target(1),1);
    Exit;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3460;
    D.Invoke(D.Target(1),2);
    Exit;
  B3460:
    begin D.Step(3525); goto B3525 end;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3480); goto B3480 end else begin D.Step(3467); goto B3467 end;
  B3467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3478;
    D.Invoke(D.Target(1),1);
    Exit;
  B3478:
    begin D.Step(3525); goto B3525 end;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3491); goto B3491 end end else begin D.Step(3486); goto B3486 end;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3491); goto B3491 end;
  B3491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3510); goto B3510 end else begin D.Step(3493); goto B3493 end;
  B3493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3504;
    D.Invoke(D.Target(1),1);
    Exit;
  B3504:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3508;
    D.Invoke(D.Target(1),1);
    Exit;
  B3508:
    begin D.Step(3525); goto B3525 end;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3521;
    D.Invoke(D.Target(1),1);
    Exit;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3525;
    D.Invoke(D.Target(1),2);
    Exit;
  B3525:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3527, B3536, B3538, B3556, B3558, B3562, B3564, B3567, B3572, B3574, B3582, B3586, B3591, B3599, B3603, B3605, B3610, B3621, B3623, B3629, B3634, B3636, B3647, B3651, B3653, B3664, B3668;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3527: goto B3527;
      3536: goto B3536;
      3538: goto B3538;
      3556: goto B3556;
      3558: goto B3558;
      3562: goto B3562;
      3564: goto B3564;
      3567: goto B3567;
      3572: goto B3572;
      3574: goto B3574;
      3582: goto B3582;
      3586: goto B3586;
      3591: goto B3591;
      3599: goto B3599;
      3603: goto B3603;
      3605: goto B3605;
      3610: goto B3610;
      3621: goto B3621;
      3623: goto B3623;
      3629: goto B3629;
      3634: goto B3634;
      3636: goto B3636;
      3647: goto B3647;
      3651: goto B3651;
      3653: goto B3653;
      3664: goto B3664;
      3668: goto B3668;
    else D.Trap('invalid continuation') end;
  B3527:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3538); goto B3538 end else begin D.Step(3536); goto B3536 end;
  B3536:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3538:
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
    PC := 3556;
    D.Enter(23,D.Frame^);
    Exit;
  B3556:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3567); goto B3567 end end else begin D.Step(3558); goto B3558 end;
  B3558:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3562;
    D.Enter(28,D.Frame^);
    Exit;
  B3562:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3567); goto B3567 end end else begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3567); goto B3567 end;
  B3567:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3574); goto B3574 end else begin D.Step(3572); goto B3572 end;
  B3572:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3574:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3582;
    D.Invoke(D.Target(1),1);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3586;
    D.Invoke(D.Target(1),1);
    Exit;
  B3586:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3605); goto B3605 end else begin D.Step(3591); goto B3591 end;
  B3591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3599;
    D.Invoke(D.Target(1),1);
    Exit;
  B3599:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3603;
    D.Invoke(D.Target(1),2);
    Exit;
  B3603:
    begin D.Step(3668); goto B3668 end;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3623); goto B3623 end else begin D.Step(3610); goto B3610 end;
  B3610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3621;
    D.Invoke(D.Target(1),1);
    Exit;
  B3621:
    begin D.Step(3668); goto B3668 end;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3634); goto B3634 end end else begin D.Step(3629); goto B3629 end;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3634); goto B3634 end;
  B3634:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3636); goto B3636 end;
  B3636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3647;
    D.Invoke(D.Target(1),1);
    Exit;
  B3647:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3651;
    D.Invoke(D.Target(1),1);
    Exit;
  B3651:
    begin D.Step(3668); goto B3668 end;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3664;
    D.Invoke(D.Target(1),1);
    Exit;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3668;
    D.Invoke(D.Target(1),2);
    Exit;
  B3668:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3670, B3685, B3690, B3692, B3700, B3710, B3714, B3719;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3670: goto B3670;
      3685: goto B3685;
      3690: goto B3690;
      3692: goto B3692;
      3700: goto B3700;
      3710: goto B3710;
      3714: goto B3714;
      3719: goto B3719;
    else D.Trap('invalid continuation') end;
  B3670:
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
    if v8=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3685); goto B3685 end;
  B3685:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3690;
    D.Enter(10,D.Frame^);
    Exit;
  B3690:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+52;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3700); goto B3700 end;
  B3700:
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
    PC := 3710;
    D.Enter(34,D.Frame^);
    Exit;
  B3710:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3719); goto B3719 end else begin D.Step(3714); goto B3714 end;
  B3714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3719:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3721, B3730, B3732, B3745, B3747, B3751, B3755, B3757, B3762, B3764, B3768, B3770, B3773, B3778, B3780, B3791, B3796, B3800, B3802, B3806;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3721: goto B3721;
      3730: goto B3730;
      3732: goto B3732;
      3745: goto B3745;
      3747: goto B3747;
      3751: goto B3751;
      3755: goto B3755;
      3757: goto B3757;
      3762: goto B3762;
      3764: goto B3764;
      3768: goto B3768;
      3770: goto B3770;
      3773: goto B3773;
      3778: goto B3778;
      3780: goto B3780;
      3791: goto B3791;
      3796: goto B3796;
      3800: goto B3800;
      3802: goto B3802;
      3806: goto B3806;
    else D.Trap('invalid continuation') end;
  B3721:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3732); goto B3732 end else begin D.Step(3730); goto B3730 end;
  B3730:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3732:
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
    PC := 3745;
    D.Enter(20,D.Frame^);
    Exit;
  B3745:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3773); goto B3773 end end else begin D.Step(3747); goto B3747 end;
  B3747:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3773); goto B3773 end end else begin D.Step(3751); goto B3751 end;
  B3751:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3755;
    D.Enter(27,D.Frame^);
    Exit;
  B3755:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3773); goto B3773 end end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3762;
    D.Enter(15,D.Frame^);
    Exit;
  B3762:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3773); goto B3773 end end else begin D.Step(3764); goto B3764 end;
  B3764:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3768;
    D.Enter(28,D.Frame^);
    Exit;
  B3768:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3773); goto B3773 end end else begin D.Step(3770); goto B3770 end;
  B3770:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3773); goto B3773 end;
  B3773:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3780); goto B3780 end else begin D.Step(3778); goto B3778 end;
  B3778:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3780:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4 = 2);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 3791;
    D.Invoke(D.Target(1),1);
    Exit;
  B3791:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3796); goto B3796 end;
  B3796:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3800;
    D.Invoke(D.Target(1),2);
    Exit;
  B3800:
    begin D.Step(3806); goto B3806 end;
  B3802:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3806;
    D.Invoke(D.Target(1),1);
    Exit;
  B3806:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3808, B3817, B3819, B3836, B3838, B3842, B3844, B3849, B3851, B3855, B3857, B3860, B3865, B3867, B3883, B3890, B3898, B3904, B3909, B3917, B3921, B3923, B3928, B3939, B3941, B3947, B3952, B3954, B3965, B3969, B3971, B3982, B3986, B3991, B3993, B4001, B4006, B4014, B4018, B4020, B4025, B4036, B4038, B4044, B4049, B4051, B4062, B4066, B4068, B4079, B4083, B4088, B4093, B4095, B4100;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3808: goto B3808;
      3817: goto B3817;
      3819: goto B3819;
      3836: goto B3836;
      3838: goto B3838;
      3842: goto B3842;
      3844: goto B3844;
      3849: goto B3849;
      3851: goto B3851;
      3855: goto B3855;
      3857: goto B3857;
      3860: goto B3860;
      3865: goto B3865;
      3867: goto B3867;
      3883: goto B3883;
      3890: goto B3890;
      3898: goto B3898;
      3904: goto B3904;
      3909: goto B3909;
      3917: goto B3917;
      3921: goto B3921;
      3923: goto B3923;
      3928: goto B3928;
      3939: goto B3939;
      3941: goto B3941;
      3947: goto B3947;
      3952: goto B3952;
      3954: goto B3954;
      3965: goto B3965;
      3969: goto B3969;
      3971: goto B3971;
      3982: goto B3982;
      3986: goto B3986;
      3991: goto B3991;
      3993: goto B3993;
      4001: goto B4001;
      4006: goto B4006;
      4014: goto B4014;
      4018: goto B4018;
      4020: goto B4020;
      4025: goto B4025;
      4036: goto B4036;
      4038: goto B4038;
      4044: goto B4044;
      4049: goto B4049;
      4051: goto B4051;
      4062: goto B4062;
      4066: goto B4066;
      4068: goto B4068;
      4079: goto B4079;
      4083: goto B4083;
      4088: goto B4088;
      4093: goto B4093;
      4095: goto B4095;
      4100: goto B4100;
    else D.Trap('invalid continuation') end;
  B3808:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3817); goto B3817 end;
  B3817:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3819:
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
    PC := 3836;
    D.Enter(23,D.Frame^);
    Exit;
  B3836:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3860); goto B3860 end end else begin D.Step(3838); goto B3838 end;
  B3838:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3842;
    D.Enter(27,D.Frame^);
    Exit;
  B3842:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3860); goto B3860 end end else begin D.Step(3844); goto B3844 end;
  B3844:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3849;
    D.Enter(15,D.Frame^);
    Exit;
  B3849:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3860); goto B3860 end end else begin D.Step(3851); goto B3851 end;
  B3851:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3855;
    D.Enter(28,D.Frame^);
    Exit;
  B3855:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(3860); goto B3860 end end else begin D.Step(3857); goto B3857 end;
  B3857:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(3860); goto B3860 end;
  B3860:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3867); goto B3867 end else begin D.Step(3865); goto B3865 end;
  B3865:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3867:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := v3 and (65535);
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(3993); goto B3993 end else begin D.Step(3883); goto B3883 end;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(3993); goto B3993 end else begin D.Step(3890); goto B3890 end;
  B3890:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 >= 65408);
    if v2=0 then begin D.Step(3993); goto B3993 end else begin D.Step(3898); goto B3898 end;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 3904;
    D.Invoke(D.Target(1),1);
    Exit;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(3923); goto B3923 end else begin D.Step(3909); goto B3909 end;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 3917;
    D.Invoke(D.Target(1),1);
    Exit;
  B3917:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3921;
    D.Invoke(D.Target(1),2);
    Exit;
  B3921:
    begin D.Step(3986); goto B3986 end;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(3941); goto B3941 end else begin D.Step(3928); goto B3928 end;
  B3928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3939;
    D.Invoke(D.Target(1),1);
    Exit;
  B3939:
    begin D.Step(3986); goto B3986 end;
  B3941:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3952); goto B3952 end end else begin D.Step(3947); goto B3947 end;
  B3947:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3971); goto B3971 end else begin D.Step(3954); goto B3954 end;
  B3954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3965;
    D.Invoke(D.Target(1),1);
    Exit;
  B3965:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3969;
    D.Invoke(D.Target(1),1);
    Exit;
  B3969:
    begin D.Step(3986); goto B3986 end;
  B3971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 3982;
    D.Invoke(D.Target(1),1);
    Exit;
  B3982:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3986;
    D.Invoke(D.Target(1),2);
    Exit;
  B3986:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3991;
    D.Invoke(D.Target(1),1);
    Exit;
  B3991:
    begin D.Step(4100); goto B4100 end;
  B3993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 = 2);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 4001;
    D.Invoke(D.Target(1),1);
    Exit;
  B4001:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(4020); goto B4020 end else begin D.Step(4006); goto B4006 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 4014;
    D.Invoke(D.Target(1),1);
    Exit;
  B4014:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4018;
    D.Invoke(D.Target(1),2);
    Exit;
  B4018:
    begin D.Step(4083); goto B4083 end;
  B4020:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(4038); goto B4038 end else begin D.Step(4025); goto B4025 end;
  B4025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4036;
    D.Invoke(D.Target(1),1);
    Exit;
  B4036:
    begin D.Step(4083); goto B4083 end;
  B4038:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4049); goto B4049 end end else begin D.Step(4044); goto B4044 end;
  B4044:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(4049); goto B4049 end;
  B4049:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4068); goto B4068 end else begin D.Step(4051); goto B4051 end;
  B4051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4062;
    D.Invoke(D.Target(1),1);
    Exit;
  B4062:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4066;
    D.Invoke(D.Target(1),1);
    Exit;
  B4066:
    begin D.Step(4083); goto B4083 end;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4079;
    D.Invoke(D.Target(1),1);
    Exit;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 4083;
    D.Invoke(D.Target(1),2);
    Exit;
  B4083:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4088); goto B4088 end;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 4093;
    D.Invoke(D.Target(1),2);
    Exit;
  B4093:
    begin D.Step(4100); goto B4100 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 4100;
    D.Invoke(D.Target(1),1);
    Exit;
  B4100:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4102, B4114, B4116, B4124, B4126, B4130, B4135, B4137, B4144, B4148, B4152, B4154, B4157, B4163, B4174, B4180, B4188, B4200, B4204;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4102: goto B4102;
      4114: goto B4114;
      4116: goto B4116;
      4124: goto B4124;
      4126: goto B4126;
      4130: goto B4130;
      4135: goto B4135;
      4137: goto B4137;
      4144: goto B4144;
      4148: goto B4148;
      4152: goto B4152;
      4154: goto B4154;
      4157: goto B4157;
      4163: goto B4163;
      4174: goto B4174;
      4180: goto B4180;
      4188: goto B4188;
      4200: goto B4200;
      4204: goto B4204;
    else D.Trap('invalid continuation') end;
  B4102:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4116); goto B4116 end else begin D.Step(4114); goto B4114 end;
  B4114:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4116:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4124;
    D.Enter(10,D.Frame^);
    Exit;
  B4124:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4130); goto B4130 end end else begin D.Step(4126); goto B4126 end;
  B4126:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4130;
    D.Enter(28,D.Frame^);
    Exit;
  B4130:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4137); goto B4137 end else begin D.Step(4135); goto B4135 end;
  B4135:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4137:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4154); goto B4154 end else begin D.Step(4144); goto B4144 end;
  B4144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4148;
    D.Invoke(D.Target(1),1);
    Exit;
  B4148:
    D.ResultWord(0);
    PC := 4152;
    D.Invoke(D.Target(1),2);
    Exit;
  B4152:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4154:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4157;
    D.Enter(5,D.Frame^);
    Exit;
  B4157:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4180); goto B4180 end else begin D.Step(4163); goto B4163 end;
  B4163:
    v1 := D.Pool()+53;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4174;
    D.Enter(2,D.Frame^);
    Exit;
  B4174:
    D.Release(1);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4188); goto B4188 end;
  B4180:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(4188); goto B4188 end;
  B4188:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 4200;
    D.Invoke(D.Target(1),1);
    Exit;
  B4200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4204;
    D.Invoke(D.Target(1),2);
    Exit;
  B4204:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4206, B4207, B4220, B4224, B4237, B4241;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4206: goto B4206;
      4207: goto B4207;
      4220: goto B4220;
      4224: goto B4224;
      4237: goto B4237;
      4241: goto B4241;
    else D.Trap('invalid continuation') end;
  B4206:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4220); goto B4220 end;
  B4220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4207); goto B4207 end;
  B4224:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(4241); goto B4241 end else begin D.Step(4237); goto B4237 end;
  B4237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4241:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4243, B4255, B4257, B4265, B4267, B4275, B4280, B4282, B4286, B4288, B4293, B4295, B4299, B4304, B4306, B4313, B4317, B4321;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4243: goto B4243;
      4255: goto B4255;
      4257: goto B4257;
      4265: goto B4265;
      4267: goto B4267;
      4275: goto B4275;
      4280: goto B4280;
      4282: goto B4282;
      4286: goto B4286;
      4288: goto B4288;
      4293: goto B4293;
      4295: goto B4295;
      4299: goto B4299;
      4304: goto B4304;
      4306: goto B4306;
      4313: goto B4313;
      4317: goto B4317;
      4321: goto B4321;
    else D.Trap('invalid continuation') end;
  B4243:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4257); goto B4257 end else begin D.Step(4255); goto B4255 end;
  B4255:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4257:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4265;
    D.Enter(10,D.Frame^);
    Exit;
  B4265:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4299); goto B4299 end end else begin D.Step(4267); goto B4267 end;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+59;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4299); goto B4299 end end else begin D.Step(4275); goto B4275 end;
  B4275:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4280;
    D.Enter(15,D.Frame^);
    Exit;
  B4280:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4299); goto B4299 end end else begin D.Step(4282); goto B4282 end;
  B4282:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4286;
    D.Enter(41,D.Frame^);
    Exit;
  B4286:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4299); goto B4299 end end else begin D.Step(4288); goto B4288 end;
  B4288:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4293;
    D.Enter(15,D.Frame^);
    Exit;
  B4293:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4299); goto B4299 end end else begin D.Step(4295); goto B4295 end;
  B4295:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4299;
    D.Enter(28,D.Frame^);
    Exit;
  B4299:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4306); goto B4306 end else begin D.Step(4304); goto B4304 end;
  B4304:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4313;
    D.Invoke(D.Target(1),1);
    Exit;
  B4313:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 4317;
    D.Invoke(D.Target(1),2);
    Exit;
  B4317:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4321;
    D.Invoke(D.Target(1),2);
    Exit;
  B4321:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4323, B4335, B4337, B4345, B4347, B4351, B4356, B4358, B4362, B4369, B4373, B4375, B4378, B4384, B4395, B4401, B4409, B4427, B4434, B4436, B4443, B4447;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4323: goto B4323;
      4335: goto B4335;
      4337: goto B4337;
      4345: goto B4345;
      4347: goto B4347;
      4351: goto B4351;
      4356: goto B4356;
      4358: goto B4358;
      4362: goto B4362;
      4369: goto B4369;
      4373: goto B4373;
      4375: goto B4375;
      4378: goto B4378;
      4384: goto B4384;
      4395: goto B4395;
      4401: goto B4401;
      4409: goto B4409;
      4427: goto B4427;
      4434: goto B4434;
      4436: goto B4436;
      4443: goto B4443;
      4447: goto B4447;
    else D.Trap('invalid continuation') end;
  B4323:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4337); goto B4337 end else begin D.Step(4335); goto B4335 end;
  B4335:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4345;
    D.Enter(10,D.Frame^);
    Exit;
  B4345:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4351); goto B4351 end end else begin D.Step(4347); goto B4347 end;
  B4347:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4351;
    D.Enter(28,D.Frame^);
    Exit;
  B4351:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4358); goto B4358 end else begin D.Step(4356); goto B4356 end;
  B4356:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4358:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4375); goto B4375 end else begin D.Step(4362); goto B4362 end;
  B4362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4369;
    D.Invoke(D.Target(1),1);
    Exit;
  B4369:
    D.ResultWord(0);
    PC := 4373;
    D.Invoke(D.Target(1),1);
    Exit;
  B4373:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4375:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4378;
    D.Enter(5,D.Frame^);
    Exit;
  B4378:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4401); goto B4401 end else begin D.Step(4384); goto B4384 end;
  B4384:
    v1 := D.Pool()+60;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4395;
    D.Enter(2,D.Frame^);
    Exit;
  B4395:
    D.Release(1);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4409); goto B4409 end;
  B4401:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    begin D.Step(4409); goto B4409 end;
  B4409:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (2));
    v5 := v4 and (65535);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 > 127);
    if v6=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4427); goto B4427 end;
  B4427:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 65408);
    if v2=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4434); goto B4434 end;
  B4434:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4443;
    D.Invoke(D.Target(1),1);
    Exit;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4447;
    D.Invoke(D.Target(1),1);
    Exit;
  B4447:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4449, B4458, B4460, B4469, B4471, B4475, B4480, B4482, B4491;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4449: goto B4449;
      4458: goto B4458;
      4460: goto B4460;
      4469: goto B4469;
      4471: goto B4471;
      4475: goto B4475;
      4480: goto B4480;
      4482: goto B4482;
      4491: goto B4491;
    else D.Trap('invalid continuation') end;
  B4449:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4460); goto B4460 end else begin D.Step(4458); goto B4458 end;
  B4458:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4460:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4469;
    D.Enter(19,D.Frame^);
    Exit;
  B4469:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4475); goto B4475 end end else begin D.Step(4471); goto B4471 end;
  B4471:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4475;
    D.Enter(28,D.Frame^);
    Exit;
  B4475:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4482); goto B4482 end else begin D.Step(4480); goto B4480 end;
  B4480:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4482:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4491;
    D.Invoke(D.Target(1),1);
    Exit;
  B4491:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4493, B4502, B4504, B4513, B4515, B4519, B4521, B4527, B4529, B4533, B4535, B4539, B4541, B4546, B4548, B4552, B4554, B4563;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4493: goto B4493;
      4502: goto B4502;
      4504: goto B4504;
      4513: goto B4513;
      4515: goto B4515;
      4519: goto B4519;
      4521: goto B4521;
      4527: goto B4527;
      4529: goto B4529;
      4533: goto B4533;
      4535: goto B4535;
      4539: goto B4539;
      4541: goto B4541;
      4546: goto B4546;
      4548: goto B4548;
      4552: goto B4552;
      4554: goto B4554;
      4563: goto B4563;
    else D.Trap('invalid continuation') end;
  B4493:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4504); goto B4504 end else begin D.Step(4502); goto B4502 end;
  B4502:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4504:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4513;
    D.Enter(19,D.Frame^);
    Exit;
  B4513:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4541); goto B4541 end end else begin D.Step(4515); goto B4515 end;
  B4515:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4519;
    D.Enter(27,D.Frame^);
    Exit;
  B4519:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4541); goto B4541 end end else begin D.Step(4521); goto B4521 end;
  B4521:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4527;
    D.Enter(19,D.Frame^);
    Exit;
  B4527:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4541); goto B4541 end end else begin D.Step(4529); goto B4529 end;
  B4529:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4533;
    D.Enter(28,D.Frame^);
    Exit;
  B4533:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4541); goto B4541 end end else begin D.Step(4535); goto B4535 end;
  B4535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4541); goto B4541 end end else begin D.Step(4539); goto B4539 end;
  B4539:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(4541); goto B4541 end;
  B4541:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4548); goto B4548 end else begin D.Step(4546); goto B4546 end;
  B4546:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4548:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4554); goto B4554 end else begin D.Step(4552); goto B4552 end;
  B4552:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(4554); goto B4554 end;
  B4554:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4563;
    D.Invoke(D.Target(1),1);
    Exit;
  B4563:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4565, B4574, B4576, B4585, B4587, B4591, B4596, B4598, B4609;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4565: goto B4565;
      4574: goto B4574;
      4576: goto B4576;
      4585: goto B4585;
      4587: goto B4587;
      4591: goto B4591;
      4596: goto B4596;
      4598: goto B4598;
      4609: goto B4609;
    else D.Trap('invalid continuation') end;
  B4565:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4576); goto B4576 end else begin D.Step(4574); goto B4574 end;
  B4574:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4576:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4585;
    D.Enter(21,D.Frame^);
    Exit;
  B4585:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4591); goto B4591 end end else begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4591;
    D.Enter(28,D.Frame^);
    Exit;
  B4591:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4598); goto B4598 end else begin D.Step(4596); goto B4596 end;
  B4596:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v6);
    PC := 4609;
    D.Invoke(D.Target(1),1);
    Exit;
  B4609:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4611, B4620, B4622, B4639, B4641, B4645, B4647, B4650, B4655, B4657, B4664, B4666, B4671, B4675, B4677, B4688, B4690, B4696, B4698, B4703, B4707, B4709, B4718, B4720, B4722, B4730, B4738, B4742, B4744, B4749, B4760, B4762, B4768, B4773, B4775, B4786, B4790, B4792, B4803, B4807;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4611: goto B4611;
      4620: goto B4620;
      4622: goto B4622;
      4639: goto B4639;
      4641: goto B4641;
      4645: goto B4645;
      4647: goto B4647;
      4650: goto B4650;
      4655: goto B4655;
      4657: goto B4657;
      4664: goto B4664;
      4666: goto B4666;
      4671: goto B4671;
      4675: goto B4675;
      4677: goto B4677;
      4688: goto B4688;
      4690: goto B4690;
      4696: goto B4696;
      4698: goto B4698;
      4703: goto B4703;
      4707: goto B4707;
      4709: goto B4709;
      4718: goto B4718;
      4720: goto B4720;
      4722: goto B4722;
      4730: goto B4730;
      4738: goto B4738;
      4742: goto B4742;
      4744: goto B4744;
      4749: goto B4749;
      4760: goto B4760;
      4762: goto B4762;
      4768: goto B4768;
      4773: goto B4773;
      4775: goto B4775;
      4786: goto B4786;
      4790: goto B4790;
      4792: goto B4792;
      4803: goto B4803;
      4807: goto B4807;
    else D.Trap('invalid continuation') end;
  B4611:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4622); goto B4622 end else begin D.Step(4620); goto B4620 end;
  B4620:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4622:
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
    PC := 4639;
    D.Enter(23,D.Frame^);
    Exit;
  B4639:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4650); goto B4650 end end else begin D.Step(4641); goto B4641 end;
  B4641:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 4645;
    D.Enter(27,D.Frame^);
    Exit;
  B4645:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4650); goto B4650 end end else begin D.Step(4647); goto B4647 end;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(4650); goto B4650 end;
  B4650:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4657); goto B4657 end else begin D.Step(4655); goto B4655 end;
  B4655:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4657:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4664;
    D.Enter(15,D.Frame^);
    Exit;
  B4664:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4690); goto B4690 end else begin D.Step(4666); goto B4666 end;
  B4666:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4690); goto B4690 end else begin D.Step(4671); goto B4671 end;
  B4671:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 4675;
    D.Enter(28,D.Frame^);
    Exit;
  B4675:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4690); goto B4690 end else begin D.Step(4677); goto B4677 end;
  B4677:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v2 = 2);
    v4 := LongInt(Int64(208) + (v3));
    D.ResultWord(v4);
    PC := 4688;
    D.Invoke(D.Target(1),1);
    Exit;
  B4688:
    begin D.Step(4722); goto B4722 end;
  B4690:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4696;
    D.Enter(18,D.Frame^);
    Exit;
  B4696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4720); goto B4720 end else begin D.Step(4698); goto B4698 end;
  B4698:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4720); goto B4720 end else begin D.Step(4703); goto B4703 end;
  B4703:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 4707;
    D.Enter(28,D.Frame^);
    Exit;
  B4707:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4720); goto B4720 end else begin D.Step(4709); goto B4709 end;
  B4709:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Int64(210) + (v2));
    D.ResultWord(v3);
    PC := 4718;
    D.Invoke(D.Target(1),1);
    Exit;
  B4718:
    begin D.Step(4722); goto B4722 end;
  B4720:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(4744); goto B4744 end else begin D.Step(4730); goto B4730 end;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(6) + (v2));
    D.ResultWord(v3);
    PC := 4738;
    D.Invoke(D.Target(1),1);
    Exit;
  B4738:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4742;
    D.Invoke(D.Target(1),2);
    Exit;
  B4742:
    begin D.Step(4807); goto B4807 end;
  B4744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(4762); goto B4762 end else begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(192) + (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4760;
    D.Invoke(D.Target(1),1);
    Exit;
  B4760:
    begin D.Step(4807); goto B4807 end;
  B4762:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4773); goto B4773 end end else begin D.Step(4768); goto B4768 end;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(4773); goto B4773 end;
  B4773:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4792); goto B4792 end else begin D.Step(4775); goto B4775 end;
  B4775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(64) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4786;
    D.Invoke(D.Target(1),1);
    Exit;
  B4786:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4790;
    D.Invoke(D.Target(1),1);
    Exit;
  B4790:
    begin D.Step(4807); goto B4807 end;
  B4792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(128) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 4803;
    D.Invoke(D.Target(1),1);
    Exit;
  B4803:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4807;
    D.Invoke(D.Target(1),2);
    Exit;
  B4807:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4809, B4823, B4825, B4833, B4835, B4843, B4847, B4849, B4857, B4859, B4864, B4866, B4870, B4872, B4880, B4884, B4886, B4888, B4895, B4897, B4905, B4907, B4915, B4917, B4921, B4923, B4931, B4935, B4937;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4809: goto B4809;
      4823: goto B4823;
      4825: goto B4825;
      4833: goto B4833;
      4835: goto B4835;
      4843: goto B4843;
      4847: goto B4847;
      4849: goto B4849;
      4857: goto B4857;
      4859: goto B4859;
      4864: goto B4864;
      4866: goto B4866;
      4870: goto B4870;
      4872: goto B4872;
      4880: goto B4880;
      4884: goto B4884;
      4886: goto B4886;
      4888: goto B4888;
      4895: goto B4895;
      4897: goto B4897;
      4905: goto B4905;
      4907: goto B4907;
      4915: goto B4915;
      4917: goto B4917;
      4921: goto B4921;
      4923: goto B4923;
      4931: goto B4931;
      4935: goto B4935;
      4937: goto B4937;
    else D.Trap('invalid continuation') end;
  B4809:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+66;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(4825); goto B4825 end else begin D.Step(4823); goto B4823 end;
  B4823:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 4833;
    D.Enter(10,D.Frame^);
    Exit;
  B4833:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4888); goto B4888 end else begin D.Step(4835); goto B4835 end;
  B4835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+67;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4888); goto B4888 end else begin D.Step(4843); goto B4843 end;
  B4843:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4847;
    D.Enter(28,D.Frame^);
    Exit;
  B4847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4859); goto B4859 end else begin D.Step(4849); goto B4849 end;
  B4849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(203);
    PC := 4857;
    D.Invoke(D.Target(1),1);
    Exit;
  B4857:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4859:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4864;
    D.Enter(15,D.Frame^);
    Exit;
  B4864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4866); goto B4866 end;
  B4866:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4870;
    D.Enter(28,D.Frame^);
    Exit;
  B4870:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4872); goto B4872 end;
  B4872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(202);
    PC := 4880;
    D.Invoke(D.Target(1),1);
    Exit;
  B4880:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4884;
    D.Invoke(D.Target(1),2);
    Exit;
  B4884:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4886:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 4895;
    D.Enter(28,D.Frame^);
    Exit;
  B4895:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4907); goto B4907 end else begin D.Step(4897); goto B4897 end;
  B4897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(195);
    PC := 4905;
    D.Invoke(D.Target(1),1);
    Exit;
  B4905:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4915;
    D.Enter(15,D.Frame^);
    Exit;
  B4915:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4937); goto B4937 end else begin D.Step(4917); goto B4917 end;
  B4917:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4921;
    D.Enter(28,D.Frame^);
    Exit;
  B4921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4937); goto B4937 end else begin D.Step(4923); goto B4923 end;
  B4923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(194);
    PC := 4931;
    D.Invoke(D.Target(1),1);
    Exit;
  B4931:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4935;
    D.Invoke(D.Target(1),2);
    Exit;
  B4935:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4937:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4939, B4951, B4956, B4958, B4962, B4964, B4969, B4975, B4982, B4986, B4988;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4939: goto B4939;
      4951: goto B4951;
      4956: goto B4956;
      4958: goto B4958;
      4962: goto B4962;
      4964: goto B4964;
      4969: goto B4969;
      4975: goto B4975;
      4982: goto B4982;
      4986: goto B4986;
      4988: goto B4988;
    else D.Trap('invalid continuation') end;
  B4939:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4951); goto B4951 end;
  B4951:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4956;
    D.Enter(15,D.Frame^);
    Exit;
  B4956:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4958); goto B4958 end;
  B4958:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4962;
    D.Enter(28,D.Frame^);
    Exit;
  B4962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4969); goto B4969 end;
  B4969:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4975); goto B4975 end;
  B4975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4982;
    D.Invoke(D.Target(1),1);
    Exit;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4986;
    D.Invoke(D.Target(1),1);
    Exit;
  B4986:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4988:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4990, B5002, B5007, B5009, B5013, B5015, B5022, B5026, B5028;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4990: goto B4990;
      5002: goto B5002;
      5007: goto B5007;
      5009: goto B5009;
      5013: goto B5013;
      5015: goto B5015;
      5022: goto B5022;
      5026: goto B5026;
      5028: goto B5028;
    else D.Trap('invalid continuation') end;
  B4990:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(5028); goto B5028 end else begin D.Step(5002); goto B5002 end;
  B5002:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5007;
    D.Enter(15,D.Frame^);
    Exit;
  B5007:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5028); goto B5028 end else begin D.Step(5009); goto B5009 end;
  B5009:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 5013;
    D.Enter(28,D.Frame^);
    Exit;
  B5013:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5028); goto B5028 end else begin D.Step(5015); goto B5015 end;
  B5015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 5022;
    D.Invoke(D.Target(1),1);
    Exit;
  B5022:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 5026;
    D.Invoke(D.Target(1),2);
    Exit;
  B5026:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5028:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5030, B5044, B5046, B5054, B5056, B5064, B5068, B5070, B5075, B5077, B5081, B5083, B5088, B5095, B5103, B5107, B5109, B5117, B5119, B5127, B5131, B5133, B5138, B5140, B5144, B5146, B5151, B5158, B5166, B5170, B5172, B5180, B5182, B5190, B5194, B5196, B5201, B5203, B5211, B5215, B5217, B5225, B5227, B5235, B5237, B5245, B5249, B5251, B5256, B5258, B5266, B5270, B5272, B5280, B5282;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5030: goto B5030;
      5044: goto B5044;
      5046: goto B5046;
      5054: goto B5054;
      5056: goto B5056;
      5064: goto B5064;
      5068: goto B5068;
      5070: goto B5070;
      5075: goto B5075;
      5077: goto B5077;
      5081: goto B5081;
      5083: goto B5083;
      5088: goto B5088;
      5095: goto B5095;
      5103: goto B5103;
      5107: goto B5107;
      5109: goto B5109;
      5117: goto B5117;
      5119: goto B5119;
      5127: goto B5127;
      5131: goto B5131;
      5133: goto B5133;
      5138: goto B5138;
      5140: goto B5140;
      5144: goto B5144;
      5146: goto B5146;
      5151: goto B5151;
      5158: goto B5158;
      5166: goto B5166;
      5170: goto B5170;
      5172: goto B5172;
      5180: goto B5180;
      5182: goto B5182;
      5190: goto B5190;
      5194: goto B5194;
      5196: goto B5196;
      5201: goto B5201;
      5203: goto B5203;
      5211: goto B5211;
      5215: goto B5215;
      5217: goto B5217;
      5225: goto B5225;
      5227: goto B5227;
      5235: goto B5235;
      5237: goto B5237;
      5245: goto B5245;
      5249: goto B5249;
      5251: goto B5251;
      5256: goto B5256;
      5258: goto B5258;
      5266: goto B5266;
      5270: goto B5270;
      5272: goto B5272;
      5280: goto B5280;
      5282: goto B5282;
    else D.Trap('invalid continuation') end;
  B5030:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+68;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5046); goto B5046 end else begin D.Step(5044); goto B5044 end;
  B5044:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5054;
    D.Enter(10,D.Frame^);
    Exit;
  B5054:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5056); goto B5056 end;
  B5056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+69;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5064); goto B5064 end;
  B5064:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5068;
    D.Enter(27,D.Frame^);
    Exit;
  B5068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5070); goto B5070 end;
  B5070:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5075;
    D.Enter(15,D.Frame^);
    Exit;
  B5075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5077); goto B5077 end;
  B5077:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5081;
    D.Enter(28,D.Frame^);
    Exit;
  B5081:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5083); goto B5083 end;
  B5083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5088); goto B5088 end;
  B5088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5095); goto B5095 end;
  B5095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(229);
    PC := 5103;
    D.Invoke(D.Target(1),1);
    Exit;
  B5103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5107;
    D.Invoke(D.Target(1),1);
    Exit;
  B5107:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5117;
    D.Enter(10,D.Frame^);
    Exit;
  B5117:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5119); goto B5119 end;
  B5119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+70;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5127); goto B5127 end;
  B5127:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5131;
    D.Enter(27,D.Frame^);
    Exit;
  B5131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5133); goto B5133 end;
  B5133:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5138;
    D.Enter(15,D.Frame^);
    Exit;
  B5138:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5140); goto B5140 end;
  B5140:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5144;
    D.Enter(28,D.Frame^);
    Exit;
  B5144:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5146); goto B5146 end;
  B5146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5151); goto B5151 end;
  B5151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5158); goto B5158 end;
  B5158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(228);
    PC := 5166;
    D.Invoke(D.Target(1),1);
    Exit;
  B5166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5170;
    D.Invoke(D.Target(1),1);
    Exit;
  B5170:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5180;
    D.Enter(10,D.Frame^);
    Exit;
  B5180:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5182); goto B5182 end;
  B5182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+71;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5190); goto B5190 end;
  B5190:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5194;
    D.Enter(27,D.Frame^);
    Exit;
  B5194:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5196); goto B5196 end;
  B5196:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5201;
    D.Enter(10,D.Frame^);
    Exit;
  B5201:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5203); goto B5203 end;
  B5203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+72;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5211); goto B5211 end;
  B5211:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5215;
    D.Enter(28,D.Frame^);
    Exit;
  B5215:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5227); goto B5227 end else begin D.Step(5217); goto B5217 end;
  B5217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(237);
    PC := 5225;
    D.Invoke(D.Target(1),1);
    Exit;
  B5225:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5235;
    D.Enter(10,D.Frame^);
    Exit;
  B5235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5237); goto B5237 end;
  B5237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+73;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5245); goto B5245 end;
  B5245:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5249;
    D.Enter(27,D.Frame^);
    Exit;
  B5249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5251); goto B5251 end;
  B5251:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5256;
    D.Enter(10,D.Frame^);
    Exit;
  B5256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5258); goto B5258 end;
  B5258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+74;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5266); goto B5266 end;
  B5266:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5270;
    D.Enter(28,D.Frame^);
    Exit;
  B5270:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5272); goto B5272 end;
  B5272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(236);
    PC := 5280;
    D.Invoke(D.Target(1),1);
    Exit;
  B5280:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5282:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5284, B5298, B5300, B5308, B5310, B5318, B5322, B5324, B5329, B5331, B5335, B5337, B5342, B5349, B5357, B5361, B5363, B5371, B5373, B5381, B5385, B5387, B5392, B5394, B5398, B5400, B5405, B5412, B5420, B5424, B5426, B5434, B5436, B5444, B5448, B5450, B5455, B5457, B5465, B5469, B5471, B5479, B5481, B5489, B5491, B5499, B5503, B5505, B5510, B5512, B5520, B5524, B5526, B5534, B5536;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5284: goto B5284;
      5298: goto B5298;
      5300: goto B5300;
      5308: goto B5308;
      5310: goto B5310;
      5318: goto B5318;
      5322: goto B5322;
      5324: goto B5324;
      5329: goto B5329;
      5331: goto B5331;
      5335: goto B5335;
      5337: goto B5337;
      5342: goto B5342;
      5349: goto B5349;
      5357: goto B5357;
      5361: goto B5361;
      5363: goto B5363;
      5371: goto B5371;
      5373: goto B5373;
      5381: goto B5381;
      5385: goto B5385;
      5387: goto B5387;
      5392: goto B5392;
      5394: goto B5394;
      5398: goto B5398;
      5400: goto B5400;
      5405: goto B5405;
      5412: goto B5412;
      5420: goto B5420;
      5424: goto B5424;
      5426: goto B5426;
      5434: goto B5434;
      5436: goto B5436;
      5444: goto B5444;
      5448: goto B5448;
      5450: goto B5450;
      5455: goto B5455;
      5457: goto B5457;
      5465: goto B5465;
      5469: goto B5469;
      5471: goto B5471;
      5479: goto B5479;
      5481: goto B5481;
      5489: goto B5489;
      5491: goto B5491;
      5499: goto B5499;
      5503: goto B5503;
      5505: goto B5505;
      5510: goto B5510;
      5512: goto B5512;
      5520: goto B5520;
      5524: goto B5524;
      5526: goto B5526;
      5534: goto B5534;
      5536: goto B5536;
    else D.Trap('invalid continuation') end;
  B5284:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+75;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5300); goto B5300 end else begin D.Step(5298); goto B5298 end;
  B5298:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5308;
    D.Enter(10,D.Frame^);
    Exit;
  B5308:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5310); goto B5310 end;
  B5310:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+76;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5318); goto B5318 end;
  B5318:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5322;
    D.Enter(27,D.Frame^);
    Exit;
  B5322:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5324); goto B5324 end;
  B5324:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5329;
    D.Enter(15,D.Frame^);
    Exit;
  B5329:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5331); goto B5331 end;
  B5331:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5335;
    D.Enter(28,D.Frame^);
    Exit;
  B5335:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5342); goto B5342 end;
  B5342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5349); goto B5349 end;
  B5349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(231);
    PC := 5357;
    D.Invoke(D.Target(1),1);
    Exit;
  B5357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5361;
    D.Invoke(D.Target(1),1);
    Exit;
  B5361:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5371;
    D.Enter(10,D.Frame^);
    Exit;
  B5371:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5373); goto B5373 end;
  B5373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+77;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5381); goto B5381 end;
  B5381:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5385;
    D.Enter(27,D.Frame^);
    Exit;
  B5385:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5387); goto B5387 end;
  B5387:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5392;
    D.Enter(15,D.Frame^);
    Exit;
  B5392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5394); goto B5394 end;
  B5394:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5398;
    D.Enter(28,D.Frame^);
    Exit;
  B5398:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5400); goto B5400 end;
  B5400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5405); goto B5405 end;
  B5405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5412); goto B5412 end;
  B5412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(230);
    PC := 5420;
    D.Invoke(D.Target(1),1);
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5424;
    D.Invoke(D.Target(1),1);
    Exit;
  B5424:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5434;
    D.Enter(10,D.Frame^);
    Exit;
  B5434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5436); goto B5436 end;
  B5436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+78;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5444); goto B5444 end;
  B5444:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5448;
    D.Enter(27,D.Frame^);
    Exit;
  B5448:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5455;
    D.Enter(10,D.Frame^);
    Exit;
  B5455:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5457); goto B5457 end;
  B5457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+79;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5465); goto B5465 end;
  B5465:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5469;
    D.Enter(28,D.Frame^);
    Exit;
  B5469:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5471); goto B5471 end;
  B5471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(239);
    PC := 5479;
    D.Invoke(D.Target(1),1);
    Exit;
  B5479:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5489;
    D.Enter(10,D.Frame^);
    Exit;
  B5489:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5491); goto B5491 end;
  B5491:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+80;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5499); goto B5499 end;
  B5499:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5503;
    D.Enter(27,D.Frame^);
    Exit;
  B5503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5505); goto B5505 end;
  B5505:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5510;
    D.Enter(10,D.Frame^);
    Exit;
  B5510:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5512); goto B5512 end;
  B5512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+81;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5520); goto B5520 end;
  B5520:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5524;
    D.Enter(28,D.Frame^);
    Exit;
  B5524:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5526); goto B5526 end;
  B5526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(238);
    PC := 5534;
    D.Invoke(D.Target(1),1);
    Exit;
  B5534:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5536:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5538, B5549, B5551, B5555, B5558, B5566, B5568, B5572, B5575, B5578, B5581, B5584, B5592;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5538: goto B5538;
      5549: goto B5549;
      5551: goto B5551;
      5555: goto B5555;
      5558: goto B5558;
      5566: goto B5566;
      5568: goto B5568;
      5572: goto B5572;
      5575: goto B5575;
      5578: goto B5578;
      5581: goto B5581;
      5584: goto B5584;
      5592: goto B5592;
    else D.Trap('invalid continuation') end;
  B5538:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Pool()+82;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5551); goto B5551 end else begin D.Step(5549); goto B5549 end;
  B5549:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5555;
    D.Enter(15,D.Frame^);
    Exit;
  B5555:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5568); goto B5568 end else begin D.Step(5558); goto B5558 end;
  B5558:
    v1 := D.Pool()+83;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5566;
    D.Enter(2,D.Frame^);
    Exit;
  B5566:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5568); goto B5568 end;
  B5568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5572;
    D.Invoke(D.Target(1),1);
    Exit;
  B5572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5575;
    D.Enter(27,D.Frame^);
    Exit;
  B5575:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5551); goto B5551 end else begin D.Step(5578); goto B5578 end;
  B5578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5581;
    D.Enter(28,D.Frame^);
    Exit;
  B5581:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5592); goto B5592 end else begin D.Step(5584); goto B5584 end;
  B5584:
    v1 := D.Pool()+87;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5592;
    D.Enter(2,D.Frame^);
    Exit;
  B5592:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5594, B5603;
  var v1, v2: LongInt;
  begin
    case PC of
      5594: goto B5594;
      5603: goto B5603;
    else D.Trap('invalid continuation') end;
  B5594:
    v1 := D.Pool()+91;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5603;
    D.Enter(2,D.Frame^);
    Exit;
  B5603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5604, B5612, B5618, B5621, B5622, B5634, B5639, B5652, B5658, B5662, B5675, B5690, B5695, B5697, B5698, B5699, B5721, B5734, B5737, B5747, B5749, B5760, B5762, B5773, B5775, B5785, B5787, B5797, B5799, B5809, B5811, B5821, B5823, B5834, B5836, B5845, B5847, B5856, B5858, B5867, B5869, B5880, B5882, B5892, B5894, B5904, B5906, B5916, B5918, B5929, B5933, B5943, B5945, B5958, B5962, B5973, B5975, B5985, B5987, B5997, B5999, B6009, B6011, B6021, B6023, B6033, B6035, B6045, B6047, B6057, B6059, B6069, B6071, B6082, B6084, B6094, B6096, B6106, B6108, B6118, B6120, B6130, B6134, B6144, B6146, B6156, B6158, B6168, B6170, B6183, B6187, B6200, B6204, B6208, B6212, B6222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5604: goto B5604;
      5612: goto B5612;
      5618: goto B5618;
      5621: goto B5621;
      5622: goto B5622;
      5634: goto B5634;
      5639: goto B5639;
      5652: goto B5652;
      5658: goto B5658;
      5662: goto B5662;
      5675: goto B5675;
      5690: goto B5690;
      5695: goto B5695;
      5697: goto B5697;
      5698: goto B5698;
      5699: goto B5699;
      5721: goto B5721;
      5734: goto B5734;
      5737: goto B5737;
      5747: goto B5747;
      5749: goto B5749;
      5760: goto B5760;
      5762: goto B5762;
      5773: goto B5773;
      5775: goto B5775;
      5785: goto B5785;
      5787: goto B5787;
      5797: goto B5797;
      5799: goto B5799;
      5809: goto B5809;
      5811: goto B5811;
      5821: goto B5821;
      5823: goto B5823;
      5834: goto B5834;
      5836: goto B5836;
      5845: goto B5845;
      5847: goto B5847;
      5856: goto B5856;
      5858: goto B5858;
      5867: goto B5867;
      5869: goto B5869;
      5880: goto B5880;
      5882: goto B5882;
      5892: goto B5892;
      5894: goto B5894;
      5904: goto B5904;
      5906: goto B5906;
      5916: goto B5916;
      5918: goto B5918;
      5929: goto B5929;
      5933: goto B5933;
      5943: goto B5943;
      5945: goto B5945;
      5958: goto B5958;
      5962: goto B5962;
      5973: goto B5973;
      5975: goto B5975;
      5985: goto B5985;
      5987: goto B5987;
      5997: goto B5997;
      5999: goto B5999;
      6009: goto B6009;
      6011: goto B6011;
      6021: goto B6021;
      6023: goto B6023;
      6033: goto B6033;
      6035: goto B6035;
      6045: goto B6045;
      6047: goto B6047;
      6057: goto B6057;
      6059: goto B6059;
      6069: goto B6069;
      6071: goto B6071;
      6082: goto B6082;
      6084: goto B6084;
      6094: goto B6094;
      6096: goto B6096;
      6106: goto B6106;
      6108: goto B6108;
      6118: goto B6118;
      6120: goto B6120;
      6130: goto B6130;
      6134: goto B6134;
      6144: goto B6144;
      6146: goto B6146;
      6156: goto B6156;
      6158: goto B6158;
      6168: goto B6168;
      6170: goto B6170;
      6183: goto B6183;
      6187: goto B6187;
      6200: goto B6200;
      6204: goto B6204;
      6208: goto B6208;
      6212: goto B6212;
      6222: goto B6222;
    else D.Trap('invalid continuation') end;
  B5604:
    D.Reserve(4);
    v1 := D.Pool()+325;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5612); goto B5612 end;
  B5612:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 5618;
    D.Enter(26,D.Frame^);
    Exit;
  B5618:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5622); goto B5622 end else begin D.Step(5621); goto B5621 end;
  B5621:
    D.ReturnFrame();
    Exit;
  B5622:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(5639); goto B5639 end else begin D.Step(5634); goto B5634 end;
  B5634:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5622); goto B5622 end;
  B5639:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 58);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5721); goto B5721 end else begin D.Step(5652); goto B5652 end;
  B5652:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 5658;
    D.Enter(5,D.Frame^);
    Exit;
  B5658:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(5690); goto B5690 end else begin D.Step(5662); goto B5662 end;
  B5662:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.ExternalWord(D.Target(1),4);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5612); goto B5612 end else begin D.Step(5675); goto B5675 end;
  B5675:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*5);
    v6 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    begin D.Step(5612); goto B5612 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5698); goto B5698 end else begin D.Step(5695); goto B5695 end;
  B5695:
    PC := 5697;
    D.Enter(54,D.Frame^);
    Exit;
  B5697:
    D.ReturnFrame();
    Exit;
  B5698:
    PC := 5699;
    D.Enter(4,D.Frame^);
    Exit;
  B5699:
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
    begin D.Step(5612); goto B5612 end;
  B5721:
    v1 := D.Words[D.Global(9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (97));
    v4 := Ord((v3>=0) and (v3<=23));
    D.ResultWord(v3);
    if v4=0 then begin PC := 7911; Exit end else begin D.Step(5734); goto B5734 end;
  B5734:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5737:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(55);
    PC := 5747;
    D.Enter(24,D.Frame^);
    Exit;
  B5747:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5749); goto B5749 end;
  B5749:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+97;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2773);
    PC := 5760;
    D.Enter(25,D.Frame^);
    Exit;
  B5760:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5762); goto B5762 end;
  B5762:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+98;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2772);
    PC := 5773;
    D.Enter(25,D.Frame^);
    Exit;
  B5773:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5775); goto B5775 end;
  B5775:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+99;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(63);
    PC := 5785;
    D.Enter(24,D.Frame^);
    Exit;
  B5785:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5787); goto B5787 end;
  B5787:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+100;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 5797;
    D.Enter(29,D.Frame^);
    Exit;
  B5797:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5799); goto B5799 end;
  B5799:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+101;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(18);
    PC := 5809;
    D.Enter(31,D.Frame^);
    Exit;
  B5809:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5811); goto B5811 end;
  B5811:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+102;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(20);
    PC := 5821;
    D.Enter(37,D.Frame^);
    Exit;
  B5821:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5823); goto B5823 end;
  B5823:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(2);
    PC := 5834;
    D.Enter(38,D.Frame^);
    Exit;
  B5834:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5836); goto B5836 end;
  B5836:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+104;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 5845;
    D.Enter(29,D.Frame^);
    Exit;
  B5845:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5847); goto B5847 end;
  B5847:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 5856;
    D.Enter(31,D.Frame^);
    Exit;
  B5856:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5858); goto B5858 end;
  B5858:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+106;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 5867;
    D.Enter(37,D.Frame^);
    Exit;
  B5867:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5869); goto B5869 end;
  B5869:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(0);
    PC := 5880;
    D.Enter(38,D.Frame^);
    Exit;
  B5880:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5882); goto B5882 end;
  B5882:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+108;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(32);
    PC := 5892;
    D.Enter(29,D.Frame^);
    Exit;
  B5892:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5894); goto B5894 end;
  B5894:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+109;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(34);
    PC := 5904;
    D.Enter(31,D.Frame^);
    Exit;
  B5904:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5906); goto B5906 end;
  B5906:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+110;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(36);
    PC := 5916;
    D.Enter(37,D.Frame^);
    Exit;
  B5916:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5929); goto B5929 end end else begin D.Step(5918); goto B5918 end;
  B5918:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(4);
    PC := 5929;
    D.Enter(38,D.Frame^);
    Exit;
  B5929:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B5933:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(232);
    PC := 5943;
    D.Enter(39,D.Frame^);
    Exit;
  B5943:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(5945); goto B5945 end;
  B5945:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+114;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(254);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 5958;
    D.Enter(34,D.Frame^);
    Exit;
  B5958:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(5962); goto B5962 end;
  B5962:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(254);
    D.ResultWord(3);
    PC := 5973;
    D.Enter(36,D.Frame^);
    Exit;
  B5973:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(5975); goto B5975 end;
  B5975:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(152);
    PC := 5985;
    D.Enter(24,D.Frame^);
    Exit;
  B5985:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(5987); goto B5987 end;
  B5987:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+119;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(248);
    PC := 5997;
    D.Enter(24,D.Frame^);
    Exit;
  B5997:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(5999); goto B5999 end;
  B5999:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+120;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(252);
    PC := 6009;
    D.Enter(24,D.Frame^);
    Exit;
  B6009:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6011); goto B6011 end;
  B6011:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(250);
    PC := 6021;
    D.Enter(24,D.Frame^);
    Exit;
  B6021:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6023); goto B6023 end;
  B6023:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+122;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(245);
    PC := 6033;
    D.Enter(24,D.Frame^);
    Exit;
  B6033:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6035); goto B6035 end;
  B6035:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(56);
    PC := 6045;
    D.Enter(29,D.Frame^);
    Exit;
  B6045:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6047); goto B6047 end;
  B6047:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(58);
    PC := 6057;
    D.Enter(31,D.Frame^);
    Exit;
  B6057:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6059); goto B6059 end;
  B6059:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+125;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(60);
    PC := 6069;
    D.Enter(37,D.Frame^);
    Exit;
  B6069:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6071); goto B6071 end;
  B6071:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(7);
    PC := 6082;
    D.Enter(38,D.Frame^);
    Exit;
  B6082:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6084); goto B6084 end;
  B6084:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(153);
    PC := 6094;
    D.Enter(24,D.Frame^);
    Exit;
  B6094:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6096); goto B6096 end;
  B6096:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+128;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(166);
    PC := 6106;
    D.Enter(24,D.Frame^);
    Exit;
  B6106:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6108); goto B6108 end;
  B6108:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(167);
    PC := 6118;
    D.Enter(24,D.Frame^);
    Exit;
  B6118:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6130); goto B6130 end end else begin D.Step(6120); goto B6120 end;
  B6120:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(154);
    PC := 6130;
    D.Enter(40,D.Frame^);
    Exit;
  B6130:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B6134:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+134;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(39);
    PC := 6144;
    D.Enter(24,D.Frame^);
    Exit;
  B6144:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6208); goto B6208 end end else begin D.Step(6146); goto B6146 end;
  B6146:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(47);
    PC := 6156;
    D.Enter(24,D.Frame^);
    Exit;
  B6156:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6208); goto B6208 end end else begin D.Step(6158); goto B6158 end;
  B6158:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(72);
    PC := 6168;
    D.Enter(43,D.Frame^);
    Exit;
  B6168:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6208); goto B6208 end end else begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+137;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 6183;
    D.Enter(34,D.Frame^);
    Exit;
  B6183:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6208); goto B6208 end end else begin D.Step(6187); goto B6187 end;
  B6187:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+138;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 6200;
    D.Enter(34,D.Frame^);
    Exit;
  B6200:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6208); goto B6208 end end else begin D.Step(6204); goto B6204 end;
  B6204:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6208;
    D.Enter(52,D.Frame^);
    Exit;
  B6208:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B6212:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(244);
    PC := 6222;
    D.Enter(24,D.Frame^);
    Exit;
  B6222:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  end;
  procedure Routine53_1;
  label B6226, B6239, B6243, B6256, B6260, B6270, B6272, B6285, B6289, B6299, B6301, B6311, B6313, B6323, B6325, B6329, B6333, B6343, B6345, B6355, B6357, B6367, B6369, B6379, B6381, B6391, B6393, B6403, B6405, B6415, B6417, B6427, B6429, B6439, B6441, B6451, B6453, B6463, B6465, B6475, B6477, B6487, B6489, B6499, B6501, B6511, B6513, B6523, B6525, B6535, B6537, B6547, B6551, B6561, B6563, B6573, B6575, B6585, B6587, B6597, B6599, B6609, B6611, B6621, B6623, B6633, B6635, B6645, B6647, B6657, B6659, B6669, B6671, B6681, B6683, B6693, B6695, B6705, B6707, B6717, B6719, B6729, B6731, B6741, B6743, B6756, B6760, B6771, B6775, B6785, B6787, B6797, B6799, B6809, B6811, B6821;
  var v1, v2: LongInt;
  begin
    case PC of
      6226: goto B6226;
      6239: goto B6239;
      6243: goto B6243;
      6256: goto B6256;
      6260: goto B6260;
      6270: goto B6270;
      6272: goto B6272;
      6285: goto B6285;
      6289: goto B6289;
      6299: goto B6299;
      6301: goto B6301;
      6311: goto B6311;
      6313: goto B6313;
      6323: goto B6323;
      6325: goto B6325;
      6329: goto B6329;
      6333: goto B6333;
      6343: goto B6343;
      6345: goto B6345;
      6355: goto B6355;
      6357: goto B6357;
      6367: goto B6367;
      6369: goto B6369;
      6379: goto B6379;
      6381: goto B6381;
      6391: goto B6391;
      6393: goto B6393;
      6403: goto B6403;
      6405: goto B6405;
      6415: goto B6415;
      6417: goto B6417;
      6427: goto B6427;
      6429: goto B6429;
      6439: goto B6439;
      6441: goto B6441;
      6451: goto B6451;
      6453: goto B6453;
      6463: goto B6463;
      6465: goto B6465;
      6475: goto B6475;
      6477: goto B6477;
      6487: goto B6487;
      6489: goto B6489;
      6499: goto B6499;
      6501: goto B6501;
      6511: goto B6511;
      6513: goto B6513;
      6523: goto B6523;
      6525: goto B6525;
      6535: goto B6535;
      6537: goto B6537;
      6547: goto B6547;
      6551: goto B6551;
      6561: goto B6561;
      6563: goto B6563;
      6573: goto B6573;
      6575: goto B6575;
      6585: goto B6585;
      6587: goto B6587;
      6597: goto B6597;
      6599: goto B6599;
      6609: goto B6609;
      6611: goto B6611;
      6621: goto B6621;
      6623: goto B6623;
      6633: goto B6633;
      6635: goto B6635;
      6645: goto B6645;
      6647: goto B6647;
      6657: goto B6657;
      6659: goto B6659;
      6669: goto B6669;
      6671: goto B6671;
      6681: goto B6681;
      6683: goto B6683;
      6693: goto B6693;
      6695: goto B6695;
      6705: goto B6705;
      6707: goto B6707;
      6717: goto B6717;
      6719: goto B6719;
      6729: goto B6729;
      6731: goto B6731;
      6741: goto B6741;
      6743: goto B6743;
      6756: goto B6756;
      6760: goto B6760;
      6771: goto B6771;
      6775: goto B6775;
      6785: goto B6785;
      6787: goto B6787;
      6797: goto B6797;
      6799: goto B6799;
      6809: goto B6809;
      6811: goto B6811;
      6821: goto B6821;
    else D.Trap('invalid continuation') end;
  B6226:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+141;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(246);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 6239;
    D.Enter(34,D.Frame^);
    Exit;
  B6239:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6243); goto B6243 end;
  B6243:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+143;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(246);
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 6256;
    D.Enter(34,D.Frame^);
    Exit;
  B6256:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6260); goto B6260 end;
  B6260:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+145;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(64);
    PC := 6270;
    D.Enter(43,D.Frame^);
    Exit;
  B6270:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6272); goto B6272 end;
  B6272:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+146;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6285;
    D.Enter(34,D.Frame^);
    Exit;
  B6285:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6289); goto B6289 end;
  B6289:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(207);
    PC := 6299;
    D.Enter(24,D.Frame^);
    Exit;
  B6299:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6301); goto B6301 end;
  B6301:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+149;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(205);
    PC := 6311;
    D.Enter(48,D.Frame^);
    Exit;
  B6311:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6313); goto B6313 end;
  B6313:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+150;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(206);
    PC := 6323;
    D.Enter(24,D.Frame^);
    Exit;
  B6323:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6329); goto B6329 end end else begin D.Step(6325); goto B6325 end;
  B6325:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6329;
    D.Enter(50,D.Frame^);
    Exit;
  B6329:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B6333:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(119);
    PC := 6343;
    D.Enter(42,D.Frame^);
    Exit;
  B6343:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6345); goto B6345 end;
  B6345:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(115);
    PC := 6355;
    D.Enter(42,D.Frame^);
    Exit;
  B6355:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6357); goto B6357 end;
  B6357:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(114);
    PC := 6367;
    D.Enter(42,D.Frame^);
    Exit;
  B6367:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6369); goto B6369 end;
  B6369:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(118);
    PC := 6379;
    D.Enter(42,D.Frame^);
    Exit;
  B6379:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6381); goto B6381 end;
  B6381:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+156;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(114);
    PC := 6391;
    D.Enter(42,D.Frame^);
    Exit;
  B6391:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6393); goto B6393 end;
  B6393:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+157;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(116);
    PC := 6403;
    D.Enter(42,D.Frame^);
    Exit;
  B6403:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6405); goto B6405 end;
  B6405:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+158;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(127);
    PC := 6415;
    D.Enter(42,D.Frame^);
    Exit;
  B6415:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6417); goto B6417 end;
  B6417:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+159;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(125);
    PC := 6427;
    D.Enter(42,D.Frame^);
    Exit;
  B6427:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6429); goto B6429 end;
  B6429:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(124);
    PC := 6439;
    D.Enter(42,D.Frame^);
    Exit;
  B6439:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6441); goto B6441 end;
  B6441:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(126);
    PC := 6451;
    D.Enter(42,D.Frame^);
    Exit;
  B6451:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6453); goto B6453 end;
  B6453:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+162;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(118);
    PC := 6463;
    D.Enter(42,D.Frame^);
    Exit;
  B6463:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6465); goto B6465 end;
  B6465:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+163;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(114);
    PC := 6475;
    D.Enter(42,D.Frame^);
    Exit;
  B6475:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6477); goto B6477 end;
  B6477:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+165;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(115);
    PC := 6487;
    D.Enter(42,D.Frame^);
    Exit;
  B6487:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6489); goto B6489 end;
  B6489:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(119);
    PC := 6499;
    D.Enter(42,D.Frame^);
    Exit;
  B6499:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6501); goto B6501 end;
  B6501:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(115);
    PC := 6511;
    D.Enter(42,D.Frame^);
    Exit;
  B6511:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6513); goto B6513 end;
  B6513:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+169;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(117);
    PC := 6523;
    D.Enter(42,D.Frame^);
    Exit;
  B6523:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6525); goto B6525 end;
  B6525:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+170;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(126);
    PC := 6535;
    D.Enter(42,D.Frame^);
    Exit;
  B6535:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6547); goto B6547 end end else begin D.Step(6537); goto B6537 end;
  B6537:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(124);
    PC := 6547;
    D.Enter(42,D.Frame^);
    Exit;
  B6547:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6551); goto B6551 end;
  B6551:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+173;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(125);
    PC := 6561;
    D.Enter(42,D.Frame^);
    Exit;
  B6561:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6563); goto B6563 end;
  B6563:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+174;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(127);
    PC := 6573;
    D.Enter(42,D.Frame^);
    Exit;
  B6573:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6575); goto B6575 end;
  B6575:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+176;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(113);
    PC := 6585;
    D.Enter(42,D.Frame^);
    Exit;
  B6585:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6587); goto B6587 end;
  B6587:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+177;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(123);
    PC := 6597;
    D.Enter(42,D.Frame^);
    Exit;
  B6597:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6599); goto B6599 end;
  B6599:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+178;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(121);
    PC := 6609;
    D.Enter(42,D.Frame^);
    Exit;
  B6609:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6611); goto B6611 end;
  B6611:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+179;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(117);
    PC := 6621;
    D.Enter(42,D.Frame^);
    Exit;
  B6621:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6623); goto B6623 end;
  B6623:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+180;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(112);
    PC := 6633;
    D.Enter(42,D.Frame^);
    Exit;
  B6633:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6635); goto B6635 end;
  B6635:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+181;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(122);
    PC := 6645;
    D.Enter(42,D.Frame^);
    Exit;
  B6645:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6647); goto B6647 end;
  B6647:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+182;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(122);
    PC := 6657;
    D.Enter(42,D.Frame^);
    Exit;
  B6657:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6659); goto B6659 end;
  B6659:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+183;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(123);
    PC := 6669;
    D.Enter(42,D.Frame^);
    Exit;
  B6669:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6671); goto B6671 end;
  B6671:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(120);
    PC := 6681;
    D.Enter(42,D.Frame^);
    Exit;
  B6681:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6683); goto B6683 end;
  B6683:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(116);
    PC := 6693;
    D.Enter(42,D.Frame^);
    Exit;
  B6693:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6695); goto B6695 end;
  B6695:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+186;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(227);
    PC := 6705;
    D.Enter(42,D.Frame^);
    Exit;
  B6705:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6707); goto B6707 end;
  B6707:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+188;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(235);
    PC := 6717;
    D.Enter(42,D.Frame^);
    Exit;
  B6717:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6719); goto B6719 end;
  B6719:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+189;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(233);
    PC := 6729;
    D.Enter(39,D.Frame^);
    Exit;
  B6729:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6731); goto B6731 end;
  B6731:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+190;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(234);
    PC := 6741;
    D.Enter(40,D.Frame^);
    Exit;
  B6741:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6743); goto B6743 end;
  B6743:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+191;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 6756;
    D.Enter(34,D.Frame^);
    Exit;
  B6756:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6771); goto B6771 end end else begin D.Step(6760); goto B6760 end;
  B6760:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+192;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(254);
    D.ResultWord(5);
    PC := 6771;
    D.Enter(36,D.Frame^);
    Exit;
  B6771:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B6775:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+193;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(159);
    PC := 6785;
    D.Enter(24,D.Frame^);
    Exit;
  B6785:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6981; Exit end end else begin D.Step(6787); goto B6787 end;
  B6787:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+195;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(197);
    PC := 6797;
    D.Enter(32,D.Frame^);
    Exit;
  B6797:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6981; Exit end end else begin D.Step(6799); goto B6799 end;
  B6799:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+196;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(196);
    PC := 6809;
    D.Enter(32,D.Frame^);
    Exit;
  B6809:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6981; Exit end end else begin D.Step(6811); goto B6811 end;
  B6811:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+197;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(141);
    PC := 6821;
    D.Enter(32,D.Frame^);
    Exit;
  B6821:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin PC := 6981; Exit end end else begin PC := 6823; Exit end;
  end;
  procedure Routine53_2;
  label B6823, B6833, B6835, B6845, B6847, B6857, B6859, B6869, B6871, B6881, B6883, B6893, B6895, B6905, B6907, B6917, B6919, B6931, B6935, B6947, B6951, B6963, B6967, B6979, B6981, B6985, B6995, B6997, B7007, B7009, B7020, B7022, B7032, B7034, B7044, B7046, B7059, B7063, B7073, B7075, B7085, B7089, B7102, B7106, B7116, B7118, B7131, B7133, B7137, B7146, B7148, B7157, B7159, B7168, B7170, B7181, B7183, B7187, B7191, B7200, B7202, B7211, B7213, B7223, B7225, B7238, B7242, B7252, B7254, B7267, B7271, B7281, B7283, B7293, B7295, B7305, B7309, B7318, B7320, B7329, B7331, B7340, B7342, B7351, B7353, B7363, B7365, B7375, B7377, B7387, B7389, B7399, B7401, B7411, B7413, B7417;
  var v1, v2: LongInt;
  begin
    case PC of
      6823: goto B6823;
      6833: goto B6833;
      6835: goto B6835;
      6845: goto B6845;
      6847: goto B6847;
      6857: goto B6857;
      6859: goto B6859;
      6869: goto B6869;
      6871: goto B6871;
      6881: goto B6881;
      6883: goto B6883;
      6893: goto B6893;
      6895: goto B6895;
      6905: goto B6905;
      6907: goto B6907;
      6917: goto B6917;
      6919: goto B6919;
      6931: goto B6931;
      6935: goto B6935;
      6947: goto B6947;
      6951: goto B6951;
      6963: goto B6963;
      6967: goto B6967;
      6979: goto B6979;
      6981: goto B6981;
      6985: goto B6985;
      6995: goto B6995;
      6997: goto B6997;
      7007: goto B7007;
      7009: goto B7009;
      7020: goto B7020;
      7022: goto B7022;
      7032: goto B7032;
      7034: goto B7034;
      7044: goto B7044;
      7046: goto B7046;
      7059: goto B7059;
      7063: goto B7063;
      7073: goto B7073;
      7075: goto B7075;
      7085: goto B7085;
      7089: goto B7089;
      7102: goto B7102;
      7106: goto B7106;
      7116: goto B7116;
      7118: goto B7118;
      7131: goto B7131;
      7133: goto B7133;
      7137: goto B7137;
      7146: goto B7146;
      7148: goto B7148;
      7157: goto B7157;
      7159: goto B7159;
      7168: goto B7168;
      7170: goto B7170;
      7181: goto B7181;
      7183: goto B7183;
      7187: goto B7187;
      7191: goto B7191;
      7200: goto B7200;
      7202: goto B7202;
      7211: goto B7211;
      7213: goto B7213;
      7223: goto B7223;
      7225: goto B7225;
      7238: goto B7238;
      7242: goto B7242;
      7252: goto B7252;
      7254: goto B7254;
      7267: goto B7267;
      7271: goto B7271;
      7281: goto B7281;
      7283: goto B7283;
      7293: goto B7293;
      7295: goto B7295;
      7305: goto B7305;
      7309: goto B7309;
      7318: goto B7318;
      7320: goto B7320;
      7329: goto B7329;
      7331: goto B7331;
      7340: goto B7340;
      7342: goto B7342;
      7351: goto B7351;
      7353: goto B7353;
      7363: goto B7363;
      7365: goto B7365;
      7375: goto B7375;
      7377: goto B7377;
      7387: goto B7387;
      7389: goto B7389;
      7399: goto B7399;
      7401: goto B7401;
      7411: goto B7411;
      7413: goto B7413;
      7417: goto B7417;
    else D.Trap('invalid continuation') end;
  B6823:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+198;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(240);
    PC := 6833;
    D.Enter(24,D.Frame^);
    Exit;
  B6833:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6835); goto B6835 end;
  B6835:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+200;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(225);
    PC := 6845;
    D.Enter(42,D.Frame^);
    Exit;
  B6845:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6847); goto B6847 end;
  B6847:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+202;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(224);
    PC := 6857;
    D.Enter(42,D.Frame^);
    Exit;
  B6857:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6859); goto B6859 end;
  B6859:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+204;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(225);
    PC := 6869;
    D.Enter(42,D.Frame^);
    Exit;
  B6869:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6871); goto B6871 end;
  B6871:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+206;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(224);
    PC := 6881;
    D.Enter(42,D.Frame^);
    Exit;
  B6881:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6883); goto B6883 end;
  B6883:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+208;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(226);
    PC := 6893;
    D.Enter(42,D.Frame^);
    Exit;
  B6893:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6895); goto B6895 end;
  B6895:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+210;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(172);
    PC := 6905;
    D.Enter(24,D.Frame^);
    Exit;
  B6905:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6907); goto B6907 end;
  B6907:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+212;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(173);
    PC := 6917;
    D.Enter(24,D.Frame^);
    Exit;
  B6917:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6919); goto B6919 end;
  B6919:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+214;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(6);
    PC := 6931;
    D.Enter(35,D.Frame^);
    Exit;
  B6931:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6935); goto B6935 end;
  B6935:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+216;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 6947;
    D.Enter(35,D.Frame^);
    Exit;
  B6947:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6951); goto B6951 end;
  B6951:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+218;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 6963;
    D.Enter(35,D.Frame^);
    Exit;
  B6963:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6981); goto B6981 end end else begin D.Step(6967); goto B6967 end;
  B6967:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+220;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 6979;
    D.Enter(35,D.Frame^);
    Exit;
  B6979:
    D.Release(1);
    begin D.Step(6981); goto B6981 end;
  B6981:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B6985:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+222;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(136);
    PC := 6995;
    D.Enter(29,D.Frame^);
    Exit;
  B6995:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(6997); goto B6997 end;
  B6997:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+223;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(138);
    PC := 7007;
    D.Enter(31,D.Frame^);
    Exit;
  B7007:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(7009); goto B7009 end;
  B7009:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+224;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(198);
    D.ResultWord(0);
    PC := 7020;
    D.Enter(38,D.Frame^);
    Exit;
  B7020:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(7022); goto B7022 end;
  B7022:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+225;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(140);
    PC := 7032;
    D.Enter(30,D.Frame^);
    Exit;
  B7032:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(7034); goto B7034 end;
  B7034:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+226;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(142);
    PC := 7044;
    D.Enter(33,D.Frame^);
    Exit;
  B7044:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(7046); goto B7046 end;
  B7046:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+227;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 7059;
    D.Enter(34,D.Frame^);
    Exit;
  B7059:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(7063); goto B7063 end;
  B7063:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+228;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(164);
    PC := 7073;
    D.Enter(24,D.Frame^);
    Exit;
  B7073:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7085); goto B7085 end end else begin D.Step(7075); goto B7075 end;
  B7075:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+230;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(165);
    PC := 7085;
    D.Enter(24,D.Frame^);
    Exit;
  B7085:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B7089:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+232;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 7102;
    D.Enter(34,D.Frame^);
    Exit;
  B7102:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7133); goto B7133 end end else begin D.Step(7106); goto B7106 end;
  B7106:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+233;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(144);
    PC := 7116;
    D.Enter(24,D.Frame^);
    Exit;
  B7116:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7133); goto B7133 end end else begin D.Step(7118); goto B7118 end;
  B7118:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+234;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(246);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 7131;
    D.Enter(34,D.Frame^);
    Exit;
  B7131:
    D.Release(1);
    begin D.Step(7133); goto B7133 end;
  B7133:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B7137:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+235;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(8);
    PC := 7146;
    D.Enter(29,D.Frame^);
    Exit;
  B7146:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7187); goto B7187 end end else begin D.Step(7148); goto B7148 end;
  B7148:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+236;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 7157;
    D.Enter(31,D.Frame^);
    Exit;
  B7157:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7187); goto B7187 end end else begin D.Step(7159); goto B7159 end;
  B7159:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+237;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 7168;
    D.Enter(37,D.Frame^);
    Exit;
  B7168:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7187); goto B7187 end end else begin D.Step(7170); goto B7170 end;
  B7170:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+238;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(128);
    D.ResultWord(1);
    PC := 7181;
    D.Enter(38,D.Frame^);
    Exit;
  B7181:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7187); goto B7187 end end else begin D.Step(7183); goto B7183 end;
  B7183:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7187;
    D.Enter(51,D.Frame^);
    Exit;
  B7187:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B7191:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+239;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(7);
    PC := 7200;
    D.Enter(45,D.Frame^);
    Exit;
  B7200:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7202); goto B7202 end;
  B7202:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+240;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(6);
    PC := 7211;
    D.Enter(45,D.Frame^);
    Exit;
  B7211:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7213); goto B7213 end;
  B7213:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+242;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(88);
    PC := 7223;
    D.Enter(43,D.Frame^);
    Exit;
  B7223:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7225); goto B7225 end;
  B7225:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+243;
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(142);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7238;
    D.Enter(34,D.Frame^);
    Exit;
  B7238:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7242); goto B7242 end;
  B7242:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+244;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(80);
    PC := 7252;
    D.Enter(43,D.Frame^);
    Exit;
  B7252:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7254); goto B7254 end;
  B7254:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+246;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(254);
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 7267;
    D.Enter(34,D.Frame^);
    Exit;
  B7267:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7271); goto B7271 end;
  B7271:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+248;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(157);
    PC := 7281;
    D.Enter(24,D.Frame^);
    Exit;
  B7281:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7283); goto B7283 end;
  B7283:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+250;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(156);
    PC := 7293;
    D.Enter(24,D.Frame^);
    Exit;
  B7293:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7305); goto B7305 end end else begin D.Step(7295); goto B7295 end;
  B7295:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+252;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(104);
    PC := 7305;
    D.Enter(49,D.Frame^);
    Exit;
  B7305:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  B7309:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+254;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 7318;
    D.Enter(46,D.Frame^);
    Exit;
  B7318:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7320); goto B7320 end;
  B7320:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+255;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 7329;
    D.Enter(46,D.Frame^);
    Exit;
  B7329:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7331); goto B7331 end;
  B7331:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+256;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 7340;
    D.Enter(46,D.Frame^);
    Exit;
  B7340:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7342); goto B7342 end;
  B7342:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+257;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 7351;
    D.Enter(46,D.Frame^);
    Exit;
  B7351:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7353); goto B7353 end;
  B7353:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+258;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(243);
    PC := 7363;
    D.Enter(24,D.Frame^);
    Exit;
  B7363:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7365); goto B7365 end;
  B7365:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+259;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(243);
    PC := 7375;
    D.Enter(24,D.Frame^);
    Exit;
  B7375:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7377); goto B7377 end;
  B7377:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+261;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(243);
    PC := 7387;
    D.Enter(24,D.Frame^);
    Exit;
  B7387:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7389); goto B7389 end;
  B7389:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+263;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(242);
    PC := 7399;
    D.Enter(24,D.Frame^);
    Exit;
  B7399:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7401); goto B7401 end;
  B7401:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+265;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(242);
    PC := 7411;
    D.Enter(24,D.Frame^);
    Exit;
  B7411:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7417); goto B7417 end end else begin D.Step(7413); goto B7413 end;
  B7413:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7417;
    D.Enter(47,D.Frame^);
    Exit;
  B7417:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin PC := 7914; Exit end;
  end;
  procedure Routine53_3;
  label B7421, B7431, B7433, B7443, B7445, B7454, B7456, B7465, B7467, B7476, B7478, B7487, B7489, B7499, B7501, B7511, B7513, B7523, B7525, B7536, B7538, B7548, B7550, B7560, B7562, B7572, B7574, B7584, B7586, B7596, B7600, B7610, B7612, B7623, B7625, B7635, B7637, B7647, B7649, B7659, B7661, B7671, B7673, B7685, B7689, B7701, B7705, B7717, B7721, B7733, B7735, B7738, B7748, B7750, B7760, B7762, B7772, B7774, B7785, B7788, B7798, B7801, B7811, B7813, B7823, B7825, B7835, B7837, B7847, B7849, B7859, B7861, B7871, B7873, B7883, B7885, B7895, B7897, B7908, B7911, B7912, B7914, B7918, B7920;
  var v1, v2: LongInt;
  begin
    case PC of
      7421: goto B7421;
      7431: goto B7431;
      7433: goto B7433;
      7443: goto B7443;
      7445: goto B7445;
      7454: goto B7454;
      7456: goto B7456;
      7465: goto B7465;
      7467: goto B7467;
      7476: goto B7476;
      7478: goto B7478;
      7487: goto B7487;
      7489: goto B7489;
      7499: goto B7499;
      7501: goto B7501;
      7511: goto B7511;
      7513: goto B7513;
      7523: goto B7523;
      7525: goto B7525;
      7536: goto B7536;
      7538: goto B7538;
      7548: goto B7548;
      7550: goto B7550;
      7560: goto B7560;
      7562: goto B7562;
      7572: goto B7572;
      7574: goto B7574;
      7584: goto B7584;
      7586: goto B7586;
      7596: goto B7596;
      7600: goto B7600;
      7610: goto B7610;
      7612: goto B7612;
      7623: goto B7623;
      7625: goto B7625;
      7635: goto B7635;
      7637: goto B7637;
      7647: goto B7647;
      7649: goto B7649;
      7659: goto B7659;
      7661: goto B7661;
      7671: goto B7671;
      7673: goto B7673;
      7685: goto B7685;
      7689: goto B7689;
      7701: goto B7701;
      7705: goto B7705;
      7717: goto B7717;
      7721: goto B7721;
      7733: goto B7733;
      7735: goto B7735;
      7738: goto B7738;
      7748: goto B7748;
      7750: goto B7750;
      7760: goto B7760;
      7762: goto B7762;
      7772: goto B7772;
      7774: goto B7774;
      7785: goto B7785;
      7788: goto B7788;
      7798: goto B7798;
      7801: goto B7801;
      7811: goto B7811;
      7813: goto B7813;
      7823: goto B7823;
      7825: goto B7825;
      7835: goto B7835;
      7837: goto B7837;
      7847: goto B7847;
      7849: goto B7849;
      7859: goto B7859;
      7861: goto B7861;
      7871: goto B7871;
      7873: goto B7873;
      7883: goto B7883;
      7885: goto B7885;
      7895: goto B7895;
      7897: goto B7897;
      7908: goto B7908;
      7911: goto B7911;
      7912: goto B7912;
      7914: goto B7914;
      7918: goto B7918;
      7920: goto B7920;
    else D.Trap('invalid continuation') end;
  B7421:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+267;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(158);
    PC := 7431;
    D.Enter(24,D.Frame^);
    Exit;
  B7431:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7433); goto B7433 end;
  B7433:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+269;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(38);
    PC := 7443;
    D.Enter(45,D.Frame^);
    Exit;
  B7443:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7445); goto B7445 end;
  B7445:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+270;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 7454;
    D.Enter(46,D.Frame^);
    Exit;
  B7454:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7456); goto B7456 end;
  B7456:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+271;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(4);
    PC := 7465;
    D.Enter(46,D.Frame^);
    Exit;
  B7465:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7467); goto B7467 end;
  B7467:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+272;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(7);
    PC := 7476;
    D.Enter(46,D.Frame^);
    Exit;
  B7476:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7478); goto B7478 end;
  B7478:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+273;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(5);
    PC := 7487;
    D.Enter(46,D.Frame^);
    Exit;
  B7487:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7489); goto B7489 end;
  B7489:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+274;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(24);
    PC := 7499;
    D.Enter(29,D.Frame^);
    Exit;
  B7499:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7501); goto B7501 end;
  B7501:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(26);
    PC := 7511;
    D.Enter(31,D.Frame^);
    Exit;
  B7511:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7513); goto B7513 end;
  B7513:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(28);
    PC := 7523;
    D.Enter(37,D.Frame^);
    Exit;
  B7523:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7525); goto B7525 end;
  B7525:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+277;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(3);
    PC := 7536;
    D.Enter(38,D.Frame^);
    Exit;
  B7536:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7538); goto B7538 end;
  B7538:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(249);
    PC := 7548;
    D.Enter(24,D.Frame^);
    Exit;
  B7548:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7550); goto B7550 end;
  B7550:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+279;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(253);
    PC := 7560;
    D.Enter(24,D.Frame^);
    Exit;
  B7560:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7562); goto B7562 end;
  B7562:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+280;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(251);
    PC := 7572;
    D.Enter(24,D.Frame^);
    Exit;
  B7572:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7574); goto B7574 end;
  B7574:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+281;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(40);
    PC := 7584;
    D.Enter(29,D.Frame^);
    Exit;
  B7584:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7596); goto B7596 end end else begin D.Step(7586); goto B7586 end;
  B7586:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+282;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(42);
    PC := 7596;
    D.Enter(31,D.Frame^);
    Exit;
  B7596:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7600); goto B7600 end;
  B7600:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+283;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(44);
    PC := 7610;
    D.Enter(37,D.Frame^);
    Exit;
  B7610:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7612); goto B7612 end;
  B7612:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+284;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(5);
    PC := 7623;
    D.Enter(38,D.Frame^);
    Exit;
  B7623:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7625); goto B7625 end;
  B7625:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+285;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(174);
    PC := 7635;
    D.Enter(24,D.Frame^);
    Exit;
  B7635:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7637); goto B7637 end;
  B7637:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+287;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(175);
    PC := 7647;
    D.Enter(24,D.Frame^);
    Exit;
  B7647:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7649); goto B7649 end;
  B7649:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+289;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(170);
    PC := 7659;
    D.Enter(24,D.Frame^);
    Exit;
  B7659:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7661); goto B7661 end;
  B7661:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+291;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(171);
    PC := 7671;
    D.Enter(24,D.Frame^);
    Exit;
  B7671:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7673); goto B7673 end;
  B7673:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+293;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 7685;
    D.Enter(35,D.Frame^);
    Exit;
  B7685:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7689); goto B7689 end;
  B7689:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+295;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 7701;
    D.Enter(35,D.Frame^);
    Exit;
  B7701:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7705); goto B7705 end;
  B7705:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+297;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 7717;
    D.Enter(35,D.Frame^);
    Exit;
  B7717:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7735); goto B7735 end end else begin D.Step(7721); goto B7721 end;
  B7721:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+299;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(15);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 7733;
    D.Enter(35,D.Frame^);
    Exit;
  B7733:
    D.Release(1);
    begin D.Step(7735); goto B7735 end;
  B7735:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7914); goto B7914 end;
  B7738:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+301;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(132);
    PC := 7748;
    D.Enter(29,D.Frame^);
    Exit;
  B7748:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7785); goto B7785 end end else begin D.Step(7750); goto B7750 end;
  B7750:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+303;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(132);
    PC := 7760;
    D.Enter(31,D.Frame^);
    Exit;
  B7760:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7785); goto B7785 end end else begin D.Step(7762); goto B7762 end;
  B7762:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+305;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(168);
    PC := 7772;
    D.Enter(37,D.Frame^);
    Exit;
  B7772:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7785); goto B7785 end end else begin D.Step(7774); goto B7774 end;
  B7774:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+307;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(246);
    D.ResultWord(0);
    PC := 7785;
    D.Enter(38,D.Frame^);
    Exit;
  B7785:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7914); goto B7914 end;
  B7788:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+309;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(155);
    PC := 7798;
    D.Enter(24,D.Frame^);
    Exit;
  B7798:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7914); goto B7914 end;
  B7801:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+311;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(144);
    PC := 7811;
    D.Enter(44,D.Frame^);
    Exit;
  B7811:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7813); goto B7813 end;
  B7813:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+313;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(215);
    PC := 7823;
    D.Enter(24,D.Frame^);
    Exit;
  B7823:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7825); goto B7825 end;
  B7825:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+315;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(215);
    PC := 7835;
    D.Enter(24,D.Frame^);
    Exit;
  B7835:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7837); goto B7837 end;
  B7837:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+317;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(134);
    PC := 7847;
    D.Enter(31,D.Frame^);
    Exit;
  B7847:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7849); goto B7849 end;
  B7849:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+319;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(134);
    PC := 7859;
    D.Enter(29,D.Frame^);
    Exit;
  B7859:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7861); goto B7861 end;
  B7861:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+321;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(48);
    PC := 7871;
    D.Enter(29,D.Frame^);
    Exit;
  B7871:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7873); goto B7873 end;
  B7873:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(50);
    PC := 7883;
    D.Enter(31,D.Frame^);
    Exit;
  B7883:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7885); goto B7885 end;
  B7885:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+323;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(52);
    PC := 7895;
    D.Enter(37,D.Frame^);
    Exit;
  B7895:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7908); goto B7908 end end else begin D.Step(7897); goto B7897 end;
  B7897:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+324;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(128);
    D.ResultWord(6);
    PC := 7908;
    D.Enter(38,D.Frame^);
    Exit;
  B7908:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7914); goto B7914 end;
  B7911:
    v1 := D.Argument();
    begin D.Step(7912); goto B7912 end;
  B7912:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7914); goto B7914 end;
  B7914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7920); goto B7920 end else begin D.Step(7918); goto B7918 end;
  B7918:
    PC := 7920;
    D.Enter(54,D.Frame^);
    Exit;
  B7920:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B7921, B7951, B7956, B7963, B7964, B7966, B7968, B7981, B7986, B7993, B7994, B7996, B7998, B8002, B8012;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7921: goto B7921;
      7951: goto B7951;
      7956: goto B7956;
      7963: goto B7963;
      7964: goto B7964;
      7966: goto B7966;
      7968: goto B7968;
      7981: goto B7981;
      7986: goto B7986;
      7993: goto B7993;
      7994: goto B7994;
      7996: goto B7996;
      7998: goto B7998;
      8002: goto B8002;
      8012: goto B8012;
    else D.Trap('invalid continuation') end;
  B7921:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(14)] := v2;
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
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Global(11)] := 0;
    begin D.Step(7951); goto B7951 end;
  B7951:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7968); goto B7968 end else begin D.Step(7956); goto B7956 end;
  B7956:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7968); goto B7968 end else begin D.Step(7963); goto B7963 end;
  B7963:
    PC := 7964;
    D.Enter(3,D.Frame^);
    Exit;
  B7964:
    PC := 7966;
    D.Enter(53,D.Frame^);
    Exit;
  B7966:
    begin D.Step(7951); goto B7951 end;
  B7968:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(1),4)] := v1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 1;
    v2 := -(1);
    D.Words[D.Global(12)] := v2;
    begin D.Step(7981); goto B7981 end;
  B7981:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7998); goto B7998 end else begin D.Step(7986); goto B7986 end;
  B7986:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7998); goto B7998 end else begin D.Step(7993); goto B7993 end;
  B7993:
    PC := 7994;
    D.Enter(3,D.Frame^);
    Exit;
  B7994:
    PC := 7996;
    D.Enter(53,D.Frame^);
    Exit;
  B7996:
    begin D.Step(7981); goto B7981 end;
  B7998:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7968); goto B7968 end else begin D.Step(8002); goto B8002 end;
  B8002:
    v1 := D.Global(6);
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(20);
    PC := 8012;
    D.Invoke(D.Target(6),10);
    Exit;
  B8012:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B8013;
  var v1, v2: LongInt;
  begin
    case PC of
      8013: goto B8013;
    else D.Trap('invalid continuation') end;
  B8013:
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
    220..287: Routine2;
    290..346: Routine3;
    361..382: Routine4;
    389..426: Routine5;
    429..452: Routine6;
    453..516: Routine7;
    521..687: Routine8;
    689..778: Routine9;
    779..846: Routine10;
    857..963: Routine11;
    965..1000: Routine13;
    1002..1087: Routine12;
    1092..1114: Routine14;
    1115..1195: Routine15;
    1197..1286: Routine16;
    1288..1547: Routine17;
    1555..1703: Routine18;
    1705..1853: Routine19;
    1855..1894: Routine20;
    1896..1980: Routine21;
    1982..2356: Routine22;
    2369..2388: Routine23;
    2389..2402: Routine24;
    2404..2417: Routine25;
    2419..2515: Routine26;
    2523..2556: Routine27;
    2560..2606: Routine28;
    2608..2763: Routine29;
    2765..2914: Routine30;
    2916..3071: Routine31;
    3073..3224: Routine32;
    3226..3375: Routine33;
    3377..3525: Routine34;
    3527..3668: Routine35;
    3670..3719: Routine36;
    3721..3806: Routine37;
    3808..4100: Routine38;
    4102..4204: Routine39;
    4206..4241: Routine41;
    4243..4321: Routine40;
    4323..4447: Routine42;
    4449..4491: Routine43;
    4493..4563: Routine44;
    4565..4609: Routine45;
    4611..4807: Routine46;
    4809..4937: Routine47;
    4939..4988: Routine48;
    4990..5028: Routine49;
    5030..5282: Routine50;
    5284..5536: Routine51;
    5538..5592: Routine52;
    5594..5603: Routine54;
    5604..6222: Routine53;
    6226..6821: Routine53_1;
    6823..7417: Routine53_2;
    7421..7920: Routine53_3;
    7921..8012: Routine1;
    8013..8013: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

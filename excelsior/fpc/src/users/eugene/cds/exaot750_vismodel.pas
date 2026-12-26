unit ExAot750_VisModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/VisModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init750(var Image: TCodeModule);
procedure Run750(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init750(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    86,105,115,77,111,100,101,108,0,0,0,0,37,51,100,0,37,45,49,53,115,0,0,0,32,43,43,43,43,43,43,43,
    43,43,43,43,43,43,32,0,32,43,43,43,43,43,43,43,43,43,43,43,43,43,32,0,32,43,43,43,43,43,43,43,
    43,43,43,43,43,43,32,0,83,105,103,110,97,108,32,0,80,105,110,32,0,0,0,0,32,43,43,43,43,43,43,43,
    43,43,43,43,43,43,32,0,67,104,105,112,32,0,0,0,44,32,116,121,112,101,32,0,32,32,32,32,120,61,37,100,
    32,121,61,37,100,32,114,61,37,100,92,110,0,0,0,0,67,104,105,112,32,116,121,112,101,32,0,0,234,0,0,0,
    12,1,0,0,170,1,0,0,54,1,0,0,136,1,0,0,185,1,0,0,185,1,0,0,173,1,0,0,186,1,0,0,
    215,0,0,0,28,0,0,0,47,0,0,0,71,0,0,0,119,0,0,0,167,0,0,0);

  begin with Image do begin
    Name := 'VisModel'; Path := Name+'.pas';
    Pool := 47; Procs := 7; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 55;
    Imports[2].Target := 556;
  end end;

procedure Run750(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B28, B32, B44;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      28: goto B28;
      32: goto B32;
      44: goto B44;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(32); goto B32 end;
  B32:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 44;
    D.Invoke(D.Target(3),12);
    Exit;
  B44:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B47, B68;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      47: goto B47;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B47:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Pool()+4;
    v9 := D.Reserve(0);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v10);
    D.ResultWord(v8);
    D.ResultWord(5);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 68;
    D.Invoke(D.Target(3),12);
    Exit;
  B68:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B71, B77, B82, B88, B93, B99, B106, B108, B115;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      71: goto B71;
      77: goto B77;
      82: goto B82;
      88: goto B88;
      93: goto B93;
      99: goto B99;
      106: goto B106;
      108: goto B108;
      115: goto B115;
    else D.Trap('invalid continuation') end;
  B71:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.Step(82); goto B82 end else begin D.Step(77); goto B77 end;
  B77:
    D.Words[D.Global(4)] := 0;
    PC := 82;
    D.Invoke(D.Target(3),14);
    Exit;
  B82:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 88;
    D.Enter(2,D.Frame^);
    Exit;
  B88:
    D.ResultWord(32);
    PC := 93;
    D.Invoke(D.Target(3),13);
    Exit;
  B93:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(108); goto B108 end else begin D.Step(99); goto B99 end;
  B99:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 106;
    D.Enter(3,D.Frame^);
    Exit;
  B106:
    begin D.Step(115); goto B115 end;
  B108:
    v1 := D.Pool()+6;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 115;
    D.Invoke(D.Target(3),15);
    Exit;
  B115:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B119, B125, B130, B136, B141, B147, B154, B156, B163;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      119: goto B119;
      125: goto B125;
      130: goto B130;
      136: goto B136;
      141: goto B141;
      147: goto B147;
      154: goto B154;
      156: goto B156;
      163: goto B163;
    else D.Trap('invalid continuation') end;
  B119:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.Step(130); goto B130 end else begin D.Step(125); goto B125 end;
  B125:
    D.Words[D.Global(4)] := 0;
    PC := 130;
    D.Invoke(D.Target(3),14);
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 136;
    D.Enter(2,D.Frame^);
    Exit;
  B136:
    D.ResultWord(32);
    PC := 141;
    D.Invoke(D.Target(3),13);
    Exit;
  B141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(156); goto B156 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 154;
    D.Enter(3,D.Frame^);
    Exit;
  B154:
    begin D.Step(163); goto B163 end;
  B156:
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 163;
    D.Invoke(D.Target(3),15);
    Exit;
  B163:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B167, B173, B178, B184, B189, B195, B202, B204, B211;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      167: goto B167;
      173: goto B173;
      178: goto B178;
      184: goto B184;
      189: goto B189;
      195: goto B195;
      202: goto B202;
      204: goto B204;
      211: goto B211;
    else D.Trap('invalid continuation') end;
  B167:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.Step(178); goto B178 end else begin D.Step(173); goto B173 end;
  B173:
    D.Words[D.Global(4)] := 0;
    PC := 178;
    D.Invoke(D.Target(3),14);
    Exit;
  B178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 184;
    D.Enter(2,D.Frame^);
    Exit;
  B184:
    D.ResultWord(32);
    PC := 189;
    D.Invoke(D.Target(3),13);
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(204); goto B204 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 202;
    D.Enter(3,D.Frame^);
    Exit;
  B202:
    begin D.Step(211); goto B211 end;
  B204:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 211;
    D.Invoke(D.Target(3),15);
    Exit;
  B211:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B215, B226, B231, B234, B241, B248, B259, B264, B267, B268, B275, B279, B284, B290, B297, B299, B306, B309, B310, B317, B324, B330, B337, B345, B347, B350, B370, B383, B388, B391, B392, B399, B406, B417, B422, B425, B426, B428, B429, B436, B437, B441;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      215: goto B215;
      226: goto B226;
      231: goto B231;
      234: goto B234;
      241: goto B241;
      248: goto B248;
      259: goto B259;
      264: goto B264;
      267: goto B267;
      268: goto B268;
      275: goto B275;
      279: goto B279;
      284: goto B284;
      290: goto B290;
      297: goto B297;
      299: goto B299;
      306: goto B306;
      309: goto B309;
      310: goto B310;
      317: goto B317;
      324: goto B324;
      330: goto B330;
      337: goto B337;
      345: goto B345;
      347: goto B347;
      350: goto B350;
      370: goto B370;
      383: goto B383;
      388: goto B388;
      391: goto B391;
      392: goto B392;
      399: goto B399;
      406: goto B406;
      417: goto B417;
      422: goto B422;
      425: goto B425;
      426: goto B426;
      428: goto B428;
      429: goto B429;
      436: goto B436;
      437: goto B437;
      441: goto B441;
    else D.Trap('invalid continuation') end;
  B215:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+39;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 226;
    D.Invoke(D.Target(1),1);
    Exit;
  B226:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(437); goto B437 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B234:
    v1 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 241;
    D.Invoke(D.Target(3),15);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 248;
    D.Invoke(D.Target(3),16);
    Exit;
  B248:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 259;
    D.Invoke(D.Target(1),9);
    Exit;
  B259:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(441); goto B441 end else begin D.Step(264); goto B264 end;
  B264:
    PC := 267;
    D.Invoke(D.Target(3),14);
    Exit;
  B267:
    D.ReturnFrame();
    Exit;
  B268:
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 275;
    D.Invoke(D.Target(3),15);
    Exit;
  B275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 279;
    D.Enter(2,D.Frame^);
    Exit;
  B279:
    D.ResultWord(32);
    PC := 284;
    D.Invoke(D.Target(3),13);
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(299); goto B299 end else begin D.Step(290); goto B290 end;
  B290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(15);
    PC := 297;
    D.Enter(3,D.Frame^);
    Exit;
  B297:
    begin D.Step(306); goto B306 end;
  B299:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 306;
    D.Invoke(D.Target(3),15);
    Exit;
  B306:
    PC := 309;
    D.Invoke(D.Target(3),14);
    Exit;
  B309:
    D.ReturnFrame();
    Exit;
  B310:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 317;
    D.Invoke(D.Target(3),15);
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 324;
    D.Invoke(D.Target(3),15);
    Exit;
  B324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(347); goto B347 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 337;
    D.Invoke(D.Target(3),15);
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 345;
    D.Invoke(D.Target(3),16);
    Exit;
  B345:
    begin D.Step(350); goto B350 end;
  B347:
    PC := 350;
    D.Invoke(D.Target(3),14);
    Exit;
  B350:
    v1 := D.Pool()+30;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 370;
    D.Invoke(D.Target(3),12);
    Exit;
  B370:
    D.Release(3);
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 383;
    D.Invoke(D.Target(1),9);
    Exit;
  B383:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(441); goto B441 end else begin D.Step(388); goto B388 end;
  B388:
    PC := 391;
    D.Invoke(D.Target(3),14);
    Exit;
  B391:
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 399;
    D.Invoke(D.Target(3),15);
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 406;
    D.Invoke(D.Target(3),16);
    Exit;
  B406:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 417;
    D.Invoke(D.Target(1),9);
    Exit;
  B417:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(441); goto B441 end else begin D.Step(422); goto B422 end;
  B422:
    PC := 425;
    D.Invoke(D.Target(3),14);
    Exit;
  B425:
    D.ReturnFrame();
    Exit;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 428;
    D.Enter(6,D.Frame^);
    Exit;
  B428:
    D.ReturnFrame();
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 436;
    D.Invoke(D.Target(3),16);
    Exit;
  B436:
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B442;
  begin
    case PC of
      442: goto B442;
    else D.Trap('invalid continuation') end;
  B442:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..44: Routine2;
    47..68: Routine3;
    71..115: Routine4;
    119..163: Routine5;
    167..211: Routine6;
    215..441: Routine1;
    442..442: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

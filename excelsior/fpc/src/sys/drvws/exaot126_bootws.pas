unit ExAot126_bootWS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/bootWS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init126(var Image: TCodeModule);
procedure Run126(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init126(var Image: TCodeModule);
  const DataBytes: array[0..723] of Byte = (
    98,111,111,116,87,83,0,0,0,0,0,0,127,252,0,0,126,152,1,0,70,152,1,0,6,152,1,0,38,152,1,0,
    62,152,1,0,62,152,1,0,38,152,1,0,6,152,1,0,6,152,1,0,6,152,1,0,6,152,1,0,15,252,0,0,
    51,251,1,0,51,51,3,0,51,51,3,0,51,51,3,0,51,51,3,0,51,51,3,0,51,51,3,0,51,51,3,0,
    51,51,3,0,51,51,3,0,51,49,3,0,254,49,3,0,204,248,1,0,28,28,28,0,62,98,62,2,35,35,35,2,
    115,3,115,0,3,3,3,2,3,3,3,2,62,3,62,2,96,3,96,2,96,3,96,2,103,3,103,2,98,35,98,2,
    62,98,62,2,28,28,28,7,28,28,28,7,62,98,62,2,35,35,35,2,115,3,115,2,3,3,3,2,3,3,3,2,
    62,3,62,2,96,3,96,2,96,3,96,2,103,3,103,2,98,35,98,2,62,98,62,2,28,28,28,7,15,248,0,0,
    6,141,1,0,6,141,1,0,134,140,1,0,134,140,1,0,70,140,1,0,70,140,1,0,38,140,1,0,38,140,1,0,
    22,140,1,0,22,140,1,0,6,140,1,0,15,248,0,0,142,227,0,0,81,20,1,0,16,4,1,0,8,130,0,0,
    4,65,0,0,4,65,0,0,0,0,0,0,4,65,0,0,0,0,0,0,207,23,1,0,81,16,1,0,209,19,1,0,
    81,160,0,0,207,71,0,0,142,227,0,0,81,20,1,0,16,4,1,0,8,130,0,0,4,65,0,0,4,65,0,0,
    0,0,0,0,4,65,0,0,0,0,0,0,225,23,1,0,107,176,1,0,229,83,1,0,97,16,1,0,225,23,1,0,
    145,3,0,0,83,4,0,0,85,4,0,0,85,4,0,0,89,4,0,0,145,3,0,0,0,0,0,0,94,228,1,0,
    65,20,0,0,129,18,0,0,14,225,0,0,16,1,1,0,16,1,1,0,15,241,0,0,143,243,0,0,81,20,1,0,
    79,20,1,0,209,23,1,0,81,20,1,0,79,244,0,0,0,0,0,0,94,228,1,0,65,20,0,0,129,18,0,0,
    14,225,0,0,16,1,1,0,16,1,1,0,15,241,0,0,60,240,0,0,102,152,1,0,195,12,3,0,195,12,3,0,
    195,12,3,0,102,12,3,0,60,12,3,0,102,12,3,0,195,12,3,0,195,12,3,0,195,12,3,0,102,152,1,0,
    60,240,0,0,15,0,0,0,7,0,0,0,11,0,0,0,3,0,0,0,13,0,0,0,5,0,0,0,9,0,0,0,
    1,0,0,0,14,0,0,0,6,0,0,0,10,0,0,0,2,0,0,0,12,0,0,0,4,0,0,0,8,0,0,0,
    0,0,0,0,252,8,0,0,112,0,0,0,132,0,0,0,251,0,0,0,65,1,0,0,92,1,0,0,161,1,0,0,
    15,2,0,0,16,2,0,0,67,2,0,0,198,2,0,0,228,3,0,0,239,3,0,0,76,4,0,0,70,5,0,0,
    119,5,0,0,84,6,0,0,7,7,0,0,10,7,0,0,14,7,0,0,18,7,0,0,23,7,0,0,27,7,0,0,
    28,7,0,0,32,7,0,0,83,7,0,0,151,7,0,0,135,8,0,0);

  begin with Image do begin
    Name := 'bootWS'; Path := Name+'.pas';
    Pool := 153; Procs := 28; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 42; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run126(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B112;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      112: goto B112;
    else D.Trap('invalid continuation') end;
  B112:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2064384;
    D.Words[D.Check(Int64(2064384)+0)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,32767);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B132, B197, B204, B208, B210, B223, B228, B233, B238, B250;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      132: goto B132;
      197: goto B197;
      204: goto B204;
      208: goto B208;
      210: goto B210;
      223: goto B223;
      228: goto B228;
      233: goto B233;
      238: goto B238;
      250: goto B250;
    else D.Trap('invalid continuation') end;
  B132:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,4 and 31);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := v5 and (15);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,4 and 31);
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := v8 and (15);
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 2031632;
    v10 := D.Pool()+137;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := D.Words[D.Check(Int64(v10)+(v12))];
    v14 := D.Pool()+137;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    v17 := D.Words[D.Check(Int64(v14)+(v16))];
    v18 := LongInt(Cardinal(v17) shl (4 and 31));
    v19 := LongInt(Int64(v13) + (v18));
    v20 := D.Pool()+137;
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := D.Words[D.Check(Int64(v20)+(v22))];
    v24 := LongInt(Cardinal(v23) shl (8 and 31));
    v25 := LongInt(Int64(v19) + (v24));
    D.Words[D.Check(D.Frame^+4)] := v25;
    v26 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v26;
    D.Words[D.Check(D.Frame^+10)] := 2031648;
    begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(208); goto B208 end end else begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    D.ResultWord(v3);
    begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Argument();
    if v1=0 then begin D.Step(197); goto B197 end else begin D.Step(210); goto B210 end;
  B210:
    D.Words[D.Check(D.Frame^+10)] := 2031616;
    D.Words[D.Check(Int64(2031616)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(233); goto B233 end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(238); goto B238 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 4095;
    begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(223); goto B223 end else begin D.Step(250); goto B250 end;
  B250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B251, B264, B273, B292, B303, B320;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      251: goto B251;
      264: goto B264;
      273: goto B273;
      292: goto B292;
      303: goto B303;
      320: goto B320;
    else D.Trap('invalid continuation') end;
  B251:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2069712;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 264;
    D.Enter(2,D.Frame^);
    Exit;
  B264:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(292); goto B292 end else begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],16);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(273); goto B273 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 15;
    v3 := Ord(v2 <= 15);
    if v3=0 then begin D.Step(320); goto B320 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v2)],16);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(303); goto B303 end else begin D.Step(320); goto B320 end;
  B320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B321:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    v6 := LongInt(Int64(2069984) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (31);
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := D.Check(v6);
    if Cardinal(v8)>31 then D.Trap('set element');
    D.Words[v9] := D.Words[v9] or (1 shl v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B348, B354, B389;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      348: goto B348;
      354: goto B354;
      389: goto B389;
    else D.Trap('invalid continuation') end;
  B348:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(8519921) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 64;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(354); goto B354 end else begin D.Step(389); goto B389 end;
  B389:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    D.Words[D.Check(Int64(1564675)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 8650772;
    D.Words[D.Check(Int64(8650772)+0)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B417, B424, B434, B442, B446, B452, B454, B456, B461, B462, B470, B478, B486, B526;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      417: goto B417;
      424: goto B424;
      434: goto B434;
      442: goto B442;
      446: goto B446;
      452: goto B452;
      454: goto B454;
      456: goto B456;
      461: goto B461;
      462: goto B462;
      470: goto B470;
      478: goto B478;
      486: goto B486;
      526: goto B526;
    else D.Trap('invalid continuation') end;
  B417:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(32);
    D.ResultWord(v3);
    PC := 434;
    D.IndirectCall();
    Exit;
  B434:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(446); goto B446 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    PC := 446;
    D.IndirectCall();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(454); goto B454 end end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(424); goto B424 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(462); goto B462 end else begin D.Step(461); goto B461 end;
  B461:
    D.ReturnFrame();
    Exit;
  B462:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 = 88);
    if v3=0 then begin D.Step(526); goto B526 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 = 68);
    if v3=0 then begin D.Step(526); goto B526 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 = 48);
    if v3=0 then begin D.Step(526); goto B526 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Bytes[D.ByteIndex(v2,12)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Bytes[D.ByteIndex(v4,13)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Bytes[D.ByteIndex(v9,15)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Bytes[D.ByteIndex(v11,14)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v8)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Bytes[D.ByteIndex(v16,16)];
    D.Words[D.Check(Int64(v15)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Bytes[D.ByteIndex(v19,17)];
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Bytes[D.ByteIndex(v22,18)];
    D.Words[D.Check(Int64(v21)+0)] := v23;
    begin D.Step(526); goto B526 end;
  B526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B527;
  begin
    case PC of
      527: goto B527;
    else D.Trap('invalid continuation') end;
  B527:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B528, B533, B536, B543, B548, B550, B555, B562, B564, B569;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      528: goto B528;
      533: goto B533;
      536: goto B536;
      543: goto B543;
      548: goto B548;
      550: goto B550;
      555: goto B555;
      562: goto B562;
      564: goto B564;
      569: goto B569;
    else D.Trap('invalid continuation') end;
  B528:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    PC := 533;
    D.Enter(7,D.Frame^);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(548); goto B548 end end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Argument();
    if v1=0 then begin D.Step(536); goto B536 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(562); goto B562 end end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (133);
    v4 := Ord(v3 <> 4);
    D.ResultWord(v4);
    begin D.Step(562); goto B562 end;
  B562:
    v1 := D.Argument();
    if v1=0 then begin D.Step(569); goto B569 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B569:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(16)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B579, B587, B591, B593, B595, B599, B600, B604, B620, B627, B632, B634, B639, B644, B646, B651, B654, B666, B669, B676, B681, B683, B688, B693, B695, B700;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      579: goto B579;
      587: goto B587;
      591: goto B591;
      593: goto B593;
      595: goto B595;
      599: goto B599;
      600: goto B600;
      604: goto B604;
      620: goto B620;
      627: goto B627;
      632: goto B632;
      634: goto B634;
      639: goto B639;
      644: goto B644;
      646: goto B646;
      651: goto B651;
      654: goto B654;
      666: goto B666;
      669: goto B669;
      676: goto B676;
      681: goto B681;
      683: goto B683;
      688: goto B688;
      693: goto B693;
      695: goto B695;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B579:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(591); goto B591 end end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Argument();
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 595;
    D.Enter(8,D.Frame^);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(600); goto B600 end else begin D.Step(599); goto B599 end;
  B599:
    D.ReturnFrame();
    Exit;
  B600:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(654); goto B654 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (v5));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v7)+0)] := 24;
    PC := 620;
    D.Enter(7,D.Frame^);
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(632); goto B632 end end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(620); goto B620 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(644); goto B644 end end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (129);
    D.ResultWord(v3);
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Argument();
    if v1=0 then begin D.Step(651); goto B651 end else begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v1;
    begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+0)] := 28;
    PC := 666;
    D.Enter(7,D.Frame^);
    Exit;
  B666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(681); goto B681 end end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Argument();
    if v1=0 then begin D.Step(669); goto B669 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(693); goto B693 end end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (129);
    D.ResultWord(v3);
    begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Argument();
    if v1=0 then begin D.Step(700); goto B700 end else begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B710, B752, B756, B757, B761, B771, B779, B789, B794, B877, B879, B886, B891, B893, B906, B912, B916, B918, B920, B925, B931, B961, B971, B975, B976, B986, B994;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      710: goto B710;
      752: goto B752;
      756: goto B756;
      757: goto B757;
      761: goto B761;
      771: goto B771;
      779: goto B779;
      789: goto B789;
      794: goto B794;
      877: goto B877;
      879: goto B879;
      886: goto B886;
      891: goto B891;
      893: goto B893;
      906: goto B906;
      912: goto B912;
      916: goto B916;
      918: goto B918;
      920: goto B920;
      925: goto B925;
      931: goto B931;
      961: goto B961;
      971: goto B971;
      975: goto B975;
      976: goto B976;
      986: goto B986;
      994: goto B994;
    else D.Trap('invalid continuation') end;
  B710:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(RorDWord(Cardinal(4096),v2 and 31));
    v4 := LongInt(Int64(v1) * (v3));
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Global(6)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Global(6)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Global(5)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdMod);
    D.Words[D.Check(D.Frame^+15)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Global(5)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v15,v16,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+13)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Global(7)];
    v21 := LongInt(Int64(v19) + (v20));
    v22 := LongInt(Int64(v21) - (1));
    v23 := D.Words[D.Global(7)];
    if v23=0 then D.Trap('division by zero');
    v24 := KronosDivide(v22,v23,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v24;
    v25 := D.Words[D.Check(D.Frame^+12)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 752;
    D.Enter(9,D.Frame^);
    Exit;
  B752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(757); goto B757 end else begin D.Step(756); goto B756 end;
  B756:
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(771); goto B771 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := 25;
    D.Words[D.Check(D.Frame^+18)] := 128;
    begin D.Step(779); goto B779 end;
  B771:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := 29;
    D.Words[D.Check(D.Frame^+18)] := 136;
    begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(794); goto B794 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+16)] := v3;
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 134;
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v5)+1)] := 84;
    v6 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v6)+8)] := 135;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(RolDWord(Cardinal(v7),v8 and 31));
    D.Words[D.Check(D.Frame^+17)] := v9;
    v10 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+19)] := v10;
    D.Words[D.Check(Int64(v10)+8)] := 133;
    v11 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v11)+2)] := 0;
    v12 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v12)+2)] := 0;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v13)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(D.Frame^+17)];
    v17 := SarLongInt(v16,8 and 31);
    v18 := D.Check(Int64(v17)+128);
    D.Words[D.Check(Int64(v15)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v19)+8)] := 135;
    v20 := D.Words[D.Global(13)];
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Check(Int64(v20)+0)] := v22;
    v23 := D.Words[D.Global(10)];
    v24 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v23)+0)] := v24;
    v25 := D.Check(D.Frame^+10);
    v26 := D.Words[D.Check(D.Frame^+16)];
    Dec(D.Words[D.Check(v25)],v26);
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(891); goto B891 end end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Argument();
    if v1=0 then begin D.Step(879); goto B879 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (191);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v5 > 1);
    if v6=0 then begin D.Step(912); goto B912 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Global(13)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(918); goto B918 end end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Argument();
    if v1=0 then begin D.Step(925); goto B925 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(7)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := D.Words[D.Check(Int64(v2)+0)];
    v6 := D.Words[D.Check(Int64(v2)+0)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 or (v7);
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v4 or (v9);
    v11 := LongInt(RolDWord(Cardinal(v10),8 and 31));
    v12 := v3 or (v11);
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := Ord(v14 = v15);
    if v16=0 then begin D.Step(931); goto B931 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(877); goto B877 end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(976); goto B976 end else begin D.Step(975); goto B975 end;
  B975:
    D.ReturnFrame();
    Exit;
  B976:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(757); goto B757 end else begin D.Step(986); goto B986 end;
  B986:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 994;
    D.Enter(9,D.Frame^);
    Exit;
  B994:
    begin D.Step(757); goto B757 end;
  end;
  procedure Routine11;
  label B996, B1003, B1006;
  var v1: LongInt;
  begin
    case PC of
      996: goto B996;
      1003: goto B1003;
      1006: goto B1006;
    else D.Trap('invalid continuation') end;
  B996:
    D.Reserve(1);
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 208;
    PC := 1003;
    D.Enter(7,D.Frame^);
    Exit;
  B1003:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1006;
    D.Enter(8,D.Frame^);
    Exit;
  B1006:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1007, B1013, B1021, B1040, B1042, B1052, B1064, B1066, B1077, B1094, B1097;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1007: goto B1007;
      1013: goto B1013;
      1021: goto B1021;
      1040: goto B1040;
      1042: goto B1042;
      1052: goto B1052;
      1064: goto B1064;
      1066: goto B1066;
      1077: goto B1077;
      1094: goto B1094;
      1097: goto B1097;
    else D.Trap('invalid continuation') end;
  B1007:
    D.Reserve(2);
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    PC := 1013;
    D.Enter(7,D.Frame^);
    Exit;
  B1013:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (5);
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(16)] := 0;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+0)] := 24;
    PC := 1040;
    D.Enter(7,D.Frame^);
    Exit;
  B1040:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1052); goto B1052 end;
  B1052:
    D.Words[D.Global(16)] := 79;
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    PC := 1064;
    D.Enter(7,D.Frame^);
    Exit;
  B1064:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (5);
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Global(16)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := SarLongInt(v6,2 and 31);
    v8 := Ord(v2 < v7);
    if v8=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1094); goto B1094 end;
  B1094:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B1097:
    D.ResultWord(80);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1100, B1228, B1235, B1241, B1243, B1247, B1253, B1255, B1259, B1266, B1267, B1293, B1299, B1300, B1309, B1317, B1323, B1332, B1337, B1343, B1347;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1100: goto B1100;
      1228: goto B1228;
      1235: goto B1235;
      1241: goto B1241;
      1243: goto B1243;
      1247: goto B1247;
      1253: goto B1253;
      1255: goto B1255;
      1259: goto B1259;
      1266: goto B1266;
      1267: goto B1267;
      1293: goto B1293;
      1299: goto B1299;
      1300: goto B1300;
      1309: goto B1309;
      1317: goto B1317;
      1323: goto B1323;
      1332: goto B1332;
      1337: goto B1337;
      1343: goto B1343;
      1347: goto B1347;
    else D.Trap('invalid continuation') end;
  B1100:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(4)] := 10;
    D.Words[D.Global(5)] := 2;
    D.Words[D.Global(6)] := 5;
    D.Words[D.Global(8)] := 0;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(RolDWord(Cardinal(1),v2 and 31));
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(15)] := 8650752;
    D.Words[D.Global(10)] := 8650768;
    D.Words[D.Global(12)] := 8650769;
    D.Words[D.Global(13)] := 8650770;
    D.Words[D.Global(14)] := 8650771;
    D.Words[D.Global(11)] := 8650772;
    D.Words[D.Global(9)] := 8716288;
    v4 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(Int64(v4)+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+7)] := 255;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+7)] := 191;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+4)] := 0;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+5)] := 255;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+5)] := 191;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+8)] := 132;
    v14 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v14)+0)] := 1;
    v15 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v15)+0)] := 0;
    v16 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v16)+0)] := 208;
    D.Words[D.Global(16)] := 0;
    v17 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v17)+0)] := 16;
    v18 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v18)+0)] := 17;
    v19 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v19)+0)] := 25;
    v20 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v20)+0)] := 209;
    v21 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v21;
    begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1241); goto B1241 end end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (129);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1255); goto B1255 end;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1255;
    D.Enter(8,D.Frame^);
    Exit;
  B1255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1266:
    PC := 1267;
    D.Enter(12,D.Frame^);
    Exit;
  B1267:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Token(0,10);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Token(0,11);
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Global(6);
    v8 := D.Global(5);
    v9 := D.Global(4);
    v10 := D.Global(8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1293;
    D.Enter(6,D.Frame^);
    Exit;
  B1293:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1299); goto B1299 end;
  B1299:
    D.ReturnFrame();
    Exit;
  B1300:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1337); goto B1337 end else begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Pool()+124;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1317;
    D.Enter(3,D.Frame^);
    Exit;
  B1317:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 50000;
    begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1347); goto B1347 end end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 80);
    D.ResultWord(v2);
    begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1350, B1360, B1370, B1372, B1374, B1384, B1394, B1396, B1398;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1350: goto B1350;
      1360: goto B1360;
      1370: goto B1370;
      1372: goto B1372;
      1374: goto B1374;
      1384: goto B1384;
      1394: goto B1394;
      1396: goto B1396;
      1398: goto B1398;
    else D.Trap('invalid continuation') end;
  B1350:
    D.Reserve(1);
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 >= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1372); goto B1372 end end else begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := -2113929216;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 >= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1396); goto B1396 end end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1398); goto B1398 end;
  B1398:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1399, B1440, B1445, B1452, B1490, B1498, B1503, B1505, B1541, B1546, B1553, B1557, B1565, B1570, B1574, B1575, B1595, B1603, B1609, B1619;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1399: goto B1399;
      1440: goto B1440;
      1445: goto B1445;
      1452: goto B1452;
      1490: goto B1490;
      1498: goto B1498;
      1503: goto B1503;
      1505: goto B1505;
      1541: goto B1541;
      1546: goto B1546;
      1553: goto B1553;
      1557: goto B1557;
      1565: goto B1565;
      1570: goto B1570;
      1574: goto B1574;
      1575: goto B1575;
      1595: goto B1595;
      1603: goto B1603;
      1609: goto B1609;
      1619: goto B1619;
    else D.Trap('invalid continuation') end;
  B1399:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (511));
    v3 := SarLongInt(v2,9 and 31);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := D.Words[D.Global(20)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Global(18)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Global(19)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v9,v10,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Global(19)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Global(18)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v15,v16,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+0)] := 0;
    begin D.Step(1440); goto B1440 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1619); goto B1619 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(26)] := v1;
    D.Words[D.Global(27)] := 8;
    D.Words[D.Global(28)] := 0;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Cardinal(v5) shl (16 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+0)] := v7;
    v8 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Global(23)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(RolDWord(Cardinal(v10),8 and 31));
    v12 := -2080374776 or (v11);
    D.Words[D.Check(Int64(v9)+0)] := v12;
    begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1503); goto B1503 end end else begin D.Step(1498); goto B1498 end;
  B1498:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    D.ResultWord(v3);
    begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(28)];
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(9437184) + (v3));
    D.ForwardWords(v1,v4,128);
    v5 := D.Global(26);
    Inc(D.Words[D.Check(v5)],128);
    v6 := D.Global(27);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(28)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := KronosDivide(v8,7,kdMod);
    D.Words[D.Global(28)] := v9;
    v10 := D.Words[D.Global(21)];
    v11 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (128);
    if v3=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],8);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],8);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1024);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1595); goto B1595 end;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1440); goto B1440 end;
  B1619:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1620, B1679, B1689, B1691, B1693, B1697, B1702, B1720, B1725, B1748, B1758, B1760, B1762, B1766, B1771, B1796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1620: goto B1620;
      1679: goto B1679;
      1689: goto B1689;
      1691: goto B1691;
      1693: goto B1693;
      1697: goto B1697;
      1702: goto B1702;
      1720: goto B1720;
      1725: goto B1725;
      1748: goto B1748;
      1758: goto B1758;
      1760: goto B1760;
      1762: goto B1762;
      1766: goto B1766;
      1771: goto B1771;
      1796: goto B1796;
    else D.Trap('invalid continuation') end;
  B1620:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(18)] := 16;
    D.Words[D.Global(19)] := 6;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(21)] := 9438198;
    D.Words[D.Global(22)] := 9438199;
    D.Words[D.Global(23)] := 9438207;
    D.Words[D.Global(24)] := 9438206;
    D.Words[D.Global(25)] := 9438205;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 >= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1691); goto B1691 end end else begin D.Step(1689); goto B1689 end;
  B1689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1693); goto B1693 end;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1702:
    D.Words[D.Check(D.Frame^+6)] := 9438203;
    D.Words[D.Check(Int64(9438203)+0)] := 33624063;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1725:
    D.Words[D.Check(D.Frame^+6)] := 9438202;
    D.Words[D.Check(Int64(9438202)+0)] := 33624063;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v2)+0)] := -2130706432;
    begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 >= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1760); goto B1760 end end else begin D.Step(1758); goto B1758 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1760); goto B1760 end;
  B1760:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1771:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Token(0,15);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Token(0,14);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Check(D.Frame^+5);
    v6 := D.Global(18);
    v7 := D.Global(19);
    v8 := D.Check(D.Frame^+5);
    v9 := D.Global(20);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1796;
    D.Enter(6,D.Frame^);
    Exit;
  B1796:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1799;
  begin
    case PC of
      1799: goto B1799;
    else D.Trap('invalid continuation') end;
  B1799:
    D.Reserve(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1802;
  begin
    case PC of
      1802: goto B1802;
    else D.Trap('invalid continuation') end;
  B1802:
    D.SaveValues();
    D.Reserve(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1806;
  var v1: LongInt;
  begin
    case PC of
      1806: goto B1806;
    else D.Trap('invalid continuation') end;
  B1806:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1810;
  var v1, v2: LongInt;
  begin
    case PC of
      1810: goto B1810;
    else D.Trap('invalid continuation') end;
  B1810:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1815;
  begin
    case PC of
      1815: goto B1815;
    else D.Trap('invalid continuation') end;
  B1815:
    D.SaveValues();
    D.Reserve(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1819;
  begin
    case PC of
      1819: goto B1819;
    else D.Trap('invalid continuation') end;
  B1819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1820;
  var v1: LongInt;
  begin
    case PC of
      1820: goto B1820;
    else D.Trap('invalid continuation') end;
  B1820:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1824, B1828, B1839, B1844, B1847, B1849, B1850, B1858, B1862, B1873;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1824: goto B1824;
      1828: goto B1828;
      1839: goto B1839;
      1844: goto B1844;
      1847: goto B1847;
      1849: goto B1849;
      1850: goto B1850;
      1858: goto B1858;
      1862: goto B1862;
      1873: goto B1873;
    else D.Trap('invalid continuation') end;
  B1824:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 32;
    begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(34)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1839;
    D.IndirectCall();
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1847); goto B1847 end end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1849); goto B1849 end;
  B1849:
    D.ReturnFrame();
    Exit;
  B1850:
    v1 := D.Pool()+55;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1858;
    D.Enter(3,D.Frame^);
    Exit;
  B1858:
    v1 := D.Words[D.Global(35)];
    D.Store(v1);
    PC := 1862;
    D.IndirectCall();
    Exit;
  B1862:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+2;
    D.ResultWord(546);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1873;
    D.Enter(3,D.Frame^);
    Exit;
  B1873:
    begin D.Step(1828); goto B1828 end;
  end;
  procedure Routine25;
  label B1875, B1896, B1914, B1939;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1875: goto B1875;
      1896: goto B1896;
      1914: goto B1914;
      1939: goto B1939;
    else D.Trap('invalid continuation') end;
  B1875:
    D.Reserve(1);
    v1 := D.Reserve(0);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(65536) - (v2));
    D.ForwardWords(v1,0,v3);
    D.Words[D.Check(D.Frame^+4)] := 65536;
    begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 305419896;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 305419896);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1914); goto B1914 end;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,0,65536);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65536));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 1048576);
    if v4=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1943, B1961, B1964, B1972, B1973, B2006, B2014, B2015, B2022, B2027, B2035, B2036, B2042, B2048, B2056, B2057, B2067, B2070, B2078, B2079, B2098, B2103, B2108, B2116, B2117, B2122, B2130, B2131, B2140, B2143, B2151, B2152, B2154, B2177, B2182;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1943: goto B1943;
      1961: goto B1961;
      1964: goto B1964;
      1972: goto B1972;
      1973: goto B1973;
      2006: goto B2006;
      2014: goto B2014;
      2015: goto B2015;
      2022: goto B2022;
      2027: goto B2027;
      2035: goto B2035;
      2036: goto B2036;
      2042: goto B2042;
      2048: goto B2048;
      2056: goto B2056;
      2057: goto B2057;
      2067: goto B2067;
      2070: goto B2070;
      2078: goto B2078;
      2079: goto B2079;
      2098: goto B2098;
      2103: goto B2103;
      2108: goto B2108;
      2116: goto B2116;
      2117: goto B2117;
      2122: goto B2122;
      2130: goto B2130;
      2131: goto B2131;
      2140: goto B2140;
      2143: goto B2143;
      2151: goto B2151;
      2152: goto B2152;
      2154: goto B2154;
      2177: goto B2177;
      2182: goto B2182;
    else D.Trap('invalid continuation') end;
  B1943:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := 15360;
    D.Words[D.Check(D.Frame^+9)] := 14336;
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(14336);
    D.ResultWord(2);
    D.ResultWord(128);
    D.ResultWord(v1);
    PC := 1961;
    D.Enter(24,D.Frame^);
    Exit;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1973); goto B1973 end else begin D.Step(1964); goto B1964 end;
  B1964:
    v1 := D.Pool()+55;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1972;
    D.Enter(3,D.Frame^);
    Exit;
  B1972:
    D.Finished^ := True;
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (9));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (8));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <= 0);
    if v13=0 then begin D.Step(2015); goto B2015 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Pool()+96;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2014;
    D.Enter(3,D.Frame^);
    Exit;
  B2014:
    D.Finished^ := True;
    Exit;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2042); goto B2042 end else begin D.Step(2022); goto B2022 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Pool()+110;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2035;
    D.Enter(3,D.Frame^);
    Exit;
  B2035:
    D.Finished^ := True;
    Exit;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(2079); goto B2079 end;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(2057); goto B2057 end else begin D.Step(2048); goto B2048 end;
  B2048:
    v1 := D.Pool()+110;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2056;
    D.Enter(3,D.Frame^);
    Exit;
  B2056:
    D.Finished^ := True;
    Exit;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4096);
    D.ResultWord(v4);
    PC := 2067;
    D.Enter(24,D.Frame^);
    Exit;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Pool()+55;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2078;
    D.Enter(3,D.Frame^);
    Exit;
  B2078:
    D.Finished^ := True;
    Exit;
  B2079:
    D.Words[D.Check(D.Frame^+6)] := 16384;
    v1 := D.Words[D.Global(36)];
    v2 := LongInt(Int64(v1) - (1024));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(37)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2108); goto B2108 end;
  B2108:
    v1 := D.Pool()+82;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2116;
    D.Enter(3,D.Frame^);
    Exit;
  B2116:
    D.Finished^ := True;
    Exit;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2122); goto B2122 end;
  B2122:
    v1 := D.Pool()+110;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 2130;
    D.Enter(3,D.Frame^);
    Exit;
  B2130:
    D.Finished^ := True;
    Exit;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(v3);
    PC := 2140;
    D.Enter(24,D.Frame^);
    Exit;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Pool()+55;
    D.ResultWord(786);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2151;
    D.Enter(3,D.Frame^);
    Exit;
  B2151:
    D.Finished^ := True;
    Exit;
  B2152:
    begin D.Step(2098); goto B2098 end;
  B2154:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Global(37);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 2177;
    D.Enter(4,D.Frame^);
    Exit;
  B2177:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2098); goto B2098 end;
  B2182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2183, B2187, B2191, B2299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      2183: goto B2183;
      2187: goto B2187;
      2191: goto B2191;
      2299: goto B2299;
    else D.Trap('invalid continuation') end;
  B2183:
    D.Reserve(2);
    PC := 2187;
    D.Enter(25,D.Frame^);
    Exit;
  B2187:
    v1 := D.Argument();
    D.Words[D.Global(36)] := v1;
    PC := 2191;
    D.Enter(26,D.Frame^);
    Exit;
  B2191:
    D.Words[D.Check(D.Frame^+5)] := 16520;
    v1 := D.Words[D.Global(36)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    v2 := D.Words[D.Global(36)];
    v3 := LongInt(Int64(v2) - (256));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(36)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Check(Int64(v14)+20);
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+6)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v19) + (9));
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v24)+0)] := 5;
    v25 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v28)+0)] := 1;
    v29 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v32)+0)] := 16384;
    v33 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v34)+0)] := v35;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(D.Frame^+5)] := v38;
    D.Words[D.Check(Int64(v38)+0)] := 8488384;
    v39 := D.Check(D.Frame^+4);
    D.ResultWord(v39);
    D.ResultWord(v39);
    PC := 2299;
    D.TransferProcess();
    Exit;
  B2299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2300, B2312, B2313, B2316, B2317, B2323, B2326, B2331, B2339, B2351, B2357, B2361, B2366, B2374, B2386, B2393, B2397, B2402, B2410, B2422, B2429, B2433, B2438, B2446, B2458, B2474;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2300: goto B2300;
      2312: goto B2312;
      2313: goto B2313;
      2316: goto B2316;
      2317: goto B2317;
      2323: goto B2323;
      2326: goto B2326;
      2331: goto B2331;
      2339: goto B2339;
      2351: goto B2351;
      2357: goto B2357;
      2361: goto B2361;
      2366: goto B2366;
      2374: goto B2374;
      2386: goto B2386;
      2393: goto B2393;
      2397: goto B2397;
      2402: goto B2402;
      2410: goto B2410;
      2422: goto B2422;
      2429: goto B2429;
      2433: goto B2433;
      2438: goto B2438;
      2446: goto B2446;
      2458: goto B2458;
      2474: goto B2474;
    else D.Trap('invalid continuation') end;
  B2300:
    D.Words[D.Global(2)] := 20000;
    D.Words[D.Global(3)] := 12288;
    D.ResultWord(546);
    PC := 2312;
    D.Enter(2,D.Frame^);
    Exit;
  B2312:
    PC := 2313;
    D.Enter(1,D.Frame^);
    Exit;
  B2313:
    D.Words[D.Global(38)] := 0;
    begin D.Step(2316); goto B2316 end;
  B2316:
    PC := 2317;
    D.Enter(5,D.Frame^);
    Exit;
  B2317:
    v1 := D.Words[D.Global(38)];
    v2 := Ord(0 = v1);
    if v2=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Global(39);
    D.ResultWord(v1);
    PC := 2326;
    D.Enter(13,D.Frame^);
    Exit;
  B2326:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Pool()+3;
    D.ResultWord(546);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2339;
    D.Enter(3,D.Frame^);
    Exit;
  B2339:
    v1 := D.Token(0,10);
    D.Words[D.Global(34)] := v1;
    v2 := D.Token(0,11);
    D.Words[D.Global(35)] := v2;
    PC := 2351;
    D.Enter(27,D.Frame^);
    Exit;
  B2351:
    v1 := D.Words[D.Global(38)];
    v2 := Ord(1 = v1);
    if v2=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Global(39);
    D.ResultWord(v1);
    PC := 2361;
    D.Enter(16,D.Frame^);
    Exit;
  B2361:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Pool()+16;
    D.ResultWord(546);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2374;
    D.Enter(3,D.Frame^);
    Exit;
  B2374:
    v1 := D.Token(0,15);
    D.Words[D.Global(34)] := v1;
    v2 := D.Token(0,14);
    D.Words[D.Global(35)] := v2;
    PC := 2386;
    D.Enter(27,D.Frame^);
    Exit;
  B2386:
    v1 := -(1);
    v2 := D.Words[D.Global(38)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Global(39);
    D.ResultWord(v1);
    PC := 2397;
    D.Enter(19,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2402); goto B2402 end;
  B2402:
    v1 := D.Pool()+42;
    D.ResultWord(546);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2410;
    D.Enter(3,D.Frame^);
    Exit;
  B2410:
    v1 := D.Token(0,18);
    D.Words[D.Global(34)] := v1;
    v2 := D.Token(0,17);
    D.Words[D.Global(35)] := v2;
    PC := 2422;
    D.Enter(27,D.Frame^);
    Exit;
  B2422:
    v1 := -(1);
    v2 := D.Words[D.Global(38)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2458); goto B2458 end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Global(39);
    D.ResultWord(v1);
    PC := 2433;
    D.Enter(23,D.Frame^);
    Exit;
  B2433:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2458); goto B2458 end else begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Pool()+29;
    D.ResultWord(546);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2446;
    D.Enter(3,D.Frame^);
    Exit;
  B2446:
    v1 := D.Token(0,21);
    D.Words[D.Global(34)] := v1;
    v2 := D.Token(0,22);
    D.Words[D.Global(35)] := v2;
    PC := 2458;
    D.Enter(27,D.Frame^);
    Exit;
  B2458:
    v1 := D.Words[D.Global(38)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (7);
    D.Words[D.Global(38)] := v3;
    v4 := D.Pool()+68;
    D.ResultWord(786);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 2474;
    D.Enter(3,D.Frame^);
    Exit;
  B2474:
    begin D.Step(2316); goto B2316 end;
  end;
begin
  case PC of
    112..112: Routine1;
    132..250: Routine2;
    251..320: Routine3;
    321..321: Routine4;
    348..389: Routine5;
    417..526: Routine6;
    527..527: Routine7;
    528..569: Routine8;
    579..700: Routine9;
    710..994: Routine10;
    996..1006: Routine11;
    1007..1097: Routine12;
    1100..1347: Routine13;
    1350..1398: Routine14;
    1399..1619: Routine15;
    1620..1796: Routine16;
    1799..1799: Routine17;
    1802..1802: Routine18;
    1806..1806: Routine19;
    1810..1810: Routine20;
    1815..1815: Routine21;
    1819..1819: Routine22;
    1820..1820: Routine23;
    1824..1873: Routine24;
    1875..1939: Routine25;
    1943..2182: Routine26;
    2183..2299: Routine27;
    2300..2474: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

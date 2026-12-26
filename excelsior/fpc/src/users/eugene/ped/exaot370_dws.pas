unit ExAot370_DWS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/DWS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init370(var Image: TCodeModule);
procedure Run370(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init370(var Image: TCodeModule);
  const DataBytes: array[0..199] of Byte = (
    68,87,83,0,133,7,0,0,192,7,0,0,192,7,0,0,192,7,0,0,180,7,0,0,192,8,0,0,137,0,0,0,
    152,0,0,0,166,0,0,0,184,0,0,0,204,0,0,0,222,0,0,0,1,1,0,0,33,1,0,0,121,8,0,0,
    25,2,0,0,114,7,0,0,193,7,0,0,40,8,0,0,136,0,0,0,241,0,0,0,16,1,0,0,48,1,0,0,
    65,1,0,0,118,2,0,0,210,2,0,0,223,2,0,0,236,2,0,0,205,5,0,0,229,5,0,0,41,6,0,0,
    61,6,0,0,79,6,0,0,141,6,0,0,195,6,0,0,212,6,0,0,255,6,0,0,37,7,0,0,75,7,0,0,
    24,0,0,0,30,0,0,0,21,0,0,0,44,1,0,0,20,0,0,0,44,1,0,0,6,0,0,0,32,0,0,0,
    4,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'DWS'; Path := Name+'.pas';
    Pool := 6; Procs := 34; Code := Procs;
    Multi := 5; Extra := 668;
    Globals := 38; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 375;
    Imports[2].Target := 380;
    Imports[3].Target := 384;
    Imports[4].Target := 383;
    Imports[5].Target := 393;
    Imports[6].Target := 389;
    Imports[7].Target := 55;
    Imports[8].Target := 387;
  end end;

procedure Run370(var PC: Integer; const D: TDirectContext);
  procedure Routine14;
  label B136;
  begin
    case PC of
      136: goto B136;
    else D.Trap('invalid continuation') end;
  B136:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B137;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      137: goto B137;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B152;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      152: goto B152;
    else D.Trap('invalid continuation') end;
  B152:
    D.SaveValues();
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B166;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B166:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (2));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,2 and 31);
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,2 and 31);
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B184;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      184: goto B184;
    else D.Trap('invalid continuation') end;
  B184:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (3));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := SarLongInt(v7,2 and 31);
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := SarLongInt(v10,2 and 31);
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+(v11))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B204;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B204:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (4));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,2 and 31);
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,2 and 31);
    v11 := LongInt(Int64(v8) + (v10));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B222:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (5));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(2) + (v7));
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Bytes[D.ByteIndex(v11,v12)];
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B241;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      241: goto B241;
    else D.Trap('invalid continuation') end;
  B241:
    D.SaveValues();
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(2) + (v4));
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B257;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B257:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B272;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      272: goto B272;
    else D.Trap('invalid continuation') end;
  B272:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (9));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B289:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (7));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B304;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      304: goto B304;
    else D.Trap('invalid continuation') end;
  B304:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v4) + (10));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B321, B331, B332, B339, B342, B368, B375, B390, B399, B420, B433, B442, B451, B473, B488, B495, B510, B525, B534;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      321: goto B321;
      331: goto B331;
      332: goto B332;
      339: goto B339;
      342: goto B342;
      368: goto B368;
      375: goto B375;
      390: goto B390;
      399: goto B399;
      420: goto B420;
      433: goto B433;
      442: goto B442;
      451: goto B451;
      473: goto B473;
      488: goto B488;
      495: goto B495;
      510: goto B510;
      525: goto B525;
      534: goto B534;
    else D.Trap('invalid continuation') end;
  B321:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Global(7)];
    if v2=0 then begin D.Step(332); goto B332 end else begin D.Step(331); goto B331 end;
  B331:
    PC := 332;
    D.Enter(10,D.Frame^);
    Exit;
  B332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(342); goto B342 end else begin D.Step(339); goto B339 end;
  B339:
    D.Trap('TRAP 72');
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := KronosDivide(v2,24,kdDiv);
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(2)] := v4;
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Global(8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := KronosDivide(v8,24,kdDiv);
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Global(3)] := v10;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 5;
    begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 375;
    D.Invoke(D.Target(4),1);
    Exit;
  B375:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(3)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(442); goto B442 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 399;
    D.Invoke(D.Target(4),1);
    Exit;
  B399:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Check(D.Frame^+9);
    v7 := D.Words[D.Global(8)];
    Inc(D.Words[D.Check(v6)],v7);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v8 := D.Words[D.Global(8)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(433); goto B433 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(420); goto B420 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(390); goto B390 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(368); goto B368 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) - (1));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(v6) - (1));
    v8 := SarLongInt(v7,2 and 31);
    D.Words[D.Global(9)] := v8;
    v9 := D.Global(5);
    v10 := D.Words[D.Global(9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 473;
    D.Invoke(D.Target(4),1);
    Exit;
  B473:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(534); goto B534 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 495;
    D.Invoke(D.Target(4),1);
    Exit;
  B495:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(10)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(525); goto B525 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(510); goto B510 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(488); goto B488 end else begin D.Step(534); goto B534 end;
  B534:
    D.Words[D.Global(7)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B537, B543, B544, B557, B564, B573, B579, B583, B594, B603, B612, B619, B628, B629;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      537: goto B537;
      543: goto B543;
      544: goto B544;
      557: goto B557;
      564: goto B564;
      573: goto B573;
      579: goto B579;
      583: goto B583;
      594: goto B594;
      603: goto B603;
      612: goto B612;
      619: goto B619;
      628: goto B628;
      629: goto B629;
    else D.Trap('invalid continuation') end;
  B537:
    D.Reserve(4);
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(544); goto B544 end else begin D.Step(543); goto B543 end;
  B543:
    D.ReturnFrame();
    Exit;
  B544:
    D.Words[D.Global(7)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(573); goto B573 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 564;
    D.Invoke(D.Target(4),2);
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(557); goto B557 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 579;
    D.Invoke(D.Target(4),2);
    Exit;
  B579:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 5;
    begin D.Step(583); goto B583 end;
  B583:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(612); goto B612 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 603;
    D.Invoke(D.Target(4),2);
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(594); goto B594 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 619;
    D.Invoke(D.Target(4),2);
    Exit;
  B619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(583); goto B583 end else begin D.Step(628); goto B628 end;
  B628:
    PC := 629;
    D.Enter(14,D.Frame^);
    Exit;
  B629:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B630, B638, B649, B675, B684, B695, B721;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      630: goto B630;
      638: goto B638;
      649: goto B649;
      675: goto B675;
      684: goto B684;
      695: goto B695;
      721: goto B721;
    else D.Trap('invalid continuation') end;
  B630:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(638); goto B638 end;
  B638:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(675); goto B675 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(8)];
    v10 := LongInt(Int64(v9) - (1));
    D.ForwardWords(v7,v8,v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(649); goto B649 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(638); goto B638 end else begin D.Step(684); goto B684 end;
  B684:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(721); goto B721 end else begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := D.Words[D.Global(10)];
    v12 := LongInt(Int64(v11) - (1));
    D.ForwardWords(v7,v10,v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(695); goto B695 end else begin D.Step(721); goto B721 end;
  B721:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B722, B731, B733;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      722: goto B722;
      731: goto B731;
      733: goto B733;
    else D.Trap('invalid continuation') end;
  B722:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(733); goto B733 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B735, B744, B746;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      735: goto B735;
      744: goto B744;
      746: goto B746;
    else D.Trap('invalid continuation') end;
  B735:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(746); goto B746 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B748, B795, B803, B811, B819, B828, B833, B835, B843, B848, B851, B858, B899, B901, B906, B908, B913, B917, B922, B926, B937, B946, B955, B965, B972, B978, B985, B991, B1001, B1003, B1013, B1033, B1039, B1046, B1052, B1059, B1065, B1075, B1085, B1086, B1127, B1129, B1134, B1136, B1141, B1145, B1150, B1154, B1164, B1173, B1182, B1192, B1199, B1205, B1212, B1218, B1228, B1230, B1240, B1260, B1266, B1273, B1279, B1286, B1292, B1302, B1312, B1313, B1319, B1333, B1345, B1359, B1375, B1385, B1405, B1411, B1417, B1425, B1430, B1435, B1440, B1445, B1452, B1464, B1474, B1484;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      748: goto B748;
      795: goto B795;
      803: goto B803;
      811: goto B811;
      819: goto B819;
      828: goto B828;
      833: goto B833;
      835: goto B835;
      843: goto B843;
      848: goto B848;
      851: goto B851;
      858: goto B858;
      899: goto B899;
      901: goto B901;
      906: goto B906;
      908: goto B908;
      913: goto B913;
      917: goto B917;
      922: goto B922;
      926: goto B926;
      937: goto B937;
      946: goto B946;
      955: goto B955;
      965: goto B965;
      972: goto B972;
      978: goto B978;
      985: goto B985;
      991: goto B991;
      1001: goto B1001;
      1003: goto B1003;
      1013: goto B1013;
      1033: goto B1033;
      1039: goto B1039;
      1046: goto B1046;
      1052: goto B1052;
      1059: goto B1059;
      1065: goto B1065;
      1075: goto B1075;
      1085: goto B1085;
      1086: goto B1086;
      1127: goto B1127;
      1129: goto B1129;
      1134: goto B1134;
      1136: goto B1136;
      1141: goto B1141;
      1145: goto B1145;
      1150: goto B1150;
      1154: goto B1154;
      1164: goto B1164;
      1173: goto B1173;
      1182: goto B1182;
      1192: goto B1192;
      1199: goto B1199;
      1205: goto B1205;
      1212: goto B1212;
      1218: goto B1218;
      1228: goto B1228;
      1230: goto B1230;
      1240: goto B1240;
      1260: goto B1260;
      1266: goto B1266;
      1273: goto B1273;
      1279: goto B1279;
      1286: goto B1286;
      1292: goto B1292;
      1302: goto B1302;
      1312: goto B1312;
      1313: goto B1313;
      1319: goto B1319;
      1333: goto B1333;
      1345: goto B1345;
      1359: goto B1359;
      1375: goto B1375;
      1385: goto B1385;
      1405: goto B1405;
      1411: goto B1411;
      1417: goto B1417;
      1425: goto B1425;
      1430: goto B1430;
      1435: goto B1435;
      1440: goto B1440;
      1445: goto B1445;
      1452: goto B1452;
      1464: goto B1464;
      1474: goto B1474;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B748:
    D.SaveValues();
    D.Reserve(19);
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := D.ExternalWord(D.Target(3),4);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+19)] := v9;
    v10 := D.ExternalWord(D.Target(3),5);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+20)] := v12;
    v13 := D.ExternalWord(D.Target(3),6);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := LongInt(Int64(v15) * (v15));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 795;
    D.Enter(20,D.Frame^);
    Exit;
  B795:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 803;
    D.Enter(21,D.Frame^);
    Exit;
  B803:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 811;
    D.Enter(20,D.Frame^);
    Exit;
  B811:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 819;
    D.Enter(21,D.Frame^);
    Exit;
  B819:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(833); goto B833 end end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(848); goto B848 end end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1313); goto B1313 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1313); goto B1313 end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1086); goto B1086 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+23)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12)+23);
    v14 := KronosDivide(v13,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+24)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := KronosDivide(v17,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(901); goto B901 end else begin D.Step(899); goto B899 end;
  B899:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(908); goto B908 end else begin D.Step(906); goto B906 end;
  B906:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(917); goto B917 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(926); goto B926 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1312); goto B1312 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1003); goto B1003 end else begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1003); goto B1003 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1075); goto B1075 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(978); goto B978 end else begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 978;
    D.IndirectCall();
    Exit;
  B978:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(991); goto B991 end else begin D.Step(985); goto B985 end;
  B985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 991;
    D.IndirectCall();
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(965); goto B965 end else begin D.Step(1001); goto B1001 end;
  B1001:
    begin D.Step(1075); goto B1075 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1075); goto B1075 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1033;
    D.Invoke(D.Target(6),13);
    Exit;
  B1033:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1052); goto B1052 end else begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1052;
    D.IndirectCall();
    Exit;
  B1052:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1065;
    D.IndirectCall();
    Exit;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(937); goto B937 end else begin D.Step(1085); goto B1085 end;
  B1085:
    D.ReturnFrame();
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12)+23);
    v14 := KronosDivide(v13,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := KronosDivide(v17,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1182); goto B1182 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1192); goto B1192 end;
  B1192:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1205;
    D.IndirectCall();
    Exit;
  B1205:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1218;
    D.IndirectCall();
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1228); goto B1228 end;
  B1228:
    begin D.Step(1302); goto B1302 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1240); goto B1240 end;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1260;
    D.Invoke(D.Target(6),13);
    Exit;
  B1260:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1279;
    D.IndirectCall();
    Exit;
  B1279:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1292;
    D.IndirectCall();
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1240); goto B1240 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1312); goto B1312 end;
  B1312:
    D.ReturnFrame();
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1319;
    D.Enter(20,D.Frame^);
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1333;
    D.Enter(21,D.Frame^);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1345;
    D.Enter(20,D.Frame^);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1359;
    D.Enter(21,D.Frame^);
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+25)] := v6;
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1405;
    D.Invoke(D.Target(6),13);
    Exit;
  B1405:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1411); goto B1411 end;
  B1411:
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+27)] := 1;
    begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1440); goto B1440 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1452;
    D.IndirectCall();
    Exit;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1484); goto B1484 end;
  B1484:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1485, B1491, B1497, B1503, B1506, B1508;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1485: goto B1485;
      1491: goto B1491;
      1497: goto B1497;
      1503: goto B1503;
      1506: goto B1506;
      1508: goto B1508;
    else D.Trap('invalid continuation') end;
  B1485:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1491;
    D.Invoke(D.Target(3),1);
    Exit;
  B1491:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1508); goto B1508 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1503;
    D.Enter(22,D.Frame^);
    Exit;
  B1503:
    PC := 1506;
    D.Invoke(D.Target(3),2);
    Exit;
  B1506:
    begin D.Step(1491); goto B1491 end;
  B1508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1509, B1518, B1524, B1531, B1550, B1555, B1560, B1565, B1571, B1574, B1576;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1509: goto B1509;
      1518: goto B1518;
      1524: goto B1524;
      1531: goto B1531;
      1550: goto B1550;
      1555: goto B1555;
      1560: goto B1560;
      1565: goto B1565;
      1571: goto B1571;
      1574: goto B1574;
      1576: goto B1576;
    else D.Trap('invalid continuation') end;
  B1509:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1518;
    D.Invoke(D.Target(3),1);
    Exit;
  B1518:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := KronosDivide(v1,24,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(3),4);
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1560); goto B1560 end;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1571;
    D.IndirectCall();
    Exit;
  B1571:
    PC := 1574;
    D.Invoke(D.Target(3),2);
    Exit;
  B1574:
    begin D.Step(1518); goto B1518 end;
  B1576:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1577, B1588, B1596;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1577: goto B1577;
      1588: goto B1588;
      1596: goto B1596;
    else D.Trap('invalid continuation') end;
  B1577:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1588;
    D.Enter(8,D.Frame^);
    Exit;
  B1588:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 or (v4);
    D.ResultWord(v6);
    PC := 1596;
    D.Enter(17,D.Frame^);
    Exit;
  B1596:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1597, B1608, B1614;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1597: goto B1597;
      1608: goto B1608;
      1614: goto B1614;
    else D.Trap('invalid continuation') end;
  B1597:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1608;
    D.Enter(8,D.Frame^);
    Exit;
  B1608:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (16);
    D.ResultWord(v3);
    PC := 1614;
    D.Enter(17,D.Frame^);
    Exit;
  B1614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1615, B1627, B1631, B1637, B1645, B1649, B1657, B1662, B1668, B1676;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1615: goto B1615;
      1627: goto B1627;
      1631: goto B1631;
      1637: goto B1637;
      1645: goto B1645;
      1649: goto B1649;
      1657: goto B1657;
      1662: goto B1662;
      1668: goto B1668;
      1676: goto B1676;
    else D.Trap('invalid continuation') end;
  B1615:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1627;
    D.Enter(8,D.Frame^);
    Exit;
  B1627:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1637;
    D.Enter(8,D.Frame^);
    Exit;
  B1637:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.ResultWord(v6);
    PC := 1645;
    D.Enter(17,D.Frame^);
    Exit;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1649;
    D.Enter(6,D.Frame^);
    Exit;
  B1649:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1657;
    D.Enter(15,D.Frame^);
    Exit;
  B1657:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1668;
    D.Enter(8,D.Frame^);
    Exit;
  B1668:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 or (v4);
    D.ResultWord(v6);
    PC := 1676;
    D.Enter(17,D.Frame^);
    Exit;
  B1676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1677, B1687, B1691, B1697, B1703, B1709, B1714, B1719, B1725, B1730;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1677: goto B1677;
      1687: goto B1687;
      1691: goto B1691;
      1697: goto B1697;
      1703: goto B1703;
      1709: goto B1709;
      1714: goto B1714;
      1719: goto B1719;
      1725: goto B1725;
      1730: goto B1730;
    else D.Trap('invalid continuation') end;
  B1677:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1687;
    D.Enter(8,D.Frame^);
    Exit;
  B1687:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1697;
    D.Enter(8,D.Frame^);
    Exit;
  B1697:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (16);
    D.ResultWord(v3);
    PC := 1703;
    D.Enter(17,D.Frame^);
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1709;
    D.Enter(7,D.Frame^);
    Exit;
  B1709:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1714;
    D.Enter(16,D.Frame^);
    Exit;
  B1714:
    v1 := D.ExternalWord(D.Target(3),9);
    if v1=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1725;
    D.Enter(8,D.Frame^);
    Exit;
  B1725:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (2);
    D.ResultWord(v3);
    PC := 1730;
    D.Enter(17,D.Frame^);
    Exit;
  B1730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1731, B1742, B1747;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1731: goto B1731;
      1742: goto B1742;
      1747: goto B1747;
    else D.Trap('invalid continuation') end;
  B1731:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1742;
    D.Enter(8,D.Frame^);
    Exit;
  B1742:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (1);
    D.ResultWord(v3);
    PC := 1747;
    D.Enter(17,D.Frame^);
    Exit;
  B1747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1748, B1760, B1764, B1770, B1778, B1782, B1790;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1748: goto B1748;
      1760: goto B1760;
      1764: goto B1764;
      1770: goto B1770;
      1778: goto B1778;
      1782: goto B1782;
      1790: goto B1790;
    else D.Trap('invalid continuation') end;
  B1748:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1760;
    D.Enter(8,D.Frame^);
    Exit;
  B1760:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1764); goto B1764 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1770;
    D.Enter(8,D.Frame^);
    Exit;
  B1770:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.ResultWord(v6);
    PC := 1778;
    D.Enter(17,D.Frame^);
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1782;
    D.Enter(6,D.Frame^);
    Exit;
  B1782:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1790;
    D.Enter(15,D.Frame^);
    Exit;
  B1790:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1791, B1801, B1805, B1811, B1817, B1823, B1828;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1791: goto B1791;
      1801: goto B1801;
      1805: goto B1805;
      1811: goto B1811;
      1817: goto B1817;
      1823: goto B1823;
      1828: goto B1828;
    else D.Trap('invalid continuation') end;
  B1791:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1801;
    D.Enter(8,D.Frame^);
    Exit;
  B1801:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1811;
    D.Enter(8,D.Frame^);
    Exit;
  B1811:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (16);
    D.ResultWord(v3);
    PC := 1817;
    D.Enter(17,D.Frame^);
    Exit;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1823;
    D.Enter(7,D.Frame^);
    Exit;
  B1823:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1828;
    D.Enter(16,D.Frame^);
    Exit;
  B1828:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1829, B1841, B1845, B1851, B1859, B1866;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1829: goto B1829;
      1841: goto B1841;
      1845: goto B1845;
      1851: goto B1851;
      1859: goto B1859;
      1866: goto B1866;
    else D.Trap('invalid continuation') end;
  B1829:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1841;
    D.Enter(8,D.Frame^);
    Exit;
  B1841:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1845); goto B1845 end;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1851;
    D.Enter(8,D.Frame^);
    Exit;
  B1851:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.ResultWord(v6);
    PC := 1859;
    D.Enter(17,D.Frame^);
    Exit;
  B1859:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1866;
    D.IndirectCall();
    Exit;
  B1866:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1867, B1878, B1886, B1890, B1905;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1867: goto B1867;
      1878: goto B1878;
      1886: goto B1886;
      1890: goto B1890;
      1905: goto B1905;
    else D.Trap('invalid continuation') end;
  B1867:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(3),9);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1878); goto B1878 end;
  B1878:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 > 299);
    if v2=0 then begin D.Step(1890); goto B1890 end else begin D.Step(1886); goto B1886 end;
  B1886:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1890:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Global(22);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1905); goto B1905 end;
  B1905:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1906, B1922, B1925, B1935, B1945, B1955, B1965, B1971, B1972, B1982, B1983, B1984;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1906: goto B1906;
      1922: goto B1922;
      1925: goto B1925;
      1935: goto B1935;
      1945: goto B1945;
      1955: goto B1955;
      1965: goto B1965;
      1971: goto B1971;
      1972: goto B1972;
      1982: goto B1982;
      1983: goto B1983;
      1984: goto B1984;
    else D.Trap('invalid continuation') end;
  B1906:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord((v5>=0) and (v5<=4));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1983); goto B1983 end else begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,25);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1935;
    D.Enter(23,D.Frame^);
    Exit;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,27);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1945;
    D.Enter(23,D.Frame^);
    Exit;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,26);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1955;
    D.Enter(23,D.Frame^);
    Exit;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,28);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1965;
    D.Enter(23,D.Frame^);
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,29);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1971;
    D.Enter(24,D.Frame^);
    Exit;
  B1971:
    D.ReturnFrame();
    Exit;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1982;
    D.Invoke(D.Target(1),5);
    Exit;
  B1982:
    D.ReturnFrame();
    Exit;
  B1983:
    v1 := D.Argument();
    begin D.Step(1984); goto B1984 end;
  B1984:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1985, B2031, B2041, B2051, B2061, B2067, B2077, B2087;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1985: goto B1985;
      2031: goto B2031;
      2041: goto B2041;
      2051: goto B2051;
      2061: goto B2061;
      2067: goto B2067;
      2077: goto B2077;
      2087: goto B2087;
    else D.Trap('invalid continuation') end;
  B1985:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(25)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Global(22)];
    D.Words[D.Global(23)] := v11;
    v12 := D.Global(25);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(18)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(19)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Token(0,25);
    v17 := D.Words[D.Global(12)];
    v18 := D.Words[D.Global(14)];
    v19 := D.Words[D.Global(16)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 2031;
    D.Enter(23,D.Frame^);
    Exit;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,30);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2041;
    D.Enter(23,D.Frame^);
    Exit;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,26);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2051;
    D.Enter(23,D.Frame^);
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,31);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2061;
    D.Enter(23,D.Frame^);
    Exit;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,33);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2067;
    D.Enter(24,D.Frame^);
    Exit;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,25);
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2077;
    D.Enter(23,D.Frame^);
    Exit;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,32);
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2087;
    D.Enter(23,D.Frame^);
    Exit;
  B2087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2088, B2103, B2121, B2126, B2135, B2139, B2166, B2168;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2088: goto B2088;
      2103: goto B2103;
      2121: goto B2121;
      2126: goto B2126;
      2135: goto B2135;
      2139: goto B2139;
      2166: goto B2166;
      2168: goto B2168;
    else D.Trap('invalid continuation') end;
  B2088:
    D.Reserve(2);
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(20)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Global(21)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 2121;
    D.Enter(8,D.Frame^);
    Exit;
  B2121:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (1);
    D.ResultWord(v3);
    PC := 2126;
    D.Enter(17,D.Frame^);
    Exit;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2103); goto B2103 end else begin D.Step(2135); goto B2135 end;
  B2135:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2139;
    D.Enter(11,D.Frame^);
    Exit;
  B2139:
    v1 := D.Global(25);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(25)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(22)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Global(23)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Global(18)] := v9;
    v10 := D.Words[D.Global(25)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2166); goto B2166 end;
  B2166:
    PC := 2168;
    D.Enter(19,D.Frame^);
    Exit;
  B2168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2169, B2236, B2239;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2169: goto B2169;
      2236: goto B2236;
      2239: goto B2239;
    else D.Trap('invalid continuation') end;
  B2169:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (8));
    D.Words[D.Global(12)] := v8;
    v9 := D.ExternalWord(D.Target(5),2);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (8));
    D.Words[D.Global(13)] := v14;
    v15 := D.ExternalWord(D.Target(5),2);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(Int64(v18)+3)];
    D.Words[D.Global(14)] := v19;
    v20 := D.ExternalWord(D.Target(5),2);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+4)];
    D.Words[D.Global(16)] := v24;
    v25 := D.ExternalWord(D.Target(5),2);
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Cardinal(v26) shl (3 and 31));
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Check(Int64(v28)+5)];
    D.Words[D.Global(15)] := v29;
    v30 := D.ExternalWord(D.Target(5),2);
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := LongInt(Cardinal(v31) shl (3 and 31));
    v33 := LongInt(Int64(v30) + (v32));
    v34 := D.Words[D.Check(Int64(v33)+6)];
    D.Words[D.Global(17)] := v34;
    v35 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v35);
    PC := 2236;
    D.Enter(18,D.Frame^);
    Exit;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2239;
    D.Enter(11,D.Frame^);
    Exit;
  B2239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2240, B2268, B2285;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2240: goto B2240;
      2268: goto B2268;
      2285: goto B2285;
    else D.Trap('invalid continuation') end;
  B2240:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(11)] := 12;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(27)] := 31;
    begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(26)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(26)] := v4;
    v5 := D.Words[D.Global(27)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2268); goto B2268 end else begin D.Step(2285); goto B2285 end;
  B2285:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    136..136: Routine14;
    137..137: Routine1;
    152..152: Routine2;
    166..166: Routine3;
    184..184: Routine4;
    204..204: Routine5;
    222..222: Routine6;
    241..241: Routine15;
    257..257: Routine7;
    272..272: Routine16;
    289..289: Routine8;
    304..304: Routine17;
    321..534: Routine18;
    537..629: Routine10;
    630..721: Routine19;
    722..733: Routine20;
    735..746: Routine21;
    748..1484: Routine22;
    1485..1508: Routine23;
    1509..1576: Routine24;
    1577..1596: Routine25;
    1597..1614: Routine26;
    1615..1676: Routine27;
    1677..1730: Routine28;
    1731..1747: Routine29;
    1748..1790: Routine30;
    1791..1828: Routine31;
    1829..1866: Routine32;
    1867..1905: Routine33;
    1906..1984: Routine11;
    1985..2087: Routine12;
    2088..2168: Routine13;
    2169..2239: Routine9;
    2240..2285: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

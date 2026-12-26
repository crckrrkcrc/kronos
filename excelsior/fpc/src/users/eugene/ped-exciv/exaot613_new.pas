unit ExAot613_new;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/new.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init613(var Image: TCodeModule);
procedure Run613(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init613(var Image: TCodeModule);
  const DataBytes: array[0..79] of Byte = (
    110,101,119,0,87,97,114,110,105,110,103,32,33,33,33,32,67,104,105,112,32,37,115,32,114,111,116,97,116,101,61,37,
    100,92,110,0,32,37,115,92,110,0,0,0,66,1,0,0,20,0,0,0,105,0,0,0,167,0,0,0,194,0,0,0,
    8,0,0,0,11,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'new'; Path := Name+'.pas';
    Pool := 11; Procs := 5; Code := Procs;
    Multi := 2; Extra := 15;
    Globals := 17; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 401;
    Imports[2].Target := 55;
    Imports[3].Target := 0;
    Imports[4].Target := 403;
    Imports[5].Target := 399;
    Imports[6].Target := 847;
  end end;

procedure Run613(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B31, B32, B42, B60, B68, B79, B80, B98, B101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      20: goto B20;
      31: goto B31;
      32: goto B32;
      42: goto B42;
      60: goto B60;
      68: goto B68;
      79: goto B79;
      80: goto B80;
      98: goto B98;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(32); goto B32 end else begin D.Step(31); goto B31 end;
  B31:
    D.ReturnFrame();
    Exit;
  B32:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(31) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(68); goto B68 end else begin D.Step(42); goto B42 end;
  B42:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 60;
    D.Invoke(D.Target(1),1);
    Exit;
  B60:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := v2 and (3);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    v5 := D.Words[D.Global(5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(80); goto B80 end else begin D.Step(79); goto B79 end;
  B79:
    D.ReturnFrame();
    Exit;
  B80:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and not (255);
    v9 := SarLongInt(v8,8 and 31);
    v10 := Ord(v4 <> v9);
    if v10=0 then begin D.Step(101); goto B101 end else begin D.Step(98); goto B98 end;
  B98:
    D.Trap('TRAP 72');
    Exit;
  B101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B105, B116, B117, B129, B146;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      105: goto B105;
      116: goto B116;
      117: goto B117;
      129: goto B129;
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B105:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(117); goto B117 end else begin D.Step(116); goto B116 end;
  B116:
    D.ReturnFrame();
    Exit;
  B117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(146); goto B146 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := v4 and (255);
    v6 := D.Take();
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Global(5);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v1)+0)];
    v7 := v6 and (255);
    v8 := D.Take();
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v1)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B167, B178, B179, B190, B191;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      167: goto B167;
      178: goto B178;
      179: goto B179;
      190: goto B190;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B167:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(179); goto B179 end else begin D.Step(178); goto B178 end;
  B178:
    D.ReturnFrame();
    Exit;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    v5 := D.Words[D.Global(5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(191); goto B191 end else begin D.Step(190); goto B190 end;
  B190:
    D.ReturnFrame();
    Exit;
  B191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B194, B204, B207, B216, B230, B234, B236, B249, B251, B258, B259, B273, B298, B305, B312, B321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      194: goto B194;
      204: goto B204;
      207: goto B207;
      216: goto B216;
      230: goto B230;
      234: goto B234;
      236: goto B236;
      249: goto B249;
      251: goto B251;
      258: goto B258;
      259: goto B259;
      273: goto B273;
      298: goto B298;
      305: goto B305;
      312: goto B312;
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B194:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(207); goto B207 end else begin D.Step(204); goto B204 end;
  B204:
    D.Trap('TRAP 72');
    Exit;
  B207:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(321); goto B321 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 230;
    D.Invoke(D.Target(2),5);
    Exit;
  B230:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 234;
    D.Invoke(D.Target(3),1);
    Exit;
  B234:
    v1 := D.Argument();
    if v1=0 then begin D.Step(251); goto B251 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 249;
    D.Invoke(D.Target(1),1);
    Exit;
  B249:
    begin D.Step(259); goto B259 end;
  B251:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 258;
    D.Invoke(D.Target(6),1);
    Exit;
  B258:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Pool()+9;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 273;
    D.Invoke(D.Target(1),1);
    Exit;
  B273:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Token(0,1);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 298;
    D.Invoke(D.Target(2),5);
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 305;
    D.Invoke(D.Target(2),4);
    Exit;
  B305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 312;
    D.Invoke(D.Target(2),3);
    Exit;
  B312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(216); goto B216 end else begin D.Step(321); goto B321 end;
  B321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B322, B331, B336, B341, B347, B350, B355, B367, B373, B377;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      322: goto B322;
      331: goto B331;
      336: goto B336;
      341: goto B341;
      347: goto B347;
      350: goto B350;
      355: goto B355;
      367: goto B367;
      373: goto B373;
      377: goto B377;
    else D.Trap('invalid continuation') end;
  B322:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    PC := 331;
    D.Invoke(D.Target(7),3);
    Exit;
  B331:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 336;
    D.Invoke(D.Target(7),1);
    Exit;
  B336:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 341;
    D.Invoke(D.Target(6),1);
    Exit;
  B341:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(350); goto B350 end else begin D.Step(347); goto B347 end;
  B347:
    D.Finished^ := True;
    Exit;
  B350:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 355;
    D.Invoke(D.Target(2),12);
    Exit;
  B355:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 367;
    D.Invoke(D.Target(2),5);
    Exit;
  B367:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v3);
    PC := 373;
    D.Enter(4,D.Frame^);
    Exit;
  B373:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 377;
    D.Invoke(D.Target(6),3);
    Exit;
  B377:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..101: Routine1;
    105..146: Routine2;
    167..191: Routine3;
    194..321: Routine4;
    322..377: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

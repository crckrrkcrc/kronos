unit ExAot243_ModelIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init243(var Image: TCodeModule);
procedure Run243(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init243(var Image: TCodeModule);
  const DataBytes: array[0..107] of Byte = (
    77,111,100,101,108,73,79,0,82,101,97,100,105,110,103,32,109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,
    99,111,110,102,108,105,99,116,46,0,0,0,168,4,0,0,10,3,0,0,62,2,0,0,229,3,0,0,64,0,0,0,
    130,0,0,0,66,0,0,0,41,1,0,0,63,1,0,0,178,1,0,0,140,1,0,0,39,2,0,0,255,2,0,0,
    4,3,0,0,207,3,0,0,163,3,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 11; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 248;
    Imports[2].Target := 0;
    Imports[3].Target := 245;
    Imports[4].Target := 244;
    Imports[5].Target := 242;
    Imports[6].Target := 241;
  end end;

procedure Run243(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B64;
  var v1: LongInt;
  begin
    case PC of
      64: goto B64;
    else D.Trap('invalid continuation') end;
  B64:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B66, B76, B80, B86, B97, B103, B106, B110, B116, B120, B129;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      66: goto B66;
      76: goto B76;
      80: goto B80;
      86: goto B86;
      97: goto B97;
      103: goto B103;
      106: goto B106;
      110: goto B110;
      116: goto B116;
      120: goto B120;
      129: goto B129;
    else D.Trap('invalid continuation') end;
  B66:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 76;
    D.Invoke(D.Target(2),5);
    Exit;
  B76:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 80;
    D.Invoke(D.Target(1),1);
    Exit;
  B80:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 86;
    D.Invoke(D.Target(2),3);
    Exit;
  B86:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(129); goto B129 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 103;
    D.Invoke(D.Target(2),3);
    Exit;
  B103:
    PC := 106;
    D.Invoke(D.Target(2),6);
    Exit;
  B106:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 110;
    D.Enter(5,D.Frame^);
    Exit;
  B110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 116;
    D.Invoke(D.Target(1),6);
    Exit;
  B116:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 120;
    D.Invoke(D.Target(2),5);
    Exit;
  B120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(97); goto B97 end else begin D.Step(129); goto B129 end;
  B129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B130, B139, B143, B151, B154, B159, B162, B171, B179, B188, B194, B202, B208, B219, B237, B239, B246, B252, B262, B296;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      130: goto B130;
      139: goto B139;
      143: goto B143;
      151: goto B151;
      154: goto B154;
      159: goto B159;
      162: goto B162;
      171: goto B171;
      179: goto B179;
      188: goto B188;
      194: goto B194;
      202: goto B202;
      208: goto B208;
      219: goto B219;
      237: goto B237;
      239: goto B239;
      246: goto B246;
      252: goto B252;
      262: goto B262;
      296: goto B296;
    else D.Trap('invalid continuation') end;
  B130:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(143); goto B143 end else begin D.Step(139); goto B139 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(154); goto B154 end else begin D.Step(151); goto B151 end;
  B151:
    D.Trap('TRAP 72');
    Exit;
  B154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(162); goto B162 end else begin D.Step(159); goto B159 end;
  B159:
    D.Trap('TRAP 72');
    Exit;
  B162:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(179); goto B179 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B179:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := -(v4);
    D.ResultWord(v5);
    PC := 188;
    D.Invoke(D.Target(2),5);
    Exit;
  B188:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 194;
    D.Invoke(D.Target(2),3);
    Exit;
  B194:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(239); goto B239 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 208;
    D.Invoke(D.Target(2),3);
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (3));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 219;
    D.Invoke(D.Target(6),1);
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 237;
    D.Invoke(D.Target(2),3);
    Exit;
  B237:
    begin D.Step(262); goto B262 end;
  B239:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 246;
    D.Invoke(D.Target(1),9);
    Exit;
  B246:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 252;
    D.Invoke(D.Target(6),1);
    Exit;
  B252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 262;
    D.Invoke(D.Target(2),3);
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    v9 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v9;
    v10 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v10;
    v11 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.ResultWord(v13);
    PC := 296;
    D.Invoke(D.Target(1),14);
    Exit;
  B296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B297, B304, B308;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      297: goto B297;
      304: goto B304;
      308: goto B308;
    else D.Trap('invalid continuation') end;
  B297:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(308); goto B308 end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B319, B328, B332, B339, B350, B355, B361, B375, B377, B383, B392;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      319: goto B319;
      328: goto B328;
      332: goto B332;
      339: goto B339;
      350: goto B350;
      355: goto B355;
      361: goto B361;
      375: goto B375;
      377: goto B377;
      383: goto B383;
      392: goto B392;
    else D.Trap('invalid continuation') end;
  B319:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 328;
    D.Invoke(D.Target(1),8);
    Exit;
  B328:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 332;
    D.Invoke(D.Target(2),6);
    Exit;
  B332:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 339;
    D.Invoke(D.Target(2),4);
    Exit;
  B339:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(392); goto B392 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 355;
    D.Invoke(D.Target(1),7);
    Exit;
  B355:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(377); goto B377 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 375;
    D.Invoke(D.Target(2),4);
    Exit;
  B375:
    begin D.Step(383); goto B383 end;
  B377:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 383;
    D.Invoke(D.Target(2),4);
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(350); goto B350 end else begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B396, B407, B415, B420, B424, B433;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      396: goto B396;
      407: goto B407;
      415: goto B415;
      420: goto B420;
      424: goto B424;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B396:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 407;
    D.Invoke(D.Target(1),8);
    Exit;
  B407:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(433); goto B433 end else begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 420;
    D.Invoke(D.Target(1),7);
    Exit;
  B420:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 424;
    D.Enter(9,D.Frame^);
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(415); goto B415 end else begin D.Step(433); goto B433 end;
  B433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B434, B443, B444, B456, B468, B471, B488, B491, B492, B517, B550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      434: goto B434;
      443: goto B443;
      444: goto B444;
      456: goto B456;
      468: goto B468;
      471: goto B471;
      488: goto B488;
      491: goto B491;
      492: goto B492;
      517: goto B517;
      550: goto B550;
    else D.Trap('invalid continuation') end;
  B434:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(444); goto B444 end else begin D.Step(443); goto B443 end;
  B443:
    D.ReturnFrame();
    Exit;
  B444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(492); goto B492 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    v6 := D.Words[D.Global(3)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(471); goto B471 end else begin D.Step(468); goto B468 end;
  B468:
    D.Trap('TRAP 67');
    Exit;
  B471:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and not (255);
    v6 := SarLongInt(v5,8 and 31);
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(491); goto B491 end else begin D.Step(488); goto B488 end;
  B488:
    D.Trap('TRAP 68');
    Exit;
  B491:
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Check(Int64(v2)+0)];
    v5 := v4 and (255);
    v6 := D.Take();
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Global(4);
    v10 := D.Global(5);
    v11 := D.Words[D.Global(3)];
    v12 := LongInt(Int64(v11) + (1));
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(4);
    PC := 517;
    D.Invoke(D.Target(6),3);
    Exit;
  B517:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Global(3);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Token(0,9);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v7;
    v8 := D.Token(0,10);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v8;
    v9 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v11);
    PC := 550;
    D.Invoke(D.Target(1),14);
    Exit;
  B550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B551, B557, B573;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      551: goto B551;
      557: goto B557;
      573: goto B573;
    else D.Trap('invalid continuation') end;
  B551:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 557;
    D.Invoke(D.Target(1),12);
    Exit;
  B557:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    PC := 573;
    D.Enter(9,D.Frame^);
    Exit;
  B573:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B574, B584, B587, B593, B600, B606, B612, B615, B627, B633, B648, B657, B672, B677, B685, B694, B714, B722, B726, B754, B757, B766;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      574: goto B574;
      584: goto B584;
      587: goto B587;
      593: goto B593;
      600: goto B600;
      606: goto B606;
      612: goto B612;
      615: goto B615;
      627: goto B627;
      633: goto B633;
      648: goto B648;
      657: goto B657;
      672: goto B672;
      677: goto B677;
      685: goto B685;
      694: goto B694;
      714: goto B714;
      722: goto B722;
      726: goto B726;
      754: goto B754;
      757: goto B757;
      766: goto B766;
    else D.Trap('invalid continuation') end;
  B574:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(587); goto B587 end else begin D.Step(584); goto B584 end;
  B584:
    D.Trap('TRAP 72');
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 593;
    D.Invoke(D.Target(1),2);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 600;
    D.Invoke(D.Target(2),1);
    Exit;
  B600:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 606;
    D.Invoke(D.Target(2),3);
    Exit;
  B606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 22);
    if v2=0 then begin D.Step(627); goto B627 end else begin D.Step(612); goto B612 end;
  B612:
    PC := 615;
    D.Invoke(D.Target(2),7);
    Exit;
  B615:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,9);
    D.ResultWord(4);
    PC := 627;
    D.Invoke(D.Target(4),4);
    Exit;
  B627:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 633;
    D.Invoke(D.Target(2),3);
    Exit;
  B633:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 648;
    D.Invoke(D.Target(6),3);
    Exit;
  B648:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(657); goto B657 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 677;
    D.Invoke(D.Target(2),3);
    Exit;
  B677:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 685;
    D.Invoke(D.Target(2),5);
    Exit;
  B685:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(714); goto B714 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    v8 := -(v7);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(694); goto B694 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 722;
    D.Invoke(D.Target(1),9);
    Exit;
  B722:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 726;
    D.Invoke(D.Target(2),3);
    Exit;
  B726:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(0))] := v3;
    v4 := D.Token(0,5);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v4;
    v5 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v5;
    v6 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 754;
    D.Invoke(D.Target(1),14);
    Exit;
  B754:
    PC := 757;
    D.Invoke(D.Target(2),7);
    Exit;
  B757:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 766;
    D.Invoke(D.Target(6),3);
    Exit;
  B766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B767;
  var v1, v2: LongInt;
  begin
    case PC of
      767: goto B767;
    else D.Trap('invalid continuation') end;
  B767:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B772, B777;
  var v1, v2: LongInt;
  begin
    case PC of
      772: goto B772;
      777: goto B777;
    else D.Trap('invalid continuation') end;
  B772:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 777;
    D.Invoke(D.Target(1),1);
    Exit;
  B777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B778, B806, B810, B815, B824, B833, B844, B862, B864, B880, B884, B893, B902, B906, B910, B925, B929;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      778: goto B778;
      806: goto B806;
      810: goto B810;
      815: goto B815;
      824: goto B824;
      833: goto B833;
      844: goto B844;
      862: goto B862;
      864: goto B864;
      880: goto B880;
      884: goto B884;
      893: goto B893;
      902: goto B902;
      906: goto B906;
      910: goto B910;
      925: goto B925;
      929: goto B929;
    else D.Trap('invalid continuation') end;
  B778:
    D.Reserve(7);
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
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Global(4);
    v9 := D.Global(5);
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    PC := 806;
    D.Invoke(D.Target(4),1);
    Exit;
  B806:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(906); goto B906 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(902); goto B902 end else begin D.Step(815); goto B815 end;
  B815:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(893); goto B893 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(884); goto B884 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(864); goto B864 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v10) + (3));
    D.ResultWord(v4);
    D.ResultWord(v11);
    PC := 862;
    D.Invoke(D.Target(6),2);
    Exit;
  B862:
    begin D.Step(884); goto B884 end;
  B864:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    D.ResultWord(v9);
    PC := 880;
    D.Invoke(D.Target(1),9);
    Exit;
  B880:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 884;
    D.Invoke(D.Target(6),2);
    Exit;
  B884:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(824); goto B824 end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 902;
    D.Invoke(D.Target(6),3);
    Exit;
  B902:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 906;
    D.Invoke(D.Target(4),4);
    Exit;
  B906:
    D.ResultWord(4);
    PC := 910;
    D.Invoke(D.Target(1),10);
    Exit;
  B910:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (11));
    D.Bytes[D.ByteIndex(v5,15)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 925;
    D.Enter(2,D.Frame^);
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 929;
    D.Invoke(D.Target(4),2);
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B931, B942, B944, B947, B954, B955, B959, B964, B965, B970, B974;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      931: goto B931;
      942: goto B942;
      944: goto B944;
      947: goto B947;
      954: goto B954;
      955: goto B955;
      959: goto B959;
      964: goto B964;
      965: goto B965;
      970: goto B970;
      974: goto B974;
    else D.Trap('invalid continuation') end;
  B931:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(944); goto B944 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 944;
    D.Enter(14,D.Frame^);
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(955); goto B955 end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(955); goto B955 end else begin D.Step(954); goto B954 end;
  B954:
    D.ReturnFrame();
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(965); goto B965 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(965); goto B965 end else begin D.Step(964); goto B964 end;
  B964:
    D.ReturnFrame();
    Exit;
  B965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 970;
    D.Invoke(D.Target(3),1);
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 974;
    D.Invoke(D.Target(3),7);
    Exit;
  B974:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B975, B986, B996;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      975: goto B975;
      986: goto B986;
      996: goto B996;
    else D.Trap('invalid continuation') end;
  B975:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,15);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 986;
    D.Invoke(D.Target(1),5);
    Exit;
  B986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 996;
    D.Invoke(D.Target(1),5);
    Exit;
  B996:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B997, B1014, B1017, B1021, B1025, B1034, B1038, B1045, B1047, B1049, B1058, B1064, B1067, B1074, B1085, B1098, B1107, B1113, B1142, B1150, B1157, B1166, B1170, B1175, B1178, B1187, B1191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      997: goto B997;
      1014: goto B1014;
      1017: goto B1017;
      1021: goto B1021;
      1025: goto B1025;
      1034: goto B1034;
      1038: goto B1038;
      1045: goto B1045;
      1047: goto B1047;
      1049: goto B1049;
      1058: goto B1058;
      1064: goto B1064;
      1067: goto B1067;
      1074: goto B1074;
      1085: goto B1085;
      1098: goto B1098;
      1107: goto B1107;
      1113: goto B1113;
      1142: goto B1142;
      1150: goto B1150;
      1157: goto B1157;
      1166: goto B1166;
      1170: goto B1170;
      1175: goto B1175;
      1178: goto B1178;
      1187: goto B1187;
      1191: goto B1191;
    else D.Trap('invalid continuation') end;
  B997:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(30);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 4);
    if v6=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1014); goto B1014 end;
  B1014:
    D.Trap('TRAP 72');
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1021;
    D.Invoke(D.Target(4),1);
    Exit;
  B1021:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1034;
    D.Invoke(D.Target(6),3);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1038;
    D.Invoke(D.Target(4),4);
    Exit;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1045;
    D.Invoke(D.Target(2),2);
    Exit;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1047;
    D.Enter(14,D.Frame^);
    Exit;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1049;
    D.Enter(11,D.Frame^);
    Exit;
  B1049:
    D.Words[D.Check(D.Frame^+5)] := 22;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1058;
    D.Invoke(D.Target(2),4);
    Exit;
  B1058:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1064;
    D.Invoke(D.Target(2),4);
    Exit;
  B1064:
    PC := 1067;
    D.Invoke(D.Target(2),6);
    Exit;
  B1067:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1074;
    D.Invoke(D.Target(2),5);
    Exit;
  B1074:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1166); goto B1166 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(3) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1142); goto B1142 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 1113;
    D.Invoke(D.Target(1),9);
    Exit;
  B1113:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v2,v3,v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v6;
    v7 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v7;
    v8 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1142;
    D.Invoke(D.Target(1),14);
    Exit;
  B1142:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1150;
    D.Invoke(D.Target(2),6);
    Exit;
  B1150:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1157;
    D.Invoke(D.Target(2),4);
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1085); goto B1085 end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1170;
    D.Invoke(D.Target(2),5);
    Exit;
  B1170:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1175;
    D.Invoke(D.Target(2),4);
    Exit;
  B1175:
    PC := 1178;
    D.Invoke(D.Target(2),7);
    Exit;
  B1178:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1187;
    D.Invoke(D.Target(6),3);
    Exit;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1191;
    D.Invoke(D.Target(4),2);
    Exit;
  B1191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1192;
  var v1, v2: LongInt;
  begin
    case PC of
      1192: goto B1192;
    else D.Trap('invalid continuation') end;
  B1192:
    D.Words[D.Global(4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := -(1);
    D.Words[D.Global(2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..64: Routine4;
    66..129: Routine6;
    130..296: Routine5;
    297..308: Routine7;
    319..392: Routine8;
    396..433: Routine10;
    434..550: Routine9;
    551..573: Routine11;
    574..766: Routine2;
    767..767: Routine12;
    772..777: Routine13;
    778..929: Routine1;
    931..974: Routine15;
    975..996: Routine14;
    997..1191: Routine3;
    1192..1192: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

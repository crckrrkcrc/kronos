unit ExAot401_ModelIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/ModelIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init401(var Image: TCodeModule);
procedure Run401(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init401(var Image: TCodeModule);
  const DataBytes: array[0..155] of Byte = (
    77,111,100,101,108,73,79,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,82,101,97,100,105,110,103,32,
    109,111,100,101,108,32,45,32,118,101,114,115,105,111,110,32,99,111,110,102,108,105,99,116,46,0,0,0,169,4,0,0,
    11,3,0,0,76,2,0,0,226,3,0,0,64,0,0,0,130,0,0,0,66,0,0,0,41,1,0,0,63,1,0,0,
    178,1,0,0,140,1,0,0,64,2,0,0,0,3,0,0,5,3,0,0,204,3,0,0,160,3,0,0);

  begin with Image do begin
    Name := 'ModelIO'; Path := Name+'.pas';
    Pool := 23; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 408;
    Imports[2].Target := 0;
    Imports[3].Target := 403;
    Imports[4].Target := 402;
    Imports[5].Target := 400;
    Imports[6].Target := 399;
  end end;

procedure Run401(var PC: Integer; const D: TDirectContext);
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
    D.Invoke(D.Target(6),4);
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
    D.Invoke(D.Target(6),4);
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
  label B434, B443, B444, B456, B468, B471, B488, B491, B492, B511, B522, B525, B537, B542, B575;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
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
      511: goto B511;
      522: goto B522;
      525: goto B525;
      537: goto B537;
      542: goto B542;
      575: goto B575;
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
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Global(5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(542); goto B542 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(5)];
    v5 := D.Check(Int64(v4)+65);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 522;
    D.Invoke(D.Target(6),6);
    Exit;
  B522:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 537;
    D.Invoke(D.Target(4),4);
    Exit;
  B537:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],64);
    begin D.Step(542); goto B542 end;
  B542:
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
    PC := 575;
    D.Invoke(D.Target(1),14);
    Exit;
  B575:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B576, B582, B587;
  var v1, v2: LongInt;
  begin
    case PC of
      576: goto B576;
      582: goto B582;
      587: goto B587;
    else D.Trap('invalid continuation') end;
  B576:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 582;
    D.Invoke(D.Target(1),12);
    Exit;
  B582:
    D.Words[D.Global(3)] := 0;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 587;
    D.Enter(9,D.Frame^);
    Exit;
  B587:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B588, B598, B601, B607, B614, B620, B626, B629, B641, B647, B655, B674, B682, B693, B713, B721, B725, B753, B756, B764;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      588: goto B588;
      598: goto B598;
      601: goto B601;
      607: goto B607;
      614: goto B614;
      620: goto B620;
      626: goto B626;
      629: goto B629;
      641: goto B641;
      647: goto B647;
      655: goto B655;
      674: goto B674;
      682: goto B682;
      693: goto B693;
      713: goto B713;
      721: goto B721;
      725: goto B725;
      753: goto B753;
      756: goto B756;
      764: goto B764;
    else D.Trap('invalid continuation') end;
  B588:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(601); goto B601 end else begin D.Step(598); goto B598 end;
  B598:
    D.Trap('TRAP 72');
    Exit;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 607;
    D.Invoke(D.Target(1),2);
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 614;
    D.Invoke(D.Target(2),1);
    Exit;
  B614:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 620;
    D.Invoke(D.Target(2),3);
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 22);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(626); goto B626 end;
  B626:
    PC := 629;
    D.Invoke(D.Target(2),7);
    Exit;
  B629:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,9);
    D.ResultWord(4);
    PC := 641;
    D.Invoke(D.Target(4),4);
    Exit;
  B641:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 647;
    D.Invoke(D.Target(2),3);
    Exit;
  B647:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 655;
    D.Invoke(D.Target(6),4);
    Exit;
  B655:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+(0))] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(5)];
    D.ForwardWords(v6,v7,v8);
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Global(3)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 674;
    D.Invoke(D.Target(2),3);
    Exit;
  B674:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 682;
    D.Invoke(D.Target(2),5);
    Exit;
  B682:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(713); goto B713 end else begin D.Step(693); goto B693 end;
  B693:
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
    if v12=0 then begin D.Step(693); goto B693 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 721;
    D.Invoke(D.Target(1),9);
    Exit;
  B721:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 725;
    D.Invoke(D.Target(2),3);
    Exit;
  B725:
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
    PC := 753;
    D.Invoke(D.Target(1),14);
    Exit;
  B753:
    PC := 756;
    D.Invoke(D.Target(2),7);
    Exit;
  B756:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 764;
    D.Invoke(D.Target(6),5);
    Exit;
  B764:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B768;
  var v1, v2: LongInt;
  begin
    case PC of
      768: goto B768;
    else D.Trap('invalid continuation') end;
  B768:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B773, B778;
  var v1, v2: LongInt;
  begin
    case PC of
      773: goto B773;
      778: goto B778;
    else D.Trap('invalid continuation') end;
  B773:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 778;
    D.Invoke(D.Target(1),1);
    Exit;
  B778:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B779, B801, B805, B810, B819, B828, B839, B857, B859, B875, B879, B888, B896, B899, B903, B907, B922, B926;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      779: goto B779;
      801: goto B801;
      805: goto B805;
      810: goto B810;
      819: goto B819;
      828: goto B828;
      839: goto B839;
      857: goto B857;
      859: goto B859;
      875: goto B875;
      879: goto B879;
      888: goto B888;
      896: goto B896;
      899: goto B899;
      903: goto B903;
      907: goto B907;
      922: goto B922;
      926: goto B926;
    else D.Trap('invalid continuation') end;
  B779:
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
    D.Words[D.Global(4)] := 2147483520;
    v8 := -(1);
    D.Words[D.Global(5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v9);
    PC := 801;
    D.Invoke(D.Target(4),1);
    Exit;
  B801:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(903); goto B903 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(899); goto B899 end else begin D.Step(810); goto B810 end;
  B810:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(888); goto B888 end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(879); goto B879 end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(859); goto B859 end else begin D.Step(839); goto B839 end;
  B839:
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
    PC := 857;
    D.Invoke(D.Target(6),5);
    Exit;
  B857:
    begin D.Step(879); goto B879 end;
  B859:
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
    PC := 875;
    D.Invoke(D.Target(1),9);
    Exit;
  B875:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 879;
    D.Invoke(D.Target(6),5);
    Exit;
  B879:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(819); goto B819 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 896;
    D.Invoke(D.Target(6),5);
    Exit;
  B896:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 903;
    D.Invoke(D.Target(4),4);
    Exit;
  B903:
    D.ResultWord(4);
    PC := 907;
    D.Invoke(D.Target(1),10);
    Exit;
  B907:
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
    PC := 922;
    D.Enter(2,D.Frame^);
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 926;
    D.Invoke(D.Target(4),2);
    Exit;
  B926:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B928, B939, B941, B944, B951, B952, B956, B961, B962, B967, B971;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      928: goto B928;
      939: goto B939;
      941: goto B941;
      944: goto B944;
      951: goto B951;
      952: goto B952;
      956: goto B956;
      961: goto B961;
      962: goto B962;
      967: goto B967;
      971: goto B971;
    else D.Trap('invalid continuation') end;
  B928:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(941); goto B941 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 941;
    D.Enter(14,D.Frame^);
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(952); goto B952 end else begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(952); goto B952 end else begin D.Step(951); goto B951 end;
  B951:
    D.ReturnFrame();
    Exit;
  B952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(962); goto B962 end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(962); goto B962 end else begin D.Step(961); goto B961 end;
  B961:
    D.ReturnFrame();
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 967;
    D.Invoke(D.Target(3),1);
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 971;
    D.Invoke(D.Target(3),7);
    Exit;
  B971:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B972, B983, B993;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      972: goto B972;
      983: goto B983;
      993: goto B993;
    else D.Trap('invalid continuation') end;
  B972:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,15);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 983;
    D.Invoke(D.Target(1),5);
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 993;
    D.Invoke(D.Target(1),5);
    Exit;
  B993:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B994, B1011, B1014, B1018, B1022, B1030, B1037, B1044, B1046, B1048, B1057, B1063, B1066, B1073, B1084, B1097, B1106, B1112, B1141, B1149, B1156, B1165, B1169, B1174, B1177, B1185, B1192;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      994: goto B994;
      1011: goto B1011;
      1014: goto B1014;
      1018: goto B1018;
      1022: goto B1022;
      1030: goto B1030;
      1037: goto B1037;
      1044: goto B1044;
      1046: goto B1046;
      1048: goto B1048;
      1057: goto B1057;
      1063: goto B1063;
      1066: goto B1066;
      1073: goto B1073;
      1084: goto B1084;
      1097: goto B1097;
      1106: goto B1106;
      1112: goto B1112;
      1141: goto B1141;
      1149: goto B1149;
      1156: goto B1156;
      1165: goto B1165;
      1169: goto B1169;
      1174: goto B1174;
      1177: goto B1177;
      1185: goto B1185;
      1192: goto B1192;
    else D.Trap('invalid continuation') end;
  B994:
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
    if v6=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1011); goto B1011 end;
  B1011:
    D.Trap('TRAP 72');
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1018;
    D.Invoke(D.Target(4),1);
    Exit;
  B1018:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1030;
    D.Invoke(D.Target(6),5);
    Exit;
  B1030:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 1037;
    D.Invoke(D.Target(4),4);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1044;
    D.Invoke(D.Target(2),2);
    Exit;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1046;
    D.Enter(14,D.Frame^);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1048;
    D.Enter(11,D.Frame^);
    Exit;
  B1048:
    D.Words[D.Check(D.Frame^+5)] := 22;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1057;
    D.Invoke(D.Target(2),4);
    Exit;
  B1057:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1063;
    D.Invoke(D.Target(2),4);
    Exit;
  B1063:
    PC := 1066;
    D.Invoke(D.Target(2),6);
    Exit;
  B1066:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1073;
    D.Invoke(D.Target(2),5);
    Exit;
  B1073:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(3) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1141); goto B1141 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    PC := 1112;
    D.Invoke(D.Target(1),9);
    Exit;
  B1112:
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
    PC := 1141;
    D.Invoke(D.Target(1),14);
    Exit;
  B1141:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1149;
    D.Invoke(D.Target(2),6);
    Exit;
  B1149:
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
    PC := 1156;
    D.Invoke(D.Target(2),4);
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1169;
    D.Invoke(D.Target(2),5);
    Exit;
  B1169:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1174;
    D.Invoke(D.Target(2),4);
    Exit;
  B1174:
    PC := 1177;
    D.Invoke(D.Target(2),7);
    Exit;
  B1177:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1185;
    D.Invoke(D.Target(6),5);
    Exit;
  B1185:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 1192;
    D.Invoke(D.Target(4),2);
    Exit;
  B1192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1193;
  var v1, v2: LongInt;
  begin
    case PC of
      1193: goto B1193;
    else D.Trap('invalid continuation') end;
  B1193:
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
    434..575: Routine9;
    576..587: Routine11;
    588..764: Routine2;
    768..768: Routine12;
    773..778: Routine13;
    779..926: Routine1;
    928..971: Routine15;
    972..993: Routine14;
    994..1192: Routine3;
    1193..1193: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

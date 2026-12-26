unit ExAot17_exScreen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/exScreen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init17(var Image: TCodeModule);
procedure Run17(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init17(var Image: TCodeModule);
  const DataBytes: array[0..747] of Byte = (
    101,120,83,99,114,101,101,110,0,0,0,0,60,60,60,32,83,67,82,69,69,78,32,48,48,58,48,48,48,32,32,73,
    78,83,32,111,102,102,32,32,66,69,76,76,32,111,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,48,48,
    48,48,48,32,70,73,76,69,32,95,95,95,95,95,95,95,95,95,95,95,95,95,32,32,62,62,62,0,60,60,60,32,
    48,48,58,48,48,48,32,73,78,83,32,111,102,102,32,66,69,76,76,32,111,110,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,48,48,48,48,48,32,70,73,76,69,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,62,62,
    62,0,0,0,32,48,48,58,48,48,48,32,73,78,83,32,111,102,102,32,66,69,76,76,32,111,110,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,48,48,48,48,48,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,
    32,48,48,58,48,48,48,32,73,111,102,102,32,66,32,111,110,32,32,32,32,32,32,32,32,32,32,32,32,32,48,48,
    48,48,48,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,111,110,32,0,111,102,102,0,90,29,0,0,
    203,3,0,0,36,2,0,0,162,1,0,0,171,1,0,0,187,1,0,0,190,1,0,0,206,1,0,0,215,6,0,0,
    231,6,0,0,4,10,0,0,17,10,0,0,26,10,0,0,39,10,0,0,140,4,0,0,119,4,0,0,222,4,0,0,
    199,4,0,0,213,4,0,0,209,4,0,0,61,10,0,0,11,11,0,0,48,10,0,0,240,11,0,0,125,13,0,0,
    193,12,0,0,138,13,0,0,145,13,0,0,231,4,0,0,10,5,0,0,64,5,0,0,113,5,0,0,205,9,0,0,
    1,10,0,0,248,7,0,0,30,9,0,0,23,9,0,0,115,7,0,0,149,7,0,0,152,13,0,0,84,14,0,0,
    239,21,0,0,208,23,0,0,143,20,0,0,80,19,0,0,37,15,0,0,231,19,0,0,93,17,0,0,213,18,0,0,
    248,15,0,0,101,18,0,0,169,16,0,0,79,25,0,0,175,25,0,0,16,26,0,0,209,26,0,0,197,28,0,0,
    202,28,0,0,113,27,0,0,208,27,0,0,236,19,0,0,175,5,0,0,97,6,0,0,50,7,0,0,128,6,0,0,
    190,6,0,0,202,6,0,0,128,1,0,0,133,1,0,0,138,1,0,0,143,1,0,0,148,1,0,0,155,1,0,0,
    209,1,0,0,115,2,0,0,253,2,0,0,162,3,0,0,164,3,0,0,118,5,0,0,120,6,0,0,235,6,0,0,
    26,7,0,0,34,7,0,0,42,7,0,0,213,7,0,0,88,10,0,0,76,11,0,0,238,14,0,0,19,15,0,0,
    169,20,0,0,207,20,0,0,79,21,0,0,159,21,0,0,73,23,0,0,203,24,0,0,79,28,0,0,41,0,0,0,
    64,0,0,0,40,0,0,0,64,0,0,0,36,0,0,0,1,0,0,0,35,0,0,0,64,0,0,0,23,0,0,0,
    32,0,0,0,19,0,0,0,64,0,0,0,18,0,0,0,64,0,0,0,17,0,0,0,64,0,0,0,16,0,0,0,
    64,0,0,0,15,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'exScreen'; Path := Name+'.pas';
    Pool := 71; Procs := 96; Code := Procs;
    Multi := 10; Extra := 545;
    Globals := 50; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 37;
    Imports[2].Target := 6;
    Imports[3].Target := 7;
    Imports[4].Target := 55;
  end end;

procedure Run17(var PC: Integer; const D: TDirectContext);
  procedure Routine67;
  label B384, B388;
  begin
    case PC of
      384: goto B384;
      388: goto B388;
    else D.Trap('invalid continuation') end;
  B384:
    D.ResultWord(0);
    PC := 388;
    D.Invoke(D.Target(2),27);
    Exit;
  B388:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B389, B393;
  begin
    case PC of
      389: goto B389;
      393: goto B393;
    else D.Trap('invalid continuation') end;
  B389:
    D.ResultWord(1);
    PC := 393;
    D.Invoke(D.Target(2),27);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B394, B398;
  begin
    case PC of
      394: goto B394;
      398: goto B398;
    else D.Trap('invalid continuation') end;
  B394:
    D.ResultWord(0);
    PC := 398;
    D.Invoke(D.Target(2),28);
    Exit;
  B398:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B399, B403;
  begin
    case PC of
      399: goto B399;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B399:
    D.ResultWord(1);
    PC := 403;
    D.Invoke(D.Target(2),28);
    Exit;
  B403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B404, B408, B410;
  var v1: LongInt;
  begin
    case PC of
      404: goto B404;
      408: goto B408;
      410: goto B410;
    else D.Trap('invalid continuation') end;
  B404:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 408;
    D.Invoke(D.Target(2),37);
    Exit;
  B408:
    PC := 410;
    D.Enter(70,D.Frame^);
    Exit;
  B410:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B411, B415, B417;
  begin
    case PC of
      411: goto B411;
      415: goto B415;
      417: goto B417;
    else D.Trap('invalid continuation') end;
  B411:
    D.ResultWord(0);
    PC := 415;
    D.Invoke(D.Target(2),37);
    Exit;
  B415:
    PC := 417;
    D.Enter(69,D.Frame^);
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B418, B422, B426;
  var v1: LongInt;
  begin
    case PC of
      418: goto B418;
      422: goto B422;
      426: goto B426;
    else D.Trap('invalid continuation') end;
  B418:
    v1 := D.Words[D.Global(30)];
    if v1=0 then begin D.Step(426); goto B426 end else begin D.Step(422); goto B422 end;
  B422:
    D.ResultWord(0);
    PC := 426;
    D.Invoke(D.Target(3),7);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B427, B437, B442;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      427: goto B427;
      437: goto B437;
      442: goto B442;
    else D.Trap('invalid continuation') end;
  B427:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(30)] := v2;
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(442); goto B442 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 442;
    D.Enter(62,D.Frame^);
    Exit;
  B442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B443;
  var v1: LongInt;
  begin
    case PC of
      443: goto B443;
    else D.Trap('invalid continuation') end;
  B443:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B446, B456, B461;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      446: goto B446;
      456: goto B456;
      461: goto B461;
    else D.Trap('invalid continuation') end;
  B446:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(32)] := v2;
    v3 := D.Words[D.Global(33)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(461); goto B461 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Global(33)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 461;
    D.Enter(62,D.Frame^);
    Exit;
  B461:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B462;
  var v1: LongInt;
  begin
    case PC of
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B462:
    v1 := D.Words[D.Global(32)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B465, B477, B478, B489, B511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      465: goto B465;
      477: goto B477;
      478: goto B478;
      489: goto B489;
      511: goto B511;
    else D.Trap('invalid continuation') end;
  B465:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(478); goto B478 end else begin D.Step(477); goto B477 end;
  B477:
    D.ReturnFrame();
    Exit;
  B478:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(511); goto B511 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(20)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v6) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 511;
    D.Invoke(D.Target(4),2);
    Exit;
  B511:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Global(20)];
    if (v6<0) or (v6>63) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 0;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(20)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := -(1);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B548, B560, B562, B564, B573, B579, B581, B589, B597, B599, B603, B612, B620, B622;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      548: goto B548;
      560: goto B560;
      562: goto B562;
      564: goto B564;
      573: goto B573;
      579: goto B579;
      581: goto B581;
      589: goto B589;
      597: goto B597;
      599: goto B599;
      603: goto B603;
      612: goto B612;
      620: goto B620;
      622: goto B622;
    else D.Trap('invalid continuation') end;
  B548:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(562); goto B562 end else begin D.Step(560); goto B560 end;
  B560:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B562:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(579); goto B579 end end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(564); goto B564 end else begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(597); goto B597 end end else begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Argument();
    if v1=0 then begin D.Step(603); goto B603 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(620); goto B620 end end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Argument();
    if v1=0 then begin D.Step(603); goto B603 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B627, B641, B643, B644, B647, B652, B654, B655, B661, B664, B676, B678, B688, B726, B734, B739, B749;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      627: goto B627;
      641: goto B641;
      643: goto B643;
      644: goto B644;
      647: goto B647;
      652: goto B652;
      654: goto B654;
      655: goto B655;
      661: goto B661;
      664: goto B664;
      676: goto B676;
      678: goto B678;
      688: goto B688;
      726: goto B726;
      734: goto B734;
      739: goto B739;
      749: goto B749;
    else D.Trap('invalid continuation') end;
  B627:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(644); goto B644 end else begin D.Step(641); goto B641 end;
  B641:
    PC := 643;
    D.Enter(73,D.Frame^);
    Exit;
  B643:
    D.ReturnFrame();
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 647;
    D.Enter(2,D.Frame^);
    Exit;
  B647:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(655); goto B655 end else begin D.Step(652); goto B652 end;
  B652:
    PC := 654;
    D.Enter(73,D.Frame^);
    Exit;
  B654:
    D.ReturnFrame();
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 254);
    if v2=0 then begin D.Step(664); goto B664 end else begin D.Step(661); goto B661 end;
  B661:
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(726); goto B726 end else begin D.Step(676); goto B676 end;
  B676:
    PC := 678;
    D.Enter(73,D.Frame^);
    Exit;
  B678:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 688;
    D.Invoke(D.Target(4),1);
    Exit;
  B688:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(20)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Global(20)];
    if (v8<0) or (v8>63) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+(v8))] := 0;
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Global(20)];
    if (v10<0) or (v10>63) then D.Trap('range');
    v11 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    begin D.Step(734); goto B734 end;
  B726:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(749); goto B749 end else begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B765, B776, B778, B779, B791, B800, B808, B810, B813, B817, B819, B820, B826, B829, B841, B843, B853, B891, B899, B904, B914;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      765: goto B765;
      776: goto B776;
      778: goto B778;
      779: goto B779;
      791: goto B791;
      800: goto B800;
      808: goto B808;
      810: goto B810;
      813: goto B813;
      817: goto B817;
      819: goto B819;
      820: goto B820;
      826: goto B826;
      829: goto B829;
      841: goto B841;
      843: goto B843;
      853: goto B853;
      891: goto B891;
      899: goto B899;
      904: goto B904;
      914: goto B914;
    else D.Trap('invalid continuation') end;
  B765:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(779); goto B779 end else begin D.Step(776); goto B776 end;
  B776:
    PC := 778;
    D.Enter(73,D.Frame^);
    Exit;
  B778:
    D.ReturnFrame();
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(813); goto B813 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(808); goto B808 end end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Argument();
    if v1=0 then begin D.Step(791); goto B791 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(820); goto B820 end else begin D.Step(817); goto B817 end;
  B817:
    PC := 819;
    D.Enter(73,D.Frame^);
    Exit;
  B819:
    D.ReturnFrame();
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 254);
    if v2=0 then begin D.Step(829); goto B829 end else begin D.Step(826); goto B826 end;
  B826:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(891); goto B891 end else begin D.Step(841); goto B841 end;
  B841:
    PC := 843;
    D.Enter(73,D.Frame^);
    Exit;
  B843:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 853;
    D.Invoke(D.Target(4),1);
    Exit;
  B853:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(20)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Global(20)];
    if (v8<0) or (v8>63) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+(v8))] := 0;
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Global(20)];
    if (v10<0) or (v10>63) then D.Trap('range');
    v11 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    begin D.Step(899); goto B899 end;
  B891:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B930;
  begin
    case PC of
      930: goto B930;
    else D.Trap('invalid continuation') end;
  B930:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B932;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      932: goto B932;
    else D.Trap('invalid continuation') end;
  B932:
    D.SaveValues();
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Global(19)];
    v7 := D.Words[D.Global(11)];
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(26)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(27)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(29)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(31)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(33)] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B971, B981, B984, B990, B993, B1019, B1039, B1048, B1054, B1073, B1082, B1088, B1107, B1116, B1134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      971: goto B971;
      981: goto B981;
      984: goto B984;
      990: goto B990;
      993: goto B993;
      1019: goto B1019;
      1039: goto B1039;
      1048: goto B1048;
      1054: goto B1054;
      1073: goto B1073;
      1082: goto B1082;
      1088: goto B1088;
      1107: goto B1107;
      1116: goto B1116;
      1134: goto B1134;
    else D.Trap('invalid continuation') end;
  B971:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 > 63);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(981); goto B981 end;
  B981:
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 254);
    if v2=0 then begin D.Step(993); goto B993 end else begin D.Step(990); goto B990 end;
  B990:
    D.Words[D.Check(D.Frame^+4)] := 254;
    begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Global(10)] := v4;
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(12)] := v5;
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Global(6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Global(11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 80);
    if v10=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1019); goto B1019 end;
  B1019:
    v1 := D.Reserve(2);
    v2 := D.Pool()+3;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    D.ResultWord(11);
    D.ResultWord(14);
    D.ResultWord(50);
    D.ResultWord(23);
    D.ResultWord(33);
    PC := 1039;
    D.Enter(77,D.Frame^);
    Exit;
  B1039:
    D.Release(2);
    D.Words[D.Global(8)] := 38;
    D.Words[D.Global(9)] := 61;
    D.ReturnFrame();
    Exit;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 70);
    if v2=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Reserve(2);
    v2 := D.Pool()+23;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 69;
    D.ResultWord(4);
    D.ResultWord(7);
    D.ResultWord(40);
    D.ResultWord(15);
    D.ResultWord(24);
    PC := 1073;
    D.Enter(77,D.Frame^);
    Exit;
  B1073:
    D.Release(2);
    D.Words[D.Global(8)] := 28;
    D.Words[D.Global(9)] := 51;
    D.ReturnFrame();
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 56);
    if v2=0 then begin D.Step(1116); goto B1116 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Reserve(2);
    v2 := D.Pool()+41;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 58;
    D.ResultWord(1);
    D.ResultWord(4);
    D.ResultWord(38);
    D.ResultWord(12);
    D.ResultWord(21);
    PC := 1107;
    D.Enter(77,D.Frame^);
    Exit;
  B1107:
    D.Release(2);
    D.Words[D.Global(8)] := 25;
    D.Words[D.Global(9)] := 43;
    D.ReturnFrame();
    Exit;
  B1116:
    v1 := D.Reserve(2);
    v2 := D.Pool()+56;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 49;
    D.ResultWord(1);
    D.ResultWord(4);
    D.ResultWord(30);
    D.ResultWord(9);
    D.ResultWord(14);
    PC := 1134;
    D.Enter(77,D.Frame^);
    Exit;
  B1134:
    D.Release(2);
    D.Words[D.Global(8)] := 18;
    D.Words[D.Global(9)] := 36;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1143, B1154, B1157;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1154: goto B1154;
      1157: goto B1157;
    else D.Trap('invalid continuation') end;
  B1143:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Global(36)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1157:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1164, B1182, B1185, B1189, B1196, B1201, B1203;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1164: goto B1164;
      1182: goto B1182;
      1185: goto B1185;
      1189: goto B1189;
      1196: goto B1196;
      1201: goto B1201;
      1203: goto B1203;
    else D.Trap('invalid continuation') end;
  B1164:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1182); goto B1182 end;
  B1182:
    D.Trap('TRAP 72');
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v1,v4,v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1223, B1232;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1223: goto B1223;
      1232: goto B1232;
    else D.Trap('invalid continuation') end;
  B1223:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1232;
    D.Enter(14,D.Frame^);
    Exit;
  B1232:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1233, B1236;
  var v1: LongInt;
  begin
    case PC of
      1233: goto B1233;
      1236: goto B1236;
    else D.Trap('invalid continuation') end;
  B1233:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 1236;
    D.Enter(15,D.Frame^);
    Exit;
  B1236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1237;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1237: goto B1237;
    else D.Trap('invalid continuation') end;
  B1237:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1246;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1246: goto B1246;
    else D.Trap('invalid continuation') end;
  B1246:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1255, B1262, B1263;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1255: goto B1255;
      1262: goto B1262;
      1263: goto B1263;
    else D.Trap('invalid continuation') end;
  B1255:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 >= 29);
    if v2=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1262); goto B1262 end;
  B1262:
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(24)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(24);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(23)];
    v6 := D.Words[D.Global(24)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v5)+(v6))] := v7;
    v8 := D.Global(24);
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1290, B1310, B1314, B1315, B1343;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1290: goto B1290;
      1310: goto B1310;
      1314: goto B1314;
      1315: goto B1315;
      1343: goto B1343;
    else D.Trap('invalid continuation') end;
  B1290:
    D.Reserve(2);
    v1 := -(512);
    D.Words[D.Global(20)] := v1;
    v2 := -(512);
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v3 < 2);
    if v4=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1310); goto B1310 end;
  B1310:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1314;
    D.Enter(25,D.Frame^);
    Exit;
  B1314:
    D.ReturnFrame();
    Exit;
  B1315:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Global(24);
    Dec(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(23)];
    v7 := D.Words[D.Global(24)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1343;
    D.Enter(25,D.Frame^);
    Exit;
  B1343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1344;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1344: goto B1344;
    else D.Trap('invalid continuation') end;
  B1344:
    D.Reserve(2);
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(24)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(23)];
    v6 := D.Words[D.Global(24)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Global(23)];
    v10 := D.Words[D.Global(24)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    v12 := D.Global(24);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Global(23)];
    v14 := D.Words[D.Global(24)];
    if (v14<0) or (v14>31) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+(v14))] := v15;
    v16 := D.Global(24);
    Inc(D.Words[D.Check(v16)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1393;
  var v1: LongInt;
  begin
    case PC of
      1393: goto B1393;
    else D.Trap('invalid continuation') end;
  B1393:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B1398, B1413, B1414, B1426, B1427, B1432, B1433, B1438, B1439, B1441, B1448, B1452, B1454;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1398: goto B1398;
      1413: goto B1413;
      1414: goto B1414;
      1426: goto B1426;
      1427: goto B1427;
      1432: goto B1432;
      1433: goto B1433;
      1438: goto B1438;
      1439: goto B1439;
      1441: goto B1441;
      1448: goto B1448;
      1452: goto B1452;
      1454: goto B1454;
    else D.Trap('invalid continuation') end;
  B1398:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1413); goto B1413 end;
  B1413:
    D.ReturnFrame();
    Exit;
  B1414:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Global(28)];
    if v4=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1426); goto B1426 end;
  B1426:
    D.ReturnFrame();
    Exit;
  B1427:
    v1 := D.Words[D.Global(34)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1432); goto B1432 end;
  B1432:
    D.ReturnFrame();
    Exit;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1438); goto B1438 end;
  B1438:
    D.ReturnFrame();
    Exit;
  B1439:
    PC := 1441;
    D.Enter(28,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1448;
    D.Invoke(D.Target(2),8);
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1452;
    D.Invoke(D.Target(2),1);
    Exit;
  B1452:
    PC := 1454;
    D.Enter(29,D.Frame^);
    Exit;
  B1454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B1455, B1470, B1472, B1477, B1484, B1501, B1506, B1511, B1517, B1520, B1530, B1543, B1548, B1555, B1564, B1568, B1570, B1577, B1586, B1591, B1593, B1597, B1603, B1618, B1623, B1625, B1630, B1632;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1455: goto B1455;
      1470: goto B1470;
      1472: goto B1472;
      1477: goto B1477;
      1484: goto B1484;
      1501: goto B1501;
      1506: goto B1506;
      1511: goto B1511;
      1517: goto B1517;
      1520: goto B1520;
      1530: goto B1530;
      1543: goto B1543;
      1548: goto B1548;
      1555: goto B1555;
      1564: goto B1564;
      1568: goto B1568;
      1570: goto B1570;
      1577: goto B1577;
      1586: goto B1586;
      1591: goto B1591;
      1593: goto B1593;
      1597: goto B1597;
      1603: goto B1603;
      1618: goto B1618;
      1623: goto B1623;
      1625: goto B1625;
      1630: goto B1630;
      1632: goto B1632;
    else D.Trap('invalid continuation') end;
  B1455:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(28)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1470); goto B1470 end;
  B1470:
    PC := 1472;
    D.Enter(28,D.Frame^);
    Exit;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    v10 := Ord(v4 = v9);
    if v10=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1472); goto B1472 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1517); goto B1517 end end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(34)];
    if v5=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Global(28)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v1 = v5);
    if v6=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1564); goto B1564 end;
  B1564:
    D.ResultWord(1);
    PC := 1568;
    D.Invoke(D.Target(2),22);
    Exit;
  B1568:
    begin D.Step(1586); goto B1586 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1586;
    D.Invoke(D.Target(2),8);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1593); goto B1593 end else begin D.Step(1591); goto B1591 end;
  B1591:
    PC := 1593;
    D.Enter(71,D.Frame^);
    Exit;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1597;
    D.Invoke(D.Target(2),1);
    Exit;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v5);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1472); goto B1472 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1623); goto B1623 end;
  B1623:
    PC := 1625;
    D.Enter(72,D.Frame^);
    Exit;
  B1625:
    v1 := D.Words[D.Global(28)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1630); goto B1630 end;
  B1630:
    PC := 1632;
    D.Enter(29,D.Frame^);
    Exit;
  B1632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B1633, B1640, B1647, B1648, B1655;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1633: goto B1633;
      1640: goto B1640;
      1647: goto B1647;
      1648: goto B1648;
      1655: goto B1655;
    else D.Trap('invalid continuation') end;
  B1633:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1647;
    D.Enter(61,D.Frame^);
    Exit;
  B1647:
    D.ReturnFrame();
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1655;
    D.Enter(61,D.Frame^);
    Exit;
  B1655:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B1656, B1660;
  begin
    case PC of
      1656: goto B1656;
      1660: goto B1660;
    else D.Trap('invalid continuation') end;
  B1656:
    D.ResultWord(0);
    PC := 1660;
    D.Invoke(D.Target(2),12);
    Exit;
  B1660:
    D.Words[D.Global(34)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B1664, B1668, B1672, B1676, B1677, B1679, B1681, B1683, B1705, B1714, B1716, B1718, B1723, B1725;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1664: goto B1664;
      1668: goto B1668;
      1672: goto B1672;
      1676: goto B1676;
      1677: goto B1677;
      1679: goto B1679;
      1681: goto B1681;
      1683: goto B1683;
      1705: goto B1705;
      1714: goto B1714;
      1716: goto B1716;
      1718: goto B1718;
      1723: goto B1723;
      1725: goto B1725;
    else D.Trap('invalid continuation') end;
  B1664:
    v1 := D.Words[D.Global(28)];
    if v1=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1668); goto B1668 end;
  B1668:
    D.Words[D.Global(34)] := 0;
    D.ReturnFrame();
    Exit;
  B1672:
    v1 := D.Words[D.Global(34)];
    if v1=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1676); goto B1676 end;
  B1676:
    D.ReturnFrame();
    Exit;
  B1677:
    PC := 1679;
    D.Enter(28,D.Frame^);
    Exit;
  B1679:
    PC := 1681;
    D.Enter(71,D.Frame^);
    Exit;
  B1681:
    PC := 1683;
    D.Enter(67,D.Frame^);
    Exit;
  B1683:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(19)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Global(11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Words[D.Global(12)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1705;
    D.Invoke(D.Target(2),8);
    Exit;
  B1705:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1714;
    D.Invoke(D.Target(2),6);
    Exit;
  B1714:
    PC := 1716;
    D.Enter(72,D.Frame^);
    Exit;
  B1716:
    PC := 1718;
    D.Enter(79,D.Frame^);
    Exit;
  B1718:
    D.Words[D.Global(34)] := 1;
    PC := 1723;
    D.Enter(29,D.Frame^);
    Exit;
  B1723:
    PC := 1725;
    D.Enter(68,D.Frame^);
    Exit;
  B1725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B1726, B1728, B1735, B1737;
  var v1, v2: LongInt;
  begin
    case PC of
      1726: goto B1726;
      1728: goto B1728;
      1735: goto B1735;
      1737: goto B1737;
    else D.Trap('invalid continuation') end;
  B1726:
    PC := 1728;
    D.Enter(28,D.Frame^);
    Exit;
  B1728:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1735;
    D.Invoke(D.Target(2),8);
    Exit;
  B1735:
    PC := 1737;
    D.Enter(79,D.Frame^);
    Exit;
  B1737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B1738, B1740, B1747;
  var v1, v2: LongInt;
  begin
    case PC of
      1738: goto B1738;
      1740: goto B1740;
      1747: goto B1747;
    else D.Trap('invalid continuation') end;
  B1738:
    PC := 1740;
    D.Enter(28,D.Frame^);
    Exit;
  B1740:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1747;
    D.Invoke(D.Target(2),8);
    Exit;
  B1747:
    D.Words[D.Global(34)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1751, B1759, B1761, B1763, B1764, B1766;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1751: goto B1751;
      1759: goto B1759;
      1761: goto B1761;
      1763: goto B1763;
      1764: goto B1764;
      1766: goto B1766;
    else D.Trap('invalid continuation') end;
  B1751:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    D.Words[D.Global(28)] := v3;
    if v3=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1759); goto B1759 end;
  B1759:
    PC := 1761;
    D.Enter(65,D.Frame^);
    Exit;
  B1761:
    PC := 1763;
    D.Enter(29,D.Frame^);
    Exit;
  B1763:
    D.ReturnFrame();
    Exit;
  B1764:
    PC := 1766;
    D.Enter(64,D.Frame^);
    Exit;
  B1766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1767;
  var v1, v2: LongInt;
  begin
    case PC of
      1767: goto B1767;
    else D.Trap('invalid continuation') end;
  B1767:
    v1 := D.Words[D.Global(28)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B1771, B1787, B1792, B1812, B1817;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1771: goto B1771;
      1787: goto B1787;
      1792: goto B1792;
      1812: goto B1812;
      1817: goto B1817;
    else D.Trap('invalid continuation') end;
  B1771:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1792); goto B1792 end;
  B1792:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := KronosDivide(v4,10,kdMod);
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := KronosDivide(v7,10,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v8;
    begin D.Step(1787); goto B1787 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 1817;
    D.Enter(61,D.Frame^);
    Exit;
  B1817:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B1818, B1825;
  var v1, v2: LongInt;
  begin
    case PC of
      1818: goto B1818;
      1825: goto B1825;
    else D.Trap('invalid continuation') end;
  B1818:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1825;
    D.Enter(80,D.Frame^);
    Exit;
  B1825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B1826, B1833;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1826: goto B1826;
      1833: goto B1833;
    else D.Trap('invalid continuation') end;
  B1826:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 1833;
    D.Enter(80,D.Frame^);
    Exit;
  B1833:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B1834, B1841;
  var v1, v2: LongInt;
  begin
    case PC of
      1834: goto B1834;
      1841: goto B1841;
    else D.Trap('invalid continuation') end;
  B1834:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1841;
    D.Enter(80,D.Frame^);
    Exit;
  B1841:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B1842, B1852, B1858, B1865, B1866, B1868, B1885, B1887, B1893, B1895, B1901, B1904, B1906;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1842: goto B1842;
      1852: goto B1852;
      1858: goto B1858;
      1865: goto B1865;
      1866: goto B1866;
      1868: goto B1868;
      1885: goto B1885;
      1887: goto B1887;
      1893: goto B1893;
      1895: goto B1895;
      1901: goto B1901;
      1904: goto B1904;
      1906: goto B1906;
    else D.Trap('invalid continuation') end;
  B1842:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(37)];
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1865); goto B1865 end;
  B1865:
    D.ReturnFrame();
    Exit;
  B1866:
    PC := 1868;
    D.Enter(67,D.Frame^);
    Exit;
  B1868:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Global(37)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(38)] := v2;
    v3 := D.Words[D.Global(21)];
    D.Words[D.Global(39)] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1887); goto B1887 end else begin D.Step(1885); goto B1885 end;
  B1885:
    PC := 1887;
    D.Enter(81,D.Frame^);
    Exit;
  B1887:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1893); goto B1893 end;
  B1893:
    PC := 1895;
    D.Enter(83,D.Frame^);
    Exit;
  B1895:
    v1 := D.Words[D.Global(29)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1904;
    D.Enter(82,D.Frame^);
    Exit;
  B1904:
    PC := 1906;
    D.Enter(68,D.Frame^);
    Exit;
  B1906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1907, B1911, B1915, B1917, B1922, B1927, B1936, B1938, B1940;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1907: goto B1907;
      1911: goto B1911;
      1915: goto B1915;
      1917: goto B1917;
      1922: goto B1922;
      1927: goto B1927;
      1936: goto B1936;
      1938: goto B1938;
      1940: goto B1940;
    else D.Trap('invalid continuation') end;
  B1907:
    D.Reserve(2);
    PC := 1911;
    D.Enter(28,D.Frame^);
    Exit;
  B1911:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1915;
    D.Enter(25,D.Frame^);
    Exit;
  B1915:
    PC := 1917;
    D.Enter(79,D.Frame^);
    Exit;
  B1917:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(20)] := v1;
    PC := 1927;
    D.Enter(73,D.Frame^);
    Exit;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1936); goto B1936 end;
  B1936:
    PC := 1938;
    D.Enter(29,D.Frame^);
    Exit;
  B1938:
    PC := 1940;
    D.Enter(64,D.Frame^);
    Exit;
  B1940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1941, B1960, B1961, B1966, B1968, B1970, B2000, B2004;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1941: goto B1941;
      1960: goto B1960;
      1961: goto B1961;
      1966: goto B1966;
      1968: goto B1968;
      1970: goto B1970;
      2000: goto B2000;
      2004: goto B2004;
    else D.Trap('invalid continuation') end;
  B1941:
    D.Reserve(1);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(21)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1960); goto B1960 end;
  B1960:
    D.ReturnFrame();
    Exit;
  B1961:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1966); goto B1966 end;
  B1966:
    PC := 1968;
    D.Enter(73,D.Frame^);
    Exit;
  B1968:
    begin D.Step(2000); goto B2000 end;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(21)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v1,v4,v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(21)];
    if (v9<0) or (v9>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(0);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(21)];
    D.ResultWord(v10);
    D.ResultWord(255);
    D.ResultWord(v11);
    PC := 2000;
    D.Enter(75,D.Frame^);
    Exit;
  B2000:
    D.ResultWord(0);
    PC := 2004;
    D.Invoke(D.Target(2),13);
    Exit;
  B2004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B2005, B2016, B2027, B2029, B2038;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2005: goto B2005;
      2016: goto B2016;
      2027: goto B2027;
      2029: goto B2029;
      2038: goto B2038;
    else D.Trap('invalid continuation') end;
  B2005:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2038); goto B2038 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2027); goto B2027 end;
  B2027:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2016); goto B2016 end else begin D.Step(2038); goto B2038 end;
  B2038:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2040, B2048, B2052, B2054, B2057, B2059, B2061, B2067, B2073, B2076, B2078, B2083, B2086, B2088, B2092, B2094, B2096, B2105, B2109, B2125, B2130, B2132, B2161, B2166, B2177, B2182, B2195, B2206, B2211, B2219, B2224, B2232, B2234, B2238, B2244, B2254, B2262, B2266, B2272, B2279, B2282, B2288, B2293, B2295, B2297, B2303, B2304, B2313, B2315, B2324, B2326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2040: goto B2040;
      2048: goto B2048;
      2052: goto B2052;
      2054: goto B2054;
      2057: goto B2057;
      2059: goto B2059;
      2061: goto B2061;
      2067: goto B2067;
      2073: goto B2073;
      2076: goto B2076;
      2078: goto B2078;
      2083: goto B2083;
      2086: goto B2086;
      2088: goto B2088;
      2092: goto B2092;
      2094: goto B2094;
      2096: goto B2096;
      2105: goto B2105;
      2109: goto B2109;
      2125: goto B2125;
      2130: goto B2130;
      2132: goto B2132;
      2161: goto B2161;
      2166: goto B2166;
      2177: goto B2177;
      2182: goto B2182;
      2195: goto B2195;
      2206: goto B2206;
      2211: goto B2211;
      2219: goto B2219;
      2224: goto B2224;
      2232: goto B2232;
      2234: goto B2234;
      2238: goto B2238;
      2244: goto B2244;
      2254: goto B2254;
      2262: goto B2262;
      2266: goto B2266;
      2272: goto B2272;
      2279: goto B2279;
      2282: goto B2282;
      2288: goto B2288;
      2293: goto B2293;
      2295: goto B2295;
      2297: goto B2297;
      2303: goto B2303;
      2304: goto B2304;
      2313: goto B2313;
      2315: goto B2315;
      2324: goto B2324;
      2326: goto B2326;
    else D.Trap('invalid continuation') end;
  B2040:
    D.Reserve(9);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 2048;
    D.Enter(84,D.Frame^);
    Exit;
  B2048:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(2061); goto B2061 end else begin D.Step(2052); goto B2052 end;
  B2052:
    PC := 2054;
    D.Enter(28,D.Frame^);
    Exit;
  B2054:
    PC := 2057;
    D.Invoke(D.Target(2),9);
    Exit;
  B2057:
    PC := 2059;
    D.Enter(79,D.Frame^);
    Exit;
  B2059:
    PC := 2061;
    D.Enter(29,D.Frame^);
    Exit;
  B2061:
    D.Words[D.Global(25)] := 1;
    PC := 2067;
    D.Invoke(D.Target(3),5);
    Exit;
  B2067:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    PC := 2076;
    D.IndirectCall();
    Exit;
  B2076:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2078); goto B2078 end;
  B2078:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B2083:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2086); goto B2086 end;
  B2086:
    PC := 2088;
    D.Enter(64,D.Frame^);
    Exit;
  B2088:
    D.Words[D.Global(25)] := 0;
    D.ReturnFrame();
    Exit;
  B2092:
    PC := 2094;
    D.Enter(28,D.Frame^);
    Exit;
  B2094:
    PC := 2096;
    D.Enter(67,D.Frame^);
    Exit;
  B2096:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2105); goto B2105 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2109;
    D.Enter(25,D.Frame^);
    Exit;
  B2109:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2132); goto B2132 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(22)];
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v1,v7,v10);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v11,v12)] := Byte(0);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2177); goto B2177 end;
  B2177:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2161); goto B2161 end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2195); goto B2195 end;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(2211); goto B2211 end else begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2195); goto B2195 end;
  B2211:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 12);
    if v2=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2224); goto B2224 end;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2232;
    D.Invoke(D.Target(2),6);
    Exit;
  B2232:
    begin D.Step(2254); goto B2254 end;
  B2234:
    D.ResultWord(0);
    PC := 2238;
    D.Invoke(D.Target(2),13);
    Exit;
  B2238:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 2244;
    D.Enter(26,D.Frame^);
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2254;
    D.Invoke(D.Target(2),6);
    Exit;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(21)] := v3;
    D.Words[D.Global(5)] := v3;
    begin D.Step(2262); goto B2262 end;
  B2262:
    D.ResultWord(0);
    PC := 2266;
    D.Invoke(D.Target(2),13);
    Exit;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2279); goto B2279 end;
  B2279:
    PC := 2282;
    D.Invoke(D.Target(3),5);
    Exit;
  B2282:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2288); goto B2288 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Store(v2);
    PC := 2293;
    D.IndirectCall();
    Exit;
  B2293:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2295); goto B2295 end;
  B2295:
    PC := 2297;
    D.Enter(29,D.Frame^);
    Exit;
  B2297:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    PC := 2303;
    D.Enter(68,D.Frame^);
    Exit;
  B2303:
    D.ReturnFrame();
    Exit;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2313); goto B2313 end;
  B2313:
    PC := 2315;
    D.Enter(29,D.Frame^);
    Exit;
  B2315:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(25)] := 0;
    PC := 2324;
    D.Enter(64,D.Frame^);
    Exit;
  B2324:
    PC := 2326;
    D.Enter(68,D.Frame^);
    Exit;
  B2326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2327;
  var v1, v2: LongInt;
  begin
    case PC of
      2327: goto B2327;
    else D.Trap('invalid continuation') end;
  B2327:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2334, B2342, B2359, B2364, B2369, B2371, B2401, B2406, B2417, B2422, B2435, B2446, B2451, B2459, B2464, B2472, B2474, B2478, B2484, B2494, B2502, B2506, B2508;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2334: goto B2334;
      2342: goto B2342;
      2359: goto B2359;
      2364: goto B2364;
      2369: goto B2369;
      2371: goto B2371;
      2401: goto B2401;
      2406: goto B2406;
      2417: goto B2417;
      2422: goto B2422;
      2435: goto B2435;
      2446: goto B2446;
      2451: goto B2451;
      2459: goto B2459;
      2464: goto B2464;
      2472: goto B2472;
      2474: goto B2474;
      2478: goto B2478;
      2484: goto B2484;
      2494: goto B2494;
      2502: goto B2502;
      2506: goto B2506;
      2508: goto B2508;
    else D.Trap('invalid continuation') end;
  B2334:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2342;
    D.Enter(28,D.Frame^);
    Exit;
  B2342:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(20)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2359;
    D.Enter(25,D.Frame^);
    Exit;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2502); goto B2502 end else begin D.Step(2364); goto B2364 end;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2371); goto B2371 end;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(22)];
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v1,v7,v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v11,v12)] := Byte(0);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2406); goto B2406 end;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2401); goto B2401 end;
  B2422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2435); goto B2435 end;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(2451); goto B2451 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2435); goto B2435 end;
  B2451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2502); goto B2502 end else begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 12);
    if v2=0 then begin D.Step(2474); goto B2474 end else begin D.Step(2464); goto B2464 end;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2472;
    D.Invoke(D.Target(2),6);
    Exit;
  B2472:
    begin D.Step(2494); goto B2494 end;
  B2474:
    D.ResultWord(0);
    PC := 2478;
    D.Invoke(D.Target(2),13);
    Exit;
  B2478:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 2484;
    D.Enter(26,D.Frame^);
    Exit;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2494;
    D.Invoke(D.Target(2),6);
    Exit;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(21)] := v3;
    D.Words[D.Global(5)] := v3;
    begin D.Step(2502); goto B2502 end;
  B2502:
    D.ResultWord(0);
    PC := 2506;
    D.Invoke(D.Target(2),13);
    Exit;
  B2506:
    PC := 2508;
    D.Enter(29,D.Frame^);
    Exit;
  B2508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2509, B2515, B2517, B2527, B2539, B2544, B2547, B2553, B2558, B2560;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2509: goto B2509;
      2515: goto B2515;
      2517: goto B2517;
      2527: goto B2527;
      2539: goto B2539;
      2544: goto B2544;
      2547: goto B2547;
      2553: goto B2553;
      2558: goto B2558;
      2560: goto B2560;
    else D.Trap('invalid continuation') end;
  B2509:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2515); goto B2515 end;
  B2515:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(255) - (v2));
    v4 := LongInt(Int64(v3) + (8));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(256) - (v1));
    v3 := LongInt(Int64(v2) + (8));
    v4 := SarLongInt(v3,3 and 31);
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(2547); goto B2547 end else begin D.Step(2544); goto B2544 end;
  B2544:
    D.Trap('TRAP 72');
    Exit;
  B2547:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2560); goto B2560 end else begin D.Step(2553); goto B2553 end;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(22)] := v1;
    PC := 2558;
    D.Enter(35,D.Frame^);
    Exit;
  B2558:
    PC := 2560;
    D.Enter(34,D.Frame^);
    Exit;
  B2560:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2561;
  var v1: LongInt;
  begin
    case PC of
      2561: goto B2561;
    else D.Trap('invalid continuation') end;
  B2561:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2564;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2564: goto B2564;
    else D.Trap('invalid continuation') end;
  B2564:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2577;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2577: goto B2577;
    else D.Trap('invalid continuation') end;
  B2577:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2586;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2586: goto B2586;
    else D.Trap('invalid continuation') end;
  B2586:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2599;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2599: goto B2599;
    else D.Trap('invalid continuation') end;
  B2599:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2608, B2618, B2620;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2608: goto B2608;
      2618: goto B2618;
      2620: goto B2620;
    else D.Trap('invalid continuation') end;
  B2608:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2618;
    D.Enter(75,D.Frame^);
    Exit;
  B2618:
    PC := 2620;
    D.Enter(35,D.Frame^);
    Exit;
  B2620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2621, B2630, B2633, B2635, B2636, B2644;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2621: goto B2621;
      2630: goto B2630;
      2633: goto B2633;
      2635: goto B2635;
      2636: goto B2636;
      2644: goto B2644;
    else D.Trap('invalid continuation') end;
  B2621:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2633); goto B2633 end end else begin D.Step(2630); goto B2630 end;
  B2630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(2633); goto B2633 end;
  B2633:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2635); goto B2635 end;
  B2635:
    D.ReturnFrame();
    Exit;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2644;
    D.Enter(75,D.Frame^);
    Exit;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(20)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B2648, B2655, B2668, B2674, B2691, B2709, B2740, B2742, B2764, B2779, B2785, B2799, B2814, B2818, B2825, B2826;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2648: goto B2648;
      2655: goto B2655;
      2668: goto B2668;
      2674: goto B2674;
      2691: goto B2691;
      2709: goto B2709;
      2740: goto B2740;
      2742: goto B2742;
      2764: goto B2764;
      2779: goto B2779;
      2785: goto B2785;
      2799: goto B2799;
      2814: goto B2814;
      2818: goto B2818;
      2825: goto B2825;
      2826: goto B2826;
    else D.Trap('invalid continuation') end;
  B2648:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2655;
    D.Invoke(D.Target(2),1);
    Exit;
  B2655:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2742); goto B2742 end else begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2674;
    D.Enter(17,D.Frame^);
    Exit;
  B2674:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2691); goto B2691 end;
  B2691:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2709); goto B2709 end;
  B2709:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(21)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Global(21)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(0);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Global(21)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v11);
    D.ResultWord(255);
    D.ResultWord(v13);
    PC := 2740;
    D.Enter(75,D.Frame^);
    Exit;
  B2740:
    begin D.Step(2799); goto B2799 end;
  B2742:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord(v8 = 32);
    if v9=0 then begin D.Step(2799); goto B2799 end else begin D.Step(2764); goto B2764 end;
  B2764:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v1 = v5);
    if v6=0 then begin D.Step(2799); goto B2799 end else begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2785;
    D.Enter(17,D.Frame^);
    Exit;
  B2785:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v5);
    PC := 2799;
    D.Enter(75,D.Frame^);
    Exit;
  B2799:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(21)] := v2;
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v3 > 254);
    if v4=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2814); goto B2814 end;
  B2814:
    D.ResultWord(254);
    PC := 2818;
    D.Enter(26,D.Frame^);
    Exit;
  B2818:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2825); goto B2825 end;
  B2825:
    PC := 2826;
    D.Enter(3,D.Frame^);
    Exit;
  B2826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2827, B2841, B2844, B2848, B2861, B2864, B2875, B2877, B2878, B2886, B2888;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2827: goto B2827;
      2841: goto B2841;
      2844: goto B2844;
      2848: goto B2848;
      2861: goto B2861;
      2864: goto B2864;
      2875: goto B2875;
      2877: goto B2877;
      2878: goto B2878;
      2886: goto B2886;
      2888: goto B2888;
    else D.Trap('invalid continuation') end;
  B2827:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v3 > 254);
    if v4=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2841); goto B2841 end;
  B2841:
    D.Trap('TRAP 72');
    Exit;
  B2844:
    v1 := D.Words[D.Global(32)];
    if v1=0 then begin D.Step(2864); goto B2864 end else begin D.Step(2848); goto B2848 end;
  B2848:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2864); goto B2864 end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2864;
    D.Enter(39,D.Frame^);
    Exit;
  B2864:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(2878); goto B2878 end else begin D.Step(2875); goto B2875 end;
  B2875:
    PC := 2877;
    D.Enter(85,D.Frame^);
    Exit;
  B2877:
    D.ReturnFrame();
    Exit;
  B2878:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Global(22)] := v2;
    PC := 2886;
    D.Enter(35,D.Frame^);
    Exit;
  B2886:
    PC := 2888;
    D.Enter(85,D.Frame^);
    Exit;
  B2888:
    D.Words[D.Global(25)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B2892, B2906, B2907, B2912, B2913, B2917, B2919, B2923, B2925, B2927, B2928, B2932, B2938, B2939, B2945, B2948, B2956, B2963, B2965, B2969, B2995, B3000, B3010, B3022, B3034, B3049, B3051, B3055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2892: goto B2892;
      2906: goto B2906;
      2907: goto B2907;
      2912: goto B2912;
      2913: goto B2913;
      2917: goto B2917;
      2919: goto B2919;
      2923: goto B2923;
      2925: goto B2925;
      2927: goto B2927;
      2928: goto B2928;
      2932: goto B2932;
      2938: goto B2938;
      2939: goto B2939;
      2945: goto B2945;
      2948: goto B2948;
      2956: goto B2956;
      2963: goto B2963;
      2965: goto B2965;
      2969: goto B2969;
      2995: goto B2995;
      3000: goto B3000;
      3010: goto B3010;
      3022: goto B3022;
      3034: goto B3034;
      3049: goto B3049;
      3051: goto B3051;
      3055: goto B3055;
    else D.Trap('invalid continuation') end;
  B2892:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2907); goto B2907 end else begin D.Step(2906); goto B2906 end;
  B2906:
    D.ReturnFrame();
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2913); goto B2913 end else begin D.Step(2912); goto B2912 end;
  B2912:
    D.ReturnFrame();
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2917); goto B2917 end;
  B2917:
    PC := 2919;
    D.Enter(28,D.Frame^);
    Exit;
  B2919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2923;
    D.Enter(25,D.Frame^);
    Exit;
  B2923:
    PC := 2925;
    D.Enter(35,D.Frame^);
    Exit;
  B2925:
    PC := 2927;
    D.Enter(29,D.Frame^);
    Exit;
  B2927:
    D.ReturnFrame();
    Exit;
  B2928:
    D.ResultWord(1);
    PC := 2932;
    D.Invoke(D.Target(2),28);
    Exit;
  B2932:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2939); goto B2939 end else begin D.Step(2938); goto B2938 end;
  B2938:
    D.ReturnFrame();
    Exit;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2948); goto B2948 end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2948); goto B2948 end;
  B2948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(2963); goto B2963 end else begin D.Step(2956); goto B2956 end;
  B2956:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(2963); goto B2963 end;
  B2963:
    PC := 2965;
    D.Enter(28,D.Frame^);
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2969;
    D.Enter(25,D.Frame^);
    Exit;
  B2969:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v7 <= v8);
    if v9=0 then begin D.Step(3034); goto B3034 end else begin D.Step(2995); goto B2995 end;
  B2995:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3010); goto B3010 end else begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    begin D.Step(3022); goto B3022 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    begin D.Step(3022); goto B3022 end;
  B3022:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2995); goto B2995 end else begin D.Step(3034); goto B3034 end;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 3049;
    D.Invoke(D.Target(2),6);
    Exit;
  B3049:
    PC := 3051;
    D.Enter(29,D.Frame^);
    Exit;
  B3051:
    D.ResultWord(0);
    PC := 3055;
    D.Invoke(D.Target(2),28);
    Exit;
  B3055:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3056, B3063, B3069, B3070, B3074, B3079, B3085, B3089, B3090, B3095, B3101, B3106, B3108, B3113, B3119, B3124, B3126, B3131, B3135, B3136, B3140, B3142, B3147, B3151, B3153, B3162, B3165, B3169, B3171, B3177, B3185, B3194, B3198, B3209, B3214, B3226, B3230, B3245, B3254, B3256, B3260, B3264;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3056: goto B3056;
      3063: goto B3063;
      3069: goto B3069;
      3070: goto B3070;
      3074: goto B3074;
      3079: goto B3079;
      3085: goto B3085;
      3089: goto B3089;
      3090: goto B3090;
      3095: goto B3095;
      3101: goto B3101;
      3106: goto B3106;
      3108: goto B3108;
      3113: goto B3113;
      3119: goto B3119;
      3124: goto B3124;
      3126: goto B3126;
      3131: goto B3131;
      3135: goto B3135;
      3136: goto B3136;
      3140: goto B3140;
      3142: goto B3142;
      3147: goto B3147;
      3151: goto B3151;
      3153: goto B3153;
      3162: goto B3162;
      3165: goto B3165;
      3169: goto B3169;
      3171: goto B3171;
      3177: goto B3177;
      3185: goto B3185;
      3194: goto B3194;
      3198: goto B3198;
      3209: goto B3209;
      3214: goto B3214;
      3226: goto B3226;
      3230: goto B3230;
      3245: goto B3245;
      3254: goto B3254;
      3256: goto B3256;
      3260: goto B3260;
      3264: goto B3264;
    else D.Trap('invalid continuation') end;
  B3056:
    D.SaveValues();
    D.Reserve(5);
    D.ResultWord(0);
    PC := 3063;
    D.Invoke(D.Target(2),28);
    Exit;
  B3063:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3070); goto B3070 end else begin D.Step(3069); goto B3069 end;
  B3069:
    D.ReturnFrame();
    Exit;
  B3070:
    D.ResultWord(0);
    PC := 3074;
    D.Invoke(D.Target(2),27);
    Exit;
  B3074:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3090); goto B3090 end else begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3085;
    D.Enter(86,D.Frame^);
    Exit;
  B3085:
    D.ResultWord(1);
    PC := 3089;
    D.Invoke(D.Target(2),27);
    Exit;
  B3089:
    D.ReturnFrame();
    Exit;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3106); goto B3106 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3101;
    D.Enter(86,D.Frame^);
    Exit;
  B3101:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3108); goto B3108 end;
  B3106:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3108); goto B3108 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3124); goto B3124 end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3119;
    D.Enter(86,D.Frame^);
    Exit;
  B3119:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3126); goto B3126 end;
  B3124:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3126); goto B3126 end;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3136); goto B3136 end else begin D.Step(3131); goto B3131 end;
  B3131:
    D.ResultWord(1);
    PC := 3135;
    D.Invoke(D.Target(2),27);
    Exit;
  B3135:
    D.ReturnFrame();
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3140;
    D.Invoke(D.Target(2),28);
    Exit;
  B3140:
    PC := 3142;
    D.Enter(28,D.Frame^);
    Exit;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3151); goto B3151 end else begin D.Step(3147); goto B3147 end;
  B3147:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(3153); goto B3153 end;
  B3151:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(3153); goto B3153 end;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 1;
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3162); goto B3162 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3169); goto B3169 end else begin D.Step(3165); goto B3165 end;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3171); goto B3171 end;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3171); goto B3171 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3245); goto B3245 end else begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(3245); goto B3245 end else begin D.Step(3185); goto B3185 end;
  B3185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3245); goto B3245 end else begin D.Step(3194); goto B3194 end;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3198;
    D.Enter(25,D.Frame^);
    Exit;
  B3198:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(3214); goto B3214 end else begin D.Step(3209); goto B3209 end;
  B3209:
    D.Words[D.Check(D.Frame^+9)] := 32;
    begin D.Step(3226); goto B3226 end;
  B3214:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(3226); goto B3226 end;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3230;
    D.Invoke(D.Target(2),1);
    Exit;
  B3230:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3194); goto B3194 end else begin D.Step(3245); goto B3245 end;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3162); goto B3162 end else begin D.Step(3254); goto B3254 end;
  B3254:
    PC := 3256;
    D.Enter(29,D.Frame^);
    Exit;
  B3256:
    D.ResultWord(1);
    PC := 3260;
    D.Invoke(D.Target(2),27);
    Exit;
  B3260:
    D.ResultWord(0);
    PC := 3264;
    D.Invoke(D.Target(2),28);
    Exit;
  B3264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3265, B3275, B3278, B3283, B3285, B3290, B3292, B3302, B3304, B3311, B3315, B3342, B3347, B3348, B3352, B3356, B3357, B3365, B3370, B3374, B3375, B3379, B3380, B3385, B3386, B3393, B3398, B3402, B3403, B3407, B3412, B3413, B3418, B3419, B3424, B3432, B3437, B3441, B3442, B3446, B3447, B3452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3265: goto B3265;
      3275: goto B3275;
      3278: goto B3278;
      3283: goto B3283;
      3285: goto B3285;
      3290: goto B3290;
      3292: goto B3292;
      3302: goto B3302;
      3304: goto B3304;
      3311: goto B3311;
      3315: goto B3315;
      3342: goto B3342;
      3347: goto B3347;
      3348: goto B3348;
      3352: goto B3352;
      3356: goto B3356;
      3357: goto B3357;
      3365: goto B3365;
      3370: goto B3370;
      3374: goto B3374;
      3375: goto B3375;
      3379: goto B3379;
      3380: goto B3380;
      3385: goto B3385;
      3386: goto B3386;
      3393: goto B3393;
      3398: goto B3398;
      3402: goto B3402;
      3403: goto B3403;
      3407: goto B3407;
      3412: goto B3412;
      3413: goto B3413;
      3418: goto B3418;
      3419: goto B3419;
      3424: goto B3424;
      3432: goto B3432;
      3437: goto B3437;
      3441: goto B3441;
      3442: goto B3442;
      3446: goto B3446;
      3447: goto B3447;
      3452: goto B3452;
    else D.Trap('invalid continuation') end;
  B3265:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 254);
    if v4=0 then begin D.Step(3278); goto B3278 end else begin D.Step(3275); goto B3275 end;
  B3275:
    D.Words[D.Check(D.Frame^+4)] := 254;
    begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3285); goto B3285 end else begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(3292); goto B3292 end else begin D.Step(3290); goto B3290 end;
  B3290:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3292); goto B3292 end;
  B3292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(3304); goto B3304 end else begin D.Step(3302); goto B3302 end;
  B3302:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3304); goto B3304 end;
  B3304:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3315); goto B3315 end else begin D.Step(3311); goto B3311 end;
  B3311:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3315); goto B3315 end;
  B3315:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Global(21)] := v7;
    D.Words[D.Global(5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(20)] := v8;
    D.Words[D.Global(7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(3386); goto B3386 end else begin D.Step(3342); goto B3342 end;
  B3342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3347); goto B3347 end;
  B3347:
    D.ReturnFrame();
    Exit;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3357); goto B3357 end else begin D.Step(3352); goto B3352 end;
  B3352:
    D.ResultWord(13);
    PC := 3356;
    D.Invoke(D.Target(2),1);
    Exit;
  B3356:
    D.ReturnFrame();
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3380); goto B3380 end else begin D.Step(3365); goto B3365 end;
  B3365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3375); goto B3375 end else begin D.Step(3370); goto B3370 end;
  B3370:
    D.ResultWord(1);
    PC := 3374;
    D.Invoke(D.Target(2),22);
    Exit;
  B3374:
    D.ReturnFrame();
    Exit;
  B3375:
    D.ResultWord(1);
    PC := 3379;
    D.Invoke(D.Target(2),20);
    Exit;
  B3379:
    D.ReturnFrame();
    Exit;
  B3380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3385;
    D.Invoke(D.Target(2),8);
    Exit;
  B3385:
    D.ReturnFrame();
    Exit;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3419); goto B3419 end else begin D.Step(3393); goto B3393 end;
  B3393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3398); goto B3398 end;
  B3398:
    D.ResultWord(10);
    PC := 3402;
    D.Invoke(D.Target(2),1);
    Exit;
  B3402:
    D.ReturnFrame();
    Exit;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3413); goto B3413 end else begin D.Step(3407); goto B3407 end;
  B3407:
    D.ResultWord(30);
    PC := 3412;
    D.Invoke(D.Target(2),1);
    Exit;
  B3412:
    D.ReturnFrame();
    Exit;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3418;
    D.Invoke(D.Target(2),8);
    Exit;
  B3418:
    D.ReturnFrame();
    Exit;
  B3419:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3447); goto B3447 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3447); goto B3447 end else begin D.Step(3432); goto B3432 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3442); goto B3442 end else begin D.Step(3437); goto B3437 end;
  B3437:
    D.ResultWord(1);
    PC := 3441;
    D.Invoke(D.Target(2),21);
    Exit;
  B3441:
    D.ReturnFrame();
    Exit;
  B3442:
    D.ResultWord(1);
    PC := 3446;
    D.Invoke(D.Target(2),19);
    Exit;
  B3446:
    D.ReturnFrame();
    Exit;
  B3447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3452;
    D.Invoke(D.Target(2),8);
    Exit;
  B3452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3453;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3453: goto B3453;
    else D.Trap('invalid continuation') end;
  B3453:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3466, B3472;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3466: goto B3466;
      3472: goto B3472;
    else D.Trap('invalid continuation') end;
  B3466:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3472;
    D.Enter(25,D.Frame^);
    Exit;
  B3472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3473, B3479;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3473: goto B3473;
      3479: goto B3479;
    else D.Trap('invalid continuation') end;
  B3473:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3479;
    D.Enter(25,D.Frame^);
    Exit;
  B3479:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3480, B3500, B3501, B3518, B3540, B3542, B3550, B3555, B3557, B3563, B3565, B3569, B3574, B3576, B3578, B3582, B3589, B3593, B3595, B3600, B3606, B3611, B3612, B3614, B3620, B3639, B3660, B3663, B3665, B3667;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3480: goto B3480;
      3500: goto B3500;
      3501: goto B3501;
      3518: goto B3518;
      3540: goto B3540;
      3542: goto B3542;
      3550: goto B3550;
      3555: goto B3555;
      3557: goto B3557;
      3563: goto B3563;
      3565: goto B3565;
      3569: goto B3569;
      3574: goto B3574;
      3576: goto B3576;
      3578: goto B3578;
      3582: goto B3582;
      3589: goto B3589;
      3593: goto B3593;
      3595: goto B3595;
      3600: goto B3600;
      3606: goto B3606;
      3611: goto B3611;
      3612: goto B3612;
      3614: goto B3614;
      3620: goto B3620;
      3639: goto B3639;
      3660: goto B3660;
      3663: goto B3663;
      3665: goto B3665;
      3667: goto B3667;
    else D.Trap('invalid continuation') end;
  B3480:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Global(21)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(3501); goto B3501 end else begin D.Step(3500); goto B3500 end;
  B3500:
    D.ReturnFrame();
    Exit;
  B3501:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Global(11)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(3557); goto B3557 end else begin D.Step(3518); goto B3518 end;
  B3518:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Global(11)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v7)];
    v9 := Ord(v8 <> 32);
    if v9=0 then begin D.Step(3557); goto B3557 end else begin D.Step(3540); goto B3540 end;
  B3540:
    PC := 3542;
    D.Enter(28,D.Frame^);
    Exit;
  B3542:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 3550;
    D.Enter(26,D.Frame^);
    Exit;
  B3550:
    D.ResultWord(32);
    PC := 3555;
    D.Invoke(D.Target(2),1);
    Exit;
  B3555:
    PC := 3557;
    D.Enter(29,D.Frame^);
    Exit;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 254);
    if v2=0 then begin D.Step(3576); goto B3576 end else begin D.Step(3563); goto B3563 end;
  B3563:
    PC := 3565;
    D.Enter(28,D.Frame^);
    Exit;
  B3565:
    D.ResultWord(254);
    PC := 3569;
    D.Enter(26,D.Frame^);
    Exit;
  B3569:
    D.ResultWord(32);
    PC := 3574;
    D.Invoke(D.Target(2),1);
    Exit;
  B3574:
    PC := 3576;
    D.Enter(29,D.Frame^);
    Exit;
  B3576:
    PC := 3578;
    D.Enter(67,D.Frame^);
    Exit;
  B3578:
    D.ResultWord(1);
    PC := 3582;
    D.Invoke(D.Target(2),23);
    Exit;
  B3582:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 3589;
    D.Enter(28,D.Frame^);
    Exit;
  B3589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3593;
    D.Invoke(D.Target(2),1);
    Exit;
  B3593:
    PC := 3595;
    D.Enter(29,D.Frame^);
    Exit;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3600;
    D.Enter(17,D.Frame^);
    Exit;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 254);
    if v2=0 then begin D.Step(3611); goto B3611 end else begin D.Step(3606); goto B3606 end;
  B3606:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3612); goto B3612 end;
  B3611:
    PC := 3612;
    D.Enter(3,D.Frame^);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3614); goto B3614 end;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3620); goto B3620 end;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(3614); goto B3614 end;
  B3639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(21)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    PC := 3660;
    D.Enter(75,D.Frame^);
    Exit;
  B3660:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(3665); goto B3665 end else begin D.Step(3663); goto B3663 end;
  B3663:
    PC := 3665;
    D.Enter(35,D.Frame^);
    Exit;
  B3665:
    PC := 3667;
    D.Enter(68,D.Frame^);
    Exit;
  B3667:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3668, B3687, B3688, B3690, B3694, B3704, B3718, B3723, B3742, B3755, B3758, B3760, B3762, B3777, B3793, B3795, B3803, B3817, B3819, B3821;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3668: goto B3668;
      3687: goto B3687;
      3688: goto B3688;
      3690: goto B3690;
      3694: goto B3694;
      3704: goto B3704;
      3718: goto B3718;
      3723: goto B3723;
      3742: goto B3742;
      3755: goto B3755;
      3758: goto B3758;
      3760: goto B3760;
      3762: goto B3762;
      3777: goto B3777;
      3793: goto B3793;
      3795: goto B3795;
      3803: goto B3803;
      3817: goto B3817;
      3819: goto B3819;
      3821: goto B3821;
    else D.Trap('invalid continuation') end;
  B3668:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(21)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3687); goto B3687 end;
  B3687:
    D.ReturnFrame();
    Exit;
  B3688:
    PC := 3690;
    D.Enter(67,D.Frame^);
    Exit;
  B3690:
    D.ResultWord(1);
    PC := 3694;
    D.Invoke(D.Target(2),25);
    Exit;
  B3694:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 3704;
    D.Enter(17,D.Frame^);
    Exit;
  B3704:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3742); goto B3742 end else begin D.Step(3723); goto B3723 end;
  B3723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(3718); goto B3718 end;
  B3742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 3755;
    D.Enter(75,D.Frame^);
    Exit;
  B3755:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3758); goto B3758 end;
  B3758:
    PC := 3760;
    D.Enter(35,D.Frame^);
    Exit;
  B3760:
    begin D.Step(3819); goto B3819 end;
  B3762:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Global(11)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3777); goto B3777 end;
  B3777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v5)];
    v7 := Ord(v6 <> 32);
    if v7=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3793); goto B3793 end;
  B3793:
    PC := 3795;
    D.Enter(28,D.Frame^);
    Exit;
  B3795:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 3803;
    D.Enter(26,D.Frame^);
    Exit;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v5)];
    D.ResultWord(v6);
    PC := 3817;
    D.Invoke(D.Target(2),1);
    Exit;
  B3817:
    PC := 3819;
    D.Enter(29,D.Frame^);
    Exit;
  B3819:
    PC := 3821;
    D.Enter(68,D.Frame^);
    Exit;
  B3821:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B3822, B3829, B3844, B3854, B3858;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3822: goto B3822;
      3829: goto B3829;
      3844: goto B3844;
      3854: goto B3854;
      3858: goto B3858;
    else D.Trap('invalid continuation') end;
  B3822:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 192);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3858); goto B3858 end end else begin D.Step(3829); goto B3829 end;
  B3829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := LongInt(Int64(v2) - (65));
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(67108863) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3858); goto B3858 end end else begin D.Step(3844); goto B3844 end;
  B3844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3858); goto B3858 end end else begin D.Step(3854); goto B3854 end;
  B3854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 95);
    D.ResultWord(v2);
    begin D.Step(3858); goto B3858 end;
  B3858:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B3859, B3866, B3869, B3872, B3876;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3859: goto B3859;
      3866: goto B3866;
      3869: goto B3869;
      3872: goto B3872;
      3876: goto B3876;
    else D.Trap('invalid continuation') end;
  B3859:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3876); goto B3876 end end else begin D.Step(3866); goto B3866 end;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3869;
    D.Enter(87,D.Frame^);
    Exit;
  B3869:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3876); goto B3876 end end else begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 95);
    D.ResultWord(v2);
    begin D.Step(3876); goto B3876 end;
  B3876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3877, B3892, B3893, B3899, B3911, B3916, B3928, B3933, B3938, B3947, B3949, B3954, B3963, B3965, B3970, B3975, B3984, B3986, B3991, B4000, B4002, B4007, B4012, B4015, B4021, B4022, B4031, B4036, B4041, B4063, B4069, B4075, B4083, B4085, B4087;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3877: goto B3877;
      3892: goto B3892;
      3893: goto B3893;
      3899: goto B3899;
      3911: goto B3911;
      3916: goto B3916;
      3928: goto B3928;
      3933: goto B3933;
      3938: goto B3938;
      3947: goto B3947;
      3949: goto B3949;
      3954: goto B3954;
      3963: goto B3963;
      3965: goto B3965;
      3970: goto B3970;
      3975: goto B3975;
      3984: goto B3984;
      3986: goto B3986;
      3991: goto B3991;
      4000: goto B4000;
      4002: goto B4002;
      4007: goto B4007;
      4012: goto B4012;
      4015: goto B4015;
      4021: goto B4021;
      4022: goto B4022;
      4031: goto B4031;
      4036: goto B4036;
      4041: goto B4041;
      4063: goto B4063;
      4069: goto B4069;
      4075: goto B4075;
      4083: goto B4083;
      4085: goto B4085;
      4087: goto B4087;
    else D.Trap('invalid continuation') end;
  B3877:
    D.Reserve(4);
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(3893); goto B3893 end else begin D.Step(3892); goto B3892 end;
  B3892:
    D.ReturnFrame();
    Exit;
  B3893:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3899;
    D.Enter(17,D.Frame^);
    Exit;
  B3899:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(3911); goto B3911 end;
  B3911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3933); goto B3933 end else begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(3933); goto B3933 end else begin D.Step(3928); goto B3928 end;
  B3928:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3911); goto B3911 end;
  B3933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3970); goto B3970 end else begin D.Step(3938); goto B3938 end;
  B3938:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 3947;
    D.Enter(87,D.Frame^);
    Exit;
  B3947:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3970); goto B3970 end else begin D.Step(3949); goto B3949 end;
  B3949:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4015); goto B4015 end else begin D.Step(3954); goto B3954 end;
  B3954:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 3963;
    D.Enter(87,D.Frame^);
    Exit;
  B3963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4015); goto B4015 end else begin D.Step(3965); goto B3965 end;
  B3965:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3949); goto B3949 end;
  B3970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4007); goto B4007 end else begin D.Step(3975); goto B3975 end;
  B3975:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 3984;
    D.Enter(88,D.Frame^);
    Exit;
  B3984:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4007); goto B4007 end else begin D.Step(3986); goto B3986 end;
  B3986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4015); goto B4015 end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4000;
    D.Enter(88,D.Frame^);
    Exit;
  B4000:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4015); goto B4015 end else begin D.Step(4002); goto B4002 end;
  B4002:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3986); goto B3986 end;
  B4007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4015); goto B4015 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4015); goto B4015 end;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4022); goto B4022 end else begin D.Step(4021); goto B4021 end;
  B4021:
    D.ReturnFrame();
    Exit;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.ResultWord(v3);
    PC := 4031;
    D.Invoke(D.Target(2),25);
    Exit;
  B4031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4036); goto B4036 end;
  B4036:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4063); goto B4063 end else begin D.Step(4041); goto B4041 end;
  B4041:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(4036); goto B4036 end;
  B4063:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4069;
    D.Enter(74,D.Frame^);
    Exit;
  B4069:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4083); goto B4083 end end else begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(4083); goto B4083 end;
  B4083:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4087); goto B4087 end else begin D.Step(4085); goto B4085 end;
  B4085:
    PC := 4087;
    D.Enter(35,D.Frame^);
    Exit;
  B4087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4088, B4095, B4096, B4102, B4121, B4125, B4130, B4142, B4147, B4152, B4161, B4163, B4168, B4179, B4181, B4186, B4191, B4200, B4202, B4207, B4218, B4220, B4225, B4230, B4233, B4239, B4240, B4246, B4253, B4259, B4262, B4264;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4088: goto B4088;
      4095: goto B4095;
      4096: goto B4096;
      4102: goto B4102;
      4121: goto B4121;
      4125: goto B4125;
      4130: goto B4130;
      4142: goto B4142;
      4147: goto B4147;
      4152: goto B4152;
      4161: goto B4161;
      4163: goto B4163;
      4168: goto B4168;
      4179: goto B4179;
      4181: goto B4181;
      4186: goto B4186;
      4191: goto B4191;
      4200: goto B4200;
      4202: goto B4202;
      4207: goto B4207;
      4218: goto B4218;
      4220: goto B4220;
      4225: goto B4225;
      4230: goto B4230;
      4233: goto B4233;
      4239: goto B4239;
      4240: goto B4240;
      4246: goto B4246;
      4253: goto B4253;
      4259: goto B4259;
      4262: goto B4262;
      4264: goto B4264;
    else D.Trap('invalid continuation') end;
  B4088:
    D.Reserve(3);
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4096); goto B4096 end else begin D.Step(4095); goto B4095 end;
  B4095:
    D.ReturnFrame();
    Exit;
  B4096:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4102;
    D.Enter(17,D.Frame^);
    Exit;
  B4102:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(4125); goto B4125 end else begin D.Step(4121); goto B4121 end;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4125); goto B4125 end;
  B4125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4147); goto B4147 end else begin D.Step(4130); goto B4130 end;
  B4130:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(4147); goto B4147 end else begin D.Step(4142); goto B4142 end;
  B4142:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4125); goto B4125 end;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4186); goto B4186 end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4161;
    D.Enter(87,D.Frame^);
    Exit;
  B4161:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4186); goto B4186 end else begin D.Step(4163); goto B4163 end;
  B4163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4233); goto B4233 end else begin D.Step(4168); goto B4168 end;
  B4168:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 4179;
    D.Enter(87,D.Frame^);
    Exit;
  B4179:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4233); goto B4233 end else begin D.Step(4181); goto B4181 end;
  B4181:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4163); goto B4163 end;
  B4186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4191); goto B4191 end;
  B4191:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4200;
    D.Enter(88,D.Frame^);
    Exit;
  B4200:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4202); goto B4202 end;
  B4202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4233); goto B4233 end else begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 4218;
    D.Enter(88,D.Frame^);
    Exit;
  B4218:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4233); goto B4233 end else begin D.Step(4220); goto B4220 end;
  B4220:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4202); goto B4202 end;
  B4225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4233); goto B4233 end else begin D.Step(4230); goto B4230 end;
  B4230:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4233); goto B4233 end;
  B4233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(4240); goto B4240 end else begin D.Step(4239); goto B4239 end;
  B4239:
    D.ReturnFrame();
    Exit;
  B4240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4259); goto B4259 end else begin D.Step(4246); goto B4246 end;
  B4246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.ResultWord(v3);
    PC := 4253;
    D.Enter(32,D.Frame^);
    Exit;
  B4253:
    v1 := -(999);
    D.Words[D.Global(21)] := v1;
    begin D.Step(4259); goto B4259 end;
  B4259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4262;
    D.Enter(26,D.Frame^);
    Exit;
  B4262:
    PC := 4264;
    D.Enter(81,D.Frame^);
    Exit;
  B4264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4265, B4280, B4281, B4287, B4299, B4304, B4316, B4321, B4326, B4335, B4337, B4342, B4351, B4353, B4358, B4363, B4372, B4374, B4379, B4388, B4390, B4395, B4400, B4403, B4409, B4410, B4422, B4433, B4439, B4442, B4444;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4265: goto B4265;
      4280: goto B4280;
      4281: goto B4281;
      4287: goto B4287;
      4299: goto B4299;
      4304: goto B4304;
      4316: goto B4316;
      4321: goto B4321;
      4326: goto B4326;
      4335: goto B4335;
      4337: goto B4337;
      4342: goto B4342;
      4351: goto B4351;
      4353: goto B4353;
      4358: goto B4358;
      4363: goto B4363;
      4372: goto B4372;
      4374: goto B4374;
      4379: goto B4379;
      4388: goto B4388;
      4390: goto B4390;
      4395: goto B4395;
      4400: goto B4400;
      4403: goto B4403;
      4409: goto B4409;
      4410: goto B4410;
      4422: goto B4422;
      4433: goto B4433;
      4439: goto B4439;
      4442: goto B4442;
      4444: goto B4444;
    else D.Trap('invalid continuation') end;
  B4265:
    D.Reserve(3);
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(4281); goto B4281 end else begin D.Step(4280); goto B4280 end;
  B4280:
    D.ReturnFrame();
    Exit;
  B4281:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4287;
    D.Enter(17,D.Frame^);
    Exit;
  B4287:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4299); goto B4299 end;
  B4299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4304); goto B4304 end;
  B4304:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4316); goto B4316 end;
  B4316:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4299); goto B4299 end;
  B4321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4358); goto B4358 end else begin D.Step(4326); goto B4326 end;
  B4326:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4335;
    D.Enter(87,D.Frame^);
    Exit;
  B4335:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4358); goto B4358 end else begin D.Step(4337); goto B4337 end;
  B4337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4403); goto B4403 end else begin D.Step(4342); goto B4342 end;
  B4342:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4351;
    D.Enter(87,D.Frame^);
    Exit;
  B4351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4403); goto B4403 end else begin D.Step(4353); goto B4353 end;
  B4353:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4337); goto B4337 end;
  B4358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4395); goto B4395 end else begin D.Step(4363); goto B4363 end;
  B4363:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4372;
    D.Enter(88,D.Frame^);
    Exit;
  B4372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4395); goto B4395 end else begin D.Step(4374); goto B4374 end;
  B4374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4403); goto B4403 end else begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4388;
    D.Enter(88,D.Frame^);
    Exit;
  B4388:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4403); goto B4403 end else begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4374); goto B4374 end;
  B4395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4403); goto B4403 end else begin D.Step(4400); goto B4400 end;
  B4400:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4403); goto B4403 end;
  B4403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4410); goto B4410 end else begin D.Step(4409); goto B4409 end;
  B4409:
    D.ReturnFrame();
    Exit;
  B4410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (9));
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(4439); goto B4439 end else begin D.Step(4422); goto B4422 end;
  B4422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (9));
    v5 := SarLongInt(v4,3 and 31);
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    D.ResultWord(v6);
    PC := 4433;
    D.Enter(32,D.Frame^);
    Exit;
  B4433:
    v1 := -(999);
    D.Words[D.Global(21)] := v1;
    begin D.Step(4439); goto B4439 end;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4442;
    D.Enter(26,D.Frame^);
    Exit;
  B4442:
    PC := 4444;
    D.Enter(81,D.Frame^);
    Exit;
  B4444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4445, B4452, B4453, B4459, B4478, B4482, B4487, B4489, B4494, B4506, B4511, B4516, B4525, B4527, B4532, B4543, B4545, B4550, B4555, B4564, B4566, B4571, B4582, B4584, B4589, B4594, B4597, B4605, B4606, B4614, B4616, B4621, B4623, B4628, B4650, B4656, B4662, B4669, B4678, B4680, B4694, B4698, B4704, B4706, B4708;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4445: goto B4445;
      4452: goto B4452;
      4453: goto B4453;
      4459: goto B4459;
      4478: goto B4478;
      4482: goto B4482;
      4487: goto B4487;
      4489: goto B4489;
      4494: goto B4494;
      4506: goto B4506;
      4511: goto B4511;
      4516: goto B4516;
      4525: goto B4525;
      4527: goto B4527;
      4532: goto B4532;
      4543: goto B4543;
      4545: goto B4545;
      4550: goto B4550;
      4555: goto B4555;
      4564: goto B4564;
      4566: goto B4566;
      4571: goto B4571;
      4582: goto B4582;
      4584: goto B4584;
      4589: goto B4589;
      4594: goto B4594;
      4597: goto B4597;
      4605: goto B4605;
      4606: goto B4606;
      4614: goto B4614;
      4616: goto B4616;
      4621: goto B4621;
      4623: goto B4623;
      4628: goto B4628;
      4650: goto B4650;
      4656: goto B4656;
      4662: goto B4662;
      4669: goto B4669;
      4678: goto B4678;
      4680: goto B4680;
      4694: goto B4694;
      4698: goto B4698;
      4704: goto B4704;
      4706: goto B4706;
      4708: goto B4708;
    else D.Trap('invalid continuation') end;
  B4445:
    D.Reserve(6);
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4453); goto B4453 end else begin D.Step(4452); goto B4452 end;
  B4452:
    D.ReturnFrame();
    Exit;
  B4453:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4459;
    D.Enter(17,D.Frame^);
    Exit;
  B4459:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(4482); goto B4482 end else begin D.Step(4478); goto B4478 end;
  B4478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4482); goto B4482 end;
  B4482:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4489); goto B4489 end else begin D.Step(4487); goto B4487 end;
  B4487:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4489); goto B4489 end;
  B4489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4511); goto B4511 end else begin D.Step(4494); goto B4494 end;
  B4494:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(4511); goto B4511 end else begin D.Step(4506); goto B4506 end;
  B4506:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4489); goto B4489 end;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4516); goto B4516 end;
  B4516:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4525;
    D.Enter(87,D.Frame^);
    Exit;
  B4525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4532); goto B4532 end;
  B4532:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 4543;
    D.Enter(87,D.Frame^);
    Exit;
  B4543:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4545); goto B4545 end;
  B4545:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4527); goto B4527 end;
  B4550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4589); goto B4589 end else begin D.Step(4555); goto B4555 end;
  B4555:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 4564;
    D.Enter(88,D.Frame^);
    Exit;
  B4564:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4589); goto B4589 end else begin D.Step(4566); goto B4566 end;
  B4566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4571); goto B4571 end;
  B4571:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 4582;
    D.Enter(88,D.Frame^);
    Exit;
  B4582:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4584); goto B4584 end;
  B4584:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4566); goto B4566 end;
  B4589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4594); goto B4594 end;
  B4594:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4597); goto B4597 end;
  B4597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(4606); goto B4606 end else begin D.Step(4605); goto B4605 end;
  B4605:
    D.ReturnFrame();
    Exit;
  B4606:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(4616); goto B4616 end else begin D.Step(4614); goto B4614 end;
  B4614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(4616); goto B4616 end;
  B4616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4623); goto B4623 end else begin D.Step(4621); goto B4621 end;
  B4621:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4623); goto B4623 end;
  B4623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4650); goto B4650 end else begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(4623); goto B4623 end;
  B4650:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4656;
    D.Enter(74,D.Frame^);
    Exit;
  B4656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4680); goto B4680 end else begin D.Step(4662); goto B4662 end;
  B4662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.ResultWord(v3);
    PC := 4669;
    D.Enter(32,D.Frame^);
    Exit;
  B4669:
    v1 := -(999);
    D.Words[D.Global(21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 4678;
    D.Enter(26,D.Frame^);
    Exit;
  B4678:
    begin D.Step(4706); goto B4706 end;
  B4680:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := -(999);
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    PC := 4694;
    D.Enter(26,D.Frame^);
    Exit;
  B4694:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4698;
    D.Invoke(D.Target(2),25);
    Exit;
  B4698:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4706); goto B4706 end else begin D.Step(4704); goto B4704 end;
  B4704:
    PC := 4706;
    D.Enter(35,D.Frame^);
    Exit;
  B4706:
    PC := 4708;
    D.Enter(81,D.Frame^);
    Exit;
  B4708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4709, B4728, B4729, B4735, B4740, B4752, B4757, B4762, B4774, B4779, B4785, B4786, B4798, B4809, B4815, B4818, B4820;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4709: goto B4709;
      4728: goto B4728;
      4729: goto B4729;
      4735: goto B4735;
      4740: goto B4740;
      4752: goto B4752;
      4757: goto B4757;
      4762: goto B4762;
      4774: goto B4774;
      4779: goto B4779;
      4785: goto B4785;
      4786: goto B4786;
      4798: goto B4798;
      4809: goto B4809;
      4815: goto B4815;
      4818: goto B4818;
      4820: goto B4820;
    else D.Trap('invalid continuation') end;
  B4709:
    D.Reserve(3);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(4729); goto B4729 end else begin D.Step(4728); goto B4728 end;
  B4728:
    D.ReturnFrame();
    Exit;
  B4729:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4735;
    D.Enter(17,D.Frame^);
    Exit;
  B4735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4757); goto B4757 end else begin D.Step(4740); goto B4740 end;
  B4740:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(4757); goto B4757 end else begin D.Step(4752); goto B4752 end;
  B4752:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4735); goto B4735 end;
  B4757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4779); goto B4779 end else begin D.Step(4762); goto B4762 end;
  B4762:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(4779); goto B4779 end else begin D.Step(4774); goto B4774 end;
  B4774:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4757); goto B4757 end;
  B4779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4786); goto B4786 end else begin D.Step(4785); goto B4785 end;
  B4785:
    D.ReturnFrame();
    Exit;
  B4786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(22)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (9));
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(4815); goto B4815 end else begin D.Step(4798); goto B4798 end;
  B4798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (9));
    v5 := SarLongInt(v4,3 and 31);
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    D.ResultWord(v6);
    PC := 4809;
    D.Enter(32,D.Frame^);
    Exit;
  B4809:
    v1 := -(999);
    D.Words[D.Global(21)] := v1;
    begin D.Step(4815); goto B4815 end;
  B4815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4818;
    D.Enter(26,D.Frame^);
    Exit;
  B4818:
    PC := 4820;
    D.Enter(81,D.Frame^);
    Exit;
  B4820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4821, B4840, B4846, B4850, B4855, B4859, B4865, B4870, B4882, B4887, B4892, B4904, B4909, B4912, B4918, B4919, B4925, B4932, B4938, B4941, B4943;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4821: goto B4821;
      4840: goto B4840;
      4846: goto B4846;
      4850: goto B4850;
      4855: goto B4855;
      4859: goto B4859;
      4865: goto B4865;
      4870: goto B4870;
      4882: goto B4882;
      4887: goto B4887;
      4892: goto B4892;
      4904: goto B4904;
      4909: goto B4909;
      4912: goto B4912;
      4918: goto B4918;
      4919: goto B4919;
      4925: goto B4925;
      4932: goto B4932;
      4938: goto B4938;
      4941: goto B4941;
      4943: goto B4943;
    else D.Trap('invalid continuation') end;
  B4821:
    D.Reserve(3);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(4846); goto B4846 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4850); goto B4850 end;
  B4846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4850); goto B4850 end;
  B4850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4859); goto B4859 end else begin D.Step(4855); goto B4855 end;
  B4855:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(4912); goto B4912 end;
  B4859:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4865;
    D.Enter(17,D.Frame^);
    Exit;
  B4865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4887); goto B4887 end else begin D.Step(4870); goto B4870 end;
  B4870:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(4887); goto B4887 end else begin D.Step(4882); goto B4882 end;
  B4882:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4865); goto B4865 end;
  B4887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4909); goto B4909 end else begin D.Step(4892); goto B4892 end;
  B4892:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(4909); goto B4909 end else begin D.Step(4904); goto B4904 end;
  B4904:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4887); goto B4887 end;
  B4909:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4919); goto B4919 end else begin D.Step(4918); goto B4918 end;
  B4918:
    D.ReturnFrame();
    Exit;
  B4919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4938); goto B4938 end else begin D.Step(4925); goto B4925 end;
  B4925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.ResultWord(v3);
    PC := 4932;
    D.Enter(32,D.Frame^);
    Exit;
  B4932:
    v1 := -(999);
    D.Words[D.Global(21)] := v1;
    begin D.Step(4938); goto B4938 end;
  B4938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4941;
    D.Enter(26,D.Frame^);
    Exit;
  B4941:
    PC := 4943;
    D.Enter(81,D.Frame^);
    Exit;
  B4943:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4944, B4959, B4960, B4966, B4978, B4983, B4995, B5000, B5005, B5017, B5022, B5028, B5029, B5038, B5043, B5048, B5070, B5076, B5082, B5090, B5092, B5094;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4944: goto B4944;
      4959: goto B4959;
      4960: goto B4960;
      4966: goto B4966;
      4978: goto B4978;
      4983: goto B4983;
      4995: goto B4995;
      5000: goto B5000;
      5005: goto B5005;
      5017: goto B5017;
      5022: goto B5022;
      5028: goto B5028;
      5029: goto B5029;
      5038: goto B5038;
      5043: goto B5043;
      5048: goto B5048;
      5070: goto B5070;
      5076: goto B5076;
      5082: goto B5082;
      5090: goto B5090;
      5092: goto B5092;
      5094: goto B5094;
    else D.Trap('invalid continuation') end;
  B4944:
    D.Reserve(3);
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(4960); goto B4960 end else begin D.Step(4959); goto B4959 end;
  B4959:
    D.ReturnFrame();
    Exit;
  B4960:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4966;
    D.Enter(17,D.Frame^);
    Exit;
  B4966:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4978); goto B4978 end;
  B4978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5000); goto B5000 end else begin D.Step(4983); goto B4983 end;
  B4983:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(5000); goto B5000 end else begin D.Step(4995); goto B4995 end;
  B4995:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4978); goto B4978 end;
  B5000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5022); goto B5022 end else begin D.Step(5005); goto B5005 end;
  B5005:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(5022); goto B5022 end else begin D.Step(5017); goto B5017 end;
  B5017:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5000); goto B5000 end;
  B5022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5029); goto B5029 end else begin D.Step(5028); goto B5028 end;
  B5028:
    D.ReturnFrame();
    Exit;
  B5029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(v3);
    PC := 5038;
    D.Invoke(D.Target(2),25);
    Exit;
  B5038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5043); goto B5043 end;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5070); goto B5070 end else begin D.Step(5048); goto B5048 end;
  B5048:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(5043); goto B5043 end;
  B5070:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5076;
    D.Enter(74,D.Frame^);
    Exit;
  B5076:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5090); goto B5090 end end else begin D.Step(5082); goto B5082 end;
  B5082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(5090); goto B5090 end;
  B5090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5094); goto B5094 end else begin D.Step(5092); goto B5092 end;
  B5092:
    PC := 5094;
    D.Enter(35,D.Frame^);
    Exit;
  B5094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5095, B5097, B5099;
  begin
    case PC of
      5095: goto B5095;
      5097: goto B5097;
      5099: goto B5099;
    else D.Trap('invalid continuation') end;
  B5095:
    PC := 5097;
    D.Enter(48,D.Frame^);
    Exit;
  B5097:
    PC := 5099;
    D.Enter(44,D.Frame^);
    Exit;
  B5099:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5100, B5111, B5112, B5125, B5132, B5140, B5143, B5149, B5150, B5155, B5162, B5175, B5186, B5191, B5193, B5198, B5199, B5215, B5222, B5230, B5239, B5241, B5247, B5249, B5254, B5256, B5260, B5262;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5100: goto B5100;
      5111: goto B5111;
      5112: goto B5112;
      5125: goto B5125;
      5132: goto B5132;
      5140: goto B5140;
      5143: goto B5143;
      5149: goto B5149;
      5150: goto B5150;
      5155: goto B5155;
      5162: goto B5162;
      5175: goto B5175;
      5186: goto B5186;
      5191: goto B5191;
      5193: goto B5193;
      5198: goto B5198;
      5199: goto B5199;
      5215: goto B5215;
      5222: goto B5222;
      5230: goto B5230;
      5239: goto B5239;
      5241: goto B5241;
      5247: goto B5247;
      5249: goto B5249;
      5254: goto B5254;
      5256: goto B5256;
      5260: goto B5260;
      5262: goto B5262;
    else D.Trap('invalid continuation') end;
  B5100:
    D.Reserve(1);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5112); goto B5112 end else begin D.Step(5111); goto B5111 end;
  B5111:
    D.ReturnFrame();
    Exit;
  B5112:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(5150); goto B5150 end else begin D.Step(5125); goto B5125 end;
  B5125:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5143); goto B5143 end else begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Global(22)] := v2;
    PC := 5140;
    D.Enter(35,D.Frame^);
    Exit;
  B5140:
    D.Words[D.Global(25)] := 1;
    begin D.Step(5143); goto B5143 end;
  B5143:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 5149;
    D.Enter(26,D.Frame^);
    Exit;
  B5149:
    D.ReturnFrame();
    Exit;
  B5150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5155;
    D.Enter(17,D.Frame^);
    Exit;
  B5155:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 254);
    if v2=0 then begin D.Step(5199); goto B5199 end else begin D.Step(5162); goto B5162 end;
  B5162:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(5199); goto B5199 end else begin D.Step(5175); goto B5175 end;
  B5175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    PC := 5186;
    D.Enter(28,D.Frame^);
    Exit;
  B5186:
    D.ResultWord(32);
    PC := 5191;
    D.Invoke(D.Target(2),1);
    Exit;
  B5191:
    PC := 5193;
    D.Enter(29,D.Frame^);
    Exit;
  B5193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5198;
    D.Enter(74,D.Frame^);
    Exit;
  B5198:
    D.ReturnFrame();
    Exit;
  B5199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 5215;
    D.Enter(74,D.Frame^);
    Exit;
  B5215:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5241); goto B5241 end else begin D.Step(5222); goto B5222 end;
  B5222:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Global(22)] := v2;
    PC := 5230;
    D.Enter(35,D.Frame^);
    Exit;
  B5230:
    D.Words[D.Global(25)] := 1;
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 5239;
    D.Enter(26,D.Frame^);
    Exit;
  B5239:
    begin D.Step(5256); goto B5256 end;
  B5241:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 5247;
    D.Enter(26,D.Frame^);
    Exit;
  B5247:
    PC := 5249;
    D.Enter(28,D.Frame^);
    Exit;
  B5249:
    D.ResultWord(32);
    PC := 5254;
    D.Invoke(D.Target(2),1);
    Exit;
  B5254:
    PC := 5256;
    D.Enter(29,D.Frame^);
    Exit;
  B5256:
    v1 := D.Words[D.Global(32)];
    if v1=0 then begin D.Step(5262); goto B5262 end else begin D.Step(5260); goto B5260 end;
  B5260:
    PC := 5262;
    D.Enter(40,D.Frame^);
    Exit;
  B5262:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5263;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5263: goto B5263;
    else D.Trap('invalid continuation') end;
  B5263:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(40)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (255<0) or (255>v3) then D.Trap('range');
    v4 := LongInt(Int64(255) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(41)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (255<0) or (255>v8) then D.Trap('range');
    v9 := LongInt(Int64(255) + (4));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v6,v7,v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B5289, B5303, B5314, B5316, B5325;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5289: goto B5289;
      5303: goto B5303;
      5314: goto B5314;
      5316: goto B5316;
      5325: goto B5325;
    else D.Trap('invalid continuation') end;
  B5289:
    D.Reserve(2);
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5325); goto B5325 end else begin D.Step(5303); goto B5303 end;
  B5303:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(5316); goto B5316 end else begin D.Step(5314); goto B5314 end;
  B5314:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5303); goto B5303 end else begin D.Step(5325); goto B5325 end;
  B5325:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B5327, B5334, B5351, B5422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      5327: goto B5327;
      5334: goto B5334;
      5351: goto B5351;
      5422: goto B5422;
    else D.Trap('invalid continuation') end;
  B5327:
    D.Reserve(2);
    v1 := D.Global(20);
    Inc(D.Words[D.Check(v1)],1);
    PC := 5334;
    D.Enter(73,D.Frame^);
    Exit;
  B5334:
    v1 := D.Global(20);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(5422); goto B5422 end else begin D.Step(5351); goto B5351 end;
  B5351:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>63) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    D.Words[D.Check(Int64(v7)+(v8))] := v12;
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>63) then D.Trap('range');
    v15 := D.Words[D.Global(17)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) + (1));
    if (v17<0) or (v17>63) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    D.Words[D.Check(Int64(v13)+(v14))] := v18;
    v19 := D.Words[D.Global(18)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    if (v20<0) or (v20>63) then D.Trap('range');
    v21 := D.Words[D.Global(18)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v22) + (1));
    if (v23<0) or (v23>63) then D.Trap('range');
    v24 := D.Words[D.Check(Int64(v21)+(v23))];
    D.Words[D.Check(Int64(v19)+(v20))] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v25) + (1));
    D.Words[D.Check(D.Frame^+4)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := Ord(v26 > v27);
    if v28=0 then begin D.Step(5351); goto B5351 end else begin D.Step(5422); goto B5422 end;
  B5422:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(12)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Global(12)];
    if (v6<0) or (v6>63) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 0;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(12)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := -(1);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B5455, B5466, B5480, B5483, B5485, B5490, B5497, B5500, B5506, B5511, B5513, B5518, B5527;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5455: goto B5455;
      5466: goto B5466;
      5480: goto B5480;
      5483: goto B5483;
      5485: goto B5485;
      5490: goto B5490;
      5497: goto B5497;
      5500: goto B5500;
      5506: goto B5506;
      5511: goto B5511;
      5513: goto B5513;
      5518: goto B5518;
      5527: goto B5527;
    else D.Trap('invalid continuation') end;
  B5455:
    D.Reserve(5);
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5466;
    D.Enter(25,D.Frame^);
    Exit;
  B5466:
    D.Words[D.Global(25)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5527); goto B5527 end else begin D.Step(5480); goto B5480 end;
  B5480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5483;
    D.Enter(27,D.Frame^);
    Exit;
  B5483:
    PC := 5485;
    D.Enter(35,D.Frame^);
    Exit;
  B5485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5490); goto B5490 end;
  B5490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5497); goto B5497 end;
  B5497:
    PC := 5500;
    D.Invoke(D.Target(3),5);
    Exit;
  B5500:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5506); goto B5506 end;
  B5506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Store(v2);
    PC := 5511;
    D.IndirectCall();
    Exit;
  B5511:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5513); goto B5513 end;
  B5513:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B5518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5480); goto B5480 end else begin D.Step(5527); goto B5527 end;
  B5527:
    D.Words[D.Global(25)] := 0;
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B5535, B5546, B5560, B5563, B5565, B5570, B5577, B5580, B5586, B5591, B5593, B5598, B5607;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5535: goto B5535;
      5546: goto B5546;
      5560: goto B5560;
      5563: goto B5563;
      5565: goto B5565;
      5570: goto B5570;
      5577: goto B5577;
      5580: goto B5580;
      5586: goto B5586;
      5591: goto B5591;
      5593: goto B5593;
      5598: goto B5598;
      5607: goto B5607;
    else D.Trap('invalid continuation') end;
  B5535:
    D.Reserve(5);
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5546;
    D.Enter(25,D.Frame^);
    Exit;
  B5546:
    D.Words[D.Global(25)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5607); goto B5607 end else begin D.Step(5560); goto B5560 end;
  B5560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5563;
    D.Enter(27,D.Frame^);
    Exit;
  B5563:
    PC := 5565;
    D.Enter(35,D.Frame^);
    Exit;
  B5565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5570); goto B5570 end;
  B5570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5577); goto B5577 end;
  B5577:
    PC := 5580;
    D.Invoke(D.Target(3),5);
    Exit;
  B5580:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5586); goto B5586 end;
  B5586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Store(v2);
    PC := 5591;
    D.IndirectCall();
    Exit;
  B5591:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5593); goto B5593 end;
  B5593:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B5598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5560); goto B5560 end else begin D.Step(5607); goto B5607 end;
  B5607:
    D.Words[D.Global(25)] := 0;
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B5615, B5634, B5635, B5637, B5642, B5646, B5648, B5650, B5654, B5662, B5668, B5672, B5674, B5678, B5680, B5682, B5686, B5691, B5695, B5701, B5724, B5747, B5749, B5755, B5778, B5807, B5824, B5834, B5855, B5861, B5872, B5883, B5889, B5891, B5893, B5897, B5899, B5903, B5906, B5916, B5918, B5924, B5926, B5929, B5934, B5938, B5941, B5943, B5945, B5947, B5949, B5952, B5954, B5956, B5958, B5960;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5615: goto B5615;
      5634: goto B5634;
      5635: goto B5635;
      5637: goto B5637;
      5642: goto B5642;
      5646: goto B5646;
      5648: goto B5648;
      5650: goto B5650;
      5654: goto B5654;
      5662: goto B5662;
      5668: goto B5668;
      5672: goto B5672;
      5674: goto B5674;
      5678: goto B5678;
      5680: goto B5680;
      5682: goto B5682;
      5686: goto B5686;
      5691: goto B5691;
      5695: goto B5695;
      5701: goto B5701;
      5724: goto B5724;
      5747: goto B5747;
      5749: goto B5749;
      5755: goto B5755;
      5778: goto B5778;
      5807: goto B5807;
      5824: goto B5824;
      5834: goto B5834;
      5855: goto B5855;
      5861: goto B5861;
      5872: goto B5872;
      5883: goto B5883;
      5889: goto B5889;
      5891: goto B5891;
      5893: goto B5893;
      5897: goto B5897;
      5899: goto B5899;
      5903: goto B5903;
      5906: goto B5906;
      5916: goto B5916;
      5918: goto B5918;
      5924: goto B5924;
      5926: goto B5926;
      5929: goto B5929;
      5934: goto B5934;
      5938: goto B5938;
      5941: goto B5941;
      5943: goto B5943;
      5945: goto B5945;
      5947: goto B5947;
      5949: goto B5949;
      5952: goto B5952;
      5954: goto B5954;
      5956: goto B5956;
      5958: goto B5958;
      5960: goto B5960;
    else D.Trap('invalid continuation') end;
  B5615:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Global(12)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(5635); goto B5635 end else begin D.Step(5634); goto B5634 end;
  B5634:
    D.ReturnFrame();
    Exit;
  B5635:
    PC := 5637;
    D.Enter(89,D.Frame^);
    Exit;
  B5637:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5682); goto B5682 end else begin D.Step(5642); goto B5642 end;
  B5642:
    v1 := D.Words[D.Global(34)];
    if v1=0 then begin D.Step(5650); goto B5650 end else begin D.Step(5646); goto B5646 end;
  B5646:
    PC := 5648;
    D.Enter(65,D.Frame^);
    Exit;
  B5648:
    PC := 5650;
    D.Enter(29,D.Frame^);
    Exit;
  B5650:
    D.ResultWord(1);
    PC := 5654;
    D.Invoke(D.Target(2),26);
    Exit;
  B5654:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    if v2=0 then begin D.ResultWord(0); begin D.Step(5668); goto B5668 end end else begin D.Step(5662); goto B5662 end;
  B5662:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(12)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(5668); goto B5668 end;
  B5668:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=0 then begin D.Step(5686); goto B5686 end else begin D.Step(5672); goto B5672 end;
  B5672:
    PC := 5674;
    D.Enter(28,D.Frame^);
    Exit;
  B5674:
    D.ResultWord(1);
    PC := 5678;
    D.Invoke(D.Target(2),16);
    Exit;
  B5678:
    PC := 5680;
    D.Enter(29,D.Frame^);
    Exit;
  B5680:
    begin D.Step(5686); goto B5686 end;
  B5682:
    D.Words[D.Check(D.Frame^+12)] := 0;
    PC := 5686;
    D.Enter(79,D.Frame^);
    Exit;
  B5686:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5749); goto B5749 end else begin D.Step(5691); goto B5691 end;
  B5691:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5749); goto B5749 end else begin D.Step(5695); goto B5695 end;
  B5695:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 5701;
    D.Enter(14,D.Frame^);
    Exit;
  B5701:
    v1 := D.Words[D.Global(40)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(20)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 5724;
    D.Enter(14,D.Frame^);
    Exit;
  B5724:
    v1 := D.Words[D.Global(41)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v7);
    D.ResultWord(255);
    D.ResultWord(v8);
    PC := 5747;
    D.Enter(75,D.Frame^);
    Exit;
  B5747:
    begin D.Step(5891); goto B5891 end;
  B5749:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 5755;
    D.Enter(14,D.Frame^);
    Exit;
  B5755:
    v1 := D.Words[D.Global(40)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(20)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 5778;
    D.Enter(14,D.Frame^);
    Exit;
  B5778:
    v1 := D.Words[D.Global(41)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Global(21)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := Ord(v7 <= v9);
    if v10=0 then begin D.Step(5824); goto B5824 end else begin D.Step(5807); goto B5807 end;
  B5807:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5807); goto B5807 end else begin D.Step(5824); goto B5824 end;
  B5824:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5855); goto B5855 end else begin D.Step(5834); goto B5834 end;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(5834); goto B5834 end else begin D.Step(5855); goto B5855 end;
  B5855:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5872); goto B5872 end else begin D.Step(5861); goto B5861 end;
  B5861:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(5883); goto B5883 end;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(21)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(5883); goto B5883 end;
  B5883:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 5889;
    D.Enter(75,D.Frame^);
    Exit;
  B5889:
    PC := 5891;
    D.Enter(35,D.Frame^);
    Exit;
  B5891:
    PC := 5893;
    D.Enter(28,D.Frame^);
    Exit;
  B5893:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5899); goto B5899 end else begin D.Step(5897); goto B5897 end;
  B5897:
    PC := 5899;
    D.Enter(90,D.Frame^);
    Exit;
  B5899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5926); goto B5926 end else begin D.Step(5903); goto B5903 end;
  B5903:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5916); goto B5916 end end else begin D.Step(5906); goto B5906 end;
  B5906:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(5916); goto B5916 end;
  B5916:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5926); goto B5926 end else begin D.Step(5918); goto B5918 end;
  B5918:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5924;
    D.Enter(20,D.Frame^);
    Exit;
  B5924:
    begin D.Step(5934); goto B5934 end;
  B5926:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 5929;
    D.Enter(27,D.Frame^);
    Exit;
  B5929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5934;
    D.Enter(22,D.Frame^);
    Exit;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5958); goto B5958 end else begin D.Step(5938); goto B5938 end;
  B5938:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(5949); goto B5949 end else begin D.Step(5941); goto B5941 end;
  B5941:
    PC := 5943;
    D.Enter(29,D.Frame^);
    Exit;
  B5943:
    PC := 5945;
    D.Enter(28,D.Frame^);
    Exit;
  B5945:
    PC := 5947;
    D.Enter(91,D.Frame^);
    Exit;
  B5947:
    begin D.Step(5958); goto B5958 end;
  B5949:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(5958); goto B5958 end else begin D.Step(5952); goto B5952 end;
  B5952:
    PC := 5954;
    D.Enter(29,D.Frame^);
    Exit;
  B5954:
    PC := 5956;
    D.Enter(28,D.Frame^);
    Exit;
  B5956:
    PC := 5958;
    D.Enter(92,D.Frame^);
    Exit;
  B5958:
    PC := 5960;
    D.Enter(29,D.Frame^);
    Exit;
  B5960:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B5961, B5971, B5988, B6059;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      5961: goto B5961;
      5971: goto B5971;
      5988: goto B5988;
      6059: goto B6059;
    else D.Trap('invalid continuation') end;
  B5961:
    D.Reserve(2);
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Global(20)] := v2;
    PC := 5971;
    D.Enter(73,D.Frame^);
    Exit;
  B5971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(20)] := v1;
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(6059); goto B6059 end else begin D.Step(5988); goto B5988 end;
  B5988:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>63) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    D.Words[D.Check(Int64(v7)+(v8))] := v12;
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>63) then D.Trap('range');
    v15 := D.Words[D.Global(17)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>63) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    D.Words[D.Check(Int64(v13)+(v14))] := v18;
    v19 := D.Words[D.Global(18)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    if (v20<0) or (v20>63) then D.Trap('range');
    v21 := D.Words[D.Global(18)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v22) - (1));
    if (v23<0) or (v23>63) then D.Trap('range');
    v24 := D.Words[D.Check(Int64(v21)+(v23))];
    D.Words[D.Check(Int64(v19)+(v20))] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v25) - (1));
    D.Words[D.Check(D.Frame^+4)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := Ord(v26 < v27);
    if v28=0 then begin D.Step(5988); goto B5988 end else begin D.Step(6059); goto B6059 end;
  B6059:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Global(20)];
    if (v6<0) or (v6>63) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 0;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(20)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := -(1);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B6096, B6108, B6109, B6111, B6116, B6120, B6122, B6127, B6129, B6131, B6135, B6143, B6149, B6153, B6155, B6159, B6161, B6163, B6165, B6167, B6172, B6183, B6188, B6192, B6196, B6198, B6199, B6201, B6207, B6222, B6224, B6226, B6232, B6234, B6240, B6245, B6258, B6270, B6287, B6298, B6304, B6310, B6312, B6318, B6321, B6323, B6324, B6327, B6329, B6331, B6333, B6335, B6338, B6340, B6342, B6344, B6346;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6096: goto B6096;
      6108: goto B6108;
      6109: goto B6109;
      6111: goto B6111;
      6116: goto B6116;
      6120: goto B6120;
      6122: goto B6122;
      6127: goto B6127;
      6129: goto B6129;
      6131: goto B6131;
      6135: goto B6135;
      6143: goto B6143;
      6149: goto B6149;
      6153: goto B6153;
      6155: goto B6155;
      6159: goto B6159;
      6161: goto B6161;
      6163: goto B6163;
      6165: goto B6165;
      6167: goto B6167;
      6172: goto B6172;
      6183: goto B6183;
      6188: goto B6188;
      6192: goto B6192;
      6196: goto B6196;
      6198: goto B6198;
      6199: goto B6199;
      6201: goto B6201;
      6207: goto B6207;
      6222: goto B6222;
      6224: goto B6224;
      6226: goto B6226;
      6232: goto B6232;
      6234: goto B6234;
      6240: goto B6240;
      6245: goto B6245;
      6258: goto B6258;
      6270: goto B6270;
      6287: goto B6287;
      6298: goto B6298;
      6304: goto B6304;
      6310: goto B6310;
      6312: goto B6312;
      6318: goto B6318;
      6321: goto B6321;
      6323: goto B6323;
      6324: goto B6324;
      6327: goto B6327;
      6329: goto B6329;
      6331: goto B6331;
      6333: goto B6333;
      6335: goto B6335;
      6338: goto B6338;
      6340: goto B6340;
      6342: goto B6342;
      6344: goto B6344;
      6346: goto B6346;
    else D.Trap('invalid continuation') end;
  B6096:
    D.Reserve(7);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6109); goto B6109 end else begin D.Step(6108); goto B6108 end;
  B6108:
    D.ReturnFrame();
    Exit;
  B6109:
    PC := 6111;
    D.Enter(89,D.Frame^);
    Exit;
  B6111:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6163); goto B6163 end else begin D.Step(6116); goto B6116 end;
  B6116:
    v1 := D.Words[D.Global(34)];
    if v1=0 then begin D.Step(6131); goto B6131 end else begin D.Step(6120); goto B6120 end;
  B6120:
    PC := 6122;
    D.Enter(28,D.Frame^);
    Exit;
  B6122:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6127;
    D.Invoke(D.Target(2),8);
    Exit;
  B6127:
    PC := 6129;
    D.Enter(79,D.Frame^);
    Exit;
  B6129:
    PC := 6131;
    D.Enter(29,D.Frame^);
    Exit;
  B6131:
    D.ResultWord(1);
    PC := 6135;
    D.Invoke(D.Target(2),24);
    Exit;
  B6135:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    if v2=0 then begin D.ResultWord(0); begin D.Step(6149); goto B6149 end end else begin D.Step(6143); goto B6143 end;
  B6143:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(12)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(6149); goto B6149 end;
  B6149:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(6167); goto B6167 end else begin D.Step(6153); goto B6153 end;
  B6153:
    PC := 6155;
    D.Enter(28,D.Frame^);
    Exit;
  B6155:
    D.ResultWord(1);
    PC := 6159;
    D.Invoke(D.Target(2),15);
    Exit;
  B6159:
    PC := 6161;
    D.Enter(29,D.Frame^);
    Exit;
  B6161:
    begin D.Step(6167); goto B6167 end;
  B6163:
    PC := 6165;
    D.Enter(79,D.Frame^);
    Exit;
  B6165:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(6167); goto B6167 end;
  B6167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6172;
    D.Enter(17,D.Frame^);
    Exit;
  B6172:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 6183;
    D.Enter(93,D.Frame^);
    Exit;
  B6183:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6199); goto B6199 end else begin D.Step(6188); goto B6188 end;
  B6188:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6199); goto B6199 end else begin D.Step(6192); goto B6192 end;
  B6192:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6199); goto B6199 end else begin D.Step(6196); goto B6196 end;
  B6196:
    PC := 6198;
    D.Enter(38,D.Frame^);
    Exit;
  B6198:
    D.ReturnFrame();
    Exit;
  B6199:
    PC := 6201;
    D.Enter(28,D.Frame^);
    Exit;
  B6201:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6226); goto B6226 end else begin D.Step(6207); goto B6207 end;
  B6207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 6222;
    D.Enter(75,D.Frame^);
    Exit;
  B6222:
    PC := 6224;
    D.Enter(35,D.Frame^);
    Exit;
  B6224:
    begin D.Step(6234); goto B6234 end;
  B6226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 6232;
    D.Enter(75,D.Frame^);
    Exit;
  B6232:
    PC := 6234;
    D.Enter(35,D.Frame^);
    Exit;
  B6234:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6240;
    D.Enter(27,D.Frame^);
    Exit;
  B6240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6245;
    D.Enter(17,D.Frame^);
    Exit;
  B6245:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(6298); goto B6298 end else begin D.Step(6258); goto B6258 end;
  B6258:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6287); goto B6287 end else begin D.Step(6270); goto B6270 end;
  B6270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(6270); goto B6270 end else begin D.Step(6287); goto B6287 end;
  B6287:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(6304); goto B6304 end;
  B6298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6304); goto B6304 end;
  B6304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 6310;
    D.Enter(75,D.Frame^);
    Exit;
  B6310:
    PC := 6312;
    D.Enter(35,D.Frame^);
    Exit;
  B6312:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 6318;
    D.Enter(27,D.Frame^);
    Exit;
  B6318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(6324); goto B6324 end else begin D.Step(6321); goto B6321 end;
  B6321:
    PC := 6323;
    D.Enter(29,D.Frame^);
    Exit;
  B6323:
    D.ReturnFrame();
    Exit;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(6335); goto B6335 end else begin D.Step(6327); goto B6327 end;
  B6327:
    PC := 6329;
    D.Enter(29,D.Frame^);
    Exit;
  B6329:
    PC := 6331;
    D.Enter(28,D.Frame^);
    Exit;
  B6331:
    PC := 6333;
    D.Enter(91,D.Frame^);
    Exit;
  B6333:
    begin D.Step(6344); goto B6344 end;
  B6335:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(6344); goto B6344 end else begin D.Step(6338); goto B6338 end;
  B6338:
    PC := 6340;
    D.Enter(29,D.Frame^);
    Exit;
  B6340:
    PC := 6342;
    D.Enter(28,D.Frame^);
    Exit;
  B6342:
    PC := 6344;
    D.Enter(92,D.Frame^);
    Exit;
  B6344:
    PC := 6346;
    D.Enter(29,D.Frame^);
    Exit;
  B6346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B6347, B6358, B6360, B6365, B6367, B6376, B6393, B6402, B6419, B6429, B6464;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6347: goto B6347;
      6358: goto B6358;
      6360: goto B6360;
      6365: goto B6365;
      6367: goto B6367;
      6376: goto B6376;
      6393: goto B6393;
      6402: goto B6402;
      6419: goto B6419;
      6429: goto B6429;
      6464: goto B6464;
    else D.Trap('invalid continuation') end;
  B6347:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6360); goto B6360 end else begin D.Step(6358); goto B6358 end;
  B6358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(6360); goto B6360 end;
  B6360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6367); goto B6367 end else begin D.Step(6365); goto B6365 end;
  B6365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(6367); goto B6367 end;
  B6367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6393); goto B6393 end else begin D.Step(6376); goto B6376 end;
  B6376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(6376); goto B6376 end else begin D.Step(6393); goto B6393 end;
  B6393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6419); goto B6419 end else begin D.Step(6402); goto B6402 end;
  B6402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(6402); goto B6402 end else begin D.Step(6419); goto B6419 end;
  B6419:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6464); goto B6464 end else begin D.Step(6429); goto B6429 end;
  B6429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(6429); goto B6429 end else begin D.Step(6464); goto B6464 end;
  B6464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6479, B6494, B6495, B6521, B6527, B6533, B6534, B6542, B6548, B6554, B6559, B6561, B6567, B6572, B6574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6479: goto B6479;
      6494: goto B6494;
      6495: goto B6495;
      6521: goto B6521;
      6527: goto B6527;
      6533: goto B6533;
      6534: goto B6534;
      6542: goto B6542;
      6548: goto B6548;
      6554: goto B6554;
      6559: goto B6559;
      6561: goto B6561;
      6567: goto B6567;
      6572: goto B6572;
      6574: goto B6574;
    else D.Trap('invalid continuation') end;
  B6479:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6495); goto B6495 end else begin D.Step(6494); goto B6494 end;
  B6494:
    D.ReturnFrame();
    Exit;
  B6495:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Global(20)];
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(21)];
    v10 := Ord(v8 <= v9);
    if v10=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6521); goto B6521 end;
  B6521:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6527); goto B6527 end;
  B6527:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 6533;
    D.Enter(27,D.Frame^);
    Exit;
  B6533:
    D.ReturnFrame();
    Exit;
  B6534:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 6542;
    D.Enter(14,D.Frame^);
    Exit;
  B6542:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 6548;
    D.Enter(14,D.Frame^);
    Exit;
  B6548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6554;
    D.Enter(94,D.Frame^);
    Exit;
  B6554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6559;
    D.Enter(74,D.Frame^);
    Exit;
  B6559:
    PC := 6561;
    D.Enter(35,D.Frame^);
    Exit;
  B6561:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 6567;
    D.Enter(27,D.Frame^);
    Exit;
  B6567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6572;
    D.Enter(74,D.Frame^);
    Exit;
  B6572:
    PC := 6574;
    D.Enter(35,D.Frame^);
    Exit;
  B6574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B6575, B6591, B6592, B6618, B6624, B6630, B6631, B6637, B6645, B6651, B6656, B6658, B6664, B6669, B6671;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6575: goto B6575;
      6591: goto B6591;
      6592: goto B6592;
      6618: goto B6618;
      6624: goto B6624;
      6630: goto B6630;
      6631: goto B6631;
      6637: goto B6637;
      6645: goto B6645;
      6651: goto B6651;
      6656: goto B6656;
      6658: goto B6658;
      6664: goto B6664;
      6669: goto B6669;
      6671: goto B6671;
    else D.Trap('invalid continuation') end;
  B6575:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(12)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(6592); goto B6592 end else begin D.Step(6591); goto B6591 end;
  B6591:
    D.ReturnFrame();
    Exit;
  B6592:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(20)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(21)];
    v10 := Ord(v8 <= v9);
    if v10=0 then begin D.Step(6631); goto B6631 end else begin D.Step(6618); goto B6618 end;
  B6618:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6631); goto B6631 end else begin D.Step(6624); goto B6624 end;
  B6624:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6630;
    D.Enter(27,D.Frame^);
    Exit;
  B6630:
    D.ReturnFrame();
    Exit;
  B6631:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 6637;
    D.Enter(14,D.Frame^);
    Exit;
  B6637:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 6645;
    D.Enter(14,D.Frame^);
    Exit;
  B6645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6651;
    D.Enter(94,D.Frame^);
    Exit;
  B6651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6656;
    D.Enter(74,D.Frame^);
    Exit;
  B6656:
    PC := 6658;
    D.Enter(35,D.Frame^);
    Exit;
  B6658:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6664;
    D.Enter(27,D.Frame^);
    Exit;
  B6664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6669;
    D.Enter(74,D.Frame^);
    Exit;
  B6669:
    PC := 6671;
    D.Enter(35,D.Frame^);
    Exit;
  B6671:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B6672, B6685, B6687, B6689, B6690, B6694, B6702, B6706, B6708, B6712, B6718, B6722, B6727, B6731, B6733, B6736, B6740, B6749, B6820, B6855, B6860, B6862, B6864;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      6672: goto B6672;
      6685: goto B6685;
      6687: goto B6687;
      6689: goto B6689;
      6690: goto B6690;
      6694: goto B6694;
      6702: goto B6702;
      6706: goto B6706;
      6708: goto B6708;
      6712: goto B6712;
      6718: goto B6718;
      6722: goto B6722;
      6727: goto B6727;
      6731: goto B6731;
      6733: goto B6733;
      6736: goto B6736;
      6740: goto B6740;
      6749: goto B6749;
      6820: goto B6820;
      6855: goto B6855;
      6860: goto B6860;
      6862: goto B6862;
      6864: goto B6864;
    else D.Trap('invalid continuation') end;
  B6672:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(6690); goto B6690 end else begin D.Step(6685); goto B6685 end;
  B6685:
    PC := 6687;
    D.Enter(84,D.Frame^);
    Exit;
  B6687:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6690); goto B6690 end else begin D.Step(6689); goto B6689 end;
  B6689:
    D.ReturnFrame();
    Exit;
  B6690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(6702); goto B6702 end end else begin D.Step(6694); goto B6694 end;
  B6694:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6702); goto B6702 end;
  B6702:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 6706;
    D.Enter(67,D.Frame^);
    Exit;
  B6706:
    PC := 6708;
    D.Enter(65,D.Frame^);
    Exit;
  B6708:
    D.ResultWord(1);
    PC := 6712;
    D.Invoke(D.Target(2),18);
    Exit;
  B6712:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6722); goto B6722 end else begin D.Step(6718); goto B6718 end;
  B6718:
    D.ResultWord(1);
    PC := 6722;
    D.Invoke(D.Target(2),16);
    Exit;
  B6722:
    D.Words[D.Global(20)] := 0;
    PC := 6727;
    D.Enter(73,D.Frame^);
    Exit;
  B6727:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6731); goto B6731 end;
  B6731:
    PC := 6733;
    D.Enter(29,D.Frame^);
    Exit;
  B6733:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(6740); goto B6740 end else begin D.Step(6736); goto B6736 end;
  B6736:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6740;
    D.Enter(25,D.Frame^);
    Exit;
  B6740:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(6820); goto B6820 end else begin D.Step(6749); goto B6749 end;
  B6749:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>63) then D.Trap('range');
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>63) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(Int64(v7)+(v9))] := v12;
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) - (1));
    if (v15<0) or (v15>63) then D.Trap('range');
    v16 := D.Words[D.Global(17)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    if (v17<0) or (v17>63) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v16)+(v17))];
    D.Words[D.Check(Int64(v13)+(v15))] := v18;
    v19 := D.Words[D.Global(18)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := LongInt(Int64(v20) - (1));
    if (v21<0) or (v21>63) then D.Trap('range');
    v22 := D.Words[D.Global(18)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    if (v23<0) or (v23>63) then D.Trap('range');
    v24 := D.Words[D.Check(Int64(v22)+(v23))];
    D.Words[D.Check(Int64(v19)+(v21))] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Int64(v25) + (1));
    D.Words[D.Check(D.Frame^+7)] := v26;
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := Ord(v26 > v27);
    if v28=0 then begin D.Step(6749); goto B6749 end else begin D.Step(6820); goto B6820 end;
  B6820:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(12)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Global(12)];
    if (v6<0) or (v6>63) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 0;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(12)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := -(1);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=0 then begin D.Step(6862); goto B6862 end else begin D.Step(6855); goto B6855 end;
  B6855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6860;
    D.Enter(22,D.Frame^);
    Exit;
  B6860:
    PC := 6862;
    D.Enter(29,D.Frame^);
    Exit;
  B6862:
    PC := 6864;
    D.Enter(68,D.Frame^);
    Exit;
  B6864:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B6865, B6878, B6880, B6882, B6883, B6885, B6887, B6891, B6897, B6901, B6906, B6910, B6919, B6990, B7011, B7018, B7020, B7022, B7024;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      6865: goto B6865;
      6878: goto B6878;
      6880: goto B6880;
      6882: goto B6882;
      6883: goto B6883;
      6885: goto B6885;
      6887: goto B6887;
      6891: goto B6891;
      6897: goto B6897;
      6901: goto B6901;
      6906: goto B6906;
      6910: goto B6910;
      6919: goto B6919;
      6990: goto B6990;
      7011: goto B7011;
      7018: goto B7018;
      7020: goto B7020;
      7022: goto B7022;
      7024: goto B7024;
    else D.Trap('invalid continuation') end;
  B6865:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(6883); goto B6883 end else begin D.Step(6878); goto B6878 end;
  B6878:
    PC := 6880;
    D.Enter(84,D.Frame^);
    Exit;
  B6880:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6883); goto B6883 end else begin D.Step(6882); goto B6882 end;
  B6882:
    D.ReturnFrame();
    Exit;
  B6883:
    PC := 6885;
    D.Enter(67,D.Frame^);
    Exit;
  B6885:
    PC := 6887;
    D.Enter(28,D.Frame^);
    Exit;
  B6887:
    D.ResultWord(1);
    PC := 6891;
    D.Invoke(D.Target(2),17);
    Exit;
  B6891:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6901); goto B6901 end else begin D.Step(6897); goto B6897 end;
  B6897:
    D.ResultWord(1);
    PC := 6901;
    D.Invoke(D.Target(2),15);
    Exit;
  B6901:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(20)] := v1;
    PC := 6906;
    D.Enter(73,D.Frame^);
    Exit;
  B6906:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6910;
    D.Enter(25,D.Frame^);
    Exit;
  B6910:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(6990); goto B6990 end else begin D.Step(6919); goto B6919 end;
  B6919:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>63) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    D.Words[D.Check(Int64(v7)+(v8))] := v12;
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>63) then D.Trap('range');
    v15 := D.Words[D.Global(17)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) - (1));
    if (v17<0) or (v17>63) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    D.Words[D.Check(Int64(v13)+(v14))] := v18;
    v19 := D.Words[D.Global(18)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    if (v20<0) or (v20>63) then D.Trap('range');
    v21 := D.Words[D.Global(18)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Int64(v22) - (1));
    if (v23<0) or (v23>63) then D.Trap('range');
    v24 := D.Words[D.Check(Int64(v21)+(v23))];
    D.Words[D.Check(Int64(v19)+(v20))] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Int64(v25) - (1));
    D.Words[D.Check(D.Frame^+7)] := v26;
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := Ord(v26 < v27);
    if v28=0 then begin D.Step(6919); goto B6919 end else begin D.Step(6990); goto B6990 end;
  B6990:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(18)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 7011;
    D.Enter(22,D.Frame^);
    Exit;
  B7011:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7018;
    D.Invoke(D.Target(2),8);
    Exit;
  B7018:
    PC := 7020;
    D.Enter(79,D.Frame^);
    Exit;
  B7020:
    PC := 7022;
    D.Enter(29,D.Frame^);
    Exit;
  B7022:
    PC := 7024;
    D.Enter(68,D.Frame^);
    Exit;
  B7024:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7025, B7037, B7038, B7040, B7047, B7049, B7051, B7056, B7068, B7085, B7098, B7106, B7112, B7117, B7119;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7025: goto B7025;
      7037: goto B7037;
      7038: goto B7038;
      7040: goto B7040;
      7047: goto B7047;
      7049: goto B7049;
      7051: goto B7051;
      7056: goto B7056;
      7068: goto B7068;
      7085: goto B7085;
      7098: goto B7098;
      7106: goto B7106;
      7112: goto B7112;
      7117: goto B7117;
      7119: goto B7119;
    else D.Trap('invalid continuation') end;
  B7025:
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7038); goto B7038 end else begin D.Step(7037); goto B7037 end;
  B7037:
    D.ReturnFrame();
    Exit;
  B7038:
    PC := 7040;
    D.Enter(28,D.Frame^);
    Exit;
  B7040:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7047;
    D.Enter(25,D.Frame^);
    Exit;
  B7047:
    PC := 7049;
    D.Enter(42,D.Frame^);
    Exit;
  B7049:
    PC := 7051;
    D.Enter(29,D.Frame^);
    Exit;
  B7051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7056;
    D.Enter(17,D.Frame^);
    Exit;
  B7056:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7085); goto B7085 end else begin D.Step(7068); goto B7068 end;
  B7068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(7068); goto B7068 end else begin D.Step(7085); goto B7085 end;
  B7085:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(7106); goto B7106 end else begin D.Step(7098); goto B7098 end;
  B7098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(21)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(7106); goto B7106 end;
  B7106:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 7112;
    D.Enter(27,D.Frame^);
    Exit;
  B7112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7117;
    D.Enter(74,D.Frame^);
    Exit;
  B7117:
    PC := 7119;
    D.Enter(35,D.Frame^);
    Exit;
  B7119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7120, B7136, B7137, B7142, B7157, B7162, B7183, B7200, B7212, B7233, B7246;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7120: goto B7120;
      7136: goto B7136;
      7137: goto B7137;
      7142: goto B7142;
      7157: goto B7157;
      7162: goto B7162;
      7183: goto B7183;
      7200: goto B7200;
      7212: goto B7212;
      7233: goto B7233;
      7246: goto B7246;
    else D.Trap('invalid continuation') end;
  B7120:
    D.Reserve(6);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(12)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(7137); goto B7137 end else begin D.Step(7136); goto B7136 end;
  B7136:
    D.ReturnFrame();
    Exit;
  B7137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7142;
    D.Enter(17,D.Frame^);
    Exit;
  B7142:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 7157;
    D.Enter(27,D.Frame^);
    Exit;
  B7157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7162;
    D.Enter(17,D.Frame^);
    Exit;
  B7162:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(20)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(7200); goto B7200 end else begin D.Step(7183); goto B7183 end;
  B7183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(7183); goto B7183 end else begin D.Step(7200); goto B7200 end;
  B7200:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(7233); goto B7233 end else begin D.Step(7212); goto B7212 end;
  B7212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(7212); goto B7212 end else begin D.Step(7233); goto B7233 end;
  B7233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 7246;
    D.Enter(22,D.Frame^);
    Exit;
  B7246:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B7247, B7270, B7271, B7276, B7284, B7295, B7300, B7309, B7310, B7318, B7319, B7335, B7359, B7364;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7247: goto B7247;
      7270: goto B7270;
      7271: goto B7271;
      7276: goto B7276;
      7284: goto B7284;
      7295: goto B7295;
      7300: goto B7300;
      7309: goto B7309;
      7310: goto B7310;
      7318: goto B7318;
      7319: goto B7319;
      7335: goto B7335;
      7359: goto B7359;
      7364: goto B7364;
    else D.Trap('invalid continuation') end;
  B7247:
    D.Reserve(5);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Global(21)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(7271); goto B7271 end else begin D.Step(7270); goto B7270 end;
  B7270:
    D.ReturnFrame();
    Exit;
  B7271:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7276;
    D.Enter(17,D.Frame^);
    Exit;
  B7276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7284); goto B7284 end;
  B7284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(7300); goto B7300 end else begin D.Step(7295); goto B7295 end;
  B7295:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7284); goto B7284 end;
  B7300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7310); goto B7310 end else begin D.Step(7309); goto B7309 end;
  B7309:
    D.ReturnFrame();
    Exit;
  B7310:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7319); goto B7319 end else begin D.Step(7318); goto B7318 end;
  B7318:
    D.ReturnFrame();
    Exit;
  B7319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(7359); goto B7359 end else begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(7335); goto B7335 end else begin D.Step(7359); goto B7359 end;
  B7359:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7364;
    D.Enter(74,D.Frame^);
    Exit;
  B7364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7365, B7367, B7369;
  begin
    case PC of
      7365: goto B7365;
      7367: goto B7367;
      7369: goto B7369;
    else D.Trap('invalid continuation') end;
  B7365:
    PC := 7367;
    D.Enter(95,D.Frame^);
    Exit;
  B7367:
    PC := 7369;
    D.Enter(35,D.Frame^);
    Exit;
  B7369:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7370, B7391, B7392, B7402, B7412, B7419, B7431, B7437, B7457, B7476, B7477, B7489, B7506, B7511, B7513;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7370: goto B7370;
      7391: goto B7391;
      7392: goto B7392;
      7402: goto B7402;
      7412: goto B7412;
      7419: goto B7419;
      7431: goto B7431;
      7437: goto B7437;
      7457: goto B7457;
      7476: goto B7476;
      7477: goto B7477;
      7489: goto B7489;
      7506: goto B7506;
      7511: goto B7511;
      7513: goto B7513;
    else D.Trap('invalid continuation') end;
  B7370:
    D.Reserve(5);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(20)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(7392); goto B7392 end else begin D.Step(7391); goto B7391 end;
  B7391:
    D.ReturnFrame();
    Exit;
  B7392:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(5)] := 0;
    PC := 7402;
    D.Enter(95,D.Frame^);
    Exit;
  B7402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(21)] := v1;
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 7412;
    D.Enter(17,D.Frame^);
    Exit;
  B7412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,64);
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7419); goto B7419 end;
  B7419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(20)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(7457); goto B7457 end else begin D.Step(7431); goto B7431 end;
  B7431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 254);
    if v2=0 then begin D.Step(7457); goto B7457 end else begin D.Step(7437); goto B7437 end;
  B7437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(7419); goto B7419 end;
  B7457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(20)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(7477); goto B7477 end else begin D.Step(7476); goto B7476 end;
  B7476:
    PC := 7477;
    D.Enter(3,D.Frame^);
    Exit;
  B7477:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7506); goto B7506 end else begin D.Step(7489); goto B7489 end;
  B7489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(7489); goto B7489 end else begin D.Step(7506); goto B7506 end;
  B7506:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 7511;
    D.Enter(74,D.Frame^);
    Exit;
  B7511:
    PC := 7513;
    D.Enter(35,D.Frame^);
    Exit;
  B7513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7514, B7524, B7572, B7617, B7629, B7634, B7636, B7640, B7648, B7651, B7654, B7659, B7662, B7671, B7673, B7675, B7677, B7679;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7514: goto B7514;
      7524: goto B7524;
      7572: goto B7572;
      7617: goto B7617;
      7629: goto B7629;
      7634: goto B7634;
      7636: goto B7636;
      7640: goto B7640;
      7648: goto B7648;
      7651: goto B7651;
      7654: goto B7654;
      7659: goto B7659;
      7662: goto B7662;
      7671: goto B7671;
      7673: goto B7673;
      7675: goto B7675;
      7677: goto B7677;
      7679: goto B7679;
    else D.Trap('invalid continuation') end;
  B7514:
    D.Words[D.Global(34)] := 0;
    D.Words[D.Global(42)] := 0;
    D.Words[D.Global(43)] := 63;
    begin D.Step(7524); goto B7524 end;
  B7524:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(42)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(42)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Global(42)];
    if (v6<0) or (v6>63) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 0;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(42)];
    if (v8<0) or (v8>63) then D.Trap('range');
    v9 := -(1);
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Words[D.Global(42)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Global(42)] := v11;
    v12 := D.Words[D.Global(43)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(7524); goto B7524 end else begin D.Step(7572); goto B7572 end;
  B7572:
    v1 := D.Token(0,76);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(25)] := 0;
    v2 := D.Words[D.Global(36)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(22)] := 0;
    v3 := D.Words[D.Global(20)];
    D.Words[D.Global(7)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Global(5)] := v4;
    v5 := -(1);
    D.Words[D.Global(37)] := v5;
    v6 := -(1);
    D.Words[D.Global(38)] := v6;
    v7 := -(1);
    D.Words[D.Global(39)] := v7;
    PC := 7617;
    D.Invoke(D.Target(2),10);
    Exit;
  B7617:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Global(14)] := v3;
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(7634); goto B7634 end else begin D.Step(7629); goto B7629 end;
  B7629:
    v1 := -(1);
    D.Words[D.Global(14)] := v1;
    begin D.Step(7636); goto B7636 end;
  B7634:
    D.Words[D.Global(14)] := 0;
    begin D.Step(7636); goto B7636 end;
  B7636:
    D.ResultWord(1);
    PC := 7640;
    D.Invoke(D.Target(2),24);
    Exit;
  B7640:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(13)] := v1;
    D.ResultWord(1);
    PC := 7648;
    D.Invoke(D.Target(2),26);
    Exit;
  B7648:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(7654); goto B7654 end end else begin D.Step(7651); goto B7651 end;
  B7651:
    v1 := D.ExternalWord(D.Target(2),2);
    D.ResultWord(v1);
    begin D.Step(7654); goto B7654 end;
  B7654:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    D.ResultWord(0);
    PC := 7659;
    D.Invoke(D.Target(2),43);
    Exit;
  B7659:
    PC := 7662;
    D.Invoke(D.Target(2),9);
    Exit;
  B7662:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7671;
    D.Enter(1,D.Frame^);
    Exit;
  B7671:
    D.ResultWord(0);
    PC := 7673;
    D.Enter(8,D.Frame^);
    Exit;
  B7673:
    D.ResultWord(1);
    PC := 7675;
    D.Enter(4,D.Frame^);
    Exit;
  B7675:
    D.ResultWord(0);
    PC := 7677;
    D.Enter(6,D.Frame^);
    Exit;
  B7677:
    PC := 7679;
    D.Enter(37,D.Frame^);
    Exit;
  B7679:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    384..388: Routine67;
    389..393: Routine68;
    394..398: Routine69;
    399..403: Routine70;
    404..410: Routine71;
    411..417: Routine72;
    418..426: Routine3;
    427..442: Routine4;
    443..443: Routine5;
    446..461: Routine6;
    462..462: Routine7;
    465..511: Routine73;
    548..622: Routine2;
    627..749: Routine74;
    765..914: Routine75;
    930..930: Routine76;
    932..932: Routine77;
    971..1134: Routine1;
    1143..1157: Routine15;
    1164..1203: Routine14;
    1223..1232: Routine17;
    1233..1236: Routine19;
    1237..1237: Routine18;
    1246..1246: Routine16;
    1255..1263: Routine28;
    1290..1343: Routine29;
    1344..1344: Routine30;
    1393..1393: Routine31;
    1398..1454: Routine78;
    1455..1632: Routine61;
    1633..1655: Routine62;
    1656..1660: Routine79;
    1664..1725: Routine64;
    1726..1737: Routine65;
    1738..1747: Routine66;
    1751..1766: Routine8;
    1767..1767: Routine9;
    1771..1817: Routine80;
    1818..1825: Routine81;
    1826..1833: Routine82;
    1834..1841: Routine83;
    1842..1906: Routine63;
    1907..1940: Routine37;
    1941..2004: Routine38;
    2005..2038: Routine84;
    2040..2326: Routine34;
    2327..2327: Routine36;
    2334..2508: Routine35;
    2509..2560: Routine32;
    2561..2561: Routine33;
    2564..2564: Routine10;
    2577..2577: Routine11;
    2586..2586: Routine12;
    2599..2599: Routine13;
    2608..2620: Routine22;
    2621..2644: Routine20;
    2648..2826: Routine85;
    2827..2888: Routine21;
    2892..3055: Routine86;
    3056..3264: Routine23;
    3265..3452: Routine25;
    3453..3453: Routine24;
    3466..3472: Routine26;
    3473..3479: Routine27;
    3480..3667: Routine39;
    3668..3821: Routine40;
    3822..3858: Routine87;
    3859..3876: Routine88;
    3877..4087: Routine45;
    4088..4264: Routine49;
    4265..4444: Routine51;
    4445..4708: Routine47;
    4709..4820: Routine50;
    4821..4943: Routine48;
    4944..5094: Routine44;
    5095..5099: Routine46;
    5100..5262: Routine60;
    5263..5263: Routine43;
    5289..5325: Routine89;
    5327..5422: Routine90;
    5455..5527: Routine91;
    5535..5607: Routine92;
    5615..5960: Routine41;
    5961..6059: Routine93;
    6096..6346: Routine42;
    6347..6464: Routine94;
    6479..6574: Routine52;
    6575..6671: Routine53;
    6672..6864: Routine54;
    6865..7024: Routine55;
    7025..7119: Routine58;
    7120..7246: Routine59;
    7247..7364: Routine95;
    7365..7369: Routine56;
    7370..7513: Routine57;
    7514..7679: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

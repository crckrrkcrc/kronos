unit ExAot25_mxObj;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mxObj.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init25(var Image: TCodeModule);
procedure Run25(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init25(var Image: TCodeModule);
  const DataBytes: array[0..383] of Byte = (
    109,120,79,98,106,0,0,0,0,0,0,0,142,6,0,0,149,6,0,0,179,6,0,0,171,6,0,0,206,6,0,0,
    206,6,0,0,161,6,0,0,149,6,0,0,186,6,0,0,196,6,0,0,173,7,0,0,185,7,0,0,134,7,0,0,
    116,7,0,0,173,7,0,0,143,7,0,0,173,7,0,0,163,7,0,0,173,7,0,0,65,68,82,0,72,73,71,72,
    0,0,0,0,122,12,0,0,12,1,0,0,34,1,0,0,98,1,0,0,51,4,0,0,91,4,0,0,196,4,0,0,
    47,4,0,0,121,3,0,0,182,3,0,0,231,3,0,0,94,2,0,0,227,2,0,0,0,3,0,0,53,3,0,0,
    85,3,0,0,25,5,0,0,81,5,0,0,114,5,0,0,172,5,0,0,13,6,0,0,43,6,0,0,67,6,0,0,
    95,6,0,0,75,6,0,0,103,6,0,0,253,6,0,0,123,6,0,0,218,6,0,0,191,7,0,0,224,7,0,0,
    89,9,0,0,79,8,0,0,122,8,0,0,137,8,0,0,155,8,0,0,172,8,0,0,223,8,0,0,245,8,0,0,
    5,9,0,0,34,9,0,0,53,9,0,0,154,9,0,0,170,9,0,0,244,9,0,0,252,9,0,0,108,10,0,0,
    164,11,0,0,96,11,0,0,197,10,0,0,50,12,0,0,99,12,0,0,66,1,0,0,32,2,0,0,159,1,0,0,
    245,1,0,0,53,2,0,0,86,2,0,0,142,4,0,0,37,6,0,0,12,7,0,0,61,7,0,0,86,7,0,0,
    197,9,0,0,10,10,0,0,132,10,0,0,113,11,0,0,18,0,0,0,7,0,0,0,17,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'mxObj'; Path := Name+'.pas';
    Pool := 25; Procs := 67; Code := Procs;
    Multi := 2; Extra := 17;
    Globals := 28; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 27;
    Imports[1].Target := 52;
    Imports[2].Target := 23;
  end end;

procedure Run25(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B268, B277;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      268: goto B268;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B268:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 277;
    D.Invoke(D.Target(1),7);
    Exit;
  B277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>8) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+8)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B290, B299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      290: goto B290;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B290:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 299;
    D.Invoke(D.Target(1),7);
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(18)];
    D.ForwardWords(v2,v3,7);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>18) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Global(16)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B322, B328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      322: goto B322;
      328: goto B328;
    else D.Trap('invalid continuation') end;
  B322:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 328;
    D.Invoke(D.Target(1),7);
    Exit;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+4)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+1)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+3)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+2)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B354, B366, B373, B381, B384, B391, B399, B402, B404, B409, B414;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      354: goto B354;
      366: goto B366;
      373: goto B373;
      381: goto B381;
      384: goto B384;
      391: goto B391;
      399: goto B399;
      402: goto B402;
      404: goto B404;
      409: goto B409;
      414: goto B414;
    else D.Trap('invalid continuation') end;
  B354:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(373); goto B373 end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(16)] := v3;
    begin D.Step(409); goto B409 end;
  B373:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(384); goto B384 end else begin D.Step(381); goto B381 end;
  B381:
    D.Trap('TRAP 72');
    Exit;
  B384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(404); goto B404 end else begin D.Step(391); goto B391 end;
  B391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(384); goto B384 end else begin D.Step(399); goto B399 end;
  B399:
    D.Trap('TRAP 72');
    Exit;
  B402:
    begin D.Step(384); goto B384 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 414;
    D.Invoke(D.Target(1),8);
    Exit;
  B414:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B415, B429, B434, B441, B446, B453, B455, B463, B466, B471, B480, B484, B493, B497;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      415: goto B415;
      429: goto B429;
      434: goto B434;
      441: goto B441;
      446: goto B446;
      453: goto B453;
      455: goto B455;
      463: goto B463;
      466: goto B466;
      471: goto B471;
      480: goto B480;
      484: goto B484;
      493: goto B493;
      497: goto B497;
    else D.Trap('invalid continuation') end;
  B415:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(497); goto B497 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 17);
    if v3=0 then begin D.Step(455); goto B455 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 446;
    D.Enter(53,D.Frame^);
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 453;
    D.Invoke(D.Target(1),8);
    Exit;
  B453:
    begin D.Step(484); goto B484 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    if v3=0 then begin D.Step(484); goto B484 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 480;
    D.Invoke(D.Target(1),8);
    Exit;
  B480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(466); goto B466 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 493;
    D.Invoke(D.Target(1),8);
    Exit;
  B493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(429); goto B429 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B501, B507, B510, B516, B523, B528, B535, B537, B543;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      501: goto B501;
      507: goto B507;
      510: goto B510;
      516: goto B516;
      523: goto B523;
      528: goto B528;
      535: goto B535;
      537: goto B537;
      543: goto B543;
    else D.Trap('invalid continuation') end;
  B501:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(510); goto B510 end else begin D.Step(507); goto B507 end;
  B507:
    D.Trap('TRAP 72');
    Exit;
  B510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(535); goto B535 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(535); goto B535 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 528;
    D.Enter(53,D.Frame^);
    Exit;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 535;
    D.Invoke(D.Target(1),8);
    Exit;
  B535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 537;
    D.Enter(10,D.Frame^);
    Exit;
  B537:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 543;
    D.Invoke(D.Target(1),8);
    Exit;
  B543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B544, B549, B554, B560, B564;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      544: goto B544;
      549: goto B549;
      554: goto B554;
      560: goto B560;
      564: goto B564;
    else D.Trap('invalid continuation') end;
  B544:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 560;
    D.Enter(55,D.Frame^);
    Exit;
  B560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(549); goto B549 end;
  B564:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B565, B580, B597;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      565: goto B565;
      580: goto B580;
      597: goto B597;
    else D.Trap('invalid continuation') end;
  B565:
    D.Reserve(2);
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(597); goto B597 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(580); goto B580 end else begin D.Step(597); goto B597 end;
  B597:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B598;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      598: goto B598;
    else D.Trap('invalid continuation') end;
  B598:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B606, B617, B625, B630, B636, B642, B648, B651, B656, B661, B668, B679, B684, B690, B696, B702, B708, B711, B716, B721, B726, B734;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      606: goto B606;
      617: goto B617;
      625: goto B625;
      630: goto B630;
      636: goto B636;
      642: goto B642;
      648: goto B648;
      651: goto B651;
      656: goto B656;
      661: goto B661;
      668: goto B668;
      679: goto B679;
      684: goto B684;
      690: goto B690;
      696: goto B696;
      702: goto B702;
      708: goto B708;
      711: goto B711;
      716: goto B716;
      721: goto B721;
      726: goto B726;
      734: goto B734;
    else D.Trap('invalid continuation') end;
  B606:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(661); goto B661 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(656); goto B656 end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(651); goto B651 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(17);
    D.ResultWord(v1);
    PC := 648;
    D.Invoke(D.Target(3),6);
    Exit;
  B648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 651;
    D.Enter(57,D.Frame^);
    Exit;
  B651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(625); goto B625 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(726); goto B726 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(721); goto B721 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(716); goto B716 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(716); goto B716 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(711); goto B711 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(17);
    D.ResultWord(v1);
    PC := 708;
    D.Invoke(D.Target(3),6);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 711;
    D.Enter(57,D.Frame^);
    Exit;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(679); goto B679 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(617); goto B617 end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B739, B748, B751, B755, B761, B766;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      739: goto B739;
      748: goto B748;
      751: goto B751;
      755: goto B755;
      761: goto B761;
      766: goto B766;
    else D.Trap('invalid continuation') end;
  B739:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 748;
    D.Enter(11,D.Frame^);
    Exit;
  B748:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(766); goto B766 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 755;
    D.Enter(1,D.Frame^);
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 761;
    D.Enter(8,D.Frame^);
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 766;
    D.Invoke(D.Target(3),6);
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B768, B783, B788, B794, B800, B806, B809, B814, B819;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      768: goto B768;
      783: goto B783;
      788: goto B788;
      794: goto B794;
      800: goto B800;
      806: goto B806;
      809: goto B809;
      814: goto B814;
      819: goto B819;
    else D.Trap('invalid continuation') end;
  B768:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(20)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(819); goto B819 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(814); goto B814 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(10)<32) and Odd(Cardinal(v2) shr (10 and 31)));
    if v3=0 then begin D.Step(809); goto B809 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(17);
    D.ResultWord(v1);
    PC := 806;
    D.Invoke(D.Target(3),6);
    Exit;
  B806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 809;
    D.Enter(57,D.Frame^);
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(783); goto B783 end;
  B819:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B821, B832, B835, B839, B846, B851;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      821: goto B821;
      832: goto B832;
      835: goto B835;
      839: goto B839;
      846: goto B846;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B821:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 832;
    D.Enter(13,D.Frame^);
    Exit;
  B832:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 839;
    D.Enter(1,D.Frame^);
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 846;
    D.Enter(9,D.Frame^);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 851;
    D.Invoke(D.Target(3),6);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B853, B872, B880, B885, B887;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      853: goto B853;
      872: goto B872;
      880: goto B880;
      885: goto B885;
      887: goto B887;
    else D.Trap('invalid continuation') end;
  B853:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Global(21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 872;
    D.Enter(11,D.Frame^);
    Exit;
  B872:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(887); goto B887 end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 885;
    D.Invoke(D.Target(3),6);
    Exit;
  B885:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B889, B901, B903, B910, B915, B916;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      889: goto B889;
      901: goto B901;
      903: goto B903;
      910: goto B910;
      915: goto B915;
      916: goto B916;
    else D.Trap('invalid continuation') end;
  B889:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 901;
    D.Enter(11,D.Frame^);
    Exit;
  B901:
    v1 := D.Argument();
    if v1=0 then begin D.Step(916); goto B916 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(916); goto B916 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(15);
    D.ResultWord(v1);
    PC := 915;
    D.Invoke(D.Target(3),6);
    Exit;
  B915:
    D.ReturnFrame();
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(21)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Global(21)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(19)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(20)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v12))];
    D.Words[D.Check(Int64(v10)+3)] := v14;
    v15 := D.Words[D.Global(19)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(20)];
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+(v16))] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B950, B960, B962, B967, B968;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      950: goto B950;
      960: goto B960;
      962: goto B962;
      967: goto B967;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B950:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 960;
    D.Enter(13,D.Frame^);
    Exit;
  B960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(968); goto B968 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(15);
    D.ResultWord(v1);
    PC := 967;
    D.Invoke(D.Target(3),6);
    Exit;
  B967:
    D.ReturnFrame();
    Exit;
  B968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(20)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+3)] := v7;
    v8 := D.Words[D.Global(19)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(20)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+(v9))] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v14)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B999, B1016, B1027, B1041, B1047, B1053, B1058, B1063, B1067, B1070;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      999: goto B999;
      1016: goto B1016;
      1027: goto B1027;
      1041: goto B1041;
      1047: goto B1047;
      1053: goto B1053;
      1058: goto B1058;
      1063: goto B1063;
      1067: goto B1067;
      1070: goto B1070;
    else D.Trap('invalid continuation') end;
  B999:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(20)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v4))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    D.ReturnFrame();
    Exit;
  B1027:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.ReturnFrame();
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1041); goto B1041 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1067); goto B1067 end;
  B1067:
    D.Trap('TRAP 72');
    Exit;
  B1070:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1071;
  var v1, v2: LongInt;
  begin
    case PC of
      1071: goto B1071;
    else D.Trap('invalid continuation') end;
  B1071:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1075, B1088, B1091, B1095;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1075: goto B1075;
      1088: goto B1088;
      1091: goto B1091;
      1095: goto B1095;
    else D.Trap('invalid continuation') end;
  B1075:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(161) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1088); goto B1088 end;
  B1088:
    D.Trap('TRAP 72');
    Exit;
  B1091:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1095;
    D.Enter(52,D.Frame^);
    Exit;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v5)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(21)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1115, B1127, B1130, B1143, B1149, B1151, B1155, B1159, B1165;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1127: goto B1127;
      1130: goto B1130;
      1143: goto B1143;
      1149: goto B1149;
      1151: goto B1151;
      1155: goto B1155;
      1159: goto B1159;
      1165: goto B1165;
    else D.Trap('invalid continuation') end;
  B1115:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(33) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1130); goto B1130 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.Trap('TRAP 72');
    Exit;
  B1130:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Global(21)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(1151); goto B1151 end;
  B1149:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1155;
    D.Enter(53,D.Frame^);
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1159;
    D.Enter(54,D.Frame^);
    Exit;
  B1159:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1165;
    D.Invoke(D.Target(1),8);
    Exit;
  B1165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B1166, B1187, B1192, B1194, B1200, B1201, B1206, B1214, B1219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1166: goto B1166;
      1187: goto B1187;
      1192: goto B1192;
      1194: goto B1194;
      1200: goto B1200;
      1201: goto B1201;
      1206: goto B1206;
      1214: goto B1214;
      1219: goto B1219;
    else D.Trap('invalid continuation') end;
  B1166:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    if v11=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1192;
    D.Enter(11,D.Frame^);
    Exit;
  B1192:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1200;
    D.IndirectCall();
    Exit;
  B1200:
    D.ReturnFrame();
    Exit;
  B1201:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1206;
    D.Enter(1,D.Frame^);
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1214;
    D.Enter(8,D.Frame^);
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 8);
    begin D.Step(1219); goto B1219 end;
  B1219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1220, B1239, B1242, B1256, B1259, B1275, B1280, B1289, B1292, B1294, B1297, B1301;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1220: goto B1220;
      1239: goto B1239;
      1242: goto B1242;
      1256: goto B1256;
      1259: goto B1259;
      1275: goto B1275;
      1280: goto B1280;
      1289: goto B1289;
      1292: goto B1292;
      1294: goto B1294;
      1297: goto B1297;
      1301: goto B1301;
    else D.Trap('invalid continuation') end;
  B1220:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(129) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1239); goto B1239 end;
  B1239:
    D.Trap('TRAP 72');
    Exit;
  B1242:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Global(21)] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1256); goto B1256 end;
  B1256:
    D.Trap('TRAP 72');
    Exit;
  B1259:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord((Cardinal(4)<32) and Odd(Cardinal(v7) shr (4 and 31)));
    v9 := Ord(v8=0);
    D.Words[D.Check(D.Frame^+6)] := v9;
    begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1280); goto B1280 end;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord((Cardinal(7)<32) and Odd(Cardinal(v4) shr (7 and 31)));
    if v5=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1292;
    D.Enter(58,D.Frame^);
    Exit;
  B1292:
    begin D.Step(1297); goto B1297 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1297;
    D.Enter(55,D.Frame^);
    Exit;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1275); goto B1275 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1305, B1316, B1323, B1334, B1341, B1345, B1350, B1355, B1360;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1305: goto B1305;
      1316: goto B1316;
      1323: goto B1323;
      1334: goto B1334;
      1341: goto B1341;
      1345: goto B1345;
      1350: goto B1350;
      1355: goto B1355;
      1360: goto B1360;
    else D.Trap('invalid continuation') end;
  B1305:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1316;
    D.Enter(1,D.Frame^);
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1323;
    D.Enter(8,D.Frame^);
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 8);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1341); goto B1341 end;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1355;
    D.Enter(16,D.Frame^);
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1345); goto B1345 end;
  B1360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1361, B1373, B1375, B1380, B1381, B1385, B1393;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1361: goto B1361;
      1373: goto B1373;
      1375: goto B1375;
      1380: goto B1380;
      1381: goto B1381;
      1385: goto B1385;
      1393: goto B1393;
    else D.Trap('invalid continuation') end;
  B1361:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1373;
    D.Enter(13,D.Frame^);
    Exit;
  B1373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1381); goto B1381 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1380;
    D.Enter(16,D.Frame^);
    Exit;
  B1380:
    D.ReturnFrame();
    Exit;
  B1381:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1385;
    D.Enter(1,D.Frame^);
    Exit;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v3);
    PC := 1393;
    D.Invoke(D.Target(3),6);
    Exit;
  B1393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1394, B1405, B1408, B1413, B1414, B1425, B1432, B1436, B1441, B1451;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1394: goto B1394;
      1405: goto B1405;
      1408: goto B1408;
      1413: goto B1413;
      1414: goto B1414;
      1425: goto B1425;
      1432: goto B1432;
      1436: goto B1436;
      1441: goto B1441;
      1451: goto B1451;
    else D.Trap('invalid continuation') end;
  B1394:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1405;
    D.Enter(11,D.Frame^);
    Exit;
  B1405:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1414); goto B1414 end else begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 1413;
    D.Invoke(D.Target(3),6);
    Exit;
  B1413:
    D.ReturnFrame();
    Exit;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 7);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 7);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(1436); goto B1436 end;
  B1451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1452, B1465, B1467, B1474, B1486, B1489, B1490, B1494, B1497, B1523, B1528, B1534, B1539, B1542, B1548;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1452: goto B1452;
      1465: goto B1465;
      1467: goto B1467;
      1474: goto B1474;
      1486: goto B1486;
      1489: goto B1489;
      1490: goto B1490;
      1494: goto B1494;
      1497: goto B1497;
      1523: goto B1523;
      1528: goto B1528;
      1534: goto B1534;
      1539: goto B1539;
      1542: goto B1542;
      1548: goto B1548;
    else D.Trap('invalid continuation') end;
  B1452:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1465;
    D.Enter(13,D.Frame^);
    Exit;
  B1465:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(42);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1486;
    D.Invoke(D.Target(3),7);
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1489); goto B1489 end;
  B1489:
    D.ReturnFrame();
    Exit;
  B1490:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1494;
    D.Enter(52,D.Frame^);
    Exit;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1497;
    D.Enter(1,D.Frame^);
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+7)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Global(6);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := Ord(v12 = 2147483520);
    if v13=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(22)] := v1;
    begin D.Step(1542); goto B1542 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1528); goto B1528 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1548;
    D.Enter(9,D.Frame^);
    Exit;
  B1548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1549, B1557, B1562, B1567, B1572;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1549: goto B1549;
      1557: goto B1557;
      1562: goto B1562;
      1567: goto B1567;
      1572: goto B1572;
    else D.Trap('invalid continuation') end;
  B1549:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1572); goto B1572 end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1567;
    D.IndirectCall();
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1557); goto B1557 end;
  B1572:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B1573;
  begin
    case PC of
      1573: goto B1573;
    else D.Trap('invalid continuation') end;
  B1573:
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(6)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1579, B1589, B1596, B1602;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1579: goto B1579;
      1589: goto B1589;
      1596: goto B1596;
      1602: goto B1602;
    else D.Trap('invalid continuation') end;
  B1579:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(257) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(19);
    D.ResultWord(v2);
    PC := 1596;
    D.Invoke(D.Target(3),6);
    Exit;
  B1596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    begin D.Step(1602); goto B1602 end;
  B1602:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1603;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1603: goto B1603;
    else D.Trap('invalid continuation') end;
  B1603:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(847) shr (v3 and 31)));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1611, B1622, B1627, B1630;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1622: goto B1622;
      1627: goto B1627;
      1630: goto B1630;
    else D.Trap('invalid continuation') end;
  B1611:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(847) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1622); goto B1622 end;
  B1622:
    D.ResultWord(22);
    PC := 1627;
    D.Invoke(D.Target(3),4);
    Exit;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1630); goto B1630 end;
  B1630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1631;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1631: goto B1631;
    else D.Trap('invalid continuation') end;
  B1631:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(32767) shr (v3 and 31)));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1639, B1650, B1655, B1658;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1639: goto B1639;
      1650: goto B1650;
      1655: goto B1655;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1639:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(32767) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1650); goto B1650 end;
  B1650:
    D.ResultWord(24);
    PC := 1655;
    D.Invoke(D.Target(3),4);
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1658); goto B1658 end;
  B1658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1659, B1675, B1678, B1685, B1697, B1707, B1715, B1722, B1732, B1741, B1742, B1747;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1659: goto B1659;
      1675: goto B1675;
      1678: goto B1678;
      1685: goto B1685;
      1697: goto B1697;
      1707: goto B1707;
      1715: goto B1715;
      1722: goto B1722;
      1732: goto B1732;
      1741: goto B1741;
      1742: goto B1742;
      1747: goto B1747;
    else D.Trap('invalid continuation') end;
  B1659:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord((v6>=0) and (v6<=9));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1675); goto B1675 end;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 255;
    D.ReturnFrame();
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B1741:
    v1 := D.Argument();
    begin D.Step(1742); goto B1742 end;
  B1742:
    D.ResultWord(22);
    PC := 1747;
    D.Invoke(D.Target(3),4);
    Exit;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1754, B1763, B1765, B1775, B1778, B1785, B1788;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1754: goto B1754;
      1763: goto B1763;
      1765: goto B1765;
      1775: goto B1775;
      1778: goto B1778;
      1785: goto B1785;
      1788: goto B1788;
    else D.Trap('invalid continuation') end;
  B1754:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(32767) shr (v3 and 31)));
    if v4=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1763); goto B1763 end;
  B1763:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(425984) shr (v2 and 31)));
    if v3=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(256) + (v2));
    if v3=71 then D.Finished^ := True
    else if v3=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v3));
    Exit;
  B1785:
    D.Trap('TRAP 70');
    Exit;
  B1788:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1789, B1796, B1799;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1789: goto B1789;
      1796: goto B1796;
      1799: goto B1799;
    else D.Trap('invalid continuation') end;
  B1789:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 3);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B1804, B1809, B1814, B1820, B1828, B1830, B1838, B1844, B1847, B1852;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1804: goto B1804;
      1809: goto B1809;
      1814: goto B1814;
      1820: goto B1820;
      1828: goto B1828;
      1830: goto B1830;
      1838: goto B1838;
      1844: goto B1844;
      1847: goto B1847;
      1852: goto B1852;
    else D.Trap('invalid continuation') end;
  B1804:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1809); goto B1809 end;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1814); goto B1814 end;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1828;
    D.Enter(60,v6);
    Exit;
  B1828:
    begin D.Step(1847); goto B1847 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(280) shr (v2 and 31)));
    if v3=0 then begin D.Step(1847); goto B1847 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1847); goto B1847 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1809); goto B1809 end;
  B1852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B1853, B1858, B1863, B1869, B1872, B1877;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1853: goto B1853;
      1858: goto B1858;
      1863: goto B1863;
      1869: goto B1869;
      1872: goto B1872;
      1877: goto B1877;
    else D.Trap('invalid continuation') end;
  B1853:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1858); goto B1858 end;
  B1877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B1878, B1891, B1896, B1905, B1908, B1915, B1921, B1926, B1933, B1935, B1941, B1944, B1950, B1955, B1963, B1965, B1971, B1976, B1977, B1982;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1878: goto B1878;
      1891: goto B1891;
      1896: goto B1896;
      1905: goto B1905;
      1908: goto B1908;
      1915: goto B1915;
      1921: goto B1921;
      1926: goto B1926;
      1933: goto B1933;
      1935: goto B1935;
      1941: goto B1941;
      1944: goto B1944;
      1950: goto B1950;
      1955: goto B1955;
      1963: goto B1963;
      1965: goto B1965;
      1971: goto B1971;
      1976: goto B1976;
      1977: goto B1977;
      1982: goto B1982;
    else D.Trap('invalid continuation') end;
  B1878:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (10));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1915;
    D.Enter(61,v5);
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1977); goto B1977 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1933;
    D.Enter(61,v5);
    Exit;
  B1933:
    begin D.Step(1977); goto B1977 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1950); goto B1950 end;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1977); goto B1977 end;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1963;
    D.Enter(60,v6);
    Exit;
  B1963:
    begin D.Step(1977); goto B1977 end;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1977); goto B1977 end;
  B1976:
    v1 := D.Argument();
    begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1891); goto B1891 end;
  B1982:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1983, B1990, B1993, B1996, B1998, B2003, B2004, B2008, B2015;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1983: goto B1983;
      1990: goto B1990;
      1993: goto B1993;
      1996: goto B1996;
      1998: goto B1998;
      2003: goto B2003;
      2004: goto B2004;
      2008: goto B2008;
      2015: goto B2015;
    else D.Trap('invalid continuation') end;
  B1983:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1990;
    D.Enter(23,D.Frame^);
    Exit;
  B1990:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1996); goto B1996 end end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1996;
    D.Enter(26,D.Frame^);
    Exit;
  B1996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1998); goto B1998 end;
  B1998:
    D.ResultWord(59);
    PC := 2003;
    D.Invoke(D.Target(3),4);
    Exit;
  B2003:
    D.ReturnFrame();
    Exit;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2008;
    D.Enter(62,D.Frame^);
    Exit;
  B2008:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2015;
    D.Enter(60,D.Frame^);
    Exit;
  B2015:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2016, B2026, B2033, B2038, B2040, B2047, B2056, B2058, B2067, B2072, B2074, B2082, B2092, B2097, B2102, B2104, B2109, B2112, B2116;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2016: goto B2016;
      2026: goto B2026;
      2033: goto B2033;
      2038: goto B2038;
      2040: goto B2040;
      2047: goto B2047;
      2056: goto B2056;
      2058: goto B2058;
      2067: goto B2067;
      2072: goto B2072;
      2074: goto B2074;
      2082: goto B2082;
      2092: goto B2092;
      2097: goto B2097;
      2102: goto B2102;
      2104: goto B2104;
      2109: goto B2109;
      2112: goto B2112;
      2116: goto B2116;
    else D.Trap('invalid continuation') end;
  B2016:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 2026;
    D.Enter(24,D.Frame^);
    Exit;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(194) shr (v2 and 31)));
    if v3=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2033); goto B2033 end;
  B2033:
    D.ResultWord(23);
    PC := 2038;
    D.Invoke(D.Target(3),4);
    Exit;
  B2038:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2047;
    D.Enter(27,D.Frame^);
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 2056;
    D.Enter(26,D.Frame^);
    Exit;
  B2056:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 67108864);
    if v2=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2067); goto B2067 end;
  B2067:
    D.ResultWord(60);
    PC := 2072;
    D.Invoke(D.Target(3),4);
    Exit;
  B2072:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(2112); goto B2112 end;
  B2082:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(16777216);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2092;
    D.Enter(28,D.Frame^);
    Exit;
  B2092:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    if v2=0 then D.Trap('division by zero');
    v4 := KronosDivide(v3,v2,kdDiv);
    v5 := D.Argument();
    v6 := Ord(v5 > v4);
    if v6=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2097); goto B2097 end;
  B2097:
    D.ResultWord(60);
    PC := 2102;
    D.Invoke(D.Target(3),4);
    Exit;
  B2102:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2109;
    D.Enter(28,D.Frame^);
    Exit;
  B2109:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2116;
    D.Enter(2,D.Frame^);
    Exit;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2127, B2136, B2143, B2148, B2152, B2154, B2159, B2161, B2165;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2127: goto B2127;
      2136: goto B2136;
      2143: goto B2143;
      2148: goto B2148;
      2152: goto B2152;
      2154: goto B2154;
      2159: goto B2159;
      2161: goto B2161;
      2165: goto B2165;
    else D.Trap('invalid continuation') end;
  B2127:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 2136;
    D.Enter(24,D.Frame^);
    Exit;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2143;
    D.Enter(27,D.Frame^);
    Exit;
  B2143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2152); goto B2152 end end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 32);
    D.ResultWord(v2);
    begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2154); goto B2154 end;
  B2154:
    D.ResultWord(23);
    PC := 2159;
    D.Invoke(D.Target(3),4);
    Exit;
  B2159:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2161:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 2165;
    D.Enter(2,D.Frame^);
    Exit;
  B2165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2170, B2180;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2170: goto B2170;
      2180: goto B2180;
    else D.Trap('invalid continuation') end;
  B2170:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 2180;
    D.Enter(2,D.Frame^);
    Exit;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2185, B2194;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2185: goto B2185;
      2194: goto B2194;
    else D.Trap('invalid continuation') end;
  B2185:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2194;
    D.Enter(2,D.Frame^);
    Exit;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2203, B2212;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2203: goto B2203;
      2212: goto B2212;
    else D.Trap('invalid continuation') end;
  B2203:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2212;
    D.Enter(2,D.Frame^);
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2220, B2231, B2236, B2244, B2248, B2254, B2260, B2263;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2220: goto B2220;
      2231: goto B2231;
      2236: goto B2236;
      2244: goto B2244;
      2248: goto B2248;
      2254: goto B2254;
      2260: goto B2260;
      2263: goto B2263;
    else D.Trap('invalid continuation') end;
  B2220:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 2231;
    D.Enter(24,D.Frame^);
    Exit;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2236); goto B2236 end;
  B2236:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.ResultWord(9);
    PC := 2244;
    D.Invoke(D.Target(3),4);
    Exit;
  B2244:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 2248;
    D.Enter(2,D.Frame^);
    Exit;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(2260); goto B2260 end else begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(2263); goto B2263 end;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(2263); goto B2263 end;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2271, B2281, B2284, B2288;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2271: goto B2271;
      2281: goto B2281;
      2284: goto B2284;
      2288: goto B2288;
    else D.Trap('invalid continuation') end;
  B2271:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(2284); goto B2284 end else begin D.Step(2281); goto B2281 end;
  B2281:
    D.Trap('TRAP 72');
    Exit;
  B2284:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2288;
    D.Enter(2,D.Frame^);
    Exit;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2293, B2301;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2293: goto B2293;
      2301: goto B2301;
    else D.Trap('invalid continuation') end;
  B2293:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2301;
    D.Enter(2,D.Frame^);
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2309, B2319;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2309: goto B2309;
      2319: goto B2319;
    else D.Trap('invalid continuation') end;
  B2309:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 2319;
    D.Enter(1,D.Frame^);
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (4));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2338, B2347, B2355;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2338: goto B2338;
      2347: goto B2347;
      2355: goto B2355;
    else D.Trap('invalid continuation') end;
  B2338:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2347;
    D.Enter(2,D.Frame^);
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 2355;
    D.Enter(52,D.Frame^);
    Exit;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2357, B2364, B2376, B2384, B2387, B2392;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2357: goto B2357;
      2364: goto B2364;
      2376: goto B2376;
      2384: goto B2384;
      2387: goto B2387;
      2392: goto B2392;
    else D.Trap('invalid continuation') end;
  B2357:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2364;
    D.Enter(1,D.Frame^);
    Exit;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 2376;
    D.Enter(28,D.Frame^);
    Exit;
  B2376:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2384); goto B2384 end;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2392;
    D.Enter(9,D.Frame^);
    Exit;
  B2392:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2393, B2404, B2407, B2412, B2424, B2436, B2441, B2451, B2456;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2393: goto B2393;
      2404: goto B2404;
      2407: goto B2407;
      2412: goto B2412;
      2424: goto B2424;
      2436: goto B2436;
      2441: goto B2441;
      2451: goto B2451;
      2456: goto B2456;
    else D.Trap('invalid continuation') end;
  B2393:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2407); goto B2407 end else begin D.Step(2404); goto B2404 end;
  B2404:
    D.Trap('TRAP 72');
    Exit;
  B2407:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 2412;
    D.Enter(2,D.Frame^);
    Exit;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.SaveValues();
    PC := 2424;
    D.Enter(40,D.Frame^);
    Exit;
  B2424:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Pool()+22;
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 2436;
    D.Invoke(D.Target(3),1);
    Exit;
  B2436:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2441;
    D.Enter(41,D.Frame^);
    Exit;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Pool()+23;
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2451;
    D.Invoke(D.Target(3),1);
    Exit;
  B2451:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2456;
    D.Enter(41,D.Frame^);
    Exit;
  B2456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2458, B2466;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2458: goto B2458;
      2466: goto B2466;
    else D.Trap('invalid continuation') end;
  B2458:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2466;
    D.Enter(2,D.Frame^);
    Exit;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2474, B2483;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2474: goto B2474;
      2483: goto B2483;
    else D.Trap('invalid continuation') end;
  B2474:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2483;
    D.Invoke(D.Target(1),7);
    Exit;
  B2483:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B2501, B2518, B2519, B2524, B2529, B2541;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2501: goto B2501;
      2518: goto B2518;
      2519: goto B2519;
      2524: goto B2524;
      2529: goto B2529;
      2541: goto B2541;
    else D.Trap('invalid continuation') end;
  B2501:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2519); goto B2519 end else begin D.Step(2518); goto B2518 end;
  B2518:
    D.ReturnFrame();
    Exit;
  B2519:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2541); goto B2541 end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(2524); goto B2524 end;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2548, B2552;
  var v1, v2: LongInt;
  begin
    case PC of
      2548: goto B2548;
      2552: goto B2552;
    else D.Trap('invalid continuation') end;
  B2548:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2552;
    D.Enter(63,D.Frame^);
    Exit;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2556, B2563;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2556: goto B2556;
      2563: goto B2563;
    else D.Trap('invalid continuation') end;
  B2556:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2563;
    D.Enter(63,D.Frame^);
    Exit;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := 13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B2570, B2580, B2584, B2587, B2590, B2597, B2602, B2609, B2614, B2635, B2639, B2641, B2643, B2645, B2650, B2655, B2657, B2662, B2667;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2570: goto B2570;
      2580: goto B2580;
      2584: goto B2584;
      2587: goto B2587;
      2590: goto B2590;
      2597: goto B2597;
      2602: goto B2602;
      2609: goto B2609;
      2614: goto B2614;
      2635: goto B2635;
      2639: goto B2639;
      2641: goto B2641;
      2643: goto B2643;
      2645: goto B2645;
      2650: goto B2650;
      2655: goto B2655;
      2657: goto B2657;
      2662: goto B2662;
      2667: goto B2667;
    else D.Trap('invalid continuation') end;
  B2570:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2584); goto B2584 end end else begin D.Step(2580); goto B2580 end;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2584); goto B2584 end;
  B2584:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2587); goto B2587 end;
  B2587:
    D.Trap('TRAP 72');
    Exit;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(2602); goto B2602 end else begin D.Step(2597); goto B2597 end;
  B2597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2602); goto B2602 end;
  B2602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(2614); goto B2614 end else begin D.Step(2609); goto B2609 end;
  B2609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2614); goto B2614 end;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>18) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v6<0) or (v6>18) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 = v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(2641); goto B2641 end end else begin D.Step(2635); goto B2635 end;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2641); goto B2641 end end else begin D.Step(2639); goto B2639 end;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2641); goto B2641 end;
  B2641:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2645); goto B2645 end else begin D.Step(2643); goto B2643 end;
  B2643:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2655); goto B2655 end end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1026) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2655); goto B2655 end;
  B2655:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2667); goto B2667 end end else begin D.Step(2657); goto B2657 end;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2667); goto B2667 end end else begin D.Step(2662); goto B2662 end;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1026) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2667); goto B2667 end;
  B2667:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2668, B2677, B2683, B2685, B2686, B2691;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2668: goto B2668;
      2677: goto B2677;
      2683: goto B2683;
      2685: goto B2685;
      2686: goto B2686;
      2691: goto B2691;
    else D.Trap('invalid continuation') end;
  B2668:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2683); goto B2683 end end else begin D.Step(2677); goto B2677 end;
  B2677:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2683;
    D.Enter(64,D.Frame^);
    Exit;
  B2683:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2686); goto B2686 end else begin D.Step(2685); goto B2685 end;
  B2685:
    D.ReturnFrame();
    Exit;
  B2686:
    D.ResultWord(21);
    PC := 2691;
    D.Invoke(D.Target(3),4);
    Exit;
  B2691:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B2692, B2705, B2706, B2714, B2720, B2723, B2728, B2732, B2733, B2738, B2742, B2743, B2749, B2752, B2756;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2692: goto B2692;
      2705: goto B2705;
      2706: goto B2706;
      2714: goto B2714;
      2720: goto B2720;
      2723: goto B2723;
      2728: goto B2728;
      2732: goto B2732;
      2733: goto B2733;
      2738: goto B2738;
      2742: goto B2742;
      2743: goto B2743;
      2749: goto B2749;
      2752: goto B2752;
      2756: goto B2756;
    else D.Trap('invalid continuation') end;
  B2692:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2706); goto B2706 end else begin D.Step(2705); goto B2705 end;
  B2705:
    D.ReturnFrame();
    Exit;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    if v3=0 then begin D.Step(2723); goto B2723 end else begin D.Step(2714); goto B2714 end;
  B2714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2720;
    D.Enter(49,D.Frame^);
    Exit;
  B2720:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2733); goto B2733 end else begin D.Step(2728); goto B2728 end;
  B2728:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2732;
    D.Enter(25,D.Frame^);
    Exit;
  B2732:
    D.ReturnFrame();
    Exit;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2743); goto B2743 end else begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2742;
    D.Enter(25,D.Frame^);
    Exit;
  B2742:
    D.ReturnFrame();
    Exit;
  B2743:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2749;
    D.Enter(64,D.Frame^);
    Exit;
  B2749:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 21;
    begin D.Step(2756); goto B2756 end;
  B2756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B2757, B2772, B2779, B2781, B2784, B2790, B2798, B2801, B2803, B2809, B2814, B2819, B2830, B2833, B2846, B2853, B2865, B2868, B2870, B2873, B2879, B2882, B2884, B2891, B2894, B2902, B2907, B2910;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2757: goto B2757;
      2772: goto B2772;
      2779: goto B2779;
      2781: goto B2781;
      2784: goto B2784;
      2790: goto B2790;
      2798: goto B2798;
      2801: goto B2801;
      2803: goto B2803;
      2809: goto B2809;
      2814: goto B2814;
      2819: goto B2819;
      2830: goto B2830;
      2833: goto B2833;
      2846: goto B2846;
      2853: goto B2853;
      2865: goto B2865;
      2868: goto B2868;
      2870: goto B2870;
      2873: goto B2873;
      2879: goto B2879;
      2882: goto B2882;
      2884: goto B2884;
      2891: goto B2891;
      2894: goto B2894;
      2902: goto B2902;
      2907: goto B2907;
      2910: goto B2910;
    else D.Trap('invalid continuation') end;
  B2757:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v4 <> v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2779); goto B2779 end end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2784); goto B2784 end else begin D.Step(2781); goto B2781 end;
  B2781:
    D.ResultWord(21);
    D.ReturnFrame();
    Exit;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(2803); goto B2803 end else begin D.Step(2790); goto B2790 end;
  B2790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2798;
    D.Enter(65,D.Frame^);
    Exit;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2803); goto B2803 end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2902); goto B2902 end else begin D.Step(2814); goto B2814 end;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2902); goto B2902 end else begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := v5 and (3);
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(2833); goto B2833 end else begin D.Step(2830); goto B2830 end;
  B2830:
    D.ResultWord(21);
    D.ReturnFrame();
    Exit;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 16);
    if v7=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2846); goto B2846 end;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 16);
    if v3=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2853); goto B2853 end;
  B2853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2865;
    D.Enter(65,D.Frame^);
    Exit;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2884); goto B2884 end else begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2870:
    D.ResultWord(21);
    D.ReturnFrame();
    Exit;
  B2873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2879;
    D.Enter(65,D.Frame^);
    Exit;
  B2879:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2884); goto B2884 end else begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2894); goto B2894 end else begin D.Step(2891); goto B2891 end;
  B2891:
    D.ResultWord(74);
    D.ReturnFrame();
    Exit;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(2809); goto B2809 end;
  B2902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2910); goto B2910 end else begin D.Step(2907); goto B2907 end;
  B2907:
    D.ResultWord(49);
    D.ReturnFrame();
    Exit;
  B2910:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B2912, B2920, B2924, B2928;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2912: goto B2912;
      2920: goto B2920;
      2924: goto B2924;
      2928: goto B2928;
    else D.Trap('invalid continuation') end;
  B2912:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2920;
    D.Enter(49,D.Frame^);
    Exit;
  B2920:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2928;
    D.Invoke(D.Target(3),4);
    Exit;
  B2928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B2929, B2939, B2943, B2945, B2952, B2959, B2964, B2967, B2969, B2974, B2975, B2979;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2929: goto B2929;
      2939: goto B2939;
      2943: goto B2943;
      2945: goto B2945;
      2952: goto B2952;
      2959: goto B2959;
      2964: goto B2964;
      2967: goto B2967;
      2969: goto B2969;
      2974: goto B2974;
      2975: goto B2975;
      2979: goto B2979;
    else D.Trap('invalid continuation') end;
  B2929:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 9);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2943); goto B2943 end end else begin D.Step(2939); goto B2939 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(2943); goto B2943 end;
  B2943:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2975); goto B2975 end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2952;
    D.Enter(27,D.Frame^);
    Exit;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2959;
    D.Enter(27,D.Frame^);
    Exit;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2967); goto B2967 end end else begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(2967); goto B2967 end;
  B2967:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2969); goto B2969 end;
  B2969:
    D.ResultWord(21);
    PC := 2974;
    D.Invoke(D.Target(3),4);
    Exit;
  B2974:
    D.ReturnFrame();
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2979;
    D.Enter(46,D.Frame^);
    Exit;
  B2979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B2980, B2989, B2995, B2997, B2998, B3004, B3008, B3009, B3015, B3019, B3020, B3028, B3032, B3033, B3043, B3053, B3063, B3071, B3073, B3079, B3080, B3084, B3086, B3090, B3092, B3095, B3099, B3103, B3109, B3110, B3115, B3116, B3121;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2980: goto B2980;
      2989: goto B2989;
      2995: goto B2995;
      2997: goto B2997;
      2998: goto B2998;
      3004: goto B3004;
      3008: goto B3008;
      3009: goto B3009;
      3015: goto B3015;
      3019: goto B3019;
      3020: goto B3020;
      3028: goto B3028;
      3032: goto B3032;
      3033: goto B3033;
      3043: goto B3043;
      3053: goto B3053;
      3063: goto B3063;
      3071: goto B3071;
      3073: goto B3073;
      3079: goto B3079;
      3080: goto B3080;
      3084: goto B3084;
      3086: goto B3086;
      3090: goto B3090;
      3092: goto B3092;
      3095: goto B3095;
      3099: goto B3099;
      3103: goto B3103;
      3109: goto B3109;
      3110: goto B3110;
      3115: goto B3115;
      3116: goto B3116;
      3121: goto B3121;
    else D.Trap('invalid continuation') end;
  B2980:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2995); goto B2995 end end else begin D.Step(2989); goto B2989 end;
  B2989:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2995;
    D.Enter(64,D.Frame^);
    Exit;
  B2995:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2998); goto B2998 end else begin D.Step(2997); goto B2997 end;
  B2997:
    D.ReturnFrame();
    Exit;
  B2998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3009); goto B3009 end else begin D.Step(3004); goto B3004 end;
  B3004:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3008;
    D.Enter(25,D.Frame^);
    Exit;
  B3008:
    D.ReturnFrame();
    Exit;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3019;
    D.Enter(25,D.Frame^);
    Exit;
  B3019:
    D.ReturnFrame();
    Exit;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    if v3=0 then begin D.Step(3033); goto B3033 end else begin D.Step(3028); goto B3028 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3032;
    D.Enter(48,D.Frame^);
    Exit;
  B3032:
    D.ReturnFrame();
    Exit;
  B3033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(360448) shr (v2 and 31)));
    if v3=0 then begin D.Step(3116); goto B3116 end else begin D.Step(3043); goto B3043 end;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(360448) shr (v2 and 31)));
    if v3=0 then begin D.Step(3116); goto B3116 end else begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(327680) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3071); goto B3071 end end else begin D.Step(3063); goto B3063 end;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(327680) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(3071); goto B3071 end;
  B3071:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3080); goto B3080 end else begin D.Step(3073); goto B3073 end;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3079;
    D.Enter(66,D.Frame^);
    Exit;
  B3079:
    D.ReturnFrame();
    Exit;
  B3080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 3084;
    D.Enter(26,D.Frame^);
    Exit;
  B3084:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3110); goto B3110 end else begin D.Step(3086); goto B3086 end;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 3090;
    D.Enter(26,D.Frame^);
    Exit;
  B3090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3110); goto B3110 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3095;
    D.Enter(28,D.Frame^);
    Exit;
  B3095:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3099;
    D.Enter(28,D.Frame^);
    Exit;
  B3099:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 >= v2);
    if v4=0 then begin D.Step(3110); goto B3110 end else begin D.Step(3103); goto B3103 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3109;
    D.Enter(66,D.Frame^);
    Exit;
  B3109:
    D.ReturnFrame();
    Exit;
  B3110:
    D.ResultWord(21);
    PC := 3115;
    D.Invoke(D.Target(3),4);
    Exit;
  B3115:
    D.ReturnFrame();
    Exit;
  B3116:
    D.ResultWord(21);
    PC := 3121;
    D.Invoke(D.Target(3),4);
    Exit;
  B3121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3122, B3137, B3142, B3144, B3148, B3156, B3160, B3167;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3122: goto B3122;
      3137: goto B3137;
      3142: goto B3142;
      3144: goto B3144;
      3148: goto B3148;
      3156: goto B3156;
      3160: goto B3160;
      3167: goto B3167;
    else D.Trap('invalid continuation') end;
  B3122:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2048);
    D.ResultWord(4);
    PC := 3137;
    D.Invoke(D.Target(1),9);
    Exit;
  B3137:
    D.Words[D.Global(16)] := 2147483520;
    PC := 3142;
    D.Enter(56,D.Frame^);
    Exit;
  B3142:
    PC := 3144;
    D.Enter(59,D.Frame^);
    Exit;
  B3144:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3148;
    D.Enter(1,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+5)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    PC := 3156;
    D.Enter(4,D.Frame^);
    Exit;
  B3156:
    v1 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3160;
    D.Enter(2,D.Frame^);
    Exit;
  B3160:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+3)] := v1;
    v2 := D.Global(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3167;
    D.Enter(1,D.Frame^);
    Exit;
  B3167:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3171, B3172, B3178, B3184, B3193;
  var v1, v2: LongInt;
  begin
    case PC of
      3171: goto B3171;
      3172: goto B3172;
      3178: goto B3178;
      3184: goto B3184;
      3193: goto B3193;
    else D.Trap('invalid continuation') end;
  B3171:
    PC := 3172;
    D.Enter(5,D.Frame^);
    Exit;
  B3172:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3178;
    D.Invoke(D.Target(1),8);
    Exit;
  B3178:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3184;
    D.Invoke(D.Target(1),8);
    Exit;
  B3184:
    v1 := D.Global(19);
    v2 := D.Global(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3193;
    D.Invoke(D.Target(1),9);
    Exit;
  B3193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3194;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3194: goto B3194;
    else D.Trap('invalid continuation') end;
  B3194:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(20)] := v1;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Global(23)] := v2;
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v5)+3)] := 2147483520;
    v6 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v6)+2)] := 2147483520;
    v7 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v7)+1)] := 2147483520;
    v8 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v9)+7)] := 0;
    v10 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v10)+9)] := 2147483520;
    v11 := D.Words[D.Global(18)];
    D.Words[D.Global(23)] := v11;
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v12)+1)] := 2147483520;
    v13 := D.Words[D.Global(23)];
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v15)+4)] := 1;
    v16 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v16)+2)] := 2147483520;
    v17 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v17)+3)] := 2147483520;
    v18 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v18)+6)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    268..277: Routine1;
    290..299: Routine2;
    322..328: Routine52;
    354..414: Routine3;
    415..497: Routine54;
    501..543: Routine55;
    544..564: Routine53;
    565..597: Routine56;
    598..598: Routine57;
    606..734: Routine11;
    739..766: Routine12;
    768..819: Routine13;
    821..851: Routine14;
    853..887: Routine15;
    889..916: Routine8;
    950..968: Routine9;
    999..1070: Routine10;
    1071..1071: Routine7;
    1075..1095: Routine4;
    1115..1165: Routine5;
    1166..1219: Routine58;
    1220..1301: Routine6;
    1305..1360: Routine16;
    1361..1393: Routine17;
    1394..1451: Routine18;
    1452..1548: Routine19;
    1549..1572: Routine20;
    1573..1573: Routine59;
    1579..1602: Routine21;
    1603..1603: Routine22;
    1611..1630: Routine24;
    1631..1631: Routine23;
    1639..1658: Routine25;
    1659..1747: Routine27;
    1754..1788: Routine28;
    1789..1799: Routine26;
    1804..1852: Routine60;
    1853..1877: Routine61;
    1878..1982: Routine62;
    1983..2015: Routine29;
    2016..2116: Routine30;
    2127..2165: Routine32;
    2170..2180: Routine33;
    2185..2194: Routine34;
    2203..2212: Routine35;
    2220..2263: Routine36;
    2271..2288: Routine37;
    2293..2301: Routine38;
    2309..2319: Routine39;
    2338..2355: Routine40;
    2357..2392: Routine41;
    2393..2456: Routine31;
    2458..2466: Routine42;
    2474..2483: Routine43;
    2501..2541: Routine63;
    2548..2552: Routine44;
    2556..2563: Routine45;
    2570..2667: Routine64;
    2668..2691: Routine46;
    2692..2756: Routine65;
    2757..2910: Routine49;
    2912..2928: Routine48;
    2929..2979: Routine66;
    2980..3121: Routine47;
    3122..3167: Routine50;
    3171..3193: Routine51;
    3194..3194: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

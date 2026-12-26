unit ExAot277_teModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from box/teModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init277(var Image: TCodeModule);
procedure Run277(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init277(var Image: TCodeModule);
  const DataBytes: array[0..595] of Byte = (
    116,101,77,111,100,101,108,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,2,0,0,0,3,0,0,0,
    0,0,0,0,119,114,105,116,101,32,58,32,37,37,115,92,110,0,0,0,114,119,0,0,119,0,0,0,114,101,97,100,
    32,58,32,37,37,115,92,110,0,0,0,0,114,0,0,0,243,23,0,0,8,24,0,0,33,24,0,0,61,24,0,0,
    37,100,32,109,115,101,99,92,110,0,0,0,99,117,116,32,40,37,100,44,37,100,41,32,40,37,100,44,37,100,41,92,
    110,0,0,0,37,115,0,0,74,39,0,0,251,38,0,0,65,39,0,0,49,39,0,0,35,5,0,0,238,5,0,0,
    8,6,0,0,94,6,0,0,193,29,0,0,254,32,0,0,120,32,0,0,176,31,0,0,51,33,0,0,37,29,0,0,
    94,29,0,0,148,29,0,0,128,6,0,0,167,6,0,0,56,10,0,0,53,16,0,0,182,16,0,0,184,16,0,0,
    60,6,0,0,13,34,0,0,10,35,0,0,156,35,0,0,167,35,0,0,60,36,0,0,65,36,0,0,181,36,0,0,
    148,36,0,0,250,36,0,0,251,37,0,0,229,38,0,0,242,38,0,0,164,1,0,0,170,1,0,0,176,1,0,0,
    189,1,0,0,202,1,0,0,224,1,0,0,246,1,0,0,11,2,0,0,29,2,0,0,249,3,0,0,67,2,0,0,
    83,2,0,0,166,2,0,0,109,2,0,0,57,3,0,0,228,2,0,0,171,3,0,0,99,4,0,0,111,4,0,0,
    144,4,0,0,69,5,0,0,206,6,0,0,245,6,0,0,9,7,0,0,35,7,0,0,45,7,0,0,180,9,0,0,
    72,7,0,0,132,7,0,0,190,7,0,0,28,8,0,0,242,8,0,0,83,9,0,0,10,10,0,0,68,11,0,0,
    86,11,0,0,117,11,0,0,155,12,0,0,194,12,0,0,23,13,0,0,224,14,0,0,45,13,0,0,128,13,0,0,
    248,13,0,0,194,14,0,0,209,14,0,0,3,16,0,0,186,16,0,0,5,17,0,0,178,19,0,0,173,20,0,0,
    115,21,0,0,236,21,0,0,106,22,0,0,118,23,0,0,190,25,0,0,64,26,0,0,206,26,0,0,217,27,0,0,
    44,28,0,0,220,28,0,0,220,29,0,0,101,30,0,0,30,30,0,0,8,31,0,0,110,31,0,0,152,33,0,0,
    185,34,0,0,161,35,0,0,245,37,0,0,9,0,0,0,32,0,0,0,8,0,0,0,32,0,0,0,7,0,0,0,
    32,0,0,0,5,0,0,0,33,4,0,0,2,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'teModel'; Path := Name+'.pas';
    Pool := 34; Procs := 105; Code := Procs;
    Multi := 5; Extra := 1185;
    Globals := 36; SetLength(Imports,17);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 6;
    Imports[2].Target := 7;
    Imports[3].Target := 132;
    Imports[4].Target := 278;
    Imports[5].Target := 35;
    Imports[6].Target := 129;
    Imports[7].Target := 36;
    Imports[8].Target := 34;
    Imports[9].Target := 37;
    Imports[10].Target := 55;
    Imports[11].Target := 56;
    Imports[12].Target := 134;
    Imports[13].Target := 67;
    Imports[14].Target := 66;
    Imports[15].Target := 68;
    Imports[16].Target := 128;
  end end;

procedure Run277(var PC: Integer; const D: TDirectContext);
  procedure Routine35;
  label B420;
  begin
    case PC of
      420: goto B420;
    else D.Trap('invalid continuation') end;
  B420:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B426;
  begin
    case PC of
      426: goto B426;
    else D.Trap('invalid continuation') end;
  B426:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B432, B441, B443;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      432: goto B432;
      441: goto B441;
      443: goto B443;
    else D.Trap('invalid continuation') end;
  B432:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(443); goto B443 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B445, B454, B456;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      445: goto B445;
      454: goto B454;
      456: goto B456;
    else D.Trap('invalid continuation') end;
  B445:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(456); goto B456 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B458, B467, B475, B479;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      458: goto B458;
      467: goto B467;
      475: goto B475;
      479: goto B479;
    else D.Trap('invalid continuation') end;
  B458:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 467;
    D.Invoke(D.Target(8),4);
    Exit;
  B467:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(479); goto B479 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(4)] := v1;
    begin D.Step(479); goto B479 end;
  B479:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B480, B489, B495, B501;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      480: goto B480;
      489: goto B489;
      495: goto B495;
      501: goto B501;
    else D.Trap('invalid continuation') end;
  B480:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 489;
    D.Invoke(D.Target(8),5);
    Exit;
  B489:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(501); goto B501 end else begin D.Step(495); goto B495 end;
  B495:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B502, B510, B518, B522;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      502: goto B502;
      510: goto B510;
      518: goto B518;
      522: goto B522;
    else D.Trap('invalid continuation') end;
  B502:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 510;
    D.Invoke(D.Target(8),6);
    Exit;
  B510:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(522); goto B522 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(4)] := v1;
    begin D.Step(522); goto B522 end;
  B522:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B523, B536, B540;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      523: goto B523;
      536: goto B536;
      540: goto B540;
    else D.Trap('invalid continuation') end;
  B523:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (6));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 536;
    D.Enter(41,D.Frame^);
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 540;
    D.Enter(40,D.Frame^);
    Exit;
  B540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B541, B554, B556, B560, B565, B573, B577;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      541: goto B541;
      554: goto B554;
      556: goto B556;
      560: goto B560;
      565: goto B565;
      573: goto B573;
      577: goto B577;
    else D.Trap('invalid continuation') end;
  B541:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(556); goto B556 end else begin D.Step(554); goto B554 end;
  B554:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(577); goto B577 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 573;
    D.Enter(42,D.Frame^);
    Exit;
  B573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(560); goto B560 end;
  B577:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B579, B586, B588, B591, B594;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      579: goto B579;
      586: goto B586;
      588: goto B588;
      591: goto B591;
      594: goto B594;
    else D.Trap('invalid continuation') end;
  B579:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(588); goto B588 end else begin D.Step(586); goto B586 end;
  B586:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B588:
    D.Trap('TRAP 72');
    Exit;
  B591:
    D.Trap('TRAP 70');
    Exit;
  B594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B595, B606, B608, B611, B619;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      595: goto B595;
      606: goto B606;
      608: goto B608;
      611: goto B611;
      619: goto B619;
    else D.Trap('invalid continuation') end;
  B595:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(608); goto B608 end else begin D.Step(606); goto B606 end;
  B606:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B608:
    D.Trap('TRAP 72');
    Exit;
  B611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 619;
    D.Enter(44,D.Frame^);
    Exit;
  B619:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B621, B631, B632, B642, B659, B668, B677;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      621: goto B621;
      631: goto B631;
      632: goto B632;
      642: goto B642;
      659: goto B659;
      668: goto B668;
      677: goto B677;
    else D.Trap('invalid continuation') end;
  B621:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(632); goto B632 end else begin D.Step(631); goto B631 end;
  B631:
    D.ReturnFrame();
    Exit;
  B632:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(677); goto B677 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65535);
    D.ResultWord(65535);
    D.ResultWord(v6);
    PC := 659;
    D.Invoke(D.Target(13),4);
    Exit;
  B659:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v4) + (v2));
    D.ResultWord(v5);
    PC := 668;
    D.Invoke(D.Target(13),2);
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(642); goto B642 end else begin D.Step(677); goto B677 end;
  B677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B678, B689, B697, B705, B715, B722, B731, B739;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      678: goto B678;
      689: goto B689;
      697: goto B697;
      705: goto B705;
      715: goto B715;
      722: goto B722;
      731: goto B731;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B678:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Token(0,43);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 689;
    D.Enter(48,D.Frame^);
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Token(0,45);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 697;
    D.Enter(48,D.Frame^);
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Token(0,46);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 705;
    D.Enter(48,D.Frame^);
    Exit;
  B705:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(731); goto B731 end else begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v4) + (v2));
    D.ResultWord(v5);
    PC := 722;
    D.Invoke(D.Target(13),2);
    Exit;
  B722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(715); goto B715 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 739;
    D.Enter(41,D.Frame^);
    Exit;
  B739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B740, B756, B760, B761, B771, B785, B795, B802, B810, B815, B824;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      740: goto B740;
      756: goto B756;
      760: goto B760;
      761: goto B761;
      771: goto B771;
      785: goto B785;
      795: goto B795;
      802: goto B802;
      810: goto B810;
      815: goto B815;
      824: goto B824;
    else D.Trap('invalid continuation') end;
  B740:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 756;
    D.Enter(41,D.Frame^);
    Exit;
  B756:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(761); goto B761 end else begin D.Step(760); goto B760 end;
  B760:
    D.ReturnFrame();
    Exit;
  B761:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(785); goto B785 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    D.Words[D.Check(Int64(v4)+(v2))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(771); goto B771 end else begin D.Step(785); goto B785 end;
  B785:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(824); goto B824 end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v4) + (v2));
    D.ResultWord(v5);
    PC := 802;
    D.Invoke(D.Target(13),1);
    Exit;
  B802:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(815); goto B815 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B815:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(795); goto B795 end else begin D.Step(824); goto B824 end;
  B824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B825, B888, B892, B895, B896, B902, B906, B909, B910, B916, B920, B923, B924, B930, B934, B937, B938;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      825: goto B825;
      888: goto B888;
      892: goto B892;
      895: goto B895;
      896: goto B896;
      902: goto B902;
      906: goto B906;
      909: goto B909;
      910: goto B910;
      916: goto B916;
      920: goto B920;
      923: goto B923;
      924: goto B924;
      930: goto B930;
      934: goto B934;
      937: goto B937;
      938: goto B938;
    else D.Trap('invalid continuation') end;
  B825:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (6));
    v15 := LongInt(Int64(v14) + (1));
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    D.Words[D.Check(Int64(v14)+0)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Global(5)];
    v19 := D.Words[D.Check(Int64(v18)+(1056))];
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 888;
    D.Enter(50,D.Frame^);
    Exit;
  B888:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 895;
    D.Enter(47,D.Frame^);
    Exit;
  B895:
    D.ReturnFrame();
    Exit;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 902;
    D.Enter(50,D.Frame^);
    Exit;
  B902:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(910); goto B910 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 909;
    D.Enter(47,D.Frame^);
    Exit;
  B909:
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 916;
    D.Enter(50,D.Frame^);
    Exit;
  B916:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(924); goto B924 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 923;
    D.Enter(47,D.Frame^);
    Exit;
  B923:
    D.ReturnFrame();
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 930;
    D.Enter(50,D.Frame^);
    Exit;
  B930:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(938); goto B938 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 937;
    D.Enter(47,D.Frame^);
    Exit;
  B937:
    D.ReturnFrame();
    Exit;
  B938:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B939, B947, B951, B952, B966, B982, B986, B989, B990, B995, B999, B1002, B1003;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      939: goto B939;
      947: goto B947;
      951: goto B951;
      952: goto B952;
      966: goto B966;
      982: goto B982;
      986: goto B986;
      989: goto B989;
      990: goto B990;
      995: goto B995;
      999: goto B999;
      1002: goto B1002;
      1003: goto B1003;
    else D.Trap('invalid continuation') end;
  B939:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 947;
    D.Enter(39,D.Frame^);
    Exit;
  B947:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(952); goto B952 end else begin D.Step(951); goto B951 end;
  B951:
    D.ReturnFrame();
    Exit;
  B952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 966;
    D.Invoke(D.Target(12),5);
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+8;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (14));
    D.ResultWord(v7);
    PC := 982;
    D.Enter(49,D.Frame^);
    Exit;
  B982:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(990); goto B990 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 989;
    D.Enter(44,D.Frame^);
    Exit;
  B989:
    D.ReturnFrame();
    Exit;
  B990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 995;
    D.Enter(49,D.Frame^);
    Exit;
  B995:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1003); goto B1003 end else begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1002;
    D.Enter(44,D.Frame^);
    Exit;
  B1002:
    D.ReturnFrame();
    Exit;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+30);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B1017, B1026, B1027, B1035, B1037, B1038, B1052, B1056, B1061, B1066, B1077, B1104, B1114, B1122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1017: goto B1017;
      1026: goto B1026;
      1027: goto B1027;
      1035: goto B1035;
      1037: goto B1037;
      1038: goto B1038;
      1052: goto B1052;
      1056: goto B1056;
      1061: goto B1061;
      1066: goto B1066;
      1077: goto B1077;
      1104: goto B1104;
      1114: goto B1114;
      1122: goto B1122;
    else D.Trap('invalid continuation') end;
  B1017:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1026); goto B1026 end;
  B1026:
    D.ReturnFrame();
    Exit;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1035); goto B1035 end;
  B1035:
    PC := 1037;
    D.Enter(35,D.Frame^);
    Exit;
  B1037:
    D.ReturnFrame();
    Exit;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1061;
    D.Enter(47,D.Frame^);
    Exit;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    PC := 1066;
    D.Enter(47,D.Frame^);
    Exit;
  B1066:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+5)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(Int64(v7)+30);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    if v12=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v12)+6)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+30);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1114;
    D.Enter(41,D.Frame^);
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 1122;
    D.Enter(40,D.Frame^);
    Exit;
  B1122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B1123, B1129, B1134;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1123: goto B1123;
      1129: goto B1129;
      1134: goto B1134;
    else D.Trap('invalid continuation') end;
  B1123:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1134); goto B1134 end end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(1134); goto B1134 end;
  B1134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B1135, B1144, B1146, B1148, B1159, B1164, B1166;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1135: goto B1135;
      1144: goto B1144;
      1146: goto B1146;
      1148: goto B1148;
      1159: goto B1159;
      1164: goto B1164;
      1166: goto B1166;
    else D.Trap('invalid continuation') end;
  B1135:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1144); goto B1144 end;
  B1144:
    PC := 1146;
    D.Enter(35,D.Frame^);
    Exit;
  B1146:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Global(6)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(1166); goto B1166 end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    PC := 1164;
    D.Enter(35,D.Frame^);
    Exit;
  B1164:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1166:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B1168, B1182, B1186, B1190, B1191, B1198, B1200, B1201, B1211, B1215, B1219, B1220, B1260, B1267, B1283, B1287, B1297, B1301, B1302;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1168: goto B1168;
      1182: goto B1182;
      1186: goto B1186;
      1190: goto B1190;
      1191: goto B1191;
      1198: goto B1198;
      1200: goto B1200;
      1201: goto B1201;
      1211: goto B1211;
      1215: goto B1215;
      1219: goto B1219;
      1220: goto B1220;
      1260: goto B1260;
      1267: goto B1267;
      1283: goto B1283;
      1287: goto B1287;
      1297: goto B1297;
      1301: goto B1301;
      1302: goto B1302;
    else D.Trap('invalid continuation') end;
  B1168:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1182); goto B1182 end;
  B1182:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1186;
    D.Enter(51,D.Frame^);
    Exit;
  B1186:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1190); goto B1190 end;
  B1190:
    D.ReturnFrame();
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(v2);
    PC := 1198;
    D.Enter(52,D.Frame^);
    Exit;
  B1198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1200); goto B1200 end;
  B1200:
    D.ReturnFrame();
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(49);
    PC := 1211;
    D.Enter(39,D.Frame^);
    Exit;
  B1211:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1220); goto B1220 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1219;
    D.Enter(44,D.Frame^);
    Exit;
  B1219:
    D.ReturnFrame();
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(Int64(v5)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+2)] := 1;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+1)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+3)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Check(Int64(v15)+17);
    D.ResultWord(v16);
    D.ResultWord(31);
    PC := 1260;
    D.Invoke(D.Target(12),5);
    Exit;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1267;
    D.Invoke(D.Target(12),5);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+30);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+31)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1283;
    D.Enter(41,D.Frame^);
    Exit;
  B1283:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(49);
    PC := 1297;
    D.Enter(40,D.Frame^);
    Exit;
  B1297:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1301;
    D.Enter(44,D.Frame^);
    Exit;
  B1301:
    D.ReturnFrame();
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+(v4))] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1315, B1328, B1332, B1337, B1339, B1340, B1345;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1315: goto B1315;
      1328: goto B1328;
      1332: goto B1332;
      1337: goto B1337;
      1339: goto B1339;
      1340: goto B1340;
      1345: goto B1345;
    else D.Trap('invalid continuation') end;
  B1315:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1328); goto B1328 end;
  B1328:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(1340); goto B1340 end;
  B1332:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1337;
    D.Enter(53,D.Frame^);
    Exit;
  B1337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1339); goto B1339 end;
  B1339:
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1345;
    D.Enter(54,D.Frame^);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B1349, B1362, B1363, B1371, B1373, B1374, B1382, B1394, B1396, B1397, B1408, B1419, B1432, B1455, B1467, B1474, B1489, B1490, B1499, B1501, B1502, B1517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1349: goto B1349;
      1362: goto B1362;
      1363: goto B1363;
      1371: goto B1371;
      1373: goto B1373;
      1374: goto B1374;
      1382: goto B1382;
      1394: goto B1394;
      1396: goto B1396;
      1397: goto B1397;
      1408: goto B1408;
      1419: goto B1419;
      1432: goto B1432;
      1455: goto B1455;
      1467: goto B1467;
      1474: goto B1474;
      1489: goto B1489;
      1490: goto B1490;
      1499: goto B1499;
      1501: goto B1501;
      1502: goto B1502;
      1517: goto B1517;
    else D.Trap('invalid continuation') end;
  B1349:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1362); goto B1362 end;
  B1362:
    D.ReturnFrame();
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1371); goto B1371 end;
  B1371:
    PC := 1373;
    D.Enter(35,D.Frame^);
    Exit;
  B1373:
    D.ReturnFrame();
    Exit;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1394); goto B1394 end;
  B1394:
    PC := 1396;
    D.Enter(35,D.Frame^);
    Exit;
  B1396:
    D.ReturnFrame();
    Exit;
  B1397:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+31)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(Int64(v6)+30);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Check(v7);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.Words[D.Check(Int64(v5)+(v3))] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+30);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+31)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1467;
    D.Enter(41,D.Frame^);
    Exit;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 1474;
    D.Enter(44,D.Frame^);
    Exit;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(49);
    PC := 1489;
    D.Enter(40,D.Frame^);
    Exit;
  B1489:
    D.ReturnFrame();
    Exit;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1499); goto B1499 end;
  B1499:
    PC := 1501;
    D.Enter(36,D.Frame^);
    Exit;
  B1501:
    D.ReturnFrame();
    Exit;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(49);
    PC := 1517;
    D.Enter(40,D.Frame^);
    Exit;
  B1517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1518, B1529, B1530, B1537, B1540, B1543;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1518: goto B1518;
      1529: goto B1529;
      1530: goto B1530;
      1537: goto B1537;
      1540: goto B1540;
      1543: goto B1543;
    else D.Trap('invalid continuation') end;
  B1518:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1530); goto B1530 end else begin D.Step(1529); goto B1529 end;
  B1529:
    D.ReturnFrame();
    Exit;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 1537;
    D.Enter(55,D.Frame^);
    Exit;
  B1537:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(1543); goto B1543 end;
  B1543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1544, B1557, B1559, B1561, B1566, B1568, B1570, B1575, B1577, B1579, B1584, B1586, B1588;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1544: goto B1544;
      1557: goto B1557;
      1559: goto B1559;
      1561: goto B1561;
      1566: goto B1566;
      1568: goto B1568;
      1570: goto B1570;
      1575: goto B1575;
      1577: goto B1577;
      1579: goto B1579;
      1584: goto B1584;
      1586: goto B1586;
      1588: goto B1588;
    else D.Trap('invalid continuation') end;
  B1544:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1557;
    D.Enter(53,D.Frame^);
    Exit;
  B1557:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1559); goto B1559 end;
  B1559:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1566;
    D.Enter(52,D.Frame^);
    Exit;
  B1566:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1568); goto B1568 end;
  B1568:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1570:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1575;
    D.Enter(53,D.Frame^);
    Exit;
  B1575:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1577); goto B1577 end;
  B1577:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1584;
    D.Enter(52,D.Frame^);
    Exit;
  B1584:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1588); goto B1588 end else begin D.Step(1586); goto B1586 end;
  B1586:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1596, B1607, B1609, B1610, B1615, B1617, B1618;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1596: goto B1596;
      1607: goto B1607;
      1609: goto B1609;
      1610: goto B1610;
      1615: goto B1615;
      1617: goto B1617;
      1618: goto B1618;
    else D.Trap('invalid continuation') end;
  B1596:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1607;
    D.Enter(53,D.Frame^);
    Exit;
  B1607:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1609); goto B1609 end;
  B1609:
    D.ReturnFrame();
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1615;
    D.Enter(52,D.Frame^);
    Exit;
  B1615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1617); goto B1617 end;
  B1617:
    D.ReturnFrame();
    Exit;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v3,v4,4);
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1630, B1641, B1643, B1644, B1649, B1651, B1652;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1630: goto B1630;
      1641: goto B1641;
      1643: goto B1643;
      1644: goto B1644;
      1649: goto B1649;
      1651: goto B1651;
      1652: goto B1652;
    else D.Trap('invalid continuation') end;
  B1630:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1641;
    D.Enter(53,D.Frame^);
    Exit;
  B1641:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1643); goto B1643 end;
  B1643:
    D.ReturnFrame();
    Exit;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1649;
    D.Enter(52,D.Frame^);
    Exit;
  B1649:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1652); goto B1652 end else begin D.Step(1651); goto B1651 end;
  B1651:
    D.ReturnFrame();
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    D.ForwardWords(v1,v4,4);
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1664, B1676, B1678, B1679, B1684, B1686, B1687, B1700;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1664: goto B1664;
      1676: goto B1676;
      1678: goto B1678;
      1679: goto B1679;
      1684: goto B1684;
      1686: goto B1686;
      1687: goto B1687;
      1700: goto B1700;
    else D.Trap('invalid continuation') end;
  B1664:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1676;
    D.Enter(53,D.Frame^);
    Exit;
  B1676:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1678); goto B1678 end;
  B1678:
    D.ReturnFrame();
    Exit;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1684;
    D.Enter(52,D.Frame^);
    Exit;
  B1684:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1686); goto B1686 end;
  B1686:
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1700;
    D.Invoke(D.Target(9),3);
    Exit;
  B1700:
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1703, B1715, B1717, B1718, B1723, B1725, B1726, B1739;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1703: goto B1703;
      1715: goto B1715;
      1717: goto B1717;
      1718: goto B1718;
      1723: goto B1723;
      1725: goto B1725;
      1726: goto B1726;
      1739: goto B1739;
    else D.Trap('invalid continuation') end;
  B1703:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1715;
    D.Enter(53,D.Frame^);
    Exit;
  B1715:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1717); goto B1717 end;
  B1717:
    D.ReturnFrame();
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1723;
    D.Enter(52,D.Frame^);
    Exit;
  B1723:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1725); goto B1725 end;
  B1725:
    D.ReturnFrame();
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+22);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 1739;
    D.Invoke(D.Target(9),3);
    Exit;
  B1739:
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B1742, B1748, B1778, B1780;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1742: goto B1742;
      1748: goto B1748;
      1778: goto B1778;
      1780: goto B1780;
    else D.Trap('invalid continuation') end;
  B1742:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1780); goto B1780 end else begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.ExternalWord(D.Target(10),8);
    D.Words[D.Global(3)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Global(4)] := v2;
    v3 := D.Reserve(2);
    v4 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v3)+1)] := 200;
    v5 := D.Pool()+9;
    v6 := -(1);
    D.ResultWord(200);
    D.ResultWord(v5);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 1778;
    D.Invoke(D.Target(14),14);
    Exit;
  B1778:
    D.Release(2);
    begin D.Step(1780); goto B1780 end;
  B1780:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B1781, B1794, B1800;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1781: goto B1781;
      1794: goto B1794;
      1800: goto B1800;
    else D.Trap('invalid continuation') end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1794;
    D.Invoke(D.Target(10),35);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 1800;
    D.Enter(56,v2);
    Exit;
  B1800:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B1801, B1823, B1826;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1801: goto B1801;
      1823: goto B1823;
      1826: goto B1826;
    else D.Trap('invalid continuation') end;
  B1801:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v5))] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (11));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+14)];
    v15 := Ord(v12 > v14);
    if v15=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1826;
    D.Enter(57,v1);
    Exit;
  B1826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B1827, B1833, B1836;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1827: goto B1827;
      1833: goto B1833;
      1836: goto B1836;
    else D.Trap('invalid continuation') end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1836); goto B1836 end else begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1836;
    D.Enter(57,v1);
    Exit;
  B1836:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B1837, B1843, B1853, B1863;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1837: goto B1837;
      1843: goto B1843;
      1853: goto B1853;
      1863: goto B1863;
    else D.Trap('invalid continuation') end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 1843;
    D.Invoke(D.Target(10),4);
    Exit;
  B1843:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1853;
    D.Enter(41,D.Frame^);
    Exit;
  B1853:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (14));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1863;
    D.Enter(41,D.Frame^);
    Exit;
  B1863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B1864, B1883, B1887, B1888, B1899, B1906, B1910, B1911, B1923;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1864: goto B1864;
      1883: goto B1883;
      1887: goto B1887;
      1888: goto B1888;
      1899: goto B1899;
      1906: goto B1906;
      1910: goto B1910;
      1911: goto B1911;
      1923: goto B1923;
    else D.Trap('invalid continuation') end;
  B1864:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v8);
    PC := 1883;
    D.Enter(58,v10);
    Exit;
  B1883:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1888); goto B1888 end else begin D.Step(1887); goto B1887 end;
  B1887:
    D.ReturnFrame();
    Exit;
  B1888:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1923); goto B1923 end else begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 1906;
    D.Enter(58,v4);
    Exit;
  B1906:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1911); goto B1911 end else begin D.Step(1910); goto B1910 end;
  B1910:
    D.ReturnFrame();
    Exit;
  B1911:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1923); goto B1923 end;
  B1923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B1924, B1932, B1936, B1937, B1944, B1948, B1949, B1960, B1964, B1965, B1976, B1980, B1981;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1924: goto B1924;
      1932: goto B1932;
      1936: goto B1936;
      1937: goto B1937;
      1944: goto B1944;
      1948: goto B1948;
      1949: goto B1949;
      1960: goto B1960;
      1964: goto B1964;
      1965: goto B1965;
      1976: goto B1976;
      1980: goto B1980;
      1981: goto B1981;
    else D.Trap('invalid continuation') end;
  B1924:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v3);
    PC := 1932;
    D.Enter(58,v5);
    Exit;
  B1932:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1936); goto B1936 end;
  B1936:
    D.ReturnFrame();
    Exit;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 1944;
    D.Enter(58,v4);
    Exit;
  B1944:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1948); goto B1948 end;
  B1948:
    D.ReturnFrame();
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    PC := 1960;
    D.Enter(58,v6);
    Exit;
  B1960:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1964); goto B1964 end;
  B1964:
    D.ReturnFrame();
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    PC := 1976;
    D.Enter(58,v6);
    Exit;
  B1976:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1980); goto B1980 end;
  B1980:
    D.ReturnFrame();
    Exit;
  B1981:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B1982, B2008, B2014, B2020, B2026, B2033, B2037, B2038, B2042, B2046, B2047, B2052, B2055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1982: goto B1982;
      2008: goto B2008;
      2014: goto B2014;
      2020: goto B2020;
      2026: goto B2026;
      2033: goto B2033;
      2037: goto B2037;
      2038: goto B2038;
      2042: goto B2042;
      2046: goto B2046;
      2047: goto B2047;
      2052: goto B2052;
      2055: goto B2055;
    else D.Trap('invalid continuation') end;
  B1982:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65536);
    D.ResultWord(65536);
    PC := 2008;
    D.Invoke(D.Target(13),6);
    Exit;
  B2008:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+12)] := 0;
    begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2020;
    D.Invoke(D.Target(13),7);
    Exit;
  B2020:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(2052); goto B2052 end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2033;
    D.Enter(58,v4);
    Exit;
  B2033:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2038); goto B2038 end else begin D.Step(2037); goto B2037 end;
  B2037:
    D.ReturnFrame();
    Exit;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2042;
    D.Enter(63,v2);
    Exit;
  B2042:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2046); goto B2046 end;
  B2046:
    D.ReturnFrame();
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (12));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    D.Words[D.Check(Int64(v3)+(v6))] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := LongInt(Int64(v14) + (9));
    Inc(D.Words[D.Check(v15)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B2076, B2104, B2125, B2127, B2133, B2139, B2143, B2148, B2155, B2159, B2160, B2167, B2171, B2172, B2179, B2183, B2184, B2191, B2195, B2196, B2205, B2209, B2210, B2217, B2221, B2222, B2229, B2233, B2234, B2241, B2245, B2246, B2257, B2260, B2269;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2076: goto B2076;
      2104: goto B2104;
      2125: goto B2125;
      2127: goto B2127;
      2133: goto B2133;
      2139: goto B2139;
      2143: goto B2143;
      2148: goto B2148;
      2155: goto B2155;
      2159: goto B2159;
      2160: goto B2160;
      2167: goto B2167;
      2171: goto B2171;
      2172: goto B2172;
      2179: goto B2179;
      2183: goto B2183;
      2184: goto B2184;
      2191: goto B2191;
      2195: goto B2195;
      2196: goto B2196;
      2205: goto B2205;
      2209: goto B2209;
      2210: goto B2210;
      2217: goto B2217;
      2221: goto B2221;
      2222: goto B2222;
      2229: goto B2229;
      2233: goto B2233;
      2234: goto B2234;
      2241: goto B2241;
      2245: goto B2245;
      2246: goto B2246;
      2257: goto B2257;
      2260: goto B2260;
      2269: goto B2269;
    else D.Trap('invalid continuation') end;
  B2076:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 1+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.Words[D.Check(Int64(v7)+12)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65536);
    D.ResultWord(65536);
    PC := 2125;
    D.Invoke(D.Target(13),6);
    Exit;
  B2125:
    D.Release(1);
    begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2133;
    D.Invoke(D.Target(13),7);
    Exit;
  B2133:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2155;
    D.Enter(58,v4);
    Exit;
  B2155:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2159); goto B2159 end;
  B2159:
    D.ReturnFrame();
    Exit;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2167;
    D.Enter(58,v4);
    Exit;
  B2167:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2171); goto B2171 end;
  B2171:
    D.ReturnFrame();
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2179;
    D.Enter(58,v4);
    Exit;
  B2179:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2183); goto B2183 end;
  B2183:
    D.ReturnFrame();
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2191;
    D.Enter(58,v4);
    Exit;
  B2191:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2195); goto B2195 end;
  B2195:
    D.ReturnFrame();
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2205;
    D.Enter(62,v4);
    Exit;
  B2205:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2210); goto B2210 end else begin D.Step(2209); goto B2209 end;
  B2209:
    D.ReturnFrame();
    Exit;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2217;
    D.Enter(58,v4);
    Exit;
  B2217:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2221); goto B2221 end;
  B2221:
    D.ReturnFrame();
    Exit;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2229;
    D.Enter(58,v4);
    Exit;
  B2229:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2233); goto B2233 end;
  B2233:
    D.ReturnFrame();
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 2241;
    D.Enter(58,v4);
    Exit;
  B2241:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2245); goto B2245 end;
  B2245:
    D.ReturnFrame();
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := LongInt(Int64(v4) + (12));
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(2143); goto B2143 end;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    D.Words[D.Check(Int64(v3)+(v6))] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := LongInt(Int64(v14) + (9));
    Inc(D.Words[D.Check(v15)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B2290, B2316, B2337, B2339, B2345, B2351, B2354, B2357, B2366;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2290: goto B2290;
      2316: goto B2316;
      2337: goto B2337;
      2339: goto B2339;
      2345: goto B2345;
      2351: goto B2351;
      2354: goto B2354;
      2357: goto B2357;
      2366: goto B2366;
    else D.Trap('invalid continuation') end;
  B2290:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 1+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.Words[D.Check(Int64(v7)+12)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2366); goto B2366 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65536);
    D.ResultWord(65536);
    PC := 2337;
    D.Invoke(D.Target(13),6);
    Exit;
  B2337:
    D.Release(1);
    begin D.Step(2339); goto B2339 end;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2345;
    D.Invoke(D.Target(13),7);
    Exit;
  B2345:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(2354); goto B2354 end else begin D.Step(2351); goto B2351 end;
  B2351:
    D.Trap('TRAP 72');
    Exit;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    D.Words[D.Check(Int64(v3)+(v6))] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := LongInt(Int64(v14) + (9));
    Inc(D.Words[D.Check(v15)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B2387, B2413, B2434, B2436, B2442, B2448, B2451, B2454, B2463;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2387: goto B2387;
      2413: goto B2413;
      2434: goto B2434;
      2436: goto B2436;
      2442: goto B2442;
      2448: goto B2448;
      2451: goto B2451;
      2454: goto B2454;
      2463: goto B2463;
    else D.Trap('invalid continuation') end;
  B2387:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 1+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.Words[D.Check(Int64(v7)+12)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2463); goto B2463 end else begin D.Step(2413); goto B2413 end;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65536);
    D.ResultWord(65536);
    PC := 2434;
    D.Invoke(D.Target(13),6);
    Exit;
  B2434:
    D.Release(1);
    begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2442;
    D.Invoke(D.Target(13),7);
    Exit;
  B2442:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(2451); goto B2451 end else begin D.Step(2448); goto B2448 end;
  B2448:
    D.Trap('TRAP 72');
    Exit;
  B2451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2454); goto B2454 end;
  B2454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2413); goto B2413 end else begin D.Step(2463); goto B2463 end;
  B2463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    D.Words[D.Check(Int64(v3)+(v6))] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := LongInt(Int64(v14) + (9));
    Inc(D.Words[D.Check(v15)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B2484, B2500, B2506, B2510, B2511, B2520, B2525, B2529, B2530, B2535, B2539, B2540, B2545, B2549, B2550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2484: goto B2484;
      2500: goto B2500;
      2506: goto B2506;
      2510: goto B2510;
      2511: goto B2511;
      2520: goto B2520;
      2525: goto B2525;
      2529: goto B2529;
      2530: goto B2530;
      2535: goto B2535;
      2539: goto B2539;
      2540: goto B2540;
      2545: goto B2545;
      2549: goto B2549;
      2550: goto B2550;
    else D.Trap('invalid continuation') end;
  B2484:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2520); goto B2520 end else begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.ResultWord(v5);
    PC := 2506;
    D.Enter(64,D.Frame^);
    Exit;
  B2506:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2511); goto B2511 end else begin D.Step(2510); goto B2510 end;
  B2510:
    D.ReturnFrame();
    Exit;
  B2511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2520); goto B2520 end;
  B2520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2525;
    D.Enter(65,D.Frame^);
    Exit;
  B2525:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2529); goto B2529 end;
  B2529:
    D.ReturnFrame();
    Exit;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2535;
    D.Enter(66,D.Frame^);
    Exit;
  B2535:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2539); goto B2539 end;
  B2539:
    D.ReturnFrame();
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2545;
    D.Enter(67,D.Frame^);
    Exit;
  B2545:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2550); goto B2550 end else begin D.Step(2549); goto B2549 end;
  B2549:
    D.ReturnFrame();
    Exit;
  B2550:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v2)+(v4))] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (9));
    Inc(D.Words[D.Check(v13)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B2570, B2577, B2581, B2582, B2588, B2592, B2593, B2599, B2603, B2604, B2610, B2614, B2615;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2570: goto B2570;
      2577: goto B2577;
      2581: goto B2581;
      2582: goto B2582;
      2588: goto B2588;
      2592: goto B2592;
      2593: goto B2593;
      2599: goto B2599;
      2603: goto B2603;
      2604: goto B2604;
      2610: goto B2610;
      2614: goto B2614;
      2615: goto B2615;
    else D.Trap('invalid continuation') end;
  B2570:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 2577;
    D.Enter(58,v4);
    Exit;
  B2577:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2582); goto B2582 end else begin D.Step(2581); goto B2581 end;
  B2581:
    D.ReturnFrame();
    Exit;
  B2582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2588;
    D.Enter(58,v3);
    Exit;
  B2588:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2593); goto B2593 end else begin D.Step(2592); goto B2592 end;
  B2592:
    D.ReturnFrame();
    Exit;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2599;
    D.Enter(58,v3);
    Exit;
  B2599:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2603); goto B2603 end;
  B2603:
    D.ReturnFrame();
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2610;
    D.Enter(58,v3);
    Exit;
  B2610:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2614); goto B2614 end;
  B2614:
    D.ReturnFrame();
    Exit;
  B2615:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2616, B2643, B2645, B2646, B2654, B2656, B2657, B2690, B2696, B2711, B2713, B2721, B2723, B2724, B2738, B2742, B2744, B2745, B2771, B2775, B2777, B2778, B2791, B2795, B2797, B2798, B2804, B2808, B2810, B2811, B2819, B2823, B2825, B2826, B2828, B2839, B2841, B2845, B2847, B2848, B2854, B2858, B2860, B2865, B2867, B2875, B2883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2616: goto B2616;
      2643: goto B2643;
      2645: goto B2645;
      2646: goto B2646;
      2654: goto B2654;
      2656: goto B2656;
      2657: goto B2657;
      2690: goto B2690;
      2696: goto B2696;
      2711: goto B2711;
      2713: goto B2713;
      2721: goto B2721;
      2723: goto B2723;
      2724: goto B2724;
      2738: goto B2738;
      2742: goto B2742;
      2744: goto B2744;
      2745: goto B2745;
      2771: goto B2771;
      2775: goto B2775;
      2777: goto B2777;
      2778: goto B2778;
      2791: goto B2791;
      2795: goto B2795;
      2797: goto B2797;
      2798: goto B2798;
      2804: goto B2804;
      2808: goto B2808;
      2810: goto B2810;
      2811: goto B2811;
      2819: goto B2819;
      2823: goto B2823;
      2825: goto B2825;
      2826: goto B2826;
      2828: goto B2828;
      2839: goto B2839;
      2841: goto B2841;
      2845: goto B2845;
      2847: goto B2847;
      2848: goto B2848;
      2854: goto B2854;
      2858: goto B2858;
      2860: goto B2860;
      2865: goto B2865;
      2867: goto B2867;
      2875: goto B2875;
      2883: goto B2883;
    else D.Trap('invalid continuation') end;
  B2616:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v5;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v6 := D.Check(D.Frame^+16);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2643;
    D.Enter(53,D.Frame^);
    Exit;
  B2643:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2646); goto B2646 end else begin D.Step(2645); goto B2645 end;
  B2645:
    D.ReturnFrame();
    Exit;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    D.ResultWord(v2);
    PC := 2654;
    D.Enter(52,D.Frame^);
    Exit;
  B2654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2657); goto B2657 end else begin D.Step(2656); goto B2656 end;
  B2656:
    D.ReturnFrame();
    Exit;
  B2657:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Check(D.Frame^+14);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Check(D.Frame^+10);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Pool()+13;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2);
    PC := 2690;
    D.Invoke(D.Target(10),1);
    Exit;
  B2690:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2713); goto B2713 end else begin D.Step(2696); goto B2696 end;
  B2696:
    v1 := D.Check(D.Frame^+10);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+14;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 2711;
    D.Invoke(D.Target(10),2);
    Exit;
  B2711:
    D.Release(1);
    begin D.Step(2713); goto B2713 end;
  B2713:
    v1 := D.ExternalWord(D.Target(10),8);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2724); goto B2724 end else begin D.Step(2721); goto B2721 end;
  B2721:
    PC := 2723;
    D.Enter(56,D.Frame^);
    Exit;
  B2723:
    D.ReturnFrame();
    Exit;
  B2724:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Check(D.Frame^+14);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1024);
    D.ResultWord(4);
    PC := 2738;
    D.Enter(41,D.Frame^);
    Exit;
  B2738:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2742); goto B2742 end;
  B2742:
    PC := 2744;
    D.Enter(60,D.Frame^);
    Exit;
  B2744:
    D.ReturnFrame();
    Exit;
  B2745:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+15)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v11) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v12);
    D.ResultWord(4);
    PC := 2771;
    D.Enter(41,D.Frame^);
    Exit;
  B2771:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2778); goto B2778 end else begin D.Step(2775); goto B2775 end;
  B2775:
    PC := 2777;
    D.Enter(60,D.Frame^);
    Exit;
  B2777:
    D.ReturnFrame();
    Exit;
  B2778:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v5);
    PC := 2791;
    D.Enter(68,D.Frame^);
    Exit;
  B2791:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2798); goto B2798 end else begin D.Step(2795); goto B2795 end;
  B2795:
    PC := 2797;
    D.Enter(60,D.Frame^);
    Exit;
  B2797:
    D.ReturnFrame();
    Exit;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2804;
    D.Enter(61,D.Frame^);
    Exit;
  B2804:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2811); goto B2811 end else begin D.Step(2808); goto B2808 end;
  B2808:
    PC := 2810;
    D.Enter(60,D.Frame^);
    Exit;
  B2810:
    D.ReturnFrame();
    Exit;
  B2811:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    PC := 2819;
    D.Enter(61,D.Frame^);
    Exit;
  B2819:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2823); goto B2823 end;
  B2823:
    PC := 2825;
    D.Enter(60,D.Frame^);
    Exit;
  B2825:
    D.ReturnFrame();
    Exit;
  B2826:
    PC := 2828;
    D.Enter(59,D.Frame^);
    Exit;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2839;
    D.Invoke(D.Target(10),35);
    Exit;
  B2839:
    PC := 2841;
    D.Enter(56,D.Frame^);
    Exit;
  B2841:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2845); goto B2845 end;
  B2845:
    PC := 2847;
    D.Enter(60,D.Frame^);
    Exit;
  B2847:
    D.ReturnFrame();
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 2854;
    D.Invoke(D.Target(10),17);
    Exit;
  B2854:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2858;
    D.Invoke(D.Target(10),20);
    Exit;
  B2858:
    PC := 2860;
    D.Enter(56,D.Frame^);
    Exit;
  B2860:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 2865;
    D.Invoke(D.Target(10),3);
    Exit;
  B2865:
    PC := 2867;
    D.Enter(56,D.Frame^);
    Exit;
  B2867:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2875;
    D.Enter(41,D.Frame^);
    Exit;
  B2875:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2883;
    D.Enter(41,D.Frame^);
    Exit;
  B2883:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B2884;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2884: goto B2884;
    else D.Trap('invalid continuation') end;
  B2884:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B2902, B2910, B2915, B2918, B2920, B2924, B2926, B2929, B2932;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2902: goto B2902;
      2910: goto B2910;
      2915: goto B2915;
      2918: goto B2918;
      2920: goto B2920;
      2924: goto B2924;
      2926: goto B2926;
      2929: goto B2929;
      2932: goto B2932;
    else D.Trap('invalid continuation') end;
  B2902:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2920); goto B2920 end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 0);
    if v2=0 then begin D.Step(2918); goto B2918 end else begin D.Step(2915); goto B2915 end;
  B2915:
    D.Trap('TRAP 72');
    Exit;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2926); goto B2926 end else begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2926:
    D.Trap('TRAP 72');
    Exit;
  B2929:
    D.Trap('TRAP 70');
    Exit;
  B2932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B2933, B2954, B2960, B2967, B2971, B2977, B2988, B2994, B3001, B3005, B3011, B3022, B3028, B3035, B3039, B3045, B3056, B3062, B3069, B3073, B3079, B3081, B3087, B3092, B3097, B3118, B3124, B3128, B3153, B3160, B3190, B3200, B3205, B3214, B3215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2933: goto B2933;
      2954: goto B2954;
      2960: goto B2960;
      2967: goto B2967;
      2971: goto B2971;
      2977: goto B2977;
      2988: goto B2988;
      2994: goto B2994;
      3001: goto B3001;
      3005: goto B3005;
      3011: goto B3011;
      3022: goto B3022;
      3028: goto B3028;
      3035: goto B3035;
      3039: goto B3039;
      3045: goto B3045;
      3056: goto B3056;
      3062: goto B3062;
      3069: goto B3069;
      3073: goto B3073;
      3079: goto B3079;
      3081: goto B3081;
      3087: goto B3087;
      3092: goto B3092;
      3097: goto B3097;
      3118: goto B3118;
      3124: goto B3124;
      3128: goto B3128;
      3153: goto B3153;
      3160: goto B3160;
      3190: goto B3190;
      3200: goto B3200;
      3205: goto B3205;
      3214: goto B3214;
      3215: goto B3215;
    else D.Trap('invalid continuation') end;
  B2933:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 >= 65536);
    if v8=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2954); goto B2954 end;
  B2954:
    D.Words[D.Check(D.Frame^+6)] := 1023;
    begin D.Step(2977); goto B2977 end;
  B2960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2971); goto B2971 end else begin D.Step(2967); goto B2967 end;
  B2967:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2977); goto B2977 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,6 and 31);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2977); goto B2977 end;
  B2977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 65536);
    if v3=0 then begin D.Step(2994); goto B2994 end else begin D.Step(2988); goto B2988 end;
  B2988:
    D.Words[D.Check(D.Frame^+7)] := 1023;
    begin D.Step(3011); goto B3011 end;
  B2994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3005); goto B3005 end else begin D.Step(3001); goto B3001 end;
  B3001:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3011); goto B3011 end;
  B3005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,6 and 31);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3011); goto B3011 end;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 65536);
    if v3=0 then begin D.Step(3028); goto B3028 end else begin D.Step(3022); goto B3022 end;
  B3022:
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(3045); goto B3045 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3039); goto B3039 end else begin D.Step(3035); goto B3035 end;
  B3035:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3045); goto B3045 end;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 65536);
    if v3=0 then begin D.Step(3062); goto B3062 end else begin D.Step(3056); goto B3056 end;
  B3056:
    D.Words[D.Check(D.Frame^+9)] := 1023;
    begin D.Step(3079); goto B3079 end;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3073); goto B3073 end else begin D.Step(3069); goto B3069 end;
  B3069:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3079); goto B3079 end;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,6 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(3079); goto B3079 end;
  B3079:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(3081); goto B3081 end;
  B3081:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3087); goto B3087 end;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3097); goto B3097 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := SarLongInt(v7,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(3081); goto B3081 end;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(3128); goto B3128 end else begin D.Step(3124); goto B3124 end;
  B3124:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3128); goto B3128 end;
  B3128:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (6 and 31));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(RolDWord(Cardinal(v2),v4 and 31));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(RolDWord(Cardinal(v7),v9 and 31));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Words[D.Check(Int64(v14)+(v12))];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 3153;
    D.Invoke(D.Target(13),3);
    Exit;
  B3153:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3215); goto B3215 end else begin D.Step(3160); goto B3160 end;
  B3160:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(RolDWord(Cardinal(64),v10 and 31));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(RolDWord(Cardinal(64),v13 and 31));
    v15 := D.Token(0,70);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 3190;
    D.Invoke(D.Target(13),5);
    Exit;
  B3190:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3205); goto B3205 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3214;
    D.Invoke(D.Target(13),3);
    Exit;
  B3214:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+6)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B3227, B3233, B3263, B3265;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3227: goto B3227;
      3233: goto B3233;
      3263: goto B3263;
      3265: goto B3265;
    else D.Trap('invalid continuation') end;
  B3227:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3265); goto B3265 end else begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.ExternalWord(D.Target(10),8);
    D.Words[D.Global(3)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Global(4)] := v2;
    v3 := D.Reserve(2);
    v4 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v3)+1)] := 200;
    v5 := D.Pool()+15;
    v6 := -(1);
    D.ResultWord(200);
    D.ResultWord(v5);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3263;
    D.Invoke(D.Target(14),14);
    Exit;
  B3263:
    D.Release(2);
    begin D.Step(3265); goto B3265 end;
  B3265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B3266, B3276, B3288, B3294, B3300, B3305, B3311, B3314, B3324, B3327, B3331, B3332, B3335;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3266: goto B3266;
      3276: goto B3276;
      3288: goto B3288;
      3294: goto B3294;
      3300: goto B3300;
      3305: goto B3305;
      3311: goto B3311;
      3314: goto B3314;
      3324: goto B3324;
      3327: goto B3327;
      3331: goto B3331;
      3332: goto B3332;
      3335: goto B3335;
    else D.Trap('invalid continuation') end;
  B3266:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3276); goto B3276 end;
  B3276:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    PC := 3288;
    D.Invoke(D.Target(10),18);
    Exit;
  B3288:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 3294;
    D.Invoke(D.Target(10),17);
    Exit;
  B3294:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(3314); goto B3314 end else begin D.Step(3300); goto B3300 end;
  B3300:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 3305;
    D.Invoke(D.Target(10),18);
    Exit;
  B3305:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 3311;
    D.Invoke(D.Target(10),17);
    Exit;
  B3311:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3324;
    D.Invoke(D.Target(10),34);
    Exit;
  B3324:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3327;
    D.Enter(72,v1);
    Exit;
  B3327:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3332); goto B3332 end else begin D.Step(3331); goto B3331 end;
  B3331:
    D.ReturnFrame();
    Exit;
  B3332:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(3335); goto B3335 end;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (9));
    Inc(D.Words[D.Check(v10)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B3351, B3357, B3362, B3372;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3351: goto B3351;
      3357: goto B3357;
      3362: goto B3362;
      3372: goto B3372;
    else D.Trap('invalid continuation') end;
  B3351:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 3357;
    D.Invoke(D.Target(10),3);
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 3362;
    D.Enter(55,D.Frame^);
    Exit;
  B3362:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3372;
    D.Enter(41,D.Frame^);
    Exit;
  B3372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B3373, B3382, B3386, B3387, B3399, B3403, B3404, B3424, B3430, B3434, B3442, B3443, B3455;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3373: goto B3373;
      3382: goto B3382;
      3386: goto B3386;
      3387: goto B3387;
      3399: goto B3399;
      3403: goto B3403;
      3404: goto B3404;
      3424: goto B3424;
      3430: goto B3430;
      3434: goto B3434;
      3442: goto B3442;
      3443: goto B3443;
      3455: goto B3455;
    else D.Trap('invalid continuation') end;
  B3373:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3382;
    D.Enter(73,v4);
    Exit;
  B3382:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3387); goto B3387 end else begin D.Step(3386); goto B3386 end;
  B3386:
    D.ReturnFrame();
    Exit;
  B3387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 3399;
    D.Enter(41,D.Frame^);
    Exit;
  B3399:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3403); goto B3403 end;
  B3403:
    D.ReturnFrame();
    Exit;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(3455); goto B3455 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 3430;
    D.Enter(73,v3);
    Exit;
  B3430:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3443); goto B3443 end else begin D.Step(3434); goto B3434 end;
  B3434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3442;
    D.Enter(41,D.Frame^);
    Exit;
  B3442:
    D.ReturnFrame();
    Exit;
  B3443:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3424); goto B3424 end else begin D.Step(3455); goto B3455 end;
  B3455:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B3456, B3471, B3477, B3481, B3482, B3488, B3492, B3493, B3499, B3503, B3504, B3510, B3514, B3515, B3521, B3525, B3526, B3551, B3559, B3566, B3575;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3456: goto B3456;
      3471: goto B3471;
      3477: goto B3477;
      3481: goto B3481;
      3482: goto B3482;
      3488: goto B3488;
      3492: goto B3492;
      3493: goto B3493;
      3499: goto B3499;
      3503: goto B3503;
      3504: goto B3504;
      3510: goto B3510;
      3514: goto B3514;
      3515: goto B3515;
      3521: goto B3521;
      3525: goto B3525;
      3526: goto B3526;
      3551: goto B3551;
      3559: goto B3559;
      3566: goto B3566;
      3575: goto B3575;
    else D.Trap('invalid continuation') end;
  B3456:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3575); goto B3575 end else begin D.Step(3471); goto B3471 end;
  B3471:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 3477;
    D.Enter(73,v3);
    Exit;
  B3477:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3482); goto B3482 end else begin D.Step(3481); goto B3481 end;
  B3481:
    D.ReturnFrame();
    Exit;
  B3482:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 3488;
    D.Enter(73,v3);
    Exit;
  B3488:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3493); goto B3493 end else begin D.Step(3492); goto B3492 end;
  B3492:
    D.ReturnFrame();
    Exit;
  B3493:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 3499;
    D.Enter(73,v3);
    Exit;
  B3499:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3503); goto B3503 end;
  B3503:
    D.ReturnFrame();
    Exit;
  B3504:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 3510;
    D.Enter(73,v3);
    Exit;
  B3510:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3515); goto B3515 end else begin D.Step(3514); goto B3514 end;
  B3514:
    D.ReturnFrame();
    Exit;
  B3515:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 3521;
    D.Enter(73,v3);
    Exit;
  B3521:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3526); goto B3526 end else begin D.Step(3525); goto B3525 end;
  B3525:
    D.ReturnFrame();
    Exit;
  B3526:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Token(0,69);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3551;
    D.Invoke(D.Target(13),5);
    Exit;
  B3551:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3559); goto B3559 end;
  B3559:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3471); goto B3471 end else begin D.Step(3575); goto B3575 end;
  B3575:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B3576, B3597, B3602, B3606, B3607, B3627, B3631, B3635, B3636, B3644, B3648, B3652, B3653, B3661, B3665, B3669, B3670, B3678, B3682, B3686, B3687, B3694, B3698, B3703, B3704, B3712, B3716, B3720, B3721, B3729, B3733, B3737, B3738, B3746, B3750, B3754, B3755, B3759, B3763, B3767, B3768, B3777;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3576: goto B3576;
      3597: goto B3597;
      3602: goto B3602;
      3606: goto B3606;
      3607: goto B3607;
      3627: goto B3627;
      3631: goto B3631;
      3635: goto B3635;
      3636: goto B3636;
      3644: goto B3644;
      3648: goto B3648;
      3652: goto B3652;
      3653: goto B3653;
      3661: goto B3661;
      3665: goto B3665;
      3669: goto B3669;
      3670: goto B3670;
      3678: goto B3678;
      3682: goto B3682;
      3686: goto B3686;
      3687: goto B3687;
      3694: goto B3694;
      3698: goto B3698;
      3703: goto B3703;
      3704: goto B3704;
      3712: goto B3712;
      3716: goto B3716;
      3720: goto B3720;
      3721: goto B3721;
      3729: goto B3729;
      3733: goto B3733;
      3737: goto B3737;
      3738: goto B3738;
      3746: goto B3746;
      3750: goto B3750;
      3754: goto B3754;
      3755: goto B3755;
      3759: goto B3759;
      3763: goto B3763;
      3767: goto B3767;
      3768: goto B3768;
      3777: goto B3777;
    else D.Trap('invalid continuation') end;
  B3576:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(3777); goto B3777 end else begin D.Step(3597); goto B3597 end;
  B3597:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3602;
    D.Enter(39,D.Frame^);
    Exit;
  B3602:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3606); goto B3606 end;
  B3606:
    D.ReturnFrame();
    Exit;
  B3607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.ResultWord(v5);
    PC := 3627;
    D.Enter(73,v7);
    Exit;
  B3627:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3636); goto B3636 end else begin D.Step(3631); goto B3631 end;
  B3631:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3635;
    D.Enter(42,D.Frame^);
    Exit;
  B3635:
    D.ReturnFrame();
    Exit;
  B3636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3644;
    D.Enter(73,v4);
    Exit;
  B3644:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3648); goto B3648 end;
  B3648:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3652;
    D.Enter(42,D.Frame^);
    Exit;
  B3652:
    D.ReturnFrame();
    Exit;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3661;
    D.Enter(73,v4);
    Exit;
  B3661:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3670); goto B3670 end else begin D.Step(3665); goto B3665 end;
  B3665:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3669;
    D.Enter(42,D.Frame^);
    Exit;
  B3669:
    D.ReturnFrame();
    Exit;
  B3670:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3678;
    D.Enter(73,v4);
    Exit;
  B3678:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3687); goto B3687 end else begin D.Step(3682); goto B3682 end;
  B3682:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3686;
    D.Enter(42,D.Frame^);
    Exit;
  B3686:
    D.ReturnFrame();
    Exit;
  B3687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 3694;
    D.Enter(76,v3);
    Exit;
  B3694:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3704); goto B3704 end else begin D.Step(3698); goto B3698 end;
  B3698:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3703;
    D.Enter(40,D.Frame^);
    Exit;
  B3703:
    D.ReturnFrame();
    Exit;
  B3704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3712;
    D.Enter(73,v4);
    Exit;
  B3712:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3721); goto B3721 end else begin D.Step(3716); goto B3716 end;
  B3716:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3720;
    D.Enter(42,D.Frame^);
    Exit;
  B3720:
    D.ReturnFrame();
    Exit;
  B3721:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3729;
    D.Enter(73,v4);
    Exit;
  B3729:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3733); goto B3733 end;
  B3733:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3737;
    D.Enter(42,D.Frame^);
    Exit;
  B3737:
    D.ReturnFrame();
    Exit;
  B3738:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 3746;
    D.Enter(73,v4);
    Exit;
  B3746:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3755); goto B3755 end else begin D.Step(3750); goto B3750 end;
  B3750:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3754;
    D.Enter(42,D.Frame^);
    Exit;
  B3754:
    D.ReturnFrame();
    Exit;
  B3755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3759;
    D.Enter(71,D.Frame^);
    Exit;
  B3759:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3768); goto B3768 end else begin D.Step(3763); goto B3763 end;
  B3763:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3767;
    D.Enter(42,D.Frame^);
    Exit;
  B3767:
    D.ReturnFrame();
    Exit;
  B3768:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3597); goto B3597 end else begin D.Step(3777); goto B3777 end;
  B3777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B3778, B3789, B3792;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3778: goto B3778;
      3789: goto B3789;
      3792: goto B3792;
    else D.Trap('invalid continuation') end;
  B3778:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=0 then begin D.Step(3792); goto B3792 end else begin D.Step(3789); goto B3789 end;
  B3789:
    D.Trap('TRAP 72');
    Exit;
  B3792:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B3793, B3804, B3807;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3793: goto B3793;
      3804: goto B3804;
      3807: goto B3807;
    else D.Trap('invalid continuation') end;
  B3793:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=0 then begin D.Step(3807); goto B3807 end else begin D.Step(3804); goto B3804 end;
  B3804:
    D.Trap('TRAP 72');
    Exit;
  B3807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B3808, B3821, B3830, B3842, B3845, B3849, B3850, B3858, B3861, B3865, B3866, B3880, B3890, B3891, B3899, B3909, B3912, B3916, B3924, B3925, B3936, B3939, B3943, B3951, B3952, B3959, B3962, B3966, B3967, B3978, B3990, B3994, B4002, B4003, B4012, B4025, B4029, B4037, B4038, B4051, B4055, B4063, B4064, B4077, B4081, B4089, B4090, B4098;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3808: goto B3808;
      3821: goto B3821;
      3830: goto B3830;
      3842: goto B3842;
      3845: goto B3845;
      3849: goto B3849;
      3850: goto B3850;
      3858: goto B3858;
      3861: goto B3861;
      3865: goto B3865;
      3866: goto B3866;
      3880: goto B3880;
      3890: goto B3890;
      3891: goto B3891;
      3899: goto B3899;
      3909: goto B3909;
      3912: goto B3912;
      3916: goto B3916;
      3924: goto B3924;
      3925: goto B3925;
      3936: goto B3936;
      3939: goto B3939;
      3943: goto B3943;
      3951: goto B3951;
      3952: goto B3952;
      3959: goto B3959;
      3962: goto B3962;
      3966: goto B3966;
      3967: goto B3967;
      3978: goto B3978;
      3990: goto B3990;
      3994: goto B3994;
      4002: goto B4002;
      4003: goto B4003;
      4012: goto B4012;
      4025: goto B4025;
      4029: goto B4029;
      4037: goto B4037;
      4038: goto B4038;
      4051: goto B4051;
      4055: goto B4055;
      4063: goto B4063;
      4064: goto B4064;
      4077: goto B4077;
      4081: goto B4081;
      4089: goto B4089;
      4090: goto B4090;
      4098: goto B4098;
    else D.Trap('invalid continuation') end;
  B3808:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v4);
    PC := 3821;
    D.Invoke(D.Target(10),17);
    Exit;
  B3821:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v5);
    PC := 3830;
    D.Invoke(D.Target(10),18);
    Exit;
  B3830:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v3) - (v6));
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 3842;
    D.Invoke(D.Target(10),16);
    Exit;
  B3842:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3845;
    D.Enter(72,v1);
    Exit;
  B3845:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3850); goto B3850 end else begin D.Step(3849); goto B3849 end;
  B3849:
    D.ReturnFrame();
    Exit;
  B3850:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3858;
    D.Invoke(D.Target(10),30);
    Exit;
  B3858:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3861;
    D.Enter(72,v1);
    Exit;
  B3861:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3865); goto B3865 end;
  B3865:
    D.ReturnFrame();
    Exit;
  B3866:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 3880;
    D.Enter(41,D.Frame^);
    Exit;
  B3880:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+10)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3891); goto B3891 end else begin D.Step(3890); goto B3890 end;
  B3890:
    D.ReturnFrame();
    Exit;
  B3891:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v4);
    PC := 3899;
    D.Invoke(D.Target(10),18);
    Exit;
  B3899:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Argument();
    v6 := LongInt(Int64(v5) - (v4));
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3909;
    D.Invoke(D.Target(10),16);
    Exit;
  B3909:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3912;
    D.Enter(72,v1);
    Exit;
  B3912:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3925); goto B3925 end else begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3924;
    D.Enter(41,D.Frame^);
    Exit;
  B3924:
    D.ReturnFrame();
    Exit;
  B3925:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3936;
    D.Invoke(D.Target(10),30);
    Exit;
  B3936:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3939;
    D.Enter(72,v1);
    Exit;
  B3939:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3952); goto B3952 end else begin D.Step(3943); goto B3943 end;
  B3943:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3951;
    D.Enter(41,D.Frame^);
    Exit;
  B3951:
    D.ReturnFrame();
    Exit;
  B3952:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3959;
    D.Invoke(D.Target(10),16);
    Exit;
  B3959:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3962;
    D.Enter(72,v1);
    Exit;
  B3962:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3967); goto B3967 end else begin D.Step(3966); goto B3966 end;
  B3966:
    D.ReturnFrame();
    Exit;
  B3967:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4012); goto B4012 end else begin D.Step(3978); goto B3978 end;
  B3978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v7))];
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 3990;
    D.Enter(77,D.Frame^);
    Exit;
  B3990:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4003); goto B4003 end else begin D.Step(3994); goto B3994 end;
  B3994:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4002;
    D.Enter(41,D.Frame^);
    Exit;
  B4002:
    D.ReturnFrame();
    Exit;
  B4003:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3978); goto B3978 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v5))];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 4025;
    D.Enter(78,D.Frame^);
    Exit;
  B4025:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4038); goto B4038 end else begin D.Step(4029); goto B4029 end;
  B4029:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4037;
    D.Enter(41,D.Frame^);
    Exit;
  B4037:
    D.ReturnFrame();
    Exit;
  B4038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v5))];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 4051;
    D.Enter(79,D.Frame^);
    Exit;
  B4051:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4064); goto B4064 end else begin D.Step(4055); goto B4055 end;
  B4055:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4063;
    D.Enter(41,D.Frame^);
    Exit;
  B4063:
    D.ReturnFrame();
    Exit;
  B4064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (0));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v5))];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 4077;
    D.Enter(80,D.Frame^);
    Exit;
  B4077:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4081); goto B4081 end;
  B4081:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4089;
    D.Enter(41,D.Frame^);
    Exit;
  B4089:
    D.ReturnFrame();
    Exit;
  B4090:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4098;
    D.Enter(41,D.Frame^);
    Exit;
  B4098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B4099, B4107, B4111, B4112, B4119, B4123, B4124, B4131, B4135, B4136, B4143, B4147, B4148;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4099: goto B4099;
      4107: goto B4107;
      4111: goto B4111;
      4112: goto B4112;
      4119: goto B4119;
      4123: goto B4123;
      4124: goto B4124;
      4131: goto B4131;
      4135: goto B4135;
      4136: goto B4136;
      4143: goto B4143;
      4147: goto B4147;
      4148: goto B4148;
    else D.Trap('invalid continuation') end;
  B4099:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 4107;
    D.Enter(73,v4);
    Exit;
  B4107:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4112); goto B4112 end else begin D.Step(4111); goto B4111 end;
  B4111:
    D.ReturnFrame();
    Exit;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 4119;
    D.Enter(73,v3);
    Exit;
  B4119:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4124); goto B4124 end else begin D.Step(4123); goto B4123 end;
  B4123:
    D.ReturnFrame();
    Exit;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 4131;
    D.Enter(73,v3);
    Exit;
  B4131:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4136); goto B4136 end else begin D.Step(4135); goto B4135 end;
  B4135:
    D.ReturnFrame();
    Exit;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 4143;
    D.Enter(73,v3);
    Exit;
  B4143:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4148); goto B4148 end else begin D.Step(4147); goto B4147 end;
  B4147:
    D.ReturnFrame();
    Exit;
  B4148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B4149, B4181, B4189, B4191, B4192, B4197, B4201, B4206, B4207, B4221, B4232, B4236, B4238, B4239, B4247, B4251, B4253, B4254, B4262, B4266, B4268, B4269, B4274;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4149: goto B4149;
      4181: goto B4181;
      4189: goto B4189;
      4191: goto B4191;
      4192: goto B4192;
      4197: goto B4197;
      4201: goto B4201;
      4206: goto B4206;
      4207: goto B4207;
      4221: goto B4221;
      4232: goto B4232;
      4236: goto B4236;
      4238: goto B4238;
      4239: goto B4239;
      4247: goto B4247;
      4251: goto B4251;
      4253: goto B4253;
      4254: goto B4254;
      4262: goto B4262;
      4266: goto B4266;
      4268: goto B4268;
      4269: goto B4269;
      4274: goto B4274;
    else D.Trap('invalid continuation') end;
  B4149:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+0)] := 2147483520;
    v10 := D.Check(D.Frame^+8);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Pool()+19;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(1);
    PC := 4181;
    D.Invoke(D.Target(10),1);
    Exit;
  B4181:
    v1 := D.ExternalWord(D.Target(10),8);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4192); goto B4192 end else begin D.Step(4189); goto B4189 end;
  B4189:
    PC := 4191;
    D.Enter(72,D.Frame^);
    Exit;
  B4191:
    D.ReturnFrame();
    Exit;
  B4192:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    PC := 4197;
    D.Enter(54,D.Frame^);
    Exit;
  B4197:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4207); goto B4207 end else begin D.Step(4201); goto B4201 end;
  B4201:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4206;
    D.Invoke(D.Target(10),3);
    Exit;
  B4206:
    D.ReturnFrame();
    Exit;
  B4207:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1024);
    D.ResultWord(4);
    PC := 4221;
    D.Enter(41,D.Frame^);
    Exit;
  B4221:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 4232;
    D.Enter(81,D.Frame^);
    Exit;
  B4232:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4239); goto B4239 end else begin D.Step(4236); goto B4236 end;
  B4236:
    PC := 4238;
    D.Enter(74,D.Frame^);
    Exit;
  B4238:
    D.ReturnFrame();
    Exit;
  B4239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4247;
    D.Enter(75,D.Frame^);
    Exit;
  B4247:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4254); goto B4254 end else begin D.Step(4251); goto B4251 end;
  B4251:
    PC := 4253;
    D.Enter(74,D.Frame^);
    Exit;
  B4253:
    D.ReturnFrame();
    Exit;
  B4254:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    D.ResultWord(v3);
    PC := 4262;
    D.Enter(75,D.Frame^);
    Exit;
  B4262:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4269); goto B4269 end else begin D.Step(4266); goto B4266 end;
  B4266:
    PC := 4268;
    D.Enter(74,D.Frame^);
    Exit;
  B4268:
    D.ReturnFrame();
    Exit;
  B4269:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4274;
    D.Invoke(D.Target(10),3);
    Exit;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B4278;
  var v1: LongInt;
  begin
    case PC of
      4278: goto B4278;
    else D.Trap('invalid continuation') end;
  B4278:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B4280;
  var v1: LongInt;
  begin
    case PC of
      4280: goto B4280;
    else D.Trap('invalid continuation') end;
  B4280:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B4282, B4296, B4302, B4303, B4326, B4331, B4356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4282: goto B4282;
      4296: goto B4296;
      4302: goto B4302;
      4303: goto B4303;
      4326: goto B4326;
      4331: goto B4331;
      4356: goto B4356;
    else D.Trap('invalid continuation') end;
  B4282:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(Int64(v2)+17);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4296;
    D.Invoke(D.Target(12),5);
    Exit;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4302); goto B4302 end;
  B4302:
    D.ReturnFrame();
    Exit;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdMod);
    v8 := LongInt(Int64(v2) - (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+3)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+23)];
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    D.Words[D.Check(D.Frame^+6)] := 1023;
    begin D.Step(4326); goto B4326 end;
  B4326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4356); goto B4356 end else begin D.Step(4331); goto B4331 end;
  B4331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(D.Frame^+5)] := v12;
    begin D.Step(4326); goto B4326 end;
  B4356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B4357, B4382, B4393, B4400, B4409, B4411, B4412, B4419, B4423, B4430, B4434, B4445, B4455, B4466, B4476, B4561, B4566, B4573, B4584, B4610, B4628, B4638, B4654, B4661, B4673, B4679, B4692, B4702, B4718, B4727, B4735, B4761, B4767, B4783, B4794, B4808, B4823, B4831, B4871, B4903, B4907, B4912, B4937, B4957, B4971, B4986, B4990, B4995, B5008, B5018, B5032, B5041;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      4357: goto B4357;
      4382: goto B4382;
      4393: goto B4393;
      4400: goto B4400;
      4409: goto B4409;
      4411: goto B4411;
      4412: goto B4412;
      4419: goto B4419;
      4423: goto B4423;
      4430: goto B4430;
      4434: goto B4434;
      4445: goto B4445;
      4455: goto B4455;
      4466: goto B4466;
      4476: goto B4476;
      4561: goto B4561;
      4566: goto B4566;
      4573: goto B4573;
      4584: goto B4584;
      4610: goto B4610;
      4628: goto B4628;
      4638: goto B4638;
      4654: goto B4654;
      4661: goto B4661;
      4673: goto B4673;
      4679: goto B4679;
      4692: goto B4692;
      4702: goto B4702;
      4718: goto B4718;
      4727: goto B4727;
      4735: goto B4735;
      4761: goto B4761;
      4767: goto B4767;
      4783: goto B4783;
      4794: goto B4794;
      4808: goto B4808;
      4823: goto B4823;
      4831: goto B4831;
      4871: goto B4871;
      4903: goto B4903;
      4907: goto B4907;
      4912: goto B4912;
      4937: goto B4937;
      4957: goto B4957;
      4971: goto B4971;
      4986: goto B4986;
      4990: goto B4990;
      4995: goto B4995;
      5008: goto B5008;
      5018: goto B5018;
      5032: goto B5032;
      5041: goto B5041;
    else D.Trap('invalid continuation') end;
  B4357:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+19);
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 < v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(4409); goto B4409 end end else begin D.Step(4382); goto B4382 end;
  B4382:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(4409); goto B4409 end end else begin D.Step(4393); goto B4393 end;
  B4393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4409); goto B4409 end end else begin D.Step(4400); goto B4400 end;
  B4400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(4409); goto B4409 end;
  B4409:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4412); goto B4412 end else begin D.Step(4411); goto B4411 end;
  B4411:
    D.ReturnFrame();
    Exit;
  B4412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4423); goto B4423 end else begin D.Step(4419); goto B4419 end;
  B4419:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4423); goto B4423 end;
  B4423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4434); goto B4434 end else begin D.Step(4430); goto B4430 end;
  B4430:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4434); goto B4434 end;
  B4434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(4455); goto B4455 end else begin D.Step(4445); goto B4445 end;
  B4445:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(4455); goto B4455 end;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(4476); goto B4476 end else begin D.Step(4466); goto B4466 end;
  B4466:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(4476); goto B4476 end;
  B4476:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (15));
    D.Words[D.Check(D.Frame^+20)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+20)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := LongInt(Int64(v12) - (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+17)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) * (v20));
    v22 := LongInt(Cardinal(v21) shl (5 and 31));
    v23 := D.Words[D.Check(D.Frame^+20)];
    v24 := D.Words[D.Check(Int64(v23)+8)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := LongInt(Int64(v25) + (v26));
    D.Words[D.Check(D.Frame^+10)] := v27;
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := D.Words[D.Check(D.Frame^+20)];
    v30 := D.Words[D.Check(Int64(v29)+8)];
    v31 := LongInt(Int64(v28) + (v30));
    D.Words[D.Check(D.Frame^+7)] := v31;
    v32 := D.Words[D.Check(D.Frame^+10)];
    v33 := v32 and (31);
    D.Words[D.Check(D.Frame^+11)] := v33;
    v34 := D.Words[D.Check(D.Frame^+8)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(Int64(v34)+2)];
    v36 := D.Words[D.Check(D.Frame^+6)];
    v37 := D.Words[D.Check(D.Frame^+8)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := LongInt(Int64(v36) + (v38));
    v40 := D.Words[D.Check(D.Frame^+8)];
    if v40=$7FFFFF80 then D.Trap('NIL');
    v41 := D.Words[D.Check(Int64(v40)+2)];
    if v41=0 then D.Trap('division by zero');
    v42 := KronosDivide(v39,v41,kdMod);
    v43 := LongInt(Int64(v35) - (v42));
    v44 := D.Words[D.Check(D.Frame^+8)];
    if v44=$7FFFFF80 then D.Trap('NIL');
    v45 := D.Words[D.Check(Int64(v44)+2)];
    if v45=0 then D.Trap('division by zero');
    v46 := KronosDivide(v43,v45,kdMod);
    v47 := D.Words[D.Check(D.Frame^+6)];
    v48 := LongInt(Int64(v46) + (v47));
    D.Words[D.Check(D.Frame^+9)] := v48;
    v49 := D.Words[D.Check(D.Frame^+8)];
    if v49=$7FFFFF80 then D.Trap('NIL');
    v50 := D.Words[D.Check(Int64(v49)+2)];
    v51 := Ord(v50 < 4);
    if v51=0 then begin D.Step(4566); goto B4566 end else begin D.Step(4561); goto B4561 end;
  B4561:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4566); goto B4566 end;
  B4566:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 1;
    begin D.Step(4573); goto B4573 end;
  B4573:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(1 <> v3);
    if v4=0 then begin D.Step(4610); goto B4610 end else begin D.Step(4584); goto B4584 end;
  B4584:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Pool()+2;
    v6 := D.Words[D.Check(D.Frame^+13)];
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v7))];
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(4628); goto B4628 end;
  B4610:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+13)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v6))];
    D.Words[D.Check(Int64(v1)+1)] := v7;
    begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4573); goto B4573 end else begin D.Step(4638); goto B4638 end;
  B4638:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+17);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4727); goto B4727 end else begin D.Step(4654); goto B4654 end;
  B4654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4727); goto B4727 end else begin D.Step(4661); goto B4661 end;
  B4661:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(4673); goto B4673 end;
  B4673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5041); goto B5041 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(4702); goto B4702 end else begin D.Step(4692); goto B4692 end;
  B4692:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,v6);
    begin D.Step(4718); goto B4718 end;
  B4702:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v7,v10,v11);
    begin D.Step(4718); goto B4718 end;
  B4718:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(4673); goto B4673 end;
  B4727:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(4823); goto B4823 end else begin D.Step(4735); goto B4735 end;
  B4735:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := v3 and (31);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+11)];
    if Cardinal(v8)>31 then D.Trap('set element');
    v9 := LongInt(Cardinal(1) shl v8);
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    if Cardinal(v13)>31 then D.Trap('set element');
    v14 := LongInt(Cardinal(1) shl v13);
    v15 := v9 or (v14);
    D.Words[D.Check(D.Frame^+18)] := v15;
    begin D.Step(4761); goto B4761 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5041); goto B5041 end else begin D.Step(4767); goto B4767 end;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := v5 and not (v6);
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 <> v9);
    if v10=0 then begin D.Step(4794); goto B4794 end else begin D.Step(4783); goto B4783 end;
  B4783:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v2)+0)] := v5;
    begin D.Step(4808); goto B4808 end;
  B4794:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(4808); goto B4808 end;
  B4808:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+15);
    v3 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(4761); goto B4761 end;
  B4823:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 <= 64);
    if v4=0 then begin D.Step(4986); goto B4986 end else begin D.Step(4831); goto B4831 end;
  B4831:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := v3 and (31);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+11)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Int64(31) - (v8));
    v10 := Ord(v9 >= 0);
    v11 := LongInt(RorDWord(Cardinal(v10),1 and 31));
    v12 := SarLongInt(v11,v9 and 31);
    D.Words[D.Check(D.Frame^+18)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := v15 and (31);
    if v16=0 then begin D.Step(4903); goto B4903 end else begin D.Step(4871); goto B4871 end;
  B4871:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := v3 and (31);
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>31) then D.Trap('range');
    D.Store(v5);
    v6 := LongInt(Int64(v5) - (0));
    v7 := Ord(v6 >= 0);
    v8 := LongInt(RorDWord(Cardinal(v7),1 and 31));
    v9 := SarLongInt(v8,v6 and 31);
    v10 := D.Take();
    v11 := LongInt(Int64(31) - (v10));
    v12 := LongInt(RorDWord(Cardinal(v9),v11 and 31));
    D.Words[D.Check(D.Frame^+19)] := v12;
    begin D.Step(4907); goto B4907 end;
  B4903:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+19)] := v1;
    begin D.Step(4907); goto B4907 end;
  B4907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5041); goto B5041 end else begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := v5 and not (v6);
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := LongInt(Int64(v4) + (1));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := v9 and not (v10);
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v12 <> v13);
    if v14=0 then begin D.Step(4957); goto B4957 end else begin D.Step(4937); goto B4937 end;
  B4937:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := LongInt(Int64(v2) + (1));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := v7 and not (v8);
    D.Words[D.Check(Int64(v6)+0)] := v9;
    begin D.Step(4971); goto B4971 end;
  B4957:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(4971); goto B4971 end;
  B4971:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+15);
    v3 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(4907); goto B4907 end;
  B4986:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5041); goto B5041 end else begin D.Step(4995); goto B4995 end;
  B4995:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(5018); goto B5018 end else begin D.Step(5008); goto B5008 end;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    begin D.Step(5032); goto B5032 end;
  B5018:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(5032); goto B5032 end;
  B5032:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(4990); goto B4990 end;
  B5041:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B5042, B5056, B5059, B5068, B5076, B5082, B5085, B5094, B5102, B5135, B5155, B5171, B5193, B5200, B5211, B5218, B5224, B5245, B5246, B5251, B5256, B5264, B5277, B5292;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      5042: goto B5042;
      5056: goto B5056;
      5059: goto B5059;
      5068: goto B5068;
      5076: goto B5076;
      5082: goto B5082;
      5085: goto B5085;
      5094: goto B5094;
      5102: goto B5102;
      5135: goto B5135;
      5155: goto B5155;
      5171: goto B5171;
      5193: goto B5193;
      5200: goto B5200;
      5211: goto B5211;
      5218: goto B5218;
      5224: goto B5224;
      5245: goto B5245;
      5246: goto B5246;
      5251: goto B5251;
      5256: goto B5256;
      5264: goto B5264;
      5277: goto B5277;
      5292: goto B5292;
    else D.Trap('invalid continuation') end;
  B5042:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(5059); goto B5059 end else begin D.Step(5056); goto B5056 end;
  B5056:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5059); goto B5059 end;
  B5059:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5076); goto B5076 end else begin D.Step(5068); goto B5068 end;
  B5068:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(5076); goto B5076 end;
  B5076:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5085); goto B5085 end else begin D.Step(5082); goto B5082 end;
  B5082:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5085); goto B5085 end;
  B5085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5102); goto B5102 end else begin D.Step(5094); goto B5094 end;
  B5094:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(5102); goto B5102 end;
  B5102:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v5) - (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^-2)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(5155); goto B5155 end else begin D.Step(5135); goto B5135 end;
  B5135:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := v4 and (3);
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := v10 and (3);
    v12 := LongInt(Int64(v6) - (v11));
    D.Words[D.Check(D.Frame^+10)] := v12;
    begin D.Step(5171); goto B5171 end;
  B5155:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := v4 and (3);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := v9 and (3);
    v11 := LongInt(Int64(v5) + (v10));
    D.Words[D.Check(D.Frame^+10)] := v11;
    begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(v6) - (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^-3)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := LongInt(Int64(v13) + (6));
    D.Words[D.Check(D.Frame^+5)] := v14;
    begin D.Step(5193); goto B5193 end;
  B5193:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5211); goto B5211 end else begin D.Step(5200); goto B5200 end;
  B5200:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^-1)] := v3;
    begin D.Step(5193); goto B5193 end;
  B5211:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := v1 and not (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5246); goto B5246 end else begin D.Step(5218); goto B5218 end;
  B5218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := v8 and (3);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := Ord(v12 < v13);
    if v14=0 then begin D.Step(5224); goto B5224 end else begin D.Step(5245); goto B5245 end;
  B5245:
    D.ReturnFrame();
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(5251); goto B5251 end;
  B5251:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5264); goto B5264 end else begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    begin D.Step(5264); goto B5264 end;
  B5264:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5251); goto B5251 end else begin D.Step(5277); goto B5277 end;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := v3 and (3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(5246); goto B5246 end else begin D.Step(5292); goto B5292 end;
  B5292:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B5293, B5307, B5310, B5319, B5327, B5333, B5336, B5345, B5353, B5408, B5414, B5423, B5429, B5435, B5450, B5451, B5455, B5460, B5468, B5481, B5490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      5293: goto B5293;
      5307: goto B5307;
      5310: goto B5310;
      5319: goto B5319;
      5327: goto B5327;
      5333: goto B5333;
      5336: goto B5336;
      5345: goto B5345;
      5353: goto B5353;
      5408: goto B5408;
      5414: goto B5414;
      5423: goto B5423;
      5429: goto B5429;
      5435: goto B5435;
      5450: goto B5450;
      5451: goto B5451;
      5455: goto B5455;
      5460: goto B5460;
      5468: goto B5468;
      5481: goto B5481;
      5490: goto B5490;
    else D.Trap('invalid continuation') end;
  B5293:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(5310); goto B5310 end else begin D.Step(5307); goto B5307 end;
  B5307:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5310); goto B5310 end;
  B5310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5327); goto B5327 end else begin D.Step(5319); goto B5319 end;
  B5319:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(5327); goto B5327 end;
  B5327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5336); goto B5336 end else begin D.Step(5333); goto B5333 end;
  B5333:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5336); goto B5336 end;
  B5336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5353); goto B5353 end else begin D.Step(5345); goto B5345 end;
  B5345:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(5353); goto B5353 end;
  B5353:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v5) - (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^-1)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := v18 and (31);
    D.Words[D.Check(D.Frame^+10)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Check(D.Frame^+5)] := v23;
    v24 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+7)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := D.Words[D.Check(D.Frame^+9)];
    v30 := LongInt(Int64(v28) * (v29));
    v31 := LongInt(Int64(v25) - (v30));
    D.Words[D.Check(D.Frame^+6)] := v31;
    v32 := D.Words[D.Check(D.Frame^-2)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := LongInt(Int64(v32) + (6));
    D.Words[D.Check(D.Frame^+4)] := v33;
    begin D.Step(5408); goto B5408 end;
  B5408:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5423); goto B5423 end else begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(5408); goto B5408 end;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and not (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5451); goto B5451 end else begin D.Step(5429); goto B5429 end;
  B5429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(5435); goto B5435 end;
  B5435:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(5435); goto B5435 end else begin D.Step(5450); goto B5450 end;
  B5450:
    D.ReturnFrame();
    Exit;
  B5451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5468); goto B5468 end else begin D.Step(5460); goto B5460 end;
  B5460:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    begin D.Step(5468); goto B5468 end;
  B5468:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5455); goto B5455 end else begin D.Step(5481); goto B5481 end;
  B5481:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(5451); goto B5451 end else begin D.Step(5490); goto B5490 end;
  B5490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B5491, B5504, B5511, B5513, B5514, B5520, B5523, B5532, B5540, B5551, B5552, B5578, B5583, B5598, B5611;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      5491: goto B5491;
      5504: goto B5504;
      5511: goto B5511;
      5513: goto B5513;
      5514: goto B5514;
      5520: goto B5520;
      5523: goto B5523;
      5532: goto B5532;
      5540: goto B5540;
      5551: goto B5551;
      5552: goto B5552;
      5578: goto B5578;
      5583: goto B5583;
      5598: goto B5598;
      5611: goto B5611;
    else D.Trap('invalid continuation') end;
  B5491:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(5511); goto B5511 end end else begin D.Step(5504); goto B5504 end;
  B5504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(5511); goto B5511 end;
  B5511:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5514); goto B5514 end else begin D.Step(5513); goto B5513 end;
  B5513:
    D.ReturnFrame();
    Exit;
  B5514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5523); goto B5523 end else begin D.Step(5520); goto B5520 end;
  B5520:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5523); goto B5523 end;
  B5523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5540); goto B5540 end else begin D.Step(5532); goto B5532 end;
  B5532:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(5540); goto B5540 end;
  B5540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 < 1);
    if v5=0 then begin D.Step(5552); goto B5552 end else begin D.Step(5551); goto B5551 end;
  B5551:
    D.ReturnFrame();
    Exit;
  B5552:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v2) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := LongInt(Cardinal(v11) shl (5 and 31));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v14) + (v16));
    D.Words[D.Check(D.Frame^+9)] := v17;
    begin D.Step(5578); goto B5578 end;
  B5578:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5583); goto B5583 end;
  B5583:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := v7 and (31);
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(5598); goto B5598 end;
  B5598:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5578); goto B5578 end else begin D.Step(5611); goto B5611 end;
  B5611:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B5612, B5631, B5640, B5646, B5653, B5655, B5656, B5662, B5665, B5674, B5682, B5688, B5693, B5724, B5737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      5612: goto B5612;
      5631: goto B5631;
      5640: goto B5640;
      5646: goto B5646;
      5653: goto B5653;
      5655: goto B5655;
      5656: goto B5656;
      5662: goto B5662;
      5665: goto B5665;
      5674: goto B5674;
      5682: goto B5682;
      5688: goto B5688;
      5693: goto B5693;
      5724: goto B5724;
      5737: goto B5737;
    else D.Trap('invalid continuation') end;
  B5612:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v7 < v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(5653); goto B5653 end end else begin D.Step(5631); goto B5631 end;
  B5631:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5653); goto B5653 end end else begin D.Step(5640); goto B5640 end;
  B5640:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5653); goto B5653 end end else begin D.Step(5646); goto B5646 end;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(5653); goto B5653 end;
  B5653:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5656); goto B5656 end else begin D.Step(5655); goto B5655 end;
  B5655:
    D.ReturnFrame();
    Exit;
  B5656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5665); goto B5665 end else begin D.Step(5662); goto B5662 end;
  B5662:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5665); goto B5665 end;
  B5665:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5682); goto B5682 end else begin D.Step(5674); goto B5674 end;
  B5674:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(5682); goto B5682 end;
  B5682:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(5688); goto B5688 end;
  B5688:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5693); goto B5693 end;
  B5693:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v11) - (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v20);
    D.Graphics(1);
    begin D.Step(5724); goto B5724 end;
  B5724:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5688); goto B5688 end else begin D.Step(5737); goto B5737 end;
  B5737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B5738, B5760, B5761, B5767, B5770, B5779, B5787, B5799, B5808, B5809, B5814, B5849, B5862, B5863, B5872, B5877, B5912, B5925, B5926, B5931, B5992, B6005;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      5738: goto B5738;
      5760: goto B5760;
      5761: goto B5761;
      5767: goto B5767;
      5770: goto B5770;
      5779: goto B5779;
      5787: goto B5787;
      5799: goto B5799;
      5808: goto B5808;
      5809: goto B5809;
      5814: goto B5814;
      5849: goto B5849;
      5862: goto B5862;
      5863: goto B5863;
      5872: goto B5872;
      5877: goto B5877;
      5912: goto B5912;
      5925: goto B5925;
      5926: goto B5926;
      5931: goto B5931;
      5992: goto B5992;
      6005: goto B6005;
    else D.Trap('invalid continuation') end;
  B5738:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 < v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := Ord(v7 >= v12);
    v14 := v6 or (v13);
    if v14=0 then begin D.Step(5761); goto B5761 end else begin D.Step(5760); goto B5760 end;
  B5760:
    D.ReturnFrame();
    Exit;
  B5761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5770); goto B5770 end else begin D.Step(5767); goto B5767 end;
  B5767:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5770); goto B5770 end;
  B5770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5787); goto B5787 end else begin D.Step(5779); goto B5779 end;
  B5779:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(5787); goto B5787 end;
  B5787:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(5863); goto B5863 end else begin D.Step(5799); goto B5799 end;
  B5799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5808); goto B5808 end;
  B5808:
    D.ReturnFrame();
    Exit;
  B5809:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5849); goto B5849 end else begin D.Step(5814); goto B5814 end;
  B5814:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^-2)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v11) - (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v20) + (1));
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v21);
    D.Graphics(1);
    begin D.Step(5849); goto B5849 end;
  B5849:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5862); goto B5862 end;
  B5862:
    D.ReturnFrame();
    Exit;
  B5863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5926); goto B5926 end else begin D.Step(5872); goto B5872 end;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5912); goto B5912 end else begin D.Step(5877); goto B5877 end;
  B5877:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^-2)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v11) - (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v20) + (1));
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v21);
    D.Graphics(1);
    begin D.Step(5912); goto B5912 end;
  B5912:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5872); goto B5872 end else begin D.Step(5925); goto B5925 end;
  B5925:
    D.ReturnFrame();
    Exit;
  B5926:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5992); goto B5992 end else begin D.Step(5931); goto B5931 end;
  B5931:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^-2)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v11) - (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v20) + (1));
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v17);
    D.ResultWord(v21);
    D.Graphics(1);
    v22 := D.Words[D.Check(D.Frame^-2)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^-1)];
    v25 := D.Words[D.Check(Int64(v24)+8)];
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(D.Frame^+12)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(D.Frame^-1)];
    v31 := D.Words[D.Check(Int64(v30)+9)];
    v32 := LongInt(Int64(v29) + (v31));
    v33 := LongInt(Int64(v28) - (v32));
    v34 := LongInt(Int64(v33) - (1));
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := LongInt(Int64(v35) - (v36));
    v38 := LongInt(Int64(v37) + (1));
    D.ResultWord(1);
    D.ResultWord(v22);
    D.ResultWord(v26);
    D.ResultWord(v34);
    D.ResultWord(v38);
    D.Graphics(1);
    begin D.Step(5992); goto B5992 end;
  B5992:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5926); goto B5926 end else begin D.Step(6005); goto B6005 end;
  B6005:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B6006, B6024, B6026, B6057, B6059, B6127, B6131, B6148, B6152, B6173, B6177, B6197, B6201, B6205, B6222, B6237, B6246, B6260, B6262, B6266, B6275, B6284, B6312, B6326, B6332, B6341, B6359, B6361, B6373, B6377, B6386, B6398, B6400, B6417, B6426, B6444, B6446, B6450, B6463, B6472, B6498, B6516, B6522, B6531, B6547, B6549, B6561, B6565, B6574, B6586, B6588;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      6006: goto B6006;
      6024: goto B6024;
      6026: goto B6026;
      6057: goto B6057;
      6059: goto B6059;
      6127: goto B6127;
      6131: goto B6131;
      6148: goto B6148;
      6152: goto B6152;
      6173: goto B6173;
      6177: goto B6177;
      6197: goto B6197;
      6201: goto B6201;
      6205: goto B6205;
      6222: goto B6222;
      6237: goto B6237;
      6246: goto B6246;
      6260: goto B6260;
      6262: goto B6262;
      6266: goto B6266;
      6275: goto B6275;
      6284: goto B6284;
      6312: goto B6312;
      6326: goto B6326;
      6332: goto B6332;
      6341: goto B6341;
      6359: goto B6359;
      6361: goto B6361;
      6373: goto B6373;
      6377: goto B6377;
      6386: goto B6386;
      6398: goto B6398;
      6400: goto B6400;
      6417: goto B6417;
      6426: goto B6426;
      6444: goto B6444;
      6446: goto B6446;
      6450: goto B6450;
      6463: goto B6463;
      6472: goto B6472;
      6498: goto B6498;
      6516: goto B6516;
      6522: goto B6522;
      6531: goto B6531;
      6547: goto B6547;
      6549: goto B6549;
      6561: goto B6561;
      6565: goto B6565;
      6574: goto B6574;
      6586: goto B6586;
      6588: goto B6588;
    else D.Trap('invalid continuation') end;
  B6006:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+20;
    D.Words[D.Check(D.Frame^+16)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6026); goto B6026 end else begin D.Step(6024); goto B6024 end;
  B6024:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6026:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := LongInt(RorDWord(Cardinal(v4),8 and 31));
    v6 := v5 and (3);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Pool()+4;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := v8 and (3);
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := v10 and (3);
    D.Words[D.Check(D.Frame^+12)] := v11;
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(6059); goto B6059 end else begin D.Step(6057); goto B6057 end;
  B6057:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6059:
    v1 := D.Words[D.Global(10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Global(10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := D.Words[D.Global(10)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := D.Words[D.Global(10)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) * (v15));
    v17 := D.Words[D.Global(10)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) - (v18));
    D.Words[D.Check(D.Frame^+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+1)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+4)];
    v23 := D.Words[D.Global(10)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := LongInt(Int64(v22) * (v24));
    v26 := D.Words[D.Global(10)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := LongInt(Int64(v25) - (v27));
    v29 := LongInt(Int64(v28) - (1));
    D.Words[D.Check(D.Frame^+7)] := v29;
    v30 := D.Words[D.Check(D.Frame^+4)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    v31 := D.Words[D.Check(Int64(v30)+0)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(Int64(v31)+5)];
    v33 := D.Words[D.Global(10)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(Int64(v33)+2)];
    v35 := LongInt(Int64(v32) * (v34));
    v36 := D.Words[D.Global(10)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(Int64(v36)+1)];
    v38 := LongInt(Int64(v35) - (v37));
    v39 := LongInt(Int64(v38) - (1));
    D.Words[D.Check(D.Frame^+8)] := v39;
    v40 := D.Words[D.Check(D.Frame^+13)];
    v41 := Ord((v40>=0) and (v40<=3));
    D.ResultWord(v40);
    if v41=0 then begin D.Step(6201); goto B6201 end else begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6131:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6148;
    D.Enter(85,D.Frame^);
    Exit;
  B6148:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6152:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6173;
    D.Enter(84,D.Frame^);
    Exit;
  B6173:
    D.Release(3);
    begin D.Step(6205); goto B6205 end;
  B6177:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 6197;
    D.Enter(84,D.Frame^);
    Exit;
  B6197:
    D.Release(3);
    begin D.Step(6205); goto B6205 end;
  B6201:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B6205:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6222;
    D.Enter(88,D.Frame^);
    Exit;
  B6222:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(6377); goto B6377 end else begin D.Step(6237); goto B6237 end;
  B6237:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6260); goto B6260 end else begin D.Step(6246); goto B6246 end;
  B6246:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(6262); goto B6262 end;
  B6260:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(6262); goto B6262 end;
  B6262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6266); goto B6266 end;
  B6266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6332); goto B6332 end else begin D.Step(6275); goto B6275 end;
  B6275:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6326); goto B6326 end else begin D.Step(6284); goto B6284 end;
  B6284:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v11);
    v12 := D.Words[D.Global(10)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := LongInt(Int64(v12) + (7));
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 6312;
    D.Enter(86,D.Frame^);
    Exit;
  B6312:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(6326); goto B6326 end;
  B6326:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6266); goto B6266 end;
  B6332:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6359); goto B6359 end else begin D.Step(6341); goto B6341 end;
  B6341:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    begin D.Step(6361); goto B6361 end;
  B6359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(6361); goto B6361 end;
  B6361:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6373;
    D.Enter(86,D.Frame^);
    Exit;
  B6373:
    D.Release(1);
    begin D.Step(6400); goto B6400 end;
  B6377:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(6400); goto B6400 end else begin D.Step(6386); goto B6386 end;
  B6386:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6398;
    D.Enter(86,D.Frame^);
    Exit;
  B6398:
    D.Release(1);
    begin D.Step(6400); goto B6400 end;
  B6400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v4 < v7);
    if v8=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6417); goto B6417 end;
  B6417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6444); goto B6444 end else begin D.Step(6426); goto B6426 end;
  B6426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+11)] := v10;
    begin D.Step(6446); goto B6446 end;
  B6444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(6446); goto B6446 end;
  B6446:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6450); goto B6450 end;
  B6450:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(6522); goto B6522 end else begin D.Step(6463); goto B6463 end;
  B6463:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6516); goto B6516 end else begin D.Step(6472); goto B6472 end;
  B6472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v10);
    v11 := D.Words[D.Global(10)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6498;
    D.Enter(86,D.Frame^);
    Exit;
  B6498:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+11)] := v10;
    begin D.Step(6516); goto B6516 end;
  B6516:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6450); goto B6450 end;
  B6522:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(6547); goto B6547 end else begin D.Step(6531); goto B6531 end;
  B6531:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    begin D.Step(6549); goto B6549 end;
  B6547:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(6549); goto B6549 end;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6561;
    D.Enter(86,D.Frame^);
    Exit;
  B6561:
    D.Release(1);
    begin D.Step(6588); goto B6588 end;
  B6565:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(6588); goto B6588 end else begin D.Step(6574); goto B6574 end;
  B6574:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6586;
    D.Enter(86,D.Frame^);
    Exit;
  B6586:
    D.Release(1);
    begin D.Step(6588); goto B6588 end;
  B6588:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B6590, B6626, B6627, B6717;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      6590: goto B6590;
      6626: goto B6626;
      6627: goto B6627;
      6717: goto B6717;
    else D.Trap('invalid continuation') end;
  B6590:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Pool()+4;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := v9 and (3);
    if (v10<0) or (v10>3) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v5)+(v10))];
    v12 := v11 and (3);
    D.Words[D.Check(Int64(v4)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := Ord(v14=0);
    if v15=0 then begin D.Step(6627); goto B6627 end else begin D.Step(6626); goto B6626 end;
  B6626:
    D.ReturnFrame();
    Exit;
  B6627:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := D.Words[D.Global(10)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v17) - (v19));
    v21 := LongInt(Int64(v15) - (v20));
    D.Words[D.Check(D.Frame^+6)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := LongInt(Int64(v23) * (v25));
    v27 := D.Words[D.Global(10)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := D.Words[D.Check(D.Frame^+4)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    v31 := D.Words[D.Check(Int64(v30)+5)];
    v32 := D.Words[D.Check(D.Frame^+4)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := LongInt(Int64(v31) - (v33));
    v35 := LongInt(Int64(v29) - (v34));
    D.Words[D.Check(D.Frame^+7)] := v35;
    v36 := D.Reserve(4);
    v37 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Words[D.Check(D.Frame^+5)];
    if v38=$7FFFFF80 then D.Trap('NIL');
    v39 := LongInt(Int64(v38) + (7));
    D.Words[D.Check(Int64(v36)+1)] := v39;
    v40 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v36)+2)] := v40;
    v41 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v36)+3)] := v41;
    v42 := D.ExternalWord(D.Target(14),18);
    v43 := D.Words[D.Check(D.Frame^+4)];
    if v43=$7FFFFF80 then D.Trap('NIL');
    v44 := D.Words[D.Check(Int64(v43)+6)];
    v45 := D.Words[D.Check(Int64(v43)+7)];
    v46 := D.Words[D.Check(D.Frame^+4)];
    if v46=$7FFFFF80 then D.Trap('NIL');
    v47 := D.Words[D.Check(Int64(v46)+7)];
    v48 := LongInt(Int64(v47) + (1));
    D.ResultWord(v42);
    D.ResultWord(v44);
    D.ResultWord(v45);
    D.ResultWord(0);
    D.ResultWord(v48);
    PC := 6717;
    D.Invoke(D.Target(1),27);
    Exit;
  B6717:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B6720, B6766, B6788, B6790, B6796, B6802, B6806, B6811, B6818, B6825, B6832, B6839, B6843, B6849, B6852, B6861;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      6720: goto B6720;
      6766: goto B6766;
      6788: goto B6788;
      6790: goto B6790;
      6796: goto B6796;
      6802: goto B6802;
      6806: goto B6806;
      6811: goto B6811;
      6818: goto B6818;
      6825: goto B6825;
      6832: goto B6832;
      6839: goto B6839;
      6843: goto B6843;
      6849: goto B6849;
      6852: goto B6852;
      6861: goto B6861;
    else D.Trap('invalid continuation') end;
  B6720:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+12)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    D.Words[D.Check(D.Frame^+13)] := v19;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v20 := D.Words[D.Check(D.Frame^+5)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+6)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+3)];
    D.Words[D.Check(D.Frame^+15)] := v22;
    v23 := Ord(v22 >= 0);
    if v23=0 then begin D.Step(6861); goto B6861 end else begin D.Step(6766); goto B6766 end;
  B6766:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 6788;
    D.Invoke(D.Target(13),6);
    Exit;
  B6788:
    D.Release(1);
    begin D.Step(6790); goto B6790 end;
  B6790:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6796;
    D.Invoke(D.Target(13),7);
    Exit;
  B6796:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(6849); goto B6849 end else begin D.Step(6802); goto B6802 end;
  B6802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6806); goto B6806 end;
  B6806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6849); goto B6849 end else begin D.Step(6811); goto B6811 end;
  B6811:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(6843); goto B6843 end else begin D.Step(6818); goto B6818 end;
  B6818:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(6843); goto B6843 end else begin D.Step(6825); goto B6825 end;
  B6825:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(6843); goto B6843 end else begin D.Step(6832); goto B6832 end;
  B6832:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(6843); goto B6843 end else begin D.Step(6839); goto B6839 end;
  B6839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6843;
    D.Enter(90,D.Frame^);
    Exit;
  B6843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6806); goto B6806 end;
  B6849:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(6790); goto B6790 end else begin D.Step(6852); goto B6852 end;
  B6852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6766); goto B6766 end else begin D.Step(6861); goto B6861 end;
  B6861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B6862, B6879, B6880, B6894, B6903, B6909, B6913, B6915, B6916, B6922, B6925, B6934, B6942, B6948, B6951, B6960, B6968, B6975, B7091, B7113, B7124, B7128;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76: LongInt;
  begin
    case PC of
      6862: goto B6862;
      6879: goto B6879;
      6880: goto B6880;
      6894: goto B6894;
      6903: goto B6903;
      6909: goto B6909;
      6913: goto B6913;
      6915: goto B6915;
      6916: goto B6916;
      6922: goto B6922;
      6925: goto B6925;
      6934: goto B6934;
      6942: goto B6942;
      6948: goto B6948;
      6951: goto B6951;
      6960: goto B6960;
      6968: goto B6968;
      6975: goto B6975;
      7091: goto B7091;
      7113: goto B7113;
      7124: goto B7124;
      7128: goto B7128;
    else D.Trap('invalid continuation') end;
  B6862:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6880); goto B6880 end else begin D.Step(6879); goto B6879 end;
  B6879:
    D.ReturnFrame();
    Exit;
  B6880:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+19);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 >= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(6913); goto B6913 end end else begin D.Step(6894); goto B6894 end;
  B6894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(6913); goto B6913 end end else begin D.Step(6903); goto B6903 end;
  B6903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6913); goto B6913 end end else begin D.Step(6909); goto B6909 end;
  B6909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(6913); goto B6913 end;
  B6913:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6916); goto B6916 end else begin D.Step(6915); goto B6915 end;
  B6915:
    D.ReturnFrame();
    Exit;
  B6916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6925); goto B6925 end else begin D.Step(6922); goto B6922 end;
  B6922:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6925); goto B6925 end;
  B6925:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(6942); goto B6942 end else begin D.Step(6934); goto B6934 end;
  B6934:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(6942); goto B6942 end;
  B6942:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6951); goto B6951 end else begin D.Step(6948); goto B6948 end;
  B6948:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6951); goto B6951 end;
  B6951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(6968); goto B6968 end else begin D.Step(6960); goto B6960 end;
  B6960:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(6968); goto B6968 end;
  B6968:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6975;
    D.Enter(83,D.Frame^);
    Exit;
  B6975:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (15));
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (11));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(Int64(v10)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v14)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Check(Int64(v19)+3)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := LongInt(Int64(v25) + (v26));
    D.Words[D.Check(D.Frame^+7)] := v27;
    v28 := D.Words[D.Check(D.Frame^+12)];
    v29 := D.Words[D.Check(Int64(v28)+1)];
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := LongInt(Int64(v29) + (v30));
    D.Words[D.Check(D.Frame^+6)] := v31;
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := D.Words[D.Check(D.Frame^+7)];
    v34 := D.Words[D.Check(D.Frame^+12)];
    v35 := D.Words[D.Check(Int64(v34)+2)];
    if v35=0 then D.Trap('division by zero');
    v36 := KronosDivide(v33,v35,kdDiv);
    D.Words[D.Check(Int64(v32)+0)] := v36;
    v37 := D.Words[D.Check(D.Frame^+9)];
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(D.Frame^+12)];
    v40 := D.Words[D.Check(Int64(v39)+2)];
    if v40=0 then D.Trap('division by zero');
    v41 := KronosDivide(v38,v40,kdDiv);
    D.Words[D.Check(Int64(v37)+1)] := v41;
    v42 := D.Words[D.Check(D.Frame^+9)];
    v43 := D.Words[D.Check(D.Frame^+12)];
    v44 := D.Words[D.Check(Int64(v43)+13)];
    v45 := D.Words[D.Check(D.Frame^+7)];
    v46 := D.Words[D.Check(D.Frame^+12)];
    v47 := D.Words[D.Check(Int64(v46)+2)];
    if v47=0 then D.Trap('division by zero');
    v48 := KronosDivide(v45,v47,kdMod);
    v49 := LongInt(Int64(v44) + (v48));
    v50 := D.Words[D.Check(D.Frame^+12)];
    v51 := D.Words[D.Check(Int64(v50)+2)];
    v52 := LongInt(Int64(v49) + (v51));
    v53 := LongInt(Int64(v52) - (1));
    v54 := D.Words[D.Check(D.Frame^+12)];
    v55 := D.Words[D.Check(Int64(v54)+2)];
    if v55=0 then D.Trap('division by zero');
    v56 := KronosDivide(v53,v55,kdDiv);
    D.Words[D.Check(Int64(v42)+2)] := v56;
    v57 := D.Words[D.Check(D.Frame^+9)];
    v58 := D.Words[D.Check(D.Frame^+12)];
    v59 := D.Words[D.Check(Int64(v58)+14)];
    v60 := D.Words[D.Check(D.Frame^+6)];
    v61 := D.Words[D.Check(D.Frame^+12)];
    v62 := D.Words[D.Check(Int64(v61)+2)];
    if v62=0 then D.Trap('division by zero');
    v63 := KronosDivide(v60,v62,kdMod);
    v64 := LongInt(Int64(v59) + (v63));
    v65 := D.Words[D.Check(D.Frame^+12)];
    v66 := D.Words[D.Check(Int64(v65)+2)];
    v67 := LongInt(Int64(v64) + (v66));
    v68 := LongInt(Int64(v67) - (1));
    v69 := D.Words[D.Check(D.Frame^+12)];
    v70 := D.Words[D.Check(Int64(v69)+2)];
    if v70=0 then D.Trap('division by zero');
    v71 := KronosDivide(v68,v70,kdDiv);
    D.Words[D.Check(Int64(v57)+3)] := v71;
    v72 := D.Words[D.Check(D.Frame^+8)];
    if v72=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Global(10)] := v72;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v73 := D.Words[D.Check(D.Frame^+8)];
    if v73=$7FFFFF80 then D.Trap('NIL');
    v74 := D.Words[D.Check(Int64(v73)+6)];
    if v74=$7FFFFF80 then D.Trap('NIL');
    v75 := D.Words[D.Check(Int64(v74)+1)];
    D.Words[D.Check(D.Frame^+12)] := v75;
    v76 := Ord(v75 >= 0);
    if v76=0 then begin D.Step(7124); goto B7124 end else begin D.Step(7091); goto B7091 end;
  B7091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Token(0,89);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 7113;
    D.Invoke(D.Target(13),4);
    Exit;
  B7113:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7091); goto B7091 end else begin D.Step(7124); goto B7124 end;
  B7124:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7128;
    D.Enter(91,D.Frame^);
    Exit;
  B7128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B7129, B7140, B7146, B7151, B7157, B7165, B7170, B7178, B7183, B7188, B7193, B7211;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7129: goto B7129;
      7140: goto B7140;
      7146: goto B7146;
      7151: goto B7151;
      7157: goto B7157;
      7165: goto B7165;
      7170: goto B7170;
      7178: goto B7178;
      7183: goto B7183;
      7188: goto B7188;
      7193: goto B7193;
      7211: goto B7211;
    else D.Trap('invalid continuation') end;
  B7129:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+19);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(7146); goto B7146 end else begin D.Step(7140); goto B7140 end;
  B7140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(7146); goto B7146 end;
  B7146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7157); goto B7157 end else begin D.Step(7151); goto B7151 end;
  B7151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7157); goto B7157 end;
  B7157:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(7170); goto B7170 end else begin D.Step(7165); goto B7165 end;
  B7165:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(7170); goto B7170 end;
  B7170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(7183); goto B7183 end else begin D.Step(7178); goto B7178 end;
  B7178:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(7183); goto B7183 end;
  B7183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7188); goto B7188 end;
  B7188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7193); goto B7193 end;
  B7193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+24)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 7211;
    D.Invoke(D.Target(5),14);
    Exit;
  B7211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B7212, B7222, B7237, B7256, B7333, B7357, B7366, B7370, B7385;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53: LongInt;
  begin
    case PC of
      7212: goto B7212;
      7222: goto B7222;
      7237: goto B7237;
      7256: goto B7256;
      7333: goto B7333;
      7357: goto B7357;
      7366: goto B7366;
      7370: goto B7370;
      7385: goto B7385;
    else D.Trap('invalid continuation') end;
  B7212:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(2);
    PC := 7222;
    D.Invoke(D.Target(17),5);
    Exit;
  B7222:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+31)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(7366); goto B7366 end else begin D.Step(7237); goto B7237 end;
  B7237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+30);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v7;
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := Ord(v8 = v10);
    if v11=0 then begin D.Step(7357); goto B7357 end else begin D.Step(7256); goto B7256 end;
  B7256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(Int64(v17) * (v19));
    v21 := D.Words[D.Check(D.Frame^+6)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v20) - (v22));
    D.Words[D.Check(D.Frame^+8)] := v23;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := LongInt(Int64(v24) + (1));
    v26 := D.Words[D.Check(D.Frame^+6)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := D.Words[D.Check(Int64(v26)+2)];
    v28 := LongInt(Int64(v25) * (v27));
    v29 := D.Words[D.Check(D.Frame^+6)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := LongInt(Int64(v28) - (v30));
    v32 := LongInt(Int64(v31) - (1));
    D.Words[D.Check(D.Frame^+10)] := v32;
    v33 := D.Words[D.Check(D.Frame^+9)];
    v34 := D.Words[D.Check(D.Frame^+6)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(Int64(v34)+2)];
    v36 := LongInt(Int64(v33) * (v35));
    v37 := D.Words[D.Check(D.Frame^+6)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := LongInt(Int64(v36) - (v38));
    D.Words[D.Check(D.Frame^+9)] := v39;
    v40 := D.Words[D.Check(D.Frame^+11)];
    v41 := LongInt(Int64(v40) + (1));
    v42 := D.Words[D.Check(D.Frame^+6)];
    if v42=$7FFFFF80 then D.Trap('NIL');
    v43 := D.Words[D.Check(Int64(v42)+2)];
    v44 := LongInt(Int64(v41) * (v43));
    v45 := D.Words[D.Check(D.Frame^+6)];
    if v45=$7FFFFF80 then D.Trap('NIL');
    v46 := D.Words[D.Check(Int64(v45)+1)];
    v47 := LongInt(Int64(v44) - (v46));
    v48 := LongInt(Int64(v47) - (1));
    D.Words[D.Check(D.Frame^+11)] := v48;
    v49 := D.Words[D.Check(D.Frame^+6)];
    v50 := D.Words[D.Check(D.Frame^+8)];
    v51 := D.Words[D.Check(D.Frame^+9)];
    v52 := D.Words[D.Check(D.Frame^+10)];
    v53 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v49);
    D.ResultWord(v50);
    D.ResultWord(v51);
    D.ResultWord(v52);
    D.ResultWord(v53);
    PC := 7333;
    D.Enter(92,D.Frame^);
    Exit;
  B7333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 7357;
    D.Enter(93,D.Frame^);
    Exit;
  B7357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7237); goto B7237 end else begin D.Step(7366); goto B7366 end;
  B7366:
    D.ResultWord(2);
    PC := 7370;
    D.Invoke(D.Target(17),5);
    Exit;
  B7370:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Pool()+24;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 7385;
    D.Invoke(D.Target(15),5);
    Exit;
  B7385:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B7388, B7409, B7413, B7426, B7430, B7436, B7442, B7448, B7456, B7460;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7388: goto B7388;
      7409: goto B7409;
      7413: goto B7413;
      7426: goto B7426;
      7430: goto B7430;
      7436: goto B7436;
      7442: goto B7442;
      7448: goto B7448;
      7456: goto B7456;
      7460: goto B7460;
    else D.Trap('invalid continuation') end;
  B7388:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := Ord(v10 < 65536);
    if v11=0 then begin D.Step(7413); goto B7413 end else begin D.Step(7409); goto B7409 end;
  B7409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(7413); goto B7413 end;
  B7413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 < 65536);
    if v6=0 then begin D.Step(7430); goto B7430 end else begin D.Step(7426); goto B7426 end;
  B7426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(7430); goto B7430 end;
  B7430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(7442); goto B7442 end else begin D.Step(7436); goto B7436 end;
  B7436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(7442); goto B7442 end;
  B7442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(7456); goto B7456 end else begin D.Step(7448); goto B7448 end;
  B7448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (3));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(7456); goto B7456 end;
  B7456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7460;
    D.Enter(94,D.Frame^);
    Exit;
  B7460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B7461, B7473, B7475, B7476, B7481, B7483, B7484, B7498, B7508, B7517;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7461: goto B7461;
      7473: goto B7473;
      7475: goto B7475;
      7476: goto B7476;
      7481: goto B7481;
      7483: goto B7483;
      7484: goto B7484;
      7498: goto B7498;
      7508: goto B7508;
      7517: goto B7517;
    else D.Trap('invalid continuation') end;
  B7461:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7473;
    D.Enter(53,D.Frame^);
    Exit;
  B7473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7476); goto B7476 end else begin D.Step(7475); goto B7475 end;
  B7475:
    D.ReturnFrame();
    Exit;
  B7476:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 7481;
    D.Enter(52,D.Frame^);
    Exit;
  B7481:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7484); goto B7484 end else begin D.Step(7483); goto B7483 end;
  B7483:
    D.ReturnFrame();
    Exit;
  B7484:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+31)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(7517); goto B7517 end else begin D.Step(7498); goto B7498 end;
  B7498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+30);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.ResultWord(v7);
    PC := 7508;
    D.Enter(14,D.Frame^);
    Exit;
  B7508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7498); goto B7498 end else begin D.Step(7517); goto B7517 end;
  B7517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B7518, B7528, B7530, B7531, B7553, B7571;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7518: goto B7518;
      7528: goto B7528;
      7530: goto B7530;
      7531: goto B7531;
      7553: goto B7553;
      7571: goto B7571;
    else D.Trap('invalid continuation') end;
  B7518:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7528;
    D.Enter(53,D.Frame^);
    Exit;
  B7528:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7531); goto B7531 end else begin D.Step(7530); goto B7530 end;
  B7530:
    D.ReturnFrame();
    Exit;
  B7531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+19);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    PC := 7553;
    D.Enter(92,D.Frame^);
    Exit;
  B7553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 7571;
    D.Enter(93,D.Frame^);
    Exit;
  B7571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B7572, B7582, B7584, B7585, B7592, B7616;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      7572: goto B7572;
      7582: goto B7582;
      7584: goto B7584;
      7585: goto B7585;
      7592: goto B7592;
      7616: goto B7616;
    else D.Trap('invalid continuation') end;
  B7572:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7582;
    D.Enter(53,D.Frame^);
    Exit;
  B7582:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7585); goto B7585 end else begin D.Step(7584); goto B7584 end;
  B7584:
    D.ReturnFrame();
    Exit;
  B7585:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7592;
    D.Enter(92,D.Frame^);
    Exit;
  B7592:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 7616;
    D.Enter(93,D.Frame^);
    Exit;
  B7616:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B7617, B7626, B7628, B7629, B7640, B7641, B7643;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7617: goto B7617;
      7626: goto B7626;
      7628: goto B7628;
      7629: goto B7629;
      7640: goto B7640;
      7641: goto B7641;
      7643: goto B7643;
    else D.Trap('invalid continuation') end;
  B7617:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7629); goto B7629 end else begin D.Step(7626); goto B7626 end;
  B7626:
    PC := 7628;
    D.Enter(35,D.Frame^);
    Exit;
  B7628:
    D.ReturnFrame();
    Exit;
  B7629:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7641); goto B7641 end else begin D.Step(7640); goto B7640 end;
  B7640:
    D.ReturnFrame();
    Exit;
  B7641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7643;
    D.Enter(14,D.Frame^);
    Exit;
  B7643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B7644, B7709;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47: LongInt;
  begin
    case PC of
      7644: goto B7644;
      7709: goto B7709;
    else D.Trap('invalid continuation') end;
  B7644:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v12) * (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v15) - (v17));
    D.Words[D.Check(D.Frame^+7)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+5)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := LongInt(Int64(v23) * (v25));
    v27 := D.Words[D.Check(D.Frame^+5)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := LongInt(Int64(v29) - (1));
    D.Words[D.Check(D.Frame^+8)] := v30;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+1)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+3)];
    v35 := LongInt(Int64(v32) + (v34));
    v36 := D.Words[D.Check(D.Frame^+5)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(Int64(v36)+2)];
    v38 := LongInt(Int64(v35) * (v37));
    v39 := D.Words[D.Check(D.Frame^+5)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(Int64(v39)+1)];
    v41 := LongInt(Int64(v38) - (v40));
    v42 := LongInt(Int64(v41) - (1));
    D.Words[D.Check(D.Frame^+9)] := v42;
    v43 := D.Words[D.Check(D.Frame^+5)];
    v44 := D.Words[D.Check(D.Frame^+6)];
    v45 := D.Words[D.Check(D.Frame^+7)];
    v46 := D.Words[D.Check(D.Frame^+8)];
    v47 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v43);
    D.ResultWord(v44);
    D.ResultWord(v45);
    D.ResultWord(v46);
    D.ResultWord(v47);
    PC := 7709;
    D.Enter(83,D.Frame^);
    Exit;
  B7709:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B7710, B7756, B7780;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      7710: goto B7710;
      7756: goto B7756;
      7780: goto B7780;
    else D.Trap('invalid continuation') end;
  B7710:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+16)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := LongInt(Int64(v11) + (6));
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(D.Frame^+13)] := v17;
    v18 := D.Words[D.Check(D.Frame^+16)];
    v19 := LongInt(Int64(v18) + (6));
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := LongInt(Int64(v20) + (v21));
    D.Words[D.Check(D.Frame^+10)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := LongInt(Int64(v22) + (v23));
    D.Words[D.Check(D.Frame^+14)] := v24;
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := LongInt(Int64(v25) - (v26));
    D.Words[D.Check(D.Frame^+8)] := v27;
    begin D.Step(7756); goto B7756 end;
  B7756:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.CopyWords(v3,v6,v7);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.CopyWords(v10,v13,v14);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(D.Frame^+8)] := v17;
    v18 := Ord(v17=0);
    if v18=0 then begin D.Step(7756); goto B7756 end else begin D.Step(7780); goto B7780 end;
  B7780:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B7781, B7796, B7799, B7818, B7822, B7823, B7844, B7850, B7859, B7879, B7900, B7912, B7918, B7922, B7943;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      7781: goto B7781;
      7796: goto B7796;
      7799: goto B7799;
      7818: goto B7818;
      7822: goto B7822;
      7823: goto B7823;
      7844: goto B7844;
      7850: goto B7850;
      7859: goto B7859;
      7879: goto B7879;
      7900: goto B7900;
      7912: goto B7912;
      7918: goto B7918;
      7922: goto B7922;
      7943: goto B7943;
    else D.Trap('invalid continuation') end;
  B7781:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (31);
    if v5=0 then begin D.Step(7799); goto B7799 end else begin D.Step(7796); goto B7796 end;
  B7796:
    D.Trap('TRAP 72');
    Exit;
  B7799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+14)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(7823); goto B7823 end else begin D.Step(7818); goto B7818 end;
  B7818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7823); goto B7823 end else begin D.Step(7822); goto B7822 end;
  B7822:
    D.ReturnFrame();
    Exit;
  B7823:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+23)];
    v7 := v6 and (31);
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Abs(v9);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(7943); goto B7943 end else begin D.Step(7844); goto B7844 end;
  B7844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7943); goto B7943 end else begin D.Step(7850); goto B7850 end;
  B7850:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(7879); goto B7879 end else begin D.Step(7859); goto B7859 end;
  B7859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+23)];
    v12 := SarLongInt(v11,5 and 31);
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    begin D.Step(7900); goto B7900 end;
  B7879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+24)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+23)];
    v11 := SarLongInt(v10,5 and 31);
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := -(v13);
    D.Words[D.Check(D.Frame^+10)] := v14;
    begin D.Step(7900); goto B7900 end;
  B7900:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Abs(v3);
    v5 := LongInt(Int64(v2) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v7 > 0);
    if v8=0 then begin D.Step(7918); goto B7918 end else begin D.Step(7912); goto B7912 end;
  B7912:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(7922); goto B7922 end;
  B7918:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(7922); goto B7922 end;
  B7922:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+31);
    v3 := SarLongInt(v2,5 and 31);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Abs(v4);
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Abs(v8);
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 7943;
    D.Enter(98,D.Frame^);
    Exit;
  B7943:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B7944, B7992, B7997, B8006, B8016, B8022, B8026, B8035, B8045;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      7944: goto B7944;
      7992: goto B7992;
      7997: goto B7997;
      8006: goto B8006;
      8016: goto B8016;
      8022: goto B8022;
      8026: goto B8026;
      8035: goto B8035;
      8045: goto B8045;
    else D.Trap('invalid continuation') end;
  B7944:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+19);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Check(Int64(v7)+16);
    v9 := SarLongInt(v8,5 and 31);
    v10 := LongInt(Cardinal(v9) shl (5 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Check(Int64(v12)+16);
    v14 := SarLongInt(v13,5 and 31);
    v15 := LongInt(Cardinal(v14) shl (5 and 31));
    D.Words[D.Check(Int64(v11)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(65536) * (v17));
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(7997); goto B7997 end else begin D.Step(7992); goto B7992 end;
  B7992:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(8016); goto B8016 end;
  B7997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(8016); goto B8016 end else begin D.Step(8006); goto B8006 end;
  B8006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := SarLongInt(v5,5 and 31);
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(8016); goto B8016 end;
  B8016:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8026); goto B8026 end else begin D.Step(8022); goto B8022 end;
  B8022:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B8026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(8045); goto B8045 end else begin D.Step(8035); goto B8035 end;
  B8035:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := SarLongInt(v5,5 and 31);
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    begin D.Step(8045); goto B8045 end;
  B8045:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B8046, B8061, B8064, B8071, B8074, B8096, B8099;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8046: goto B8046;
      8061: goto B8061;
      8064: goto B8064;
      8071: goto B8071;
      8074: goto B8074;
      8096: goto B8096;
      8099: goto B8099;
    else D.Trap('invalid continuation') end;
  B8046:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (31);
    if v7=0 then begin D.Step(8064); goto B8064 end else begin D.Step(8061); goto B8061 end;
  B8061:
    D.Trap('TRAP 72');
    Exit;
  B8064:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (31);
    if v3=0 then begin D.Step(8074); goto B8074 end else begin D.Step(8071); goto B8071 end;
  B8071:
    D.Trap('TRAP 72');
    Exit;
  B8074:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v5)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v10)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v15);
    PC := 8096;
    D.Enter(99,D.Frame^);
    Exit;
  B8096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8099;
    D.Enter(82,D.Frame^);
    Exit;
  B8099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B8112, B8124, B8126, B8127, B8134, B8138, B8142, B8143, B8157, B8162, B8164, B8166, B8167, B8172, B8179, B8199, B8201, B8206, B8229, B8234, B8239, B8263, B8265, B8270, B8300, B8311;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      8112: goto B8112;
      8124: goto B8124;
      8126: goto B8126;
      8127: goto B8127;
      8134: goto B8134;
      8138: goto B8138;
      8142: goto B8142;
      8143: goto B8143;
      8157: goto B8157;
      8162: goto B8162;
      8164: goto B8164;
      8166: goto B8166;
      8167: goto B8167;
      8172: goto B8172;
      8179: goto B8179;
      8199: goto B8199;
      8201: goto B8201;
      8206: goto B8206;
      8229: goto B8229;
      8234: goto B8234;
      8239: goto B8239;
      8263: goto B8263;
      8265: goto B8265;
      8270: goto B8270;
      8300: goto B8300;
      8311: goto B8311;
    else D.Trap('invalid continuation') end;
  B8112:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8124;
    D.Enter(53,D.Frame^);
    Exit;
  B8124:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8127); goto B8127 end else begin D.Step(8126); goto B8126 end;
  B8126:
    D.ReturnFrame();
    Exit;
  B8127:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8134;
    D.Enter(100,D.Frame^);
    Exit;
  B8134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8143); goto B8143 end else begin D.Step(8138); goto B8138 end;
  B8138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8143); goto B8143 end else begin D.Step(8142); goto B8142 end;
  B8142:
    D.ReturnFrame();
    Exit;
  B8143:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+19);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Abs(v4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(8162); goto B8162 end end else begin D.Step(8157); goto B8157 end;
  B8157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8162); goto B8162 end;
  B8162:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8167); goto B8167 end else begin D.Step(8164); goto B8164 end;
  B8164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8166;
    D.Enter(14,D.Frame^);
    Exit;
  B8166:
    D.ReturnFrame();
    Exit;
  B8167:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8172;
    D.Enter(97,D.Frame^);
    Exit;
  B8172:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8201); goto B8201 end else begin D.Step(8179); goto B8179 end;
  B8179:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v16);
    PC := 8199;
    D.Enter(92,D.Frame^);
    Exit;
  B8199:
    begin D.Step(8234); goto B8234 end;
  B8201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8234); goto B8234 end else begin D.Step(8206); goto B8206 end;
  B8206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v10);
    D.ResultWord(v16);
    D.ResultWord(v19);
    PC := 8229;
    D.Enter(92,D.Frame^);
    Exit;
  B8229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(8234); goto B8234 end;
  B8234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8265); goto B8265 end else begin D.Step(8239); goto B8239 end;
  B8239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.ResultWord(v20);
    PC := 8263;
    D.Enter(92,D.Frame^);
    Exit;
  B8263:
    begin D.Step(8300); goto B8300 end;
  B8265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8300); goto B8300 end else begin D.Step(8270); goto B8270 end;
  B8270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v25) - (1));
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v26);
    PC := 8300;
    D.Enter(92,D.Frame^);
    Exit;
  B8300:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8311;
    D.Enter(93,D.Frame^);
    Exit;
  B8311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B8312, B8323, B8325, B8326, B8333, B8334, B8342, B8347, B8437, B8440, B8443, B8445;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61: LongInt;
  begin
    case PC of
      8312: goto B8312;
      8323: goto B8323;
      8325: goto B8325;
      8326: goto B8326;
      8333: goto B8333;
      8334: goto B8334;
      8342: goto B8342;
      8347: goto B8347;
      8437: goto B8437;
      8440: goto B8440;
      8443: goto B8443;
      8445: goto B8445;
    else D.Trap('invalid continuation') end;
  B8312:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8323;
    D.Enter(53,D.Frame^);
    Exit;
  B8323:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8326); goto B8326 end else begin D.Step(8325); goto B8325 end;
  B8325:
    D.ReturnFrame();
    Exit;
  B8326:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8334); goto B8334 end else begin D.Step(8333); goto B8333 end;
  B8333:
    D.ReturnFrame();
    Exit;
  B8334:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 1);
    if v5=0 then begin D.Step(8347); goto B8347 end else begin D.Step(8342); goto B8342 end;
  B8342:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(8347); goto B8347 end;
  B8347:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+19);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := SarLongInt(v13,1 and 31);
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := SarLongInt(v16,1 and 31);
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+8)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    D.Words[D.Check(Int64(v10)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := SarLongInt(v24,1 and 31);
    v26 := LongInt(Int64(v22) + (v25));
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := SarLongInt(v27,1 and 31);
    v29 := LongInt(Int64(v26) + (v28));
    v30 := D.Words[D.Check(D.Frame^+8)];
    if v30=0 then D.Trap('division by zero');
    v31 := KronosDivide(v29,v30,kdDiv);
    D.Words[D.Check(Int64(v21)+1)] := v31;
    v32 := D.Words[D.Check(D.Frame^+10)];
    v33 := D.Words[D.Check(Int64(v32)+2)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := LongInt(Int64(v33) + (v34));
    D.Words[D.Check(Int64(v32)+2)] := v35;
    v36 := D.Words[D.Check(D.Frame^+10)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(D.Frame^+10)];
    v39 := D.Words[D.Check(Int64(v38)+2)];
    v40 := LongInt(Int64(v37) * (v39));
    v41 := D.Words[D.Check(D.Frame^+11)];
    v42 := D.Words[D.Check(Int64(v41)+2)];
    v43 := SarLongInt(v42,1 and 31);
    v44 := LongInt(Int64(v40) - (v43));
    v45 := D.Check(Int64(v44)+16);
    v46 := SarLongInt(v45,5 and 31);
    v47 := LongInt(Cardinal(v46) shl (5 and 31));
    D.Words[D.Check(Int64(v36)+0)] := v47;
    v48 := D.Words[D.Check(D.Frame^+10)];
    v49 := D.Words[D.Check(Int64(v48)+1)];
    v50 := D.Words[D.Check(D.Frame^+10)];
    v51 := D.Words[D.Check(Int64(v50)+2)];
    v52 := LongInt(Int64(v49) * (v51));
    v53 := D.Words[D.Check(D.Frame^+11)];
    v54 := D.Words[D.Check(Int64(v53)+3)];
    v55 := SarLongInt(v54,1 and 31);
    v56 := LongInt(Int64(v52) - (v55));
    v57 := D.Check(Int64(v56)+16);
    v58 := SarLongInt(v57,5 and 31);
    v59 := LongInt(Cardinal(v58) shl (5 and 31));
    D.Words[D.Check(Int64(v48)+1)] := v59;
    v60 := D.Words[D.Check(D.Frame^+4)];
    v61 := Ord(v60 < 0);
    if v61=0 then begin D.Step(8440); goto B8440 end else begin D.Step(8437); goto B8437 end;
  B8437:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 8440;
    D.Enter(99,D.Frame^);
    Exit;
  B8440:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 8443;
    D.Enter(82,D.Frame^);
    Exit;
  B8443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8445;
    D.Enter(14,D.Frame^);
    Exit;
  B8445:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B8446, B8454, B8456, B8457, B8462, B8464, B8465, B8472, B8493, B8496, B8498;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8446: goto B8446;
      8454: goto B8454;
      8456: goto B8456;
      8457: goto B8457;
      8462: goto B8462;
      8464: goto B8464;
      8465: goto B8465;
      8472: goto B8472;
      8493: goto B8493;
      8496: goto B8496;
      8498: goto B8498;
    else D.Trap('invalid continuation') end;
  B8446:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8454;
    D.Enter(53,D.Frame^);
    Exit;
  B8454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8457); goto B8457 end else begin D.Step(8456); goto B8456 end;
  B8456:
    D.ReturnFrame();
    Exit;
  B8457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 8462;
    D.Enter(52,D.Frame^);
    Exit;
  B8462:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8465); goto B8465 end else begin D.Step(8464); goto B8464 end;
  B8464:
    D.ReturnFrame();
    Exit;
  B8465:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8472;
    D.Enter(38,D.Frame^);
    Exit;
  B8472:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := SarLongInt(v5,5 and 31);
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,5 and 31);
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    D.Words[D.Check(Int64(v8)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v12);
    PC := 8493;
    D.Enter(99,D.Frame^);
    Exit;
  B8493:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 8496;
    D.Enter(82,D.Frame^);
    Exit;
  B8496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8498;
    D.Enter(14,D.Frame^);
    Exit;
  B8498:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B8499, B8514, B8516, B8517, B8522, B8524, B8525, B8552, B8563, B8594, B8597, B8599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      8499: goto B8499;
      8514: goto B8514;
      8516: goto B8516;
      8517: goto B8517;
      8522: goto B8522;
      8524: goto B8524;
      8525: goto B8525;
      8552: goto B8552;
      8563: goto B8563;
      8594: goto B8594;
      8597: goto B8597;
      8599: goto B8599;
    else D.Trap('invalid continuation') end;
  B8499:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8514;
    D.Enter(53,D.Frame^);
    Exit;
  B8514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8517); goto B8517 end else begin D.Step(8516); goto B8516 end;
  B8516:
    D.ReturnFrame();
    Exit;
  B8517:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 8522;
    D.Enter(52,D.Frame^);
    Exit;
  B8522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8525); goto B8525 end else begin D.Step(8524); goto B8524 end;
  B8524:
    D.ReturnFrame();
    Exit;
  B8525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+22)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdDiv);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdDiv);
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 8552;
    D.Enter(37,D.Frame^);
    Exit;
  B8552:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 8563;
    D.Enter(38,D.Frame^);
    Exit;
  B8563:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := SarLongInt(v9,5 and 31);
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    D.Words[D.Check(Int64(v4)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) * (v16));
    v18 := SarLongInt(v17,5 and 31);
    v19 := LongInt(Cardinal(v18) shl (5 and 31));
    D.Words[D.Check(Int64(v12)+1)] := v19;
    v20 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v20);
    PC := 8594;
    D.Enter(99,D.Frame^);
    Exit;
  B8594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8597;
    D.Enter(82,D.Frame^);
    Exit;
  B8597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8599;
    D.Enter(14,D.Frame^);
    Exit;
  B8599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B8600, B8610, B8614, B8618, B8625, B8629, B8633, B8642, B8650, B8652, B8661, B8669, B8671, B8713;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      8600: goto B8600;
      8610: goto B8610;
      8614: goto B8614;
      8618: goto B8618;
      8625: goto B8625;
      8629: goto B8629;
      8633: goto B8633;
      8642: goto B8642;
      8650: goto B8650;
      8652: goto B8652;
      8661: goto B8661;
      8669: goto B8669;
      8671: goto B8671;
      8713: goto B8713;
    else D.Trap('invalid continuation') end;
  B8600:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(11)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(8614); goto B8614 end else begin D.Step(8610); goto B8610 end;
  B8610:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(8618); goto B8618 end;
  B8614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(8618); goto B8618 end;
  B8618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(8629); goto B8629 end else begin D.Step(8625); goto B8625 end;
  B8625:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(8633); goto B8633 end;
  B8629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(8633); goto B8633 end;
  B8633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(8650); goto B8650 end else begin D.Step(8642); goto B8642 end;
  B8642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(8652); goto B8652 end;
  B8650:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(8652); goto B8652 end;
  B8652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(8669); goto B8669 end else begin D.Step(8661); goto B8661 end;
  B8661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(8671); goto B8671 end;
  B8669:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8671); goto B8671 end;
  B8671:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1024));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(11)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Global(12)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := LongInt(Int64(v22) - (v23));
    v25 := D.Token(0,69);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.ResultWord(v21);
    D.ResultWord(v24);
    D.ResultWord(v25);
    PC := 8713;
    D.Invoke(D.Target(13),5);
    Exit;
  B8713:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B8717, B8733, B8735, B8736, B8741, B8764, B8770, B8771, B8823, B8832, B8839, B8852, B8874, B8885;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      8717: goto B8717;
      8733: goto B8733;
      8735: goto B8735;
      8736: goto B8736;
      8741: goto B8741;
      8764: goto B8764;
      8770: goto B8770;
      8771: goto B8771;
      8823: goto B8823;
      8832: goto B8832;
      8839: goto B8839;
      8852: goto B8852;
      8874: goto B8874;
      8885: goto B8885;
    else D.Trap('invalid continuation') end;
  B8717:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8733;
    D.Enter(53,D.Frame^);
    Exit;
  B8733:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8736); goto B8736 end else begin D.Step(8735); goto B8735 end;
  B8735:
    D.ReturnFrame();
    Exit;
  B8736:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    PC := 8741;
    D.Enter(54,D.Frame^);
    Exit;
  B8741:
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 8764;
    D.Invoke(D.Target(15),5);
    Exit;
  B8764:
    D.Release(4);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8771); goto B8771 end else begin D.Step(8770); goto B8770 end;
  B8770:
    D.ReturnFrame();
    Exit;
  B8771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Global(13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Global(12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Global(14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := LongInt(Int64(v16) + (2));
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v17,v18,4);
    v19 := D.Words[D.Check(D.Frame^+9)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+5)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := LongInt(Int64(v20) + (2));
    D.Words[D.Check(D.Frame^+10)] := v21;
    D.Words[D.Check(Int64(v21)+0)] := 0;
    v22 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v22)+1)] := 0;
    v23 := D.Words[D.Check(D.Frame^+8)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+6)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(Int64(v25)+5)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := LongInt(Int64(v26) + (6));
    v28 := Ord(v24 = v27);
    if v28=0 then begin D.Step(8832); goto B8832 end else begin D.Step(8823); goto B8823 end;
  B8823:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    D.Words[D.Global(15)] := v3;
    begin D.Step(8839); goto B8839 end;
  B8832:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    D.Words[D.Global(15)] := v3;
    begin D.Step(8839); goto B8839 end;
  B8839:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(8885); goto B8885 end else begin D.Step(8852); goto B8852 end;
  B8852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Token(0,101);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 8874;
    D.Invoke(D.Target(13),4);
    Exit;
  B8874:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8852); goto B8852 end else begin D.Step(8885); goto B8885 end;
  B8885:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B8889, B8898, B8900, B8966;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      8889: goto B8889;
      8898: goto B8898;
      8900: goto B8900;
      8966: goto B8966;
    else D.Trap('invalid continuation') end;
  B8889:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8900); goto B8900 end else begin D.Step(8898); goto B8898 end;
  B8898:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Global(12)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := LongInt(Int64(v17) - (v19));
    D.Words[D.Check(D.Frame^+8)] := v20;
    v21 := D.Reserve(2);
    v22 := D.Words[D.Global(15)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Global(5)];
    v24 := LongInt(Int64(v23) + (1024));
    v25 := D.Words[D.Check(D.Frame^+4)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(Int64(v25)+6)];
    if (v26<0) or (v26>31) then D.Trap('range');
    v27 := D.Words[D.Check(Int64(v24)+(v26))];
    v28 := D.Check(v22);
    if (v27<0) or (v27>D.Words[D.Check(v28+1)]) then D.Trap('dynamic array range');
    v29 := D.Words[v28];
    v30 := D.Words[D.Check(Int64(v29)+(v27))];
    D.Words[D.Check(Int64(v21)+0)] := v30;
    v31 := D.Words[D.Check(D.Frame^+4)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(Int64(v31)+6)];
    D.Words[D.Check(Int64(v21)+1)] := v32;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := D.Token(0,69);
    D.ResultWord(v33);
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v36);
    D.ResultWord(v37);
    PC := 8966;
    D.Invoke(D.Target(13),5);
    Exit;
  B8966:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B8970, B8990, B8992, B8997, B8999, B9000, B9005, B9007, B9012, B9014, B9015, B9040, B9047, B9062, B9086, B9097, B9115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8970: goto B8970;
      8990: goto B8990;
      8992: goto B8992;
      8997: goto B8997;
      8999: goto B8999;
      9000: goto B9000;
      9005: goto B9005;
      9007: goto B9007;
      9012: goto B9012;
      9014: goto B9014;
      9015: goto B9015;
      9040: goto B9040;
      9047: goto B9047;
      9062: goto B9062;
      9086: goto B9086;
      9097: goto B9097;
      9115: goto B9115;
    else D.Trap('invalid continuation') end;
  B8970:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v7 := D.Check(D.Frame^+10);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 8990;
    D.Enter(53,D.Frame^);
    Exit;
  B8990:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8997); goto B8997 end end else begin D.Step(8992); goto B8992 end;
  B8992:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 8997;
    D.Enter(52,D.Frame^);
    Exit;
  B8997:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9000); goto B9000 end else begin D.Step(8999); goto B8999 end;
  B8999:
    D.ReturnFrame();
    Exit;
  B9000:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9005;
    D.Enter(53,D.Frame^);
    Exit;
  B9005:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9012); goto B9012 end end else begin D.Step(9007); goto B9007 end;
  B9007:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9012;
    D.Enter(52,D.Frame^);
    Exit;
  B9012:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9015); goto B9015 end else begin D.Step(9014); goto B9014 end;
  B9014:
    D.ReturnFrame();
    Exit;
  B9015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (6));
    v13 := Ord(v9 <> v12);
    if v13=0 then begin D.Step(9047); goto B9047 end else begin D.Step(9040); goto B9040 end;
  B9040:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(9047); goto B9047 end;
  B9047:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(15)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(9097); goto B9097 end else begin D.Step(9062); goto B9062 end;
  B9062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Store(v5);
    v6 := D.Token(0,102);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(65536);
    D.ResultWord(65536);
    D.ResultWord(v6);
    PC := 9086;
    D.Invoke(D.Target(13),4);
    Exit;
  B9086:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9062); goto B9062 end else begin D.Step(9097); goto B9097 end;
  B9097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 9115;
    D.Enter(94,D.Frame^);
    Exit;
  B9115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B9116, B9120;
  begin
    case PC of
      9116: goto B9116;
      9120: goto B9120;
    else D.Trap('invalid continuation') end;
  B9116:
    D.SaveValues();
    D.Trap('TRAP 72');
    Exit;
  B9120:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B9121;
  var v1, v2: LongInt;
  begin
    case PC of
      9121: goto B9121;
    else D.Trap('invalid continuation') end;
  B9121:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B9127, B9144, B9146, B9151, B9153, B9154, B9169, B9181, B9189, B9246, B9256, B9261, B9265, B9266, B9275;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      9127: goto B9127;
      9144: goto B9144;
      9146: goto B9146;
      9151: goto B9151;
      9153: goto B9153;
      9154: goto B9154;
      9169: goto B9169;
      9181: goto B9181;
      9189: goto B9189;
      9246: goto B9246;
      9256: goto B9256;
      9261: goto B9261;
      9265: goto B9265;
      9266: goto B9266;
      9275: goto B9275;
    else D.Trap('invalid continuation') end;
  B9127:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9144;
    D.Enter(53,D.Frame^);
    Exit;
  B9144:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9151); goto B9151 end end else begin D.Step(9146); goto B9146 end;
  B9146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9151;
    D.Enter(52,D.Frame^);
    Exit;
  B9151:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9154); goto B9154 end else begin D.Step(9153); goto B9153 end;
  B9153:
    D.ReturnFrame();
    Exit;
  B9154:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(9275); goto B9275 end else begin D.Step(9169); goto B9169 end;
  B9169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 9181;
    D.Invoke(D.Target(13),3);
    Exit;
  B9181:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(9266); goto B9266 end else begin D.Step(9189); goto B9189 end;
  B9189:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(Int64(v7)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := LongInt(Int64(v17) - (v19));
    D.Words[D.Check(Int64(v14)+3)] := v20;
    v21 := D.Reserve(2);
    v22 := D.Words[D.Check(D.Frame^+7)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+6)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Check(v23);
    if (v24<0) or (v24>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := D.Words[D.Check(Int64(v26)+(v24))];
    D.Words[D.Check(Int64(v21)+0)] := v27;
    D.Words[D.Check(Int64(v21)+1)] := 0;
    v28 := D.Words[D.Check(D.Frame^+10)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Check(D.Frame^+10)];
    v31 := D.Words[D.Check(Int64(v30)+1)];
    v32 := D.Words[D.Check(D.Frame^+10)];
    v33 := D.Words[D.Check(Int64(v32)+2)];
    v34 := D.Words[D.Check(D.Frame^+10)];
    v35 := D.Words[D.Check(Int64(v34)+3)];
    v36 := D.Token(0,103);
    D.ResultWord(v29);
    D.ResultWord(v31);
    D.ResultWord(v33);
    D.ResultWord(v35);
    D.ResultWord(v36);
    PC := 9246;
    D.Invoke(D.Target(13),5);
    Exit;
  B9246:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9261); goto B9261 end else begin D.Step(9256); goto B9256 end;
  B9256:
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B9261:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9265;
    D.Enter(95,D.Frame^);
    Exit;
  B9265:
    D.ReturnFrame();
    Exit;
  B9266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(9169); goto B9169 end else begin D.Step(9275); goto B9275 end;
  B9275:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B9276, B9280;
  begin
    case PC of
      9276: goto B9276;
      9280: goto B9280;
    else D.Trap('invalid continuation') end;
  B9276:
    D.SaveValues();
    D.Trap('TRAP 72');
    Exit;
  B9280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B9281, B9295, B9297, B9298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      9281: goto B9281;
      9295: goto B9295;
      9297: goto B9297;
      9298: goto B9298;
    else D.Trap('invalid continuation') end;
  B9281:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(9298); goto B9298 end else begin D.Step(9295); goto B9295 end;
  B9295:
    PC := 9297;
    D.Enter(35,D.Frame^);
    Exit;
  B9297:
    D.ReturnFrame();
    Exit;
  B9298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v7)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdDiv);
    D.Words[D.Check(Int64(v12)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    if v26=0 then D.Trap('division by zero');
    v27 := KronosDivide(v24,v26,kdDiv);
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := LongInt(Int64(v27) - (v29));
    v31 := LongInt(Int64(v30) + (1));
    D.Words[D.Check(Int64(v18)+2)] := v31;
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+1)];
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(Int64(v35)+2)];
    if v36=0 then D.Trap('division by zero');
    v37 := KronosDivide(v34,v36,kdDiv);
    D.Words[D.Check(Int64(v32)+1)] := v37;
    v38 := D.Words[D.Check(D.Frame^+5)];
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := D.Words[D.Check(Int64(v39)+1)];
    v41 := D.Words[D.Check(D.Frame^+4)];
    v42 := D.Words[D.Check(Int64(v41)+3)];
    v43 := LongInt(Int64(v40) + (v42));
    v44 := LongInt(Int64(v43) - (1));
    v45 := D.Words[D.Check(D.Frame^+7)];
    v46 := D.Words[D.Check(Int64(v45)+2)];
    if v46=0 then D.Trap('division by zero');
    v47 := KronosDivide(v44,v46,kdDiv);
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Words[D.Check(Int64(v48)+1)];
    v50 := LongInt(Int64(v47) - (v49));
    v51 := LongInt(Int64(v50) + (1));
    D.Words[D.Check(Int64(v38)+3)] := v51;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B9364, B9370, B9372, B9373;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      9364: goto B9364;
      9370: goto B9370;
      9372: goto B9372;
      9373: goto B9373;
    else D.Trap('invalid continuation') end;
  B9364:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9373); goto B9373 end else begin D.Step(9370); goto B9370 end;
  B9370:
    PC := 9372;
    D.Enter(35,D.Frame^);
    Exit;
  B9372:
    D.ReturnFrame();
    Exit;
  B9373:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(Int64(v2)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdDiv);
    D.Words[D.Check(Int64(v11)+0)] := v19;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B9397, B9413, B9415, B9420, B9422, B9423, B9459, B9465;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      9397: goto B9397;
      9413: goto B9413;
      9415: goto B9415;
      9420: goto B9420;
      9422: goto B9422;
      9423: goto B9423;
      9459: goto B9459;
      9465: goto B9465;
    else D.Trap('invalid continuation') end;
  B9397:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v7 := D.Check(D.Frame^+7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 9413;
    D.Enter(53,D.Frame^);
    Exit;
  B9413:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9420); goto B9420 end end else begin D.Step(9415); goto B9415 end;
  B9415:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9420;
    D.Enter(52,D.Frame^);
    Exit;
  B9420:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9423); goto B9423 end else begin D.Step(9422); goto B9422 end;
  B9422:
    D.ReturnFrame();
    Exit;
  B9423:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Int64(v4) + (1024));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Check(v3);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Token(0,69);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 9459;
    D.Invoke(D.Target(13),5);
    Exit;
  B9459:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9465;
    D.Enter(95,D.Frame^);
    Exit;
  B9465:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B9466, B9482, B9484, B9489, B9491, B9492, B9511, B9585, B9589, B9590, B9649, B9655, B9659, B9664, B9665, B9676, B9685, B9689, B9706, B9711, B9712, B9716;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      9466: goto B9466;
      9482: goto B9482;
      9484: goto B9484;
      9489: goto B9489;
      9491: goto B9491;
      9492: goto B9492;
      9511: goto B9511;
      9585: goto B9585;
      9589: goto B9589;
      9590: goto B9590;
      9649: goto B9649;
      9655: goto B9655;
      9659: goto B9659;
      9664: goto B9664;
      9665: goto B9665;
      9676: goto B9676;
      9685: goto B9685;
      9689: goto B9689;
      9706: goto B9706;
      9711: goto B9711;
      9712: goto B9712;
      9716: goto B9716;
    else D.Trap('invalid continuation') end;
  B9466:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9482;
    D.Enter(53,D.Frame^);
    Exit;
  B9482:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9489); goto B9489 end end else begin D.Step(9484); goto B9484 end;
  B9484:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9489;
    D.Enter(52,D.Frame^);
    Exit;
  B9489:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9492); goto B9492 end else begin D.Step(9491); goto B9491 end;
  B9491:
    D.ReturnFrame();
    Exit;
  B9492:
    v1 := D.ExternalWord(D.Target(14),18);
    v2 := D.Pool()+33;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 9511;
    D.Invoke(D.Target(1),24);
    Exit;
  B9511:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+12)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v9) + (v9));
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v7,v10,kdDiv);
    v12 := LongInt(Int64(v2) + (v11));
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := D.ExternalWord(D.Target(14),18);
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+12)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v21) + (v21));
    if v22=0 then D.Trap('division by zero');
    v23 := KronosDivide(v19,v22,kdDiv);
    v24 := LongInt(Int64(v13) + (v23));
    D.Words[D.Check(D.Frame^+14)] := v24;
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := LongInt(Int64(v25) + (3));
    v27 := SarLongInt(v26,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v27;
    v28 := D.Words[D.Check(D.Frame^+11)];
    v29 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v28)+0)] := v29;
    v30 := D.Words[D.Check(D.Frame^+11)];
    v31 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v30)+2)] := v31;
    v32 := D.Words[D.Check(D.Frame^+11)];
    v33 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v32)+1)] := v33;
    v34 := D.Words[D.Check(D.Frame^+11)];
    v35 := D.ExternalWord(D.Target(14),18);
    if v35=$7FFFFF80 then D.Trap('NIL');
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := LongInt(Int64(v36) + (3));
    v38 := SarLongInt(v37,2 and 31);
    D.Words[D.Check(Int64(v34)+3)] := v38;
    v39 := D.Check(D.Frame^+10);
    D.ResultWord(v39);
    D.ResultWord(10);
    PC := 9585;
    D.Enter(39,D.Frame^);
    Exit;
  B9585:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9590); goto B9590 end else begin D.Step(9589); goto B9589 end;
  B9589:
    D.ReturnFrame();
    Exit;
  B9590:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(Int64(v4)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.Words[D.Check(Int64(v14)+3)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v21)+4)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v23)+5)] := v24;
    v25 := D.Words[D.Check(D.Frame^+10)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+8)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := LongInt(Int64(v27) + (6));
    v29 := LongInt(Int64(v28) + (1));
    v30 := -(1);
    D.Words[D.Check(Int64(v29)+0)] := v30;
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.SaveValues();
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v31);
    D.ResultWord(v32);
    PC := 9649;
    D.Invoke(D.Target(9),1);
    Exit;
  B9649:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 9655;
    D.Enter(41,D.Frame^);
    Exit;
  B9655:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9665); goto B9665 end else begin D.Step(9659); goto B9659 end;
  B9659:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 9664;
    D.Enter(40,D.Frame^);
    Exit;
  B9664:
    D.ReturnFrame();
    Exit;
  B9665:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9676;
    D.Invoke(D.Target(9),3);
    Exit;
  B9676:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9685;
    D.Enter(71,D.Frame^);
    Exit;
  B9685:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9712); goto B9712 end else begin D.Step(9689); goto B9689 end;
  B9689:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 9706;
    D.Enter(41,D.Frame^);
    Exit;
  B9706:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 9711;
    D.Enter(40,D.Frame^);
    Exit;
  B9711:
    D.ReturnFrame();
    Exit;
  B9712:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9716;
    D.Enter(95,D.Frame^);
    Exit;
  B9716:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B9717;
  var v1, v2: LongInt;
  begin
    case PC of
      9717: goto B9717;
    else D.Trap('invalid continuation') end;
  B9717:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B9723, B9744, B9746, B9751, B9753, B9754, B9769, B9783, B9789, B9795, B9800, B9807, B9814, B9821, B9828, B9833, B9841, B9847, B9851, B9890, B9919, B9929, B9934, B9938, B9939, B9947, B9956;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      9723: goto B9723;
      9744: goto B9744;
      9746: goto B9746;
      9751: goto B9751;
      9753: goto B9753;
      9754: goto B9754;
      9769: goto B9769;
      9783: goto B9783;
      9789: goto B9789;
      9795: goto B9795;
      9800: goto B9800;
      9807: goto B9807;
      9814: goto B9814;
      9821: goto B9821;
      9828: goto B9828;
      9833: goto B9833;
      9841: goto B9841;
      9847: goto B9847;
      9851: goto B9851;
      9890: goto B9890;
      9919: goto B9919;
      9929: goto B9929;
      9934: goto B9934;
      9938: goto B9938;
      9939: goto B9939;
      9947: goto B9947;
      9956: goto B9956;
    else D.Trap('invalid continuation') end;
  B9723:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v5 := D.Check(D.Frame^+12);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9744;
    D.Enter(53,D.Frame^);
    Exit;
  B9744:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9751); goto B9751 end end else begin D.Step(9746); goto B9746 end;
  B9746:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9751;
    D.Enter(52,D.Frame^);
    Exit;
  B9751:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9754); goto B9754 end else begin D.Step(9753); goto B9753 end;
  B9753:
    D.ReturnFrame();
    Exit;
  B9754:
    D.Words[D.Global(3)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(9956); goto B9956 end else begin D.Step(9769); goto B9769 end;
  B9769:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 9783;
    D.Invoke(D.Target(13),3);
    Exit;
  B9783:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(9947); goto B9947 end else begin D.Step(9789); goto B9789 end;
  B9789:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(9795); goto B9795 end;
  B9795:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(9947); goto B9947 end else begin D.Step(9800); goto B9800 end;
  B9800:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9807); goto B9807 end;
  B9807:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9814); goto B9814 end;
  B9814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9821); goto B9821 end;
  B9821:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9828); goto B9828 end;
  B9828:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9841); goto B9841 end else begin D.Step(9833); goto B9833 end;
  B9833:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(9847); goto B9847 end;
  B9841:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(9847); goto B9847 end;
  B9847:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 9851;
    D.Enter(42,D.Frame^);
    Exit;
  B9851:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v4)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := LongInt(Int64(v17) - (v19));
    D.Words[D.Check(Int64(v14)+3)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+6)];
    v23 := Ord(v22 = 2147483520);
    if v23=0 then begin D.Step(9934); goto B9934 end else begin D.Step(9890); goto B9890 end;
  B9890:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Token(0,104);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 9919;
    D.Invoke(D.Target(13),5);
    Exit;
  B9919:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9934); goto B9934 end else begin D.Step(9929); goto B9929 end;
  B9929:
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B9934:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9938;
    D.Enter(95,D.Frame^);
    Exit;
  B9938:
    D.ReturnFrame();
    Exit;
  B9939:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(9795); goto B9795 end;
  B9947:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9956); goto B9956 end;
  B9956:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B9957, B9969;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9957: goto B9957;
      9969: goto B9969;
    else D.Trap('invalid continuation') end;
  B9957:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := 3+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+4)] := v7;
    D.CopyWords(v7,v5,v6);
    D.Trap('TRAP 72');
    Exit;
  B9969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B9970, B9978;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9970: goto B9970;
      9978: goto B9978;
    else D.Trap('invalid continuation') end;
  B9970:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Trap('TRAP 72');
    Exit;
  B9978:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B9979, B9991, B9993, B9994, B10001, B10003, B10004;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9979: goto B9979;
      9991: goto B9991;
      9993: goto B9993;
      9994: goto B9994;
      10001: goto B10001;
      10003: goto B10003;
      10004: goto B10004;
    else D.Trap('invalid continuation') end;
  B9979:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := -(1);
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(9994); goto B9994 end else begin D.Step(9991); goto B9991 end;
  B9991:
    PC := 9993;
    D.Enter(36,D.Frame^);
    Exit;
  B9993:
    D.ReturnFrame();
    Exit;
  B9994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10004); goto B10004 end else begin D.Step(10001); goto B10001 end;
  B10001:
    PC := 10003;
    D.Enter(36,D.Frame^);
    Exit;
  B10003:
    D.ReturnFrame();
    Exit;
  B10004:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+(v11))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B10033;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10033: goto B10033;
    else D.Trap('invalid continuation') end;
  B10033:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1024));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B10049;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10049: goto B10049;
    else D.Trap('invalid continuation') end;
  B10049:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1056));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B10058, B10078, B10085, B10093, B10099, B10106, B10114, B10144;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      10058: goto B10058;
      10078: goto B10078;
      10085: goto B10085;
      10093: goto B10093;
      10099: goto B10099;
      10106: goto B10106;
      10114: goto B10114;
      10144: goto B10144;
    else D.Trap('invalid continuation') end;
  B10058:
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(6)] := 291;
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1056);
    D.ResultWord(0);
    PC := 10078;
    D.Invoke(D.Target(12),6);
    Exit;
  B10078:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(1);
    PC := 10085;
    D.Invoke(D.Target(12),6);
    Exit;
  B10085:
    v1 := D.Words[D.Global(7)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 10093;
    D.Invoke(D.Target(12),6);
    Exit;
  B10093:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 10099;
    D.Invoke(D.Target(12),5);
    Exit;
  B10099:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 10106;
    D.Invoke(D.Target(12),6);
    Exit;
  B10106:
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(17)] := 1023;
    begin D.Step(10114); goto B10114 end;
  B10114:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    v3 := SarLongInt(v2,5 and 31);
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(16)];
    v6 := v5 and (31);
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    v8 := D.Words[D.Global(16)];
    v9 := LongInt(Int64(v8) + (4));
    D.Words[D.Global(16)] := v9;
    v10 := D.Words[D.Global(17)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(10114); goto B10114 end else begin D.Step(10144); goto B10144 end;
  B10144:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    420..420: Routine35;
    426..426: Routine36;
    432..443: Routine37;
    445..456: Routine38;
    458..479: Routine39;
    480..501: Routine40;
    502..522: Routine41;
    523..540: Routine42;
    541..577: Routine43;
    579..594: Routine45;
    595..619: Routine46;
    621..677: Routine48;
    678..739: Routine47;
    740..824: Routine50;
    825..938: Routine49;
    939..1003: Routine51;
    1017..1122: Routine44;
    1123..1134: Routine52;
    1135..1166: Routine53;
    1168..1302: Routine54;
    1315..1345: Routine4;
    1349..1517: Routine55;
    1518..1543: Routine5;
    1544..1588: Routine6;
    1596..1618: Routine22;
    1630..1652: Routine7;
    1664..1700: Routine16;
    1703..1739: Routine17;
    1742..1780: Routine56;
    1781..1800: Routine57;
    1801..1826: Routine58;
    1827..1836: Routine59;
    1837..1863: Routine60;
    1864..1923: Routine62;
    1924..1981: Routine63;
    1982..2055: Routine64;
    2076..2269: Routine65;
    2290..2366: Routine66;
    2387..2463: Routine67;
    2484..2550: Routine61;
    2570..2615: Routine68;
    2616..2883: Routine18;
    2884..2884: Routine69;
    2902..2932: Routine70;
    2933..3215: Routine71;
    3227..3265: Routine72;
    3266..3335: Routine73;
    3351..3372: Routine74;
    3373..3455: Routine76;
    3456..3575: Routine77;
    3576..3777: Routine78;
    3778..3792: Routine79;
    3793..3807: Routine80;
    3808..4098: Routine75;
    4099..4148: Routine81;
    4149..4274: Routine19;
    4278..4278: Routine20;
    4280..4280: Routine21;
    4282..4356: Routine82;
    4357..5041: Routine83;
    5042..5292: Routine84;
    5293..5490: Routine85;
    5491..5611: Routine86;
    5612..5737: Routine87;
    5738..6005: Routine88;
    6006..6588: Routine89;
    6590..6717: Routine90;
    6720..6861: Routine91;
    6862..7128: Routine92;
    7129..7211: Routine93;
    7212..7385: Routine94;
    7388..7460: Routine95;
    7461..7517: Routine13;
    7518..7571: Routine14;
    7572..7616: Routine15;
    7617..7643: Routine8;
    7644..7709: Routine96;
    7710..7780: Routine98;
    7781..7943: Routine97;
    7944..8045: Routine99;
    8046..8099: Routine100;
    8112..8311: Routine11;
    8312..8445: Routine10;
    8446..8498: Routine9;
    8499..8599: Routine12;
    8600..8713: Routine101;
    8717..8885: Routine23;
    8889..8966: Routine102;
    8970..9115: Routine24;
    9116..9120: Routine25;
    9121..9121: Routine103;
    9127..9275: Routine26;
    9276..9280: Routine27;
    9281..9298: Routine28;
    9364..9373: Routine30;
    9397..9465: Routine29;
    9466..9716: Routine31;
    9717..9717: Routine104;
    9723..9956: Routine32;
    9957..9969: Routine33;
    9970..9978: Routine34;
    9979..10004: Routine1;
    10033..10033: Routine3;
    10049..10049: Routine2;
    10058..10144: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot522_pmSel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wnd/pmSel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init522(var Image: TCodeModule);
procedure Run522(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init522(var Image: TCodeModule);
  const DataBytes: array[0..1067] of Byte = (
    112,109,83,101,108,0,0,0,37,115,92,110,0,0,0,0,0,0,0,0,37,99,0,0,37,99,0,0,37,99,0,0,
    37,99,0,0,37,99,0,0,0,0,0,0,37,99,0,0,0,0,0,0,83,69,76,46,82,83,67,82,76,0,0,0,
    83,69,76,46,82,86,73,69,87,0,0,0,83,69,76,46,82,83,67,82,76,0,0,0,83,69,76,46,82,86,73,69,
    87,0,0,0,83,69,76,0,83,69,76,0,83,69,76,46,82,86,73,69,87,0,0,0,83,69,76,0,37,99,0,0,
    37,99,0,0,94,37,99,0,94,37,99,0,77,101,110,117,0,0,0,0,83,69,76,0,83,69,76,0,83,69,76,0,
    83,69,76,0,83,69,76,0,0,0,0,0,0,0,0,0,83,69,76,0,176,32,0,0,184,32,0,0,196,32,0,0,
    180,32,0,0,233,32,0,0,188,32,0,0,192,32,0,0,212,32,0,0,204,32,0,0,220,32,0,0,208,32,0,0,
    216,32,0,0,228,32,0,0,224,32,0,0,233,32,0,0,233,32,0,0,200,32,0,0,83,69,76,0,0,0,0,0,
    136,33,0,0,136,33,0,0,204,33,0,0,136,33,0,0,136,33,0,0,204,33,0,0,204,33,0,0,198,33,0,0,
    178,33,0,0,172,33,0,0,146,33,0,0,159,33,0,0,18,34,0,0,58,34,0,0,252,33,0,0,83,69,76,0,
    83,69,76,0,83,69,76,0,83,69,76,0,83,69,76,0,83,69,76,0,43,36,0,0,20,36,0,0,168,36,0,0,
    1,37,0,0,64,36,0,0,83,69,76,0,83,69,76,46,37,115,0,0,83,69,76,0,83,69,76,0,83,69,76,46,
    37,115,0,0,83,69,76,0,70,39,0,0,70,39,0,0,93,39,0,0,70,39,0,0,70,39,0,0,93,39,0,0,
    93,39,0,0,93,39,0,0,93,39,0,0,93,39,0,0,15,39,0,0,44,39,0,0,83,69,76,0,177,39,0,0,
    165,39,0,0,83,69,76,0,7,40,0,0,26,40,0,0,7,40,0,0,83,69,76,0,83,69,76,0,131,40,0,0,
    83,69,76,0,83,69,76,0,55,41,0,0,66,41,0,0,55,41,0,0,50,41,0,0,29,41,0,0,83,69,76,0,
    125,41,0,0,145,41,0,0,125,41,0,0,131,41,0,0,137,41,0,0,83,69,76,0,83,69,76,0,43,42,0,0,
    48,42,0,0,59,42,0,0,38,42,0,0,59,42,0,0,33,42,0,0,59,42,0,0,59,42,0,0,53,42,0,0,
    83,69,76,0,131,42,0,0,83,69,76,0,245,42,0,0,83,69,76,0,80,78,110,46,102,110,116,0,80,78,98,46,
    102,110,116,0,80,78,46,105,99,110,0,0,17,44,0,0,207,2,0,0,205,33,0,0,168,34,0,0,228,34,0,0,
    17,35,0,0,201,37,0,0,38,38,0,0,86,38,0,0,180,38,0,0,190,38,0,0,200,38,0,0,210,38,0,0,
    102,39,0,0,104,39,0,0,191,39,0,0,197,39,0,0,27,40,0,0,146,40,0,0,10,43,0,0,74,40,0,0,
    146,41,0,0,227,40,0,0,67,41,0,0,226,41,0,0,60,42,0,0,68,42,0,0,186,42,0,0,192,1,0,0,
    243,1,0,0,30,2,0,0,73,2,0,0,223,2,0,0,244,2,0,0,250,2,0,0,7,3,0,0,18,3,0,0,
    45,3,0,0,83,3,0,0,143,3,0,0,209,3,0,0,21,4,0,0,124,4,0,0,223,4,0,0,33,5,0,0,
    117,5,0,0,153,5,0,0,159,5,0,0,165,5,0,0,172,5,0,0,179,5,0,0,186,5,0,0,192,5,0,0,
    198,5,0,0,204,5,0,0,226,5,0,0,247,5,0,0,9,6,0,0,66,6,0,0,120,7,0,0,45,8,0,0,
    172,8,0,0,14,9,0,0,41,9,0,0,17,10,0,0,91,11,0,0,238,11,0,0,63,12,0,0,115,12,0,0,
    19,13,0,0,18,14,0,0,177,13,0,0,69,15,0,0,14,17,0,0,95,17,0,0,119,17,0,0,201,17,0,0,
    97,18,0,0,152,18,0,0,239,18,0,0,224,19,0,0,140,21,0,0,68,26,0,0,57,22,0,0,30,23,0,0,
    162,22,0,0,237,32,0,0,184,24,0,0,236,23,0,0,197,24,0,0,117,25,0,0,249,26,0,0,175,28,0,0,
    220,28,0,0,72,30,0,0,162,30,0,0,167,30,0,0,169,30,0,0,212,30,0,0,46,31,0,0,106,31,0,0,
    167,31,0,0,237,31,0,0,49,32,0,0,159,32,0,0,229,33,0,0,104,34,0,0,131,37,0,0,62,35,0,0,
    225,35,0,0,86,43,0,0,126,43,0,0);

  begin with Image do begin
    Name := 'pmSel'; Path := Name+'.pas';
    Pool := 155; Procs := 112; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 42; SetLength(Imports,19);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 521;
    Imports[1].Target := 41;
    Imports[2].Target := 32;
    Imports[3].Target := 6;
    Imports[4].Target := 520;
    Imports[5].Target := 72;
    Imports[6].Target := 36;
    Imports[7].Target := 37;
    Imports[8].Target := 130;
    Imports[9].Target := 34;
    Imports[10].Target := 33;
    Imports[11].Target := 129;
    Imports[12].Target := 56;
    Imports[13].Target := 43;
    Imports[14].Target := 35;
    Imports[15].Target := 66;
    Imports[16].Target := 67;
    Imports[17].Target := 68;
    Imports[18].Target := 524;
  end end;

procedure Run522(var PC: Integer; const D: TDirectContext);
  procedure Routine28;
  label B448, B466, B471, B476, B483, B498;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      448: goto B448;
      466: goto B466;
      471: goto B471;
      476: goto B476;
      483: goto B483;
      498: goto B498;
    else D.Trap('invalid continuation') end;
  B448:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 466;
    D.Invoke(D.Target(5),5);
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(498); goto B498 end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(498); goto B498 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(498); goto B498 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(466); goto B466 end;
  B498:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B499, B513, B523, B533, B541;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      499: goto B499;
      513: goto B513;
      523: goto B523;
      533: goto B533;
      541: goto B541;
    else D.Trap('invalid continuation') end;
  B499:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    v6 := Ord(v5 = 83);
    if v6=0 then begin D.ResultWord(0); begin D.Step(541); goto B541 end end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,1)];
    v4 := Ord(v3 = 69);
    if v4=0 then begin D.ResultWord(0); begin D.Step(541); goto B541 end end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,2)];
    v4 := Ord(v3 = 76);
    if v4=0 then begin D.ResultWord(0); begin D.Step(541); goto B541 end end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,3)];
    v4 := Ord(v3 = 46);
    D.ResultWord(v4);
    begin D.Step(541); goto B541 end;
  B541:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B542, B549, B551, B560, B569, B574, B583;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      542: goto B542;
      549: goto B549;
      551: goto B551;
      560: goto B560;
      569: goto B569;
      574: goto B574;
      583: goto B583;
    else D.Trap('invalid continuation') end;
  B542:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(551); goto B551 end else begin D.Step(549); goto B549 end;
  B549:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B551:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(583); goto B583 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(574); goto B574 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(560); goto B560 end else begin D.Step(583); goto B583 end;
  B583:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B585, B603, B621, B627, B636, B658, B679, B685, B695, B697, B703, B705, B713, B717, B718;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      585: goto B585;
      603: goto B603;
      621: goto B621;
      627: goto B627;
      636: goto B636;
      658: goto B658;
      679: goto B679;
      685: goto B685;
      695: goto B695;
      697: goto B697;
      703: goto B703;
      705: goto B705;
      713: goto B713;
      717: goto B717;
      718: goto B718;
    else D.Trap('invalid continuation') end;
  B585:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(621); goto B621 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(603); goto B603 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(658); goto B658 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(658); goto B658 end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(621); goto B621 end;
  B658:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Pool()+2;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Store(v7);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 679;
    D.Invoke(D.Target(18),12);
    Exit;
  B679:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 685;
    D.Invoke(D.Target(1),30);
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 695;
    D.Invoke(D.Target(1),31);
    Exit;
  B695:
    v1 := D.Argument();
    if v1=0 then begin D.Step(718); goto B718 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 703;
    D.Enter(29,D.Frame^);
    Exit;
  B703:
    v1 := D.Argument();
    if v1=0 then begin D.Step(685); goto B685 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 713;
    D.Enter(31,v4);
    Exit;
  B713:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(685); goto B685 end else begin D.Step(717); goto B717 end;
  B717:
    D.ReturnFrame();
    Exit;
  B718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B719, B734;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      719: goto B719;
      734: goto B734;
    else D.Trap('invalid continuation') end;
  B719:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 734;
    D.Enter(31,D.Frame^);
    Exit;
  B734:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B735, B737, B740, B744, B753, B755;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      735: goto B735;
      737: goto B737;
      740: goto B740;
      744: goto B744;
      753: goto B753;
      755: goto B755;
    else D.Trap('invalid continuation') end;
  B735:
    D.Reserve(3);
    begin D.Step(737); goto B737 end;
  B737:
    PC := 740;
    D.Invoke(D.Target(14),2);
    Exit;
  B740:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(755); goto B755 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 753;
    D.Invoke(D.Target(14),1);
    Exit;
  B753:
    begin D.Step(737); goto B737 end;
  B755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B756, B761;
  var v1: LongInt;
  begin
    case PC of
      756: goto B756;
      761: goto B761;
    else D.Trap('invalid continuation') end;
  B756:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 761;
    D.Invoke(D.Target(15),5);
    Exit;
  B761:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B762, B770, B774;
  var v1: LongInt;
  begin
    case PC of
      762: goto B762;
      770: goto B770;
      774: goto B774;
    else D.Trap('invalid continuation') end;
  B762:
    v1 := D.ExternalWord(D.Target(15),4);
    D.Words[D.Global(18)] := v1;
    if v1=0 then begin D.Step(774); goto B774 end else begin D.Step(770); goto B770 end;
  B770:
    D.ResultWord(0);
    PC := 774;
    D.Invoke(D.Target(15),5);
    Exit;
  B774:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B775, B779;
  var v1, v2: LongInt;
  begin
    case PC of
      775: goto B775;
      779: goto B779;
    else D.Trap('invalid continuation') end;
  B775:
    D.ResultWord(2);
    PC := 779;
    D.Invoke(D.Target(6),5);
    Exit;
  B779:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Global(19)];
    D.Words[D.Global(21)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B786, B793, B805, B808;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      786: goto B786;
      793: goto B793;
      805: goto B805;
      808: goto B808;
    else D.Trap('invalid continuation') end;
  B786:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(2);
    PC := 793;
    D.Invoke(D.Target(6),5);
    Exit;
  B793:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(20)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    v6 := LongInt(Int64(v5) - (v4));
    D.Words[D.Global(21)] := v6;
    v7 := Ord(v6 <= 0);
    if v7=0 then begin D.Step(808); goto B808 end else begin D.Step(805); goto B805 end;
  B805:
    D.Words[D.Global(21)] := 0;
    begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B813, B824, B835, B841, B850;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      813: goto B813;
      824: goto B824;
      835: goto B835;
      841: goto B841;
      850: goto B850;
    else D.Trap('invalid continuation') end;
  B813:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(850); goto B850 end end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.ResultWord(0); begin D.Step(850); goto B850 end end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(850); goto B850 end end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    D.ResultWord(v8);
    begin D.Step(850); goto B850 end;
  B850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B851, B886, B890, B895, B901, B906, B910;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      851: goto B851;
      886: goto B886;
      890: goto B890;
      895: goto B895;
      901: goto B901;
      906: goto B906;
      910: goto B910;
    else D.Trap('invalid continuation') end;
  B851:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(15),6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.ExternalWord(D.Target(15),7);
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.ExternalWord(D.Target(15),6);
    v18 := D.ExternalWord(D.Target(15),7);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 886;
    D.Invoke(D.Target(1),24);
    Exit;
  B886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(910); goto B910 end end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(910); goto B910 end end else begin D.Step(895); goto B895 end;
  B895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(910); goto B910 end end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(910); goto B910 end end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(910); goto B910 end;
  B910:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B911, B923, B935, B946, B952, B963, B965, B974;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      911: goto B911;
      923: goto B923;
      935: goto B935;
      946: goto B946;
      952: goto B952;
      963: goto B963;
      965: goto B965;
      974: goto B974;
    else D.Trap('invalid continuation') end;
  B911:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(974); goto B974 end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(965); goto B965 end else begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.Step(965); goto B965 end else begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(965); goto B965 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.Step(965); goto B965 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B965:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(923); goto B923 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B977, B989, B990, B993, B997, B1003, B1019, B1022, B1027, B1029, B1031, B1037, B1043;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      977: goto B977;
      989: goto B989;
      990: goto B990;
      993: goto B993;
      997: goto B997;
      1003: goto B1003;
      1019: goto B1019;
      1022: goto B1022;
      1027: goto B1027;
      1029: goto B1029;
      1031: goto B1031;
      1037: goto B1037;
      1043: goto B1043;
    else D.Trap('invalid continuation') end;
  B977:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    D.ResultWord(2);
    PC := 989;
    D.Invoke(D.Target(6),5);
    Exit;
  B989:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(990); goto B990 end;
  B990:
    PC := 993;
    D.Invoke(D.Target(14),2);
    Exit;
  B993:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1031); goto B1031 end else begin D.Step(997); goto B997 end;
  B997:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 1003;
    D.Invoke(D.Target(15),2);
    Exit;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(14),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.ExternalWord(D.Target(15),6);
    v5 := D.ExternalWord(D.Target(15),7);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1019;
    D.Enter(37,D.Frame^);
    Exit;
  B1019:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1027); goto B1027 end end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1029); goto B1029 end;
  B1029:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(2);
    PC := 1037;
    D.Invoke(D.Target(6),5);
    Exit;
  B1037:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(990); goto B990 end else begin D.Step(1043); goto B1043 end;
  B1043:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B1045, B1057, B1060, B1063, B1067, B1070, B1074, B1089, B1096, B1097, B1104, B1117, B1119, B1130, B1135, B1138, B1142, B1147;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1045: goto B1045;
      1057: goto B1057;
      1060: goto B1060;
      1063: goto B1063;
      1067: goto B1067;
      1070: goto B1070;
      1074: goto B1074;
      1089: goto B1089;
      1096: goto B1096;
      1097: goto B1097;
      1104: goto B1104;
      1117: goto B1117;
      1119: goto B1119;
      1130: goto B1130;
      1135: goto B1135;
      1138: goto B1138;
      1142: goto B1142;
      1147: goto B1147;
    else D.Trap('invalid continuation') end;
  B1045:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(10)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1057); goto B1057 end;
  B1057:
    PC := 1060;
    D.Invoke(D.Target(16),5);
    Exit;
  B1060:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1067;
    D.Invoke(D.Target(14),3);
    Exit;
  B1067:
    PC := 1070;
    D.Invoke(D.Target(14),2);
    Exit;
  B1070:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(14),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1089;
    D.Invoke(D.Target(14),1);
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1096); goto B1096 end;
  B1096:
    D.ReturnFrame();
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Abs(v3);
    v5 := LongInt(Int64(v2) + (v4));
    if v5=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(15),7);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1117;
    D.Invoke(D.Target(15),4);
    Exit;
  B1117:
    begin D.Step(1135); goto B1135 end;
  B1119:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := Ord(v1 <> -2147483135);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1130); goto B1130 end;
  B1130:
    D.ResultWord(20);
    PC := 1135;
    D.Invoke(D.Target(16),6);
    Exit;
  B1135:
    PC := 1138;
    D.Invoke(D.Target(16),5);
    Exit;
  B1138:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Global(10);
    D.ResultWord(v1);
    PC := 1147;
    D.Invoke(D.Target(16),1);
    Exit;
  B1147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B1148, B1155, B1158, B1164, B1167, B1171, B1186, B1191, B1193, B1200, B1213, B1215, B1226, B1231, B1234, B1238, B1243, B1245;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1155: goto B1155;
      1158: goto B1158;
      1164: goto B1164;
      1167: goto B1167;
      1171: goto B1171;
      1186: goto B1186;
      1191: goto B1191;
      1193: goto B1193;
      1200: goto B1200;
      1213: goto B1213;
      1215: goto B1215;
      1226: goto B1226;
      1231: goto B1231;
      1234: goto B1234;
      1238: goto B1238;
      1243: goto B1243;
      1245: goto B1245;
    else D.Trap('invalid continuation') end;
  B1148:
    D.Reserve(4);
    D.Words[D.Global(10)] := 0;
    PC := 1155;
    D.Invoke(D.Target(16),5);
    Exit;
  B1155:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1158); goto B1158 end;
  B1158:
    D.ResultWord(300);
    PC := 1164;
    D.Invoke(D.Target(14),3);
    Exit;
  B1164:
    PC := 1167;
    D.Invoke(D.Target(14),2);
    Exit;
  B1167:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1186;
    D.Invoke(D.Target(14),1);
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1191); goto B1191 end;
  B1191:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Abs(v3);
    v5 := LongInt(Int64(v2) + (v4));
    if v5=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(15),7);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1213;
    D.Invoke(D.Target(15),4);
    Exit;
  B1213:
    begin D.Step(1231); goto B1231 end;
  B1215:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := Ord(v1 <> -2147483135);
    if v2=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1226); goto B1226 end;
  B1226:
    D.ResultWord(20);
    PC := 1231;
    D.Invoke(D.Target(16),6);
    Exit;
  B1231:
    PC := 1234;
    D.Invoke(D.Target(16),5);
    Exit;
  B1234:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Global(10);
    D.ResultWord(v1);
    PC := 1243;
    D.Invoke(D.Target(16),1);
    Exit;
  B1243:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1245:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B1247, B1255, B1259, B1264, B1266, B1269, B1273, B1282, B1289, B1302, B1304, B1308, B1311;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1247: goto B1247;
      1255: goto B1255;
      1259: goto B1259;
      1264: goto B1264;
      1266: goto B1266;
      1269: goto B1269;
      1273: goto B1273;
      1282: goto B1282;
      1289: goto B1289;
      1302: goto B1302;
      1304: goto B1304;
      1308: goto B1308;
      1311: goto B1311;
    else D.Trap('invalid continuation') end;
  B1247:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(10)] := 0;
    PC := 1255;
    D.Invoke(D.Target(16),5);
    Exit;
  B1255:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Global(10);
    D.ResultWord(v1);
    PC := 1264;
    D.Invoke(D.Target(16),1);
    Exit;
  B1264:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1266:
    PC := 1269;
    D.Invoke(D.Target(14),2);
    Exit;
  B1269:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1282;
    D.Invoke(D.Target(14),1);
    Exit;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Abs(v3);
    v5 := LongInt(Int64(v2) + (v4));
    if v5=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(15),7);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1302;
    D.Invoke(D.Target(15),4);
    Exit;
  B1302:
    begin D.Step(1266); goto B1266 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1308;
    D.Invoke(D.Target(14),3);
    Exit;
  B1308:
    PC := 1311;
    D.Invoke(D.Target(14),2);
    Exit;
  B1311:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B1313, B1320, B1328, B1336, B1339, B1344, B1348, B1350, B1355, B1356, B1360, B1368, B1369, B1376, B1378, B1379, B1385, B1390, B1391, B1393, B1396;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1313: goto B1313;
      1320: goto B1320;
      1328: goto B1328;
      1336: goto B1336;
      1339: goto B1339;
      1344: goto B1344;
      1348: goto B1348;
      1350: goto B1350;
      1355: goto B1355;
      1356: goto B1356;
      1360: goto B1360;
      1368: goto B1368;
      1369: goto B1369;
      1376: goto B1376;
      1378: goto B1378;
      1379: goto B1379;
      1385: goto B1385;
      1390: goto B1390;
      1391: goto B1391;
      1393: goto B1393;
      1396: goto B1396;
    else D.Trap('invalid continuation') end;
  B1313:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 1320;
    D.Enter(35,D.Frame^);
    Exit;
  B1320:
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1336;
    D.Enter(41,D.Frame^);
    Exit;
  B1336:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1348); goto B1348 end end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1355); goto B1355 end;
  B1355:
    D.ReturnFrame();
    Exit;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1368); goto B1368 end;
  B1368:
    D.ReturnFrame();
    Exit;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1376;
    D.Enter(30,D.Frame^);
    Exit;
  B1376:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1378); goto B1378 end;
  B1378:
    D.ReturnFrame();
    Exit;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1390); goto B1390 end;
  B1390:
    D.ReturnFrame();
    Exit;
  B1391:
    PC := 1393;
    D.Enter(36,D.Frame^);
    Exit;
  B1393:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1396); goto B1396 end;
  B1396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B1397, B1432;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1397: goto B1397;
      1432: goto B1432;
    else D.Trap('invalid continuation') end;
  B1397:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(14),4);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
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
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 1432;
    D.Enter(44,D.Frame^);
    Exit;
  B1432:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B1433;
  begin
    case PC of
      1433: goto B1433;
    else D.Trap('invalid continuation') end;
  B1433:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B1439;
  begin
    case PC of
      1439: goto B1439;
    else D.Trap('invalid continuation') end;
  B1439:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B1445;
  var v1: LongInt;
  begin
    case PC of
      1445: goto B1445;
    else D.Trap('invalid continuation') end;
  B1445:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(12),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B1452;
  var v1: LongInt;
  begin
    case PC of
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1452:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(13),9);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B1459;
  var v1: LongInt;
  begin
    case PC of
      1459: goto B1459;
    else D.Trap('invalid continuation') end;
  B1459:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B1466;
  begin
    case PC of
      1466: goto B1466;
    else D.Trap('invalid continuation') end;
  B1466:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 141;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B1472;
  begin
    case PC of
      1472: goto B1472;
    else D.Trap('invalid continuation') end;
  B1472:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 143;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B1478;
  begin
    case PC of
      1478: goto B1478;
    else D.Trap('invalid continuation') end;
  B1478:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 144;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B1484, B1493, B1501, B1505;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1484: goto B1484;
      1493: goto B1493;
      1501: goto B1501;
      1505: goto B1505;
    else D.Trap('invalid continuation') end;
  B1484:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1493;
    D.Invoke(D.Target(12),4);
    Exit;
  B1493:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.ExternalWord(D.Target(12),3);
    D.Words[D.Global(4)] := v1;
    begin D.Step(1505); goto B1505 end;
  B1505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B1506, B1514, B1522, B1526;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1506: goto B1506;
      1514: goto B1514;
      1522: goto B1522;
      1526: goto B1526;
    else D.Trap('invalid continuation') end;
  B1506:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1514;
    D.Invoke(D.Target(12),6);
    Exit;
  B1514:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.ExternalWord(D.Target(12),3);
    D.Words[D.Global(4)] := v1;
    begin D.Step(1526); goto B1526 end;
  B1526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B1527;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1527: goto B1527;
    else D.Trap('invalid continuation') end;
  B1527:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v5)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B1545, B1565, B1575, B1579, B1580, B1599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1545: goto B1545;
      1565: goto B1565;
      1575: goto B1575;
      1579: goto B1579;
      1580: goto B1580;
      1599: goto B1599;
    else D.Trap('invalid continuation') end;
  B1545:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 1;
    v5 := D.Check(D.Frame^+9);
    D.Store(v5);
    v6 := D.Token(0,56);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1565;
    D.Invoke(D.Target(9),1);
    Exit;
  B1565:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1575;
    D.Enter(55,D.Frame^);
    Exit;
  B1575:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1580); goto B1580 end else begin D.Step(1579); goto B1579 end;
  B1579:
    D.ReturnFrame();
    Exit;
  B1580:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1599;
    D.Invoke(D.Target(10),4);
    Exit;
  B1599:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B1602, B1620, B1650, B1666, B1670, B1691, B1708, B1722, B1736, B1756, B1772, B1792, B1810, B1828, B1844, B1858, B1909;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1602: goto B1602;
      1620: goto B1620;
      1650: goto B1650;
      1666: goto B1666;
      1670: goto B1670;
      1691: goto B1691;
      1708: goto B1708;
      1722: goto B1722;
      1736: goto B1736;
      1756: goto B1756;
      1772: goto B1772;
      1792: goto B1792;
      1810: goto B1810;
      1828: goto B1828;
      1844: goto B1844;
      1858: goto B1858;
      1909: goto B1909;
    else D.Trap('invalid continuation') end;
  B1602:
    D.Reserve(10);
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
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := -(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 1620;
    D.Invoke(D.Target(1),58);
    Exit;
  B1620:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := SarLongInt(v12,1 and 31);
    v14 := LongInt(Int64(v10) - (v13));
    D.Words[D.Check(D.Frame^+12)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(1670); goto B1670 end;
  B1666:
    D.Words[D.Check(D.Frame^+9)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1670); goto B1670 end;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1691;
    D.Invoke(D.Target(1),43);
    Exit;
  B1691:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1708;
    D.Invoke(D.Target(1),39);
    Exit;
  B1708:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1722;
    D.Invoke(D.Target(1),39);
    Exit;
  B1722:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1736;
    D.Invoke(D.Target(1),39);
    Exit;
  B1736:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 1756;
    D.Invoke(D.Target(1),39);
    Exit;
  B1756:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1772;
    D.Invoke(D.Target(1),39);
    Exit;
  B1772:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v7);
    PC := 1792;
    D.Invoke(D.Target(1),39);
    Exit;
  B1792:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1810;
    D.Invoke(D.Target(1),39);
    Exit;
  B1810:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1828;
    D.Invoke(D.Target(1),39);
    Exit;
  B1828:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1844;
    D.Invoke(D.Target(1),39);
    Exit;
  B1844:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1858;
    D.Invoke(D.Target(1),39);
    Exit;
  B1858:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Global(7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v11)+16)] := v12;
    v13 := D.Reserve(4);
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := LongInt(Int64(v15) + (13));
    D.Words[D.Check(Int64(v13)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Global(7)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := SarLongInt(v19,1 and 31);
    v21 := LongInt(Int64(v17) + (v20));
    D.Words[D.Check(Int64(v13)+2)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+3)] := v22;
    v23 := D.Words[D.Global(7)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := -(1);
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(2147483520);
    D.ResultWord(v26);
    PC := 1909;
    D.Invoke(D.Target(1),52);
    Exit;
  B1909:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B1912, B1933, B1938, B1942, B1953, B1966, B1971, B1977, B1980, B1991, B2004, B2021, B2026, B2029, B2040, B2053, B2058, B2063, B2066, B2077, B2090;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1912: goto B1912;
      1933: goto B1933;
      1938: goto B1938;
      1942: goto B1942;
      1953: goto B1953;
      1966: goto B1966;
      1971: goto B1971;
      1977: goto B1977;
      1980: goto B1980;
      1991: goto B1991;
      2004: goto B2004;
      2021: goto B2021;
      2026: goto B2026;
      2029: goto B2029;
      2040: goto B2040;
      2053: goto B2053;
      2058: goto B2058;
      2063: goto B2063;
      2066: goto B2066;
      2077: goto B2077;
      2090: goto B2090;
    else D.Trap('invalid continuation') end;
  B1912:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=0 then begin D.Step(1938); goto B1938 end else begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1942); goto B1942 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1953;
    D.Invoke(D.Target(1),39);
    Exit;
  B1953:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1966;
    D.Invoke(D.Target(1),39);
    Exit;
  B1966:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1980); goto B1980 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1991;
    D.Invoke(D.Target(1),39);
    Exit;
  B1991:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2004;
    D.Invoke(D.Target(1),39);
    Exit;
  B2004:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=0 then begin D.Step(2026); goto B2026 end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2029); goto B2029 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2040;
    D.Invoke(D.Target(1),39);
    Exit;
  B2040:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2053;
    D.Invoke(D.Target(1),39);
    Exit;
  B2053:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2066); goto B2066 end;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2077;
    D.Invoke(D.Target(1),39);
    Exit;
  B2077:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2090;
    D.Invoke(D.Target(1),39);
    Exit;
  B2090:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B2093, B2127, B2148, B2158, B2159, B2177, B2217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2093: goto B2093;
      2127: goto B2127;
      2148: goto B2148;
      2158: goto B2158;
      2159: goto B2159;
      2177: goto B2177;
      2217: goto B2217;
    else D.Trap('invalid continuation') end;
  B2093:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) + (13));
    D.ForwardWords(v7,v9,10);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v11);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 2127;
    D.Enter(59,D.Frame^);
    Exit;
  B2127:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (3));
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 2148;
    D.Invoke(D.Target(1),43);
    Exit;
  B2148:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2159); goto B2159 end else begin D.Step(2158); goto B2158 end;
  B2158:
    D.ReturnFrame();
    Exit;
  B2159:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(2147483520);
    D.ResultWord(v10);
    PC := 2177;
    D.Invoke(D.Target(1),58);
    Exit;
  B2177:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Global(6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := SarLongInt(v12,1 and 31);
    v14 := LongInt(Int64(v7) + (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Reserve(4);
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v15)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v15)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v15)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v15)+3)] := v19;
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := -(1);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(2147483520);
    D.ResultWord(v23);
    PC := 2217;
    D.Invoke(D.Target(1),52);
    Exit;
  B2217:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B2220, B2271, B2312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2220: goto B2220;
      2271: goto B2271;
      2312: goto B2312;
    else D.Trap('invalid continuation') end;
  B2220:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Reserve(4);
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Global(8)];
    v13 := D.Pool()+5;
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(2);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v14)+0)] := v17;
    D.RestoreValues(v14);
    D.ResultWord(0);
    PC := 2271;
    D.Invoke(D.Target(1),52);
    Exit;
  B2271:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+3)] := v9;
    v10 := D.Words[D.Global(8)];
    v11 := D.Pool()+6;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (v13));
    D.Words[D.Check(Int64(v12)+0)] := v14;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 2312;
    D.Invoke(D.Target(1),52);
    Exit;
  B2312:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B2318, B2336, B2344;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2318: goto B2318;
      2336: goto B2336;
      2344: goto B2344;
    else D.Trap('invalid continuation') end;
  B2318:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(5)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Global(5)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2336;
    D.Enter(59,D.Frame^);
    Exit;
  B2336:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 2344;
    D.Enter(61,D.Frame^);
    Exit;
  B2344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B2345, B2436, B2472, B2509, B2515, B2518, B2532, B2574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47: LongInt;
  begin
    case PC of
      2345: goto B2345;
      2436: goto B2436;
      2472: goto B2472;
      2509: goto B2509;
      2515: goto B2515;
      2518: goto B2518;
      2532: goto B2532;
      2574: goto B2574;
    else D.Trap('invalid continuation') end;
  B2345:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := D.Words[D.Global(6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v15) - (v16));
    D.Words[D.Check(D.Frame^+12)] := v17;
    v18 := D.Words[D.Check(D.Frame^+16)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := LongInt(Int64(v19) + (v20));
    v22 := LongInt(Int64(v21) + (2));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(D.Frame^+16)];
    v25 := LongInt(Int64(v24) + (13));
    D.ForwardWords(v23,v25,10);
    v26 := D.Words[D.Check(D.Frame^+16)];
    v27 := D.Words[D.Check(Int64(v26)+3)];
    v28 := SarLongInt(v27,1 and 31);
    D.Words[D.Check(Int64(v26)+1)] := v28;
    v29 := D.Words[D.Check(D.Frame^+16)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := LongInt(Int64(v30) - (v31));
    v33 := LongInt(Int64(v32) - (2));
    D.Words[D.Check(D.Frame^+13)] := v33;
    v34 := D.Words[D.Check(D.Frame^+16)];
    v35 := D.Words[D.Check(Int64(v34)+1)];
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := LongInt(Int64(v35) + (v36));
    D.Words[D.Check(D.Frame^+15)] := v37;
    v38 := D.Words[D.Check(D.Frame^+8)];
    v39 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v38)+2)] := v39;
    v40 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v40);
    v41 := D.Words[D.Check(D.Frame^+8)];
    v42 := D.Words[D.Check(D.Frame^+16)];
    v43 := D.Words[D.Check(Int64(v42)+2)];
    v44 := LongInt(Int64(v43) - (1));
    v45 := D.Words[D.Check(D.Frame^+16)];
    v46 := D.Words[D.Check(Int64(v45)+3)];
    v47 := LongInt(Int64(v46) - (1));
    D.ResultWord(v41);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v44);
    D.ResultWord(v47);
    PC := 2436;
    D.Invoke(D.Target(1),43);
    Exit;
  B2436:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Reserve(4);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v3)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v3)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 2472;
    D.Invoke(D.Target(1),47);
    Exit;
  B2472:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Reserve(4);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v3)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v3)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := LongInt(Int64(v13) + (2));
    v15 := D.Words[D.Check(D.Frame^+15)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 2509;
    D.Invoke(D.Target(1),47);
    Exit;
  B2509:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2518); goto B2518 end else begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2532;
    D.Invoke(D.Target(1),51);
    Exit;
  B2532:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Global(6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := SarLongInt(v14,1 and 31);
    v16 := D.Words[D.Global(6)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := LongInt(Int64(v15) - (v17));
    D.Words[D.Check(Int64(v5)+3)] := v18;
    v19 := D.Words[D.Global(6)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := -(1);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(2147483520);
    D.ResultWord(v22);
    PC := 2574;
    D.Invoke(D.Target(1),52);
    Exit;
  B2574:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B2577, B2615, B2649, B2688, B2712, B2746, B2782, B2822, B2852, B2904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      2577: goto B2577;
      2615: goto B2615;
      2649: goto B2649;
      2688: goto B2688;
      2712: goto B2712;
      2746: goto B2746;
      2782: goto B2782;
      2822: goto B2822;
      2852: goto B2852;
      2904: goto B2904;
    else D.Trap('invalid continuation') end;
  B2577:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v6)+15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (13));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 2615;
    D.Invoke(D.Target(1),39);
    Exit;
  B2615:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 2649;
    D.Invoke(D.Target(1),39);
    Exit;
  B2649:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v21) + (v23));
    v25 := LongInt(Int64(v24) - (2));
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v19);
    D.ResultWord(v25);
    PC := 2688;
    D.Invoke(D.Target(1),39);
    Exit;
  B2688:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 2712;
    D.Invoke(D.Target(1),39);
    Exit;
  B2712:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (2));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v20);
    PC := 2746;
    D.Invoke(D.Target(1),39);
    Exit;
  B2746:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (2));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (2));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 2782;
    D.Invoke(D.Target(1),39);
    Exit;
  B2782:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (2));
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := LongInt(Int64(v25) - (2));
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v20);
    D.ResultWord(v26);
    PC := 2822;
    D.Invoke(D.Target(1),39);
    Exit;
  B2822:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (2));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 2852;
    D.Invoke(D.Target(1),39);
    Exit;
  B2852:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    Inc(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (2));
    Dec(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (3));
    Dec(D.Words[D.Check(v9)],4);
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (13));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := LongInt(Int64(v21) - (1));
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(Int64(v25)+3)];
    v27 := LongInt(Int64(v24) + (v26));
    v28 := LongInt(Int64(v27) - (1));
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v22);
    D.ResultWord(v28);
    PC := 2904;
    D.Invoke(D.Target(1),43);
    Exit;
  B2904:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B2907, B2964, B2976, B2985, B2989, B2990, B2995, B3003, B3012, B3014, B3030, B3035, B3039, B3041, B3051, B3053;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2907: goto B2907;
      2964: goto B2964;
      2976: goto B2976;
      2985: goto B2985;
      2989: goto B2989;
      2990: goto B2990;
      2995: goto B2995;
      3003: goto B3003;
      3012: goto B3012;
      3014: goto B3014;
      3030: goto B3030;
      3035: goto B3035;
      3039: goto B3039;
      3041: goto B3041;
      3051: goto B3051;
      3053: goto B3053;
    else D.Trap('invalid continuation') end;
  B2907:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v15) + (v15));
    D.Words[D.Check(Int64(v14)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := LongInt(Int64(v18) + (13));
    D.ForwardWords(v17,v19,10);
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := SarLongInt(v21,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+12)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    v26 := D.Words[D.Check(D.Frame^+11)];
    v27 := LongInt(Int64(v25) + (v26));
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := LongInt(Int64(v27) - (v28));
    D.Words[D.Check(Int64(v23)+1)] := v29;
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := D.Words[D.Check(Int64(v30)+2)];
    D.Words[D.Check(Int64(v30)+3)] := v31;
    begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2976;
    D.Invoke(D.Target(15),2);
    Exit;
  B2976:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.ExternalWord(D.Target(15),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2985;
    D.Invoke(D.Target(1),24);
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2989); goto B2989 end;
  B2989:
    D.ReturnFrame();
    Exit;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2995); goto B2995 end;
  B2995:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2964); goto B2964 end else begin D.Step(3003); goto B3003 end;
  B3003:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.ExternalWord(D.Target(15),7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3012;
    D.Enter(37,D.Frame^);
    Exit;
  B3012:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2964); goto B2964 end else begin D.Step(3014); goto B3014 end;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := v3 xor (2);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := v6 and (2);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(3035); goto B3035 end else begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(3039); goto B3039 end;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(3039); goto B3039 end;
  B3039:
    PC := 3041;
    D.Enter(34,D.Frame^);
    Exit;
  B3041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3051;
    D.Invoke(D.Target(1),51);
    Exit;
  B3051:
    PC := 3053;
    D.Enter(33,D.Frame^);
    Exit;
  B3053:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B3054, B3058, B3070, B3079, B3083, B3084, B3089, B3097, B3107, B3130, B3134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3054: goto B3054;
      3058: goto B3058;
      3070: goto B3070;
      3079: goto B3079;
      3083: goto B3083;
      3084: goto B3084;
      3089: goto B3089;
      3097: goto B3097;
      3107: goto B3107;
      3130: goto B3130;
      3134: goto B3134;
    else D.Trap('invalid continuation') end;
  B3054:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3058); goto B3058 end;
  B3058:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3070;
    D.Invoke(D.Target(15),2);
    Exit;
  B3070:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.ExternalWord(D.Target(15),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3079;
    D.Invoke(D.Target(1),24);
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(3084); goto B3084 end else begin D.Step(3083); goto B3083 end;
  B3083:
    D.ReturnFrame();
    Exit;
  B3084:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(3058); goto B3058 end else begin D.Step(3089); goto B3089 end;
  B3089:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3058); goto B3058 end else begin D.Step(3097); goto B3097 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := v3 xor (2);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 3107;
    D.Enter(34,D.Frame^);
    Exit;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := v3 and (2);
    v5 := Ord(v4 <> 0);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3130;
    D.Enter(59,D.Frame^);
    Exit;
  B3130:
    D.Release(1);
    PC := 3134;
    D.Enter(33,D.Frame^);
    Exit;
  B3134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B3135, B3181;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3135: goto B3135;
      3181: goto B3181;
    else D.Trap('invalid continuation') end;
  B3135:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+16);
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v4)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v4)+3)] := v13;
    v14 := D.Words[D.Global(6)];
    v15 := D.Pool()+7;
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(2);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.RestoreValues(v16);
    D.ResultWord(0);
    PC := 3181;
    D.Invoke(D.Target(1),53);
    Exit;
  B3181:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B3187, B3214, B3218, B3232, B3260, B3270, B3277, B3288, B3316, B3327, B3345;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3187: goto B3187;
      3214: goto B3214;
      3218: goto B3218;
      3232: goto B3232;
      3260: goto B3260;
      3270: goto B3270;
      3277: goto B3277;
      3288: goto B3288;
      3316: goto B3316;
      3327: goto B3327;
      3345: goto B3345;
    else D.Trap('invalid continuation') end;
  B3187:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Check(Int64(v7)+16);
    D.ForwardWords(v6,v8,10);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=0 then begin D.Step(3288); goto B3288 end else begin D.Step(3214); goto B3214 end;
  B3214:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3218); goto B3218 end;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+30)];
    v3 := D.Words[D.Global(6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3232); goto B3232 end;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Pool()+8;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+26);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+32)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Check(v7);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Bytes[D.ByteIndex(v13,v11)];
    D.Words[D.Check(Int64(v5)+0)] := v14;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3260;
    D.Invoke(D.Target(1),57);
    Exit;
  B3260:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(3218); goto B3218 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3277;
    D.Invoke(D.Target(1),45);
    Exit;
  B3277:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+32);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(Int64(v4)+30);
    v6 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v5)],v6);
    D.ReturnFrame();
    Exit;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+32);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(6)];
    v4 := D.Pool()+9;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Check(Int64(v7)+26);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+32)];
    v11 := D.Check(v8);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Bytes[D.ByteIndex(v12,v10)];
    D.Words[D.Check(Int64(v6)+0)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3316;
    D.Invoke(D.Target(1),57);
    Exit;
  B3316:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := -(v4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3327;
    D.Invoke(D.Target(1),45);
    Exit;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+26);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+32)];
    v10 := D.Check(v7);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Bytes[D.ByteIndex(v11,v9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v12);
    PC := 3345;
    D.Enter(67,D.Frame^);
    Exit;
  B3345:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B3347, B3392, B3413, B3425, B3441, B3450, B3460, B3477, B3497, B3502, B3504;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3347: goto B3347;
      3392: goto B3392;
      3413: goto B3413;
      3425: goto B3425;
      3441: goto B3441;
      3450: goto B3450;
      3460: goto B3460;
      3477: goto B3477;
      3497: goto B3497;
      3502: goto B3502;
      3504: goto B3504;
    else D.Trap('invalid continuation') end;
  B3347:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Check(Int64(v6)+16);
    D.ForwardWords(v5,v7,10);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (4));
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(32);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    D.RestoreValues(v15);
    D.ResultWord(0);
    PC := 3392;
    D.Invoke(D.Target(1),34);
    Exit;
  B3392:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+30)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+31)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+32)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+29)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3413); goto B3413 end;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+10;
    v3 := D.Words[D.Check(Int64(v1)+28)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3425); goto B3425 end;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := D.Words[D.Check(Int64(v1)+27)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+28)];
    v6 := D.Words[D.Check(Int64(v4)+29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3441;
    D.Enter(28,D.Frame^);
    Exit;
  B3441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+29)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3450); goto B3450 end;
  B3450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+28);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    if v7=0 then begin D.Step(3504); goto B3504 end else begin D.Step(3460); goto B3460 end;
  B3460:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+30)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Check(Int64(v6)+28);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+31)];
    v10 := D.Check(v7);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Bytes[D.ByteIndex(v11,v9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v12);
    PC := 3477;
    D.Enter(67,D.Frame^);
    Exit;
  B3477:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+30)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+31);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+30)];
    v8 := D.Words[D.Global(6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+22)];
    v13 := Ord(v10 > v12);
    if v13=0 then begin D.Step(3441); goto B3441 end else begin D.Step(3497); goto B3497 end;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3502;
    D.Enter(68,D.Frame^);
    Exit;
  B3502:
    begin D.Step(3441); goto B3441 end;
  B3504:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B3505, B3566, B3572, B3576, B3599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      3505: goto B3505;
      3566: goto B3566;
      3572: goto B3572;
      3576: goto B3576;
      3599: goto B3599;
    else D.Trap('invalid continuation') end;
  B3505:
    D.Reserve(3);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+30)];
    v9 := LongInt(Int64(v5) + (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Check(Int64(v12)+16);
    D.ForwardWords(v10,v13,10);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+13)];
    v17 := LongInt(Int64(v16) + (2));
    D.Words[D.Check(D.Frame^+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+0)] := 0;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v19)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    D.Store(v22);
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Global(6)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v26) + (v28));
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := D.Words[D.Global(6)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(Int64(v31)+1)];
    v33 := LongInt(Int64(v30) + (v32));
    v34 := LongInt(Int64(v33) - (1));
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v29);
    D.ResultWord(v34);
    PC := 3566;
    D.Invoke(D.Target(1),43);
    Exit;
  B3566:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(3576); goto B3576 end else begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B3576:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v14);
    PC := 3599;
    D.Invoke(D.Target(1),39);
    Exit;
  B3599:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B3602, B3618, B3620, B3630, B3636, B3645, B3649, B3650, B3652, B3654, B3656, B3658, B3662, B3676, B3681, B3686, B3691, B3698, B3703, B3707, B3709, B3741, B3745, B3752, B3765, B3770, B3772, B3781, B3790, B3816, B3838, B3843, B3845, B3850, B3855, B3861, B3866, B3877, B3882, B3900, B3902, B3906, B3908;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3602: goto B3602;
      3618: goto B3618;
      3620: goto B3620;
      3630: goto B3630;
      3636: goto B3636;
      3645: goto B3645;
      3649: goto B3649;
      3650: goto B3650;
      3652: goto B3652;
      3654: goto B3654;
      3656: goto B3656;
      3658: goto B3658;
      3662: goto B3662;
      3676: goto B3676;
      3681: goto B3681;
      3686: goto B3686;
      3691: goto B3691;
      3698: goto B3698;
      3703: goto B3703;
      3707: goto B3707;
      3709: goto B3709;
      3741: goto B3741;
      3745: goto B3745;
      3752: goto B3752;
      3765: goto B3765;
      3770: goto B3770;
      3772: goto B3772;
      3781: goto B3781;
      3790: goto B3790;
      3816: goto B3816;
      3838: goto B3838;
      3843: goto B3843;
      3845: goto B3845;
      3850: goto B3850;
      3855: goto B3855;
      3861: goto B3861;
      3866: goto B3866;
      3877: goto B3877;
      3882: goto B3882;
      3900: goto B3900;
      3902: goto B3902;
      3906: goto B3906;
      3908: goto B3908;
    else D.Trap('invalid continuation') end;
  B3602:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(3)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+2)] := 0;
    PC := 3618;
    D.Enter(35,D.Frame^);
    Exit;
  B3618:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3620); goto B3620 end;
  B3620:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3650); goto B3650 end else begin D.Step(3630); goto B3630 end;
  B3630:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 3636;
    D.Invoke(D.Target(15),2);
    Exit;
  B3636:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.ExternalWord(D.Target(15),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3645;
    D.Invoke(D.Target(1),24);
    Exit;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(3620); goto B3620 end else begin D.Step(3649); goto B3649 end;
  B3649:
    D.ReturnFrame();
    Exit;
  B3650:
    PC := 3652;
    D.Enter(34,D.Frame^);
    Exit;
  B3652:
    PC := 3654;
    D.Enter(71,D.Frame^);
    Exit;
  B3654:
    PC := 3656;
    D.Enter(42,D.Frame^);
    Exit;
  B3656:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3652); goto B3652 end else begin D.Step(3658); goto B3658 end;
  B3658:
    D.Words[D.Check(D.Frame^+7)] := 1;
    PC := 3662;
    D.Enter(71,D.Frame^);
    Exit;
  B3662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.ExternalWord(D.Target(14),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := v3 and (1);
    if v4=0 then begin D.Step(3681); goto B3681 end else begin D.Step(3676); goto B3676 end;
  B3676:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(3877); goto B3877 end;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(11)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(3691); goto B3691 end else begin D.Step(3686); goto B3686 end;
  B3686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(3877); goto B3877 end;
  B3691:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3698); goto B3698 end;
  B3698:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 8);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3707); goto B3707 end end else begin D.Step(3703); goto B3703 end;
  B3703:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 131);
    D.ResultWord(v2);
    begin D.Step(3707); goto B3707 end;
  B3707:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3709); goto B3709 end;
  B3709:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+31);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Check(Int64(v3)+30);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(6)];
    v6 := D.Pool()+11;
    v7 := D.Reserve(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v7);
    v8 := D.Take();
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Check(Int64(v9)+26);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+31)];
    v13 := D.Check(v10);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Bytes[D.ByteIndex(v14,v12)];
    D.Words[D.Check(Int64(v8)+0)] := v15;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 3741;
    D.Invoke(D.Target(1),57);
    Exit;
  B3741:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3752); goto B3752 end;
  B3752:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+30)];
    v3 := D.Words[D.Global(6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+22)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3765); goto B3765 end;
  B3765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3770;
    D.Enter(68,D.Frame^);
    Exit;
  B3770:
    begin D.Step(3745); goto B3745 end;
  B3772:
    v1 := D.Words[D.Global(10)];
    v2 := v1 and (127);
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(3845); goto B3845 end else begin D.Step(3781); goto B3781 end;
  B3781:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+27)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(3845); goto B3845 end else begin D.Step(3790); goto B3790 end;
  B3790:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Global(10)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+30)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Check(Int64(v13)+26);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+31)];
    v17 := D.Check(v14);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Bytes[D.ByteIndex(v18,v16)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v19);
    PC := 3816;
    D.Enter(67,D.Frame^);
    Exit;
  B3816:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+30)] := v2;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Check(Int64(v4)+31);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+30)];
    v8 := D.Words[D.Global(6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+22)];
    v14 := Ord(v11 > v13);
    if v14=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3838); goto B3838 end;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3843;
    D.Enter(68,D.Frame^);
    Exit;
  B3843:
    begin D.Step(3866); goto B3866 end;
  B3845:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(3855); goto B3855 end else begin D.Step(3850); goto B3850 end;
  B3850:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(3877); goto B3877 end;
  B3855:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3861); goto B3861 end;
  B3861:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(3877); goto B3877 end;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(0);
    begin D.Step(3652); goto B3652 end;
  B3877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(3902); goto B3902 end else begin D.Step(3882); goto B3882 end;
  B3882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    v3 := D.Words[D.Check(Int64(v1)+29)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+26)];
    v6 := D.Words[D.Check(Int64(v4)+27)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3900;
    D.Enter(28,D.Frame^);
    Exit;
  B3900:
    begin D.Step(3906); goto B3906 end;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3906;
    D.Enter(69,D.Frame^);
    Exit;
  B3906:
    PC := 3908;
    D.Enter(33,D.Frame^);
    Exit;
  B3908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B3909, B3954, B3983, B4016, B4054, B4077, B4110, B4145, B4184, B4213, B4250, B4277, B4315, B4365;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      3909: goto B3909;
      3954: goto B3954;
      3983: goto B3983;
      4016: goto B4016;
      4054: goto B4054;
      4077: goto B4077;
      4110: goto B4110;
      4145: goto B4145;
      4184: goto B4184;
      4213: goto B4213;
      4250: goto B4250;
      4277: goto B4277;
      4315: goto B4315;
      4365: goto B4365;
    else D.Trap('invalid continuation') end;
  B3909:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (13));
    D.ForwardWords(v5,v7,10);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (12));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v10)+18)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Check(Int64(v13)+16);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.ResultWord(v20);
    PC := 3954;
    D.Invoke(D.Target(1),43);
    Exit;
  B3954:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 3983;
    D.Invoke(D.Target(1),39);
    Exit;
  B3983:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 4016;
    D.Invoke(D.Target(1),39);
    Exit;
  B4016:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v21) + (v23));
    v25 := LongInt(Int64(v24) - (2));
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v19);
    D.ResultWord(v25);
    PC := 4054;
    D.Invoke(D.Target(1),39);
    Exit;
  B4054:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 4077;
    D.Invoke(D.Target(1),39);
    Exit;
  B4077:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (2));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v20);
    PC := 4110;
    D.Invoke(D.Target(1),39);
    Exit;
  B4110:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (2));
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (2));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 4145;
    D.Invoke(D.Target(1),39);
    Exit;
  B4145:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (2));
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := LongInt(Int64(v25) - (2));
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v20);
    D.ResultWord(v26);
    PC := 4184;
    D.Invoke(D.Target(1),39);
    Exit;
  B4184:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (2));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 4213;
    D.Invoke(D.Target(1),39);
    Exit;
  B4213:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (3));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (3));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 4250;
    D.Invoke(D.Target(1),43);
    Exit;
  B4250:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) - (v7));
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Global(6)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := -(1);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 4277;
    D.Invoke(D.Target(1),58);
    Exit;
  B4277:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v5)+19)] := v6;
    v7 := D.Reserve(4);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Check(Int64(v9)+16);
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := v11;
    v12 := D.Words[D.Global(6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := LongInt(Int64(2) + (v13));
    D.Words[D.Check(Int64(v7)+3)] := v14;
    v15 := D.Words[D.Global(6)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(Int64(v16) + (4));
    v18 := -(1);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v18);
    PC := 4315;
    D.Invoke(D.Target(1),52);
    Exit;
  B4315:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(Int64(v3)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+14)];
    v10 := LongInt(Int64(v9) - (4));
    D.Words[D.Check(Int64(v7)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := LongInt(Int64(v14) + (2));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+15)];
    v19 := LongInt(Int64(v18) - (4));
    D.Words[D.Check(Int64(v16)+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Global(16)];
    v22 := D.Words[D.Global(13)];
    v23 := v21 xor (v22);
    D.Words[D.Check(Int64(v20)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v24);
    D.ResultWord(v25);
    PC := 4365;
    D.Enter(69,D.Frame^);
    Exit;
  B4365:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B4366;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      4366: goto B4366;
    else D.Trap('invalid continuation') end;
  B4366:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+30)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+32)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(Int64(v5)+26);
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+31)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Pool()+12;
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Check(Int64(v14)+28);
    v16 := LongInt(Int64(v15) + (1));
    v17 := -(1);
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := LongInt(Int64(v18) + (12));
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v21) + (v21));
    v23 := KronosDivide(v22,3,kdDiv);
    D.Words[D.Check(Int64(v19)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(D.Frame^+5)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := LongInt(Int64(v26) - (v28));
    D.Words[D.Check(Int64(v24)+0)] := v29;
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v30)+3)] := v31;
    v32 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v32)+1)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B4447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4447: goto B4447;
    else D.Trap('invalid continuation') end;
  B4447:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+3)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B4471, B4486, B4492, B4496;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      4471: goto B4471;
      4486: goto B4486;
      4492: goto B4492;
      4496: goto B4496;
    else D.Trap('invalid continuation') end;
  B4471:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(4492); goto B4492 end else begin D.Step(4486); goto B4486 end;
  B4486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4496); goto B4496 end;
  B4492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4496); goto B4496 end;
  B4496:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+18)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+20)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+11)] := 1;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v12) - (2));
    D.Words[D.Check(Int64(v11)+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+19)] := 0;
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v15)+21)] := 0;
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v16)+5)] := 0;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v17)+6)] := 0;
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := LongInt(Int64(v20) + (14));
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Check(Int64(v22)+18);
    D.ForwardWords(v21,v23,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B4553, B4565, B4575, B4582, B4587, B4589, B4590, B4673, B4679, B4684, B4688, B4697, B4704;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47: LongInt;
  begin
    case PC of
      4553: goto B4553;
      4565: goto B4565;
      4575: goto B4575;
      4582: goto B4582;
      4587: goto B4587;
      4589: goto B4589;
      4590: goto B4590;
      4673: goto B4673;
      4679: goto B4679;
      4684: goto B4684;
      4688: goto B4688;
      4697: goto B4697;
      4704: goto B4704;
    else D.Trap('invalid continuation') end;
  B4553:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(4575); goto B4575 end else begin D.Step(4565); goto B4565 end;
  B4565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v1)+5)] := v5;
    D.ReturnFrame();
    Exit;
  B4575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4587); goto B4587 end end else begin D.Step(4582); goto B4582 end;
  B4582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4590); goto B4590 end else begin D.Step(4589); goto B4589 end;
  B4589:
    D.ReturnFrame();
    Exit;
  B4590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (10));
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+20)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v7)+21)] := v8;
    v9 := D.Words[D.Global(5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (14));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Check(Int64(v13)+18);
    D.ForwardWords(v12,v14,4);
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+14)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(Int64(v15)+14)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v19) + (v19));
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(D.Frame^+5)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v22)+4)] := 0;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+10)];
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := LongInt(Int64(v24) + (v25));
    D.Words[D.Check(Int64(v23)+10)] := v26;
    v27 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v27)+6)] := 0;
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Words[D.Check(Int64(v28)+12)];
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := LongInt(Int64(v29) - (v30));
    D.Words[D.Check(Int64(v28)+12)] := v31;
    v32 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v32)+7)] := 0;
    v33 := D.Words[D.Global(5)];
    v34 := LongInt(Int64(v33) * (3));
    v35 := SarLongInt(v34,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v35;
    v36 := D.Words[D.Check(D.Frame^+6)];
    v37 := D.Words[D.Check(Int64(v36)+12)];
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+9)];
    v40 := LongInt(Int64(v37) * (v39));
    v41 := D.Words[D.Check(D.Frame^+6)];
    v42 := D.Words[D.Check(Int64(v41)+8)];
    if v42=0 then D.Trap('division by zero');
    v43 := KronosDivide(v40,v42,kdDiv);
    D.Words[D.Check(Int64(v36)+5)] := v43;
    v44 := D.Words[D.Check(D.Frame^+6)];
    v45 := D.Words[D.Check(Int64(v44)+5)];
    v46 := D.Words[D.Check(D.Frame^+5)];
    v47 := Ord(v45 < v46);
    if v47=0 then begin D.Step(4688); goto B4688 end else begin D.Step(4673); goto B4673 end;
  B4673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4684); goto B4684 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(4688); goto B4688 end;
  B4684:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(4704); goto B4704 end else begin D.Step(4697); goto B4697 end;
  B4697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    begin D.Step(4704); goto B4704 end;
  B4704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B4705, B4757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4705: goto B4705;
      4757: goto B4757;
    else D.Trap('invalid continuation') end;
  B4705:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (13));
    D.ForwardWords(v3,v5,10);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(15)];
    v9 := D.Words[D.Global(14)];
    v10 := v8 xor (v9);
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(32);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+0)] := -1431655766;
    D.Words[D.Check(Int64(v15)+1)] := 1431655765;
    D.RestoreValues(v15);
    D.ResultWord(1);
    PC := 4757;
    D.Invoke(D.Target(1),34);
    Exit;
  B4757:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B4760, B4803, B4844;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      4760: goto B4760;
      4803: goto B4803;
      4844: goto B4844;
    else D.Trap('invalid continuation') end;
  B4760:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (13));
    D.ForwardWords(v3,v5,10);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v21) + (v23));
    v25 := LongInt(Int64(v24) - (1));
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v19);
    D.ResultWord(v25);
    PC := 4803;
    D.Invoke(D.Target(1),43);
    Exit;
  B4803:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(14)];
    v5 := v3 xor (v4);
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(32);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+0)] := -1431655766;
    D.Words[D.Check(Int64(v10)+1)] := 1431655765;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 4844;
    D.Invoke(D.Target(1),34);
    Exit;
  B4844:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B4847, B4890, B4920, B4928, B4964, B4980, B4983, B4990, B5018, B5037, B5040, B5067, B5085;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      4847: goto B4847;
      4890: goto B4890;
      4920: goto B4920;
      4928: goto B4928;
      4964: goto B4964;
      4980: goto B4980;
      4983: goto B4983;
      4990: goto B4990;
      5018: goto B5018;
      5037: goto B5037;
      5040: goto B5040;
      5067: goto B5067;
      5085: goto B5085;
    else D.Trap('invalid continuation') end;
  B4847:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(D.Frame^+11)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    D.Words[D.Check(D.Frame^+12)] := v23;
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v24);
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(D.Frame^+11)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(0);
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(v27);
    D.ResultWord(v28);
    PC := 4890;
    D.Enter(59,D.Frame^);
    Exit;
  B4890:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) - (2));
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 4920;
    D.Invoke(D.Target(1),43);
    Exit;
  B4920:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(4983); goto B4983 end else begin D.Step(4928); goto B4928 end;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v1) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Global(8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v9) + (v15));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v19);
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.Words[D.Global(8)];
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(22);
    PC := 4964;
    D.Invoke(D.Target(1),56);
    Exit;
  B4964:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(23);
    PC := 4980;
    D.Invoke(D.Target(1),56);
    Exit;
  B4980:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(5040); goto B5040 end else begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 5018;
    D.Invoke(D.Target(1),39);
    Exit;
  B5018:
    D.Release(1);
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5037;
    D.Invoke(D.Target(1),39);
    Exit;
  B5037:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B5040:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 5067;
    D.Invoke(D.Target(1),39);
    Exit;
  B5067:
    D.Release(1);
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5085;
    D.Invoke(D.Target(1),39);
    Exit;
  B5085:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B5088, B5128, B5142, B5156, B5180, B5200, B5224, B5228, B5237, B5259, B5263, B5285, B5287, B5313, B5318, B5323, B5328, B5331, B5335, B5375, B5383, B5388, B5390, B5397, B5426, B5453, B5469, B5483, B5488, B5497, B5502, B5507, B5512, B5515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      5088: goto B5088;
      5128: goto B5128;
      5142: goto B5142;
      5156: goto B5156;
      5180: goto B5180;
      5200: goto B5200;
      5224: goto B5224;
      5228: goto B5228;
      5237: goto B5237;
      5259: goto B5259;
      5263: goto B5263;
      5285: goto B5285;
      5287: goto B5287;
      5313: goto B5313;
      5318: goto B5318;
      5323: goto B5323;
      5328: goto B5328;
      5331: goto B5331;
      5335: goto B5335;
      5375: goto B5375;
      5383: goto B5383;
      5388: goto B5388;
      5390: goto B5390;
      5397: goto B5397;
      5426: goto B5426;
      5453: goto B5453;
      5469: goto B5469;
      5483: goto B5483;
      5488: goto B5488;
      5497: goto B5497;
      5502: goto B5502;
      5507: goto B5507;
      5512: goto B5512;
      5515: goto B5515;
    else D.Trap('invalid continuation') end;
  B5088:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (13));
    D.ForwardWords(v5,v7,10);
    D.Words[D.Check(D.Frame^+8)] := 9;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v11);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 5128;
    D.Invoke(D.Target(1),43);
    Exit;
  B5128:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(5228); goto B5228 end else begin D.Step(5142); goto B5142 end;
  B5142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 5156;
    D.Invoke(D.Target(1),39);
    Exit;
  B5156:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 5180;
    D.Invoke(D.Target(1),39);
    Exit;
  B5180:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 5200;
    D.Invoke(D.Target(1),39);
    Exit;
  B5200:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 5224;
    D.Invoke(D.Target(1),39);
    Exit;
  B5224:
    D.Release(1);
    begin D.Step(5287); goto B5287 end;
  B5228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(5263); goto B5263 end else begin D.Step(5237); goto B5237 end;
  B5237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 5259;
    D.Invoke(D.Target(1),39);
    Exit;
  B5259:
    D.Release(1);
    begin D.Step(5287); goto B5287 end;
  B5263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 5285;
    D.Invoke(D.Target(1),39);
    Exit;
  B5285:
    D.Release(1);
    begin D.Step(5287); goto B5287 end;
  B5287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (10));
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := Ord(v13 < v15);
    if v16=0 then begin D.Step(5335); goto B5335 end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 5318;
    D.Enter(74,D.Frame^);
    Exit;
  B5318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    PC := 5323;
    D.Enter(74,D.Frame^);
    Exit;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 5328;
    D.Enter(74,D.Frame^);
    Exit;
  B5328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5331;
    D.Enter(74,D.Frame^);
    Exit;
  B5331:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],2);
    begin D.Step(5335); goto B5335 end;
  B5335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(14)];
    v5 := v3 xor (v4);
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (10));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(32);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v11)+0)] := -1431655766;
    D.Words[D.Check(Int64(v11)+1)] := 1431655765;
    D.RestoreValues(v11);
    D.ResultWord(1);
    PC := 5375;
    D.Invoke(D.Target(1),34);
    Exit;
  B5375:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5383); goto B5383 end;
  B5383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5388;
    D.Enter(79,D.Frame^);
    Exit;
  B5388:
    begin D.Step(5488); goto B5488 end;
  B5390:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5488); goto B5488 end else begin D.Step(5397); goto B5397 end;
  B5397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+19)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+20)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+19)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+21)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 5426;
    D.Enter(59,D.Frame^);
    Exit;
  B5426:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+16)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+15)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+21)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 5453;
    D.Enter(59,D.Frame^);
    Exit;
  B5453:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+19)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5469;
    D.Enter(61,D.Frame^);
    Exit;
  B5469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 5483;
    D.Enter(61,D.Frame^);
    Exit;
  B5483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5488;
    D.Enter(79,D.Frame^);
    Exit;
  B5488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(5515); goto B5515 end else begin D.Step(5497); goto B5497 end;
  B5497:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 5502;
    D.Enter(74,D.Frame^);
    Exit;
  B5502:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    PC := 5507;
    D.Enter(74,D.Frame^);
    Exit;
  B5507:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 5512;
    D.Enter(74,D.Frame^);
    Exit;
  B5512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5515;
    D.Enter(74,D.Frame^);
    Exit;
  B5515:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B5516, B5539, B5547, B5552, B5554, B5563, B5564, B5592, B5601, B5610, B5619, B5622, B5625, B5650, B5654, B5679, B5681, B5685;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      5516: goto B5516;
      5539: goto B5539;
      5547: goto B5547;
      5552: goto B5552;
      5554: goto B5554;
      5563: goto B5563;
      5564: goto B5564;
      5592: goto B5592;
      5601: goto B5601;
      5610: goto B5610;
      5619: goto B5619;
      5622: goto B5622;
      5625: goto B5625;
      5650: goto B5650;
      5654: goto B5654;
      5679: goto B5679;
      5681: goto B5681;
      5685: goto B5685;
    else D.Trap('invalid continuation') end;
  B5516:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := Ord(v10 > v12);
    if v13=0 then begin D.Step(5547); goto B5547 end else begin D.Step(5539); goto B5539 end;
  B5539:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(5554); goto B5554 end;
  B5547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5554); goto B5554 end else begin D.Step(5552); goto B5552 end;
  B5552:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5554); goto B5554 end;
  B5554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5564); goto B5564 end else begin D.Step(5563); goto B5563 end;
  B5563:
    D.ReturnFrame();
    Exit;
  B5564:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (10));
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v12,v13,4);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := Abs(v14);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := Ord(v15 < v17);
    if v18=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5592); goto B5592 end;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Abs(v2);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5601); goto B5601 end;
  B5601:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    begin D.Step(5610); goto B5610 end;
  B5610:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(5654); goto B5654 end else begin D.Step(5619); goto B5619 end;
  B5619:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 5622;
    D.Enter(74,D.Frame^);
    Exit;
  B5622:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5625;
    D.Enter(74,D.Frame^);
    Exit;
  B5625:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (13));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (13));
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5650;
    D.Invoke(D.Target(1),35);
    Exit;
  B5650:
    D.Release(2);
    begin D.Step(5681); goto B5681 end;
  B5654:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (13));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (13));
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5679;
    D.Invoke(D.Target(1),35);
    Exit;
  B5679:
    D.Release(2);
    begin D.Step(5681); goto B5681 end;
  B5681:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5685;
    D.Enter(78,D.Frame^);
    Exit;
  B5685:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B5689, B5715, B5716, B5721, B5727, B5732, B5738, B5744, B5752, B5760, B5765, B5780, B5787, B5793;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      5689: goto B5689;
      5715: goto B5715;
      5716: goto B5716;
      5721: goto B5721;
      5727: goto B5727;
      5732: goto B5732;
      5738: goto B5738;
      5744: goto B5744;
      5752: goto B5752;
      5760: goto B5760;
      5765: goto B5765;
      5780: goto B5780;
      5787: goto B5787;
      5793: goto B5793;
    else D.Trap('invalid continuation') end;
  B5689:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := Ord(v15 = v16);
    if v17=0 then begin D.Step(5716); goto B5716 end else begin D.Step(5715); goto B5715 end;
  B5715:
    D.ReturnFrame();
    Exit;
  B5716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5727); goto B5727 end else begin D.Step(5721); goto B5721 end;
  B5721:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(5744); goto B5744 end;
  B5727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5738); goto B5738 end else begin D.Step(5732); goto B5732 end;
  B5732:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5744); goto B5744 end;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(5744); goto B5744 end;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(5760); goto B5760 end else begin D.Step(5752); goto B5752 end;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(5760); goto B5760 end;
  B5760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5765;
    D.Enter(81,D.Frame^);
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 and (v7);
    if v8=0 then begin D.Step(5793); goto B5793 end else begin D.Step(5780); goto B5780 end;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(5793); goto B5793 end else begin D.Step(5787); goto B5787 end;
  B5787:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5793;
    D.Enter(82,D.Frame^);
    Exit;
  B5793:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B5794, B5812, B5815, B5817, B5841, B5854, B5858, B5860, B5871, B5876, B5879, B5887, B5889, B5913, B5917;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      5794: goto B5794;
      5812: goto B5812;
      5815: goto B5815;
      5817: goto B5817;
      5841: goto B5841;
      5854: goto B5854;
      5858: goto B5858;
      5860: goto B5860;
      5871: goto B5871;
      5876: goto B5876;
      5879: goto B5879;
      5887: goto B5887;
      5889: goto B5889;
      5913: goto B5913;
      5917: goto B5917;
    else D.Trap('invalid continuation') end;
  B5794:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v10 := v8 and (v9);
    if v10=0 then begin D.Step(5815); goto B5815 end else begin D.Step(5812); goto B5812 end;
  B5812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5815); goto B5815 end;
  B5815:
    PC := 5817;
    D.Enter(34,D.Frame^);
    Exit;
  B5817:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 5841;
    D.Enter(59,D.Frame^);
    Exit;
  B5841:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 5854;
    D.Enter(83,D.Frame^);
    Exit;
  B5854:
    D.ResultWord(20);
    PC := 5858;
    D.Enter(43,D.Frame^);
    Exit;
  B5858:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5871); goto B5871 end else begin D.Step(5860); goto B5860 end;
  B5860:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 5871;
    D.Enter(83,D.Frame^);
    Exit;
  B5871:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5876;
    D.Enter(38,D.Frame^);
    Exit;
  B5876:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5887); goto B5887 end end else begin D.Step(5879); goto B5879 end;
  B5879:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(5887); goto B5887 end;
  B5887:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5854); goto B5854 end else begin D.Step(5889); goto B5889 end;
  B5889:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 5913;
    D.Enter(59,D.Frame^);
    Exit;
  B5913:
    D.Release(1);
    PC := 5917;
    D.Enter(33,D.Frame^);
    Exit;
  B5917:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B5918, B5970, B5973, B5976, B5979, B5988, B5992, B5994, B5999, B6000, B6004, B6006, B6010, B6011, B6015, B6017, B6019, B6032, B6035, B6045, B6053, B6071, B6079, B6098, B6104, B6114, B6116, B6123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      5918: goto B5918;
      5970: goto B5970;
      5973: goto B5973;
      5976: goto B5976;
      5979: goto B5979;
      5988: goto B5988;
      5992: goto B5992;
      5994: goto B5994;
      5999: goto B5999;
      6000: goto B6000;
      6004: goto B6004;
      6006: goto B6006;
      6010: goto B6010;
      6011: goto B6011;
      6015: goto B6015;
      6017: goto B6017;
      6019: goto B6019;
      6032: goto B6032;
      6035: goto B6035;
      6045: goto B6045;
      6053: goto B6053;
      6071: goto B6071;
      6079: goto B6079;
      6098: goto B6098;
      6104: goto B6104;
      6114: goto B6114;
      6116: goto B6116;
      6123: goto B6123;
    else D.Trap('invalid continuation') end;
  B5918:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := Ord(v9 < v11);
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (14));
    D.ForwardWords(v13,v15,4);
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    D.Words[D.Check(Int64(v16)+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := D.Check(Int64(v19)+18);
    D.ForwardWords(v18,v20,4);
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := LongInt(Int64(v22) + (10));
    D.ForwardWords(v21,v23,4);
    v24 := D.Words[D.Check(D.Frame^+9)];
    if v24=0 then begin D.Step(5979); goto B5979 end else begin D.Step(5970); goto B5970 end;
  B5970:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 5973;
    D.Enter(74,D.Frame^);
    Exit;
  B5973:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 5976;
    D.Enter(74,D.Frame^);
    Exit;
  B5976:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 5979;
    D.Enter(74,D.Frame^);
    Exit;
  B5979:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(6123); goto B6123 end else begin D.Step(5988); goto B5988 end;
  B5988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5992;
    D.Enter(38,D.Frame^);
    Exit;
  B5992:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6000); goto B6000 end else begin D.Step(5994); goto B5994 end;
  B5994:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5999;
    D.Enter(85,D.Frame^);
    Exit;
  B5999:
    D.ReturnFrame();
    Exit;
  B6000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6004;
    D.Enter(38,D.Frame^);
    Exit;
  B6004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6011); goto B6011 end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6010;
    D.Enter(85,D.Frame^);
    Exit;
  B6010:
    D.ReturnFrame();
    Exit;
  B6011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6015;
    D.Enter(38,D.Frame^);
    Exit;
  B6015:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6123); goto B6123 end else begin D.Step(6017); goto B6017 end;
  B6017:
    PC := 6019;
    D.Enter(34,D.Frame^);
    Exit;
  B6019:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(15),8);
    D.ForwardWords(v1,v2,4);
    v3 := D.ExternalWord(D.Target(15),5);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6032;
    D.Invoke(D.Target(15),8);
    Exit;
  B6032:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(6045); goto B6045 end else begin D.Step(6035); goto B6035 end;
  B6035:
    v1 := D.ExternalWord(D.Target(15),7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(6053); goto B6053 end;
  B6045:
    v1 := D.ExternalWord(D.Target(15),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(6053); goto B6053 end;
  B6053:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v12 := v10 and (v11);
    if v12=0 then begin D.Step(6079); goto B6079 end else begin D.Step(6071); goto B6071 end;
  B6071:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(6079); goto B6079 end;
  B6079:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+12)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(Int64(v9) - (v11));
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v7,v12,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6098;
    D.Enter(83,D.Frame^);
    Exit;
  B6098:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 6104;
    D.Invoke(D.Target(15),2);
    Exit;
  B6104:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6032); goto B6032 end else begin D.Step(6114); goto B6114 end;
  B6114:
    PC := 6116;
    D.Enter(33,D.Frame^);
    Exit;
  B6116:
    v1 := D.ExternalWord(D.Target(15),5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6123;
    D.Invoke(D.Target(15),8);
    Exit;
  B6123:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B6124, B6165, B6171, B6172, B6210, B6216, B6217, B6228, B6234, B6236, B6237, B6248, B6254, B6256, B6257, B6289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      6124: goto B6124;
      6165: goto B6165;
      6171: goto B6171;
      6172: goto B6172;
      6210: goto B6210;
      6216: goto B6216;
      6217: goto B6217;
      6228: goto B6228;
      6234: goto B6234;
      6236: goto B6236;
      6237: goto B6237;
      6248: goto B6248;
      6254: goto B6254;
      6256: goto B6256;
      6257: goto B6257;
      6289: goto B6289;
    else D.Trap('invalid continuation') end;
  B6124:
    D.Reserve(5);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (3));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v4)+1)] := 10;
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (4));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.ResultWord(2);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 6165;
    D.Enter(86,D.Frame^);
    Exit;
  B6165:
    D.Release(3);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6172); goto B6172 end else begin D.Step(6171); goto B6171 end;
  B6171:
    D.ReturnFrame();
    Exit;
  B6172:
    v1 := D.Reserve(3);
    v2 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 9;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (4));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v15) - (4));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    D.ResultWord(2);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v19);
    D.ResultWord(v22);
    PC := 6210;
    D.Enter(86,D.Frame^);
    Exit;
  B6210:
    D.Release(3);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6217); goto B6217 end else begin D.Step(6216); goto B6216 end;
  B6216:
    D.ReturnFrame();
    Exit;
  B6217:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Pool()+13;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(v5);
    PC := 6228;
    D.Invoke(D.Target(1),27);
    Exit;
  B6228:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6237); goto B6237 end else begin D.Step(6234); goto B6234 end;
  B6234:
    PC := 6236;
    D.Enter(50,D.Frame^);
    Exit;
  B6236:
    D.ReturnFrame();
    Exit;
  B6237:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Pool()+16;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(v5);
    PC := 6248;
    D.Invoke(D.Target(1),27);
    Exit;
  B6248:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6257); goto B6257 end else begin D.Step(6254); goto B6254 end;
  B6254:
    PC := 6256;
    D.Enter(50,D.Frame^);
    Exit;
  B6256:
    D.ReturnFrame();
    Exit;
  B6257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(32);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 6289;
    D.Invoke(D.Target(1),34);
    Exit;
  B6289:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (8));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := v15 or (2);
    D.Words[D.Check(Int64(v12)+1)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B6328, B6334, B6338, B6340;
  var v1, v2: LongInt;
  begin
    case PC of
      6328: goto B6328;
      6334: goto B6334;
      6338: goto B6338;
      6340: goto B6340;
    else D.Trap('invalid continuation') end;
  B6328:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 6334;
    D.Enter(88,D.Frame^);
    Exit;
  B6334:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6340); goto B6340 end else begin D.Step(6338); goto B6338 end;
  B6338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6340;
    D.Enter(3,D.Frame^);
    Exit;
  B6340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B6341, B6358, B6365, B6367, B6368, B6392, B6417, B6419, B6441, B6448, B6453, B6457, B6464, B6465, B6499, B6516;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6341: goto B6341;
      6358: goto B6358;
      6365: goto B6365;
      6367: goto B6367;
      6368: goto B6368;
      6392: goto B6392;
      6417: goto B6417;
      6419: goto B6419;
      6441: goto B6441;
      6448: goto B6448;
      6453: goto B6453;
      6457: goto B6457;
      6464: goto B6464;
      6465: goto B6465;
      6499: goto B6499;
      6516: goto B6516;
    else D.Trap('invalid continuation') end;
  B6341:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(6365); goto B6365 end end else begin D.Step(6358); goto B6358 end;
  B6358:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 > v4);
    D.ResultWord(v5);
    begin D.Step(6365); goto B6365 end;
  B6365:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6368); goto B6368 end else begin D.Step(6367); goto B6367 end;
  B6367:
    D.ReturnFrame();
    Exit;
  B6368:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (13));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := LongInt(Int64(v5) - (v10));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=0 then begin D.Step(6419); goto B6419 end else begin D.Step(6392); goto B6392 end;
  B6392:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := LongInt(Int64(v8) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 6417;
    D.Invoke(D.Target(1),43);
    Exit;
  B6417:
    D.Release(1);
    begin D.Step(6419); goto B6419 end;
  B6419:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Global(6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := Ord(v6 <= v9);
    if v10=0 then begin D.Step(6516); goto B6516 end else begin D.Step(6441); goto B6441 end;
  B6441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(6453); goto B6453 end else begin D.Step(6448); goto B6448 end;
  B6448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(6457); goto B6457 end;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(6457); goto B6457 end;
  B6457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(6465); goto B6465 end else begin D.Step(6464); goto B6464 end;
  B6464:
    D.ReturnFrame();
    Exit;
  B6465:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 4;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Int64(v8) + (v8));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v12)+1)];
    v15 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(2147483520);
    D.ResultWord(v15);
    PC := 6499;
    D.Invoke(D.Target(1),52);
    Exit;
  B6499:
    D.Release(4);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Global(6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(6441); goto B6441 end else begin D.Step(6516); goto B6516 end;
  B6516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B6517, B6543, B6549, B6551, B6552, B6563, B6569, B6571, B6572, B6582, B6588, B6590, B6591, B6601, B6607, B6609, B6610, B6620, B6633, B6637, B6638, B6678, B6681, B6685, B6700, B6704, B6705, B6721;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      6517: goto B6517;
      6543: goto B6543;
      6549: goto B6549;
      6551: goto B6551;
      6552: goto B6552;
      6563: goto B6563;
      6569: goto B6569;
      6571: goto B6571;
      6572: goto B6572;
      6582: goto B6582;
      6588: goto B6588;
      6590: goto B6590;
      6591: goto B6591;
      6601: goto B6601;
      6607: goto B6607;
      6609: goto B6609;
      6610: goto B6610;
      6620: goto B6620;
      6633: goto B6633;
      6637: goto B6637;
      6638: goto B6638;
      6678: goto B6678;
      6681: goto B6681;
      6685: goto B6685;
      6700: goto B6700;
      6704: goto B6704;
      6705: goto B6705;
      6721: goto B6721;
    else D.Trap('invalid continuation') end;
  B6517:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Pool()+19;
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(9);
    D.ResultWord(v7);
    PC := 6543;
    D.Invoke(D.Target(1),28);
    Exit;
  B6543:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6552); goto B6552 end else begin D.Step(6549); goto B6549 end;
  B6549:
    PC := 6551;
    D.Enter(50,D.Frame^);
    Exit;
  B6551:
    D.ReturnFrame();
    Exit;
  B6552:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Pool()+22;
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    PC := 6563;
    D.Invoke(D.Target(1),28);
    Exit;
  B6563:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6572); goto B6572 end else begin D.Step(6569); goto B6569 end;
  B6569:
    PC := 6571;
    D.Enter(50,D.Frame^);
    Exit;
  B6571:
    D.ReturnFrame();
    Exit;
  B6572:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+25;
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 6582;
    D.Invoke(D.Target(1),28);
    Exit;
  B6582:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6591); goto B6591 end else begin D.Step(6588); goto B6588 end;
  B6588:
    PC := 6590;
    D.Enter(50,D.Frame^);
    Exit;
  B6590:
    D.ReturnFrame();
    Exit;
  B6591:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+26;
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 6601;
    D.Invoke(D.Target(1),28);
    Exit;
  B6601:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6610); goto B6610 end else begin D.Step(6607); goto B6607 end;
  B6607:
    PC := 6609;
    D.Enter(50,D.Frame^);
    Exit;
  B6609:
    D.ReturnFrame();
    Exit;
  B6610:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6685); goto B6685 end else begin D.Step(6620); goto B6620 end;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 6633;
    D.Enter(55,D.Frame^);
    Exit;
  B6633:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6638); goto B6638 end else begin D.Step(6637); goto B6637 end;
  B6637:
    D.ReturnFrame();
    Exit;
  B6638:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Global(6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Global(6)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+1)];
    if v20=0 then D.Trap('division by zero');
    v21 := KronosDivide(v18,v20,kdDiv);
    v22 := D.Words[D.Check(D.Frame^+13)];
    v23 := D.Words[D.Check(Int64(v22)+4)];
    v24 := LongInt(Int64(v23) + (2));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v21);
    D.ResultWord(v24);
    PC := 6678;
    D.Enter(75,D.Frame^);
    Exit;
  B6678:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6681;
    D.Enter(76,D.Frame^);
    Exit;
  B6681:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6685;
    D.Enter(80,D.Frame^);
    Exit;
  B6685:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 6700;
    D.Enter(57,D.Frame^);
    Exit;
  B6700:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6705); goto B6705 end else begin D.Step(6704); goto B6704 end;
  B6704:
    D.ReturnFrame();
    Exit;
  B6705:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 6721;
    D.Enter(89,D.Frame^);
    Exit;
  B6721:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B6724, B6737, B6740, B6750, B6756, B6760, B6770, B6776, B6780, B6789, B6802, B6803, B6817, B6824, B6840, B6844, B6849, B6864, B6868, B6893, B6895, B6900, B6904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6724: goto B6724;
      6737: goto B6737;
      6740: goto B6740;
      6750: goto B6750;
      6756: goto B6756;
      6760: goto B6760;
      6770: goto B6770;
      6776: goto B6776;
      6780: goto B6780;
      6789: goto B6789;
      6802: goto B6802;
      6803: goto B6803;
      6817: goto B6817;
      6824: goto B6824;
      6840: goto B6840;
      6844: goto B6844;
      6849: goto B6849;
      6864: goto B6864;
      6868: goto B6868;
      6893: goto B6893;
      6895: goto B6895;
      6900: goto B6900;
      6904: goto B6904;
    else D.Trap('invalid continuation') end;
  B6724:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6740); goto B6740 end else begin D.Step(6737); goto B6737 end;
  B6737:
    D.Trap('TRAP 135');
    Exit;
  B6740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+27;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    PC := 6750;
    D.Invoke(D.Target(1),28);
    Exit;
  B6750:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6760); goto B6760 end else begin D.Step(6756); goto B6756 end;
  B6756:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B6760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+30;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 6770;
    D.Invoke(D.Target(1),28);
    Exit;
  B6770:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6780); goto B6780 end else begin D.Step(6776); goto B6776 end;
  B6776:
    v1 := D.ExternalWord(D.Target(1),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B6780:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 6789;
    D.Invoke(D.Target(1),32);
    Exit;
  B6789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6803); goto B6803 end else begin D.Step(6802); goto B6802 end;
  B6802:
    D.ReturnFrame();
    Exit;
  B6803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) * (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 6817;
    D.Invoke(D.Target(1),45);
    Exit;
  B6817:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(6844); goto B6844 end else begin D.Step(6824); goto B6824 end;
  B6824:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 6840;
    D.Enter(89,D.Frame^);
    Exit;
  B6840:
    D.Release(2);
    begin D.Step(6895); goto B6895 end;
  B6844:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6868); goto B6868 end else begin D.Step(6849); goto B6849 end;
  B6849:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 6864;
    D.Enter(89,D.Frame^);
    Exit;
  B6864:
    D.Release(2);
    begin D.Step(6895); goto B6895 end;
  B6868:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    PC := 6893;
    D.Enter(89,D.Frame^);
    Exit;
  B6893:
    D.Release(2);
    begin D.Step(6895); goto B6895 end;
  B6895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6900;
    D.Invoke(D.Target(1),32);
    Exit;
  B6900:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6904;
    D.Invoke(D.Target(1),21);
    Exit;
  B6904:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B6905, B6942, B6952, B6961, B6966, B6974, B6980, B6983, B7000, B7022, B7065, B7073, B7117, B7137, B7156, B7173, B7175, B7196, B7197, B7203, B7224, B7270, B7273, B7294, B7340, B7342;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      6905: goto B6905;
      6942: goto B6942;
      6952: goto B6952;
      6961: goto B6961;
      6966: goto B6966;
      6974: goto B6974;
      6980: goto B6980;
      6983: goto B6983;
      7000: goto B7000;
      7022: goto B7022;
      7065: goto B7065;
      7073: goto B7073;
      7117: goto B7117;
      7137: goto B7137;
      7156: goto B7156;
      7173: goto B7173;
      7175: goto B7175;
      7196: goto B7196;
      7197: goto B7197;
      7203: goto B7203;
      7224: goto B7224;
      7270: goto B7270;
      7273: goto B7273;
      7294: goto B7294;
      7340: goto B7340;
      7342: goto B7342;
    else D.Trap('invalid continuation') end;
  B6905:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (13));
    D.ForwardWords(v5,v7,10);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Int64(v10) * (v12));
    v14 := LongInt(Int64(v9) - (v13));
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+8)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := Ord(v18=0);
    if v19=0 then begin D.Step(6952); goto B6952 end else begin D.Step(6942); goto B6942 end;
  B6942:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(6983); goto B6983 end;
  B6952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+102)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6966); goto B6966 end else begin D.Step(6961); goto B6961 end;
  B6961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(6983); goto B6983 end;
  B6966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+104)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(6980); goto B6980 end else begin D.Step(6974); goto B6974 end;
  B6974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(6983); goto B6983 end;
  B6980:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(6983); goto B6983 end;
  B6983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 7000;
    D.Enter(59,D.Frame^);
    Exit;
  B7000:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Global(5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (3));
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 7022;
    D.Invoke(D.Target(1),43);
    Exit;
  B7022:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := SarLongInt(v9,1 and 31);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v11) + (2));
    D.Words[D.Check(Int64(v5)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := LongInt(Int64(v14) + (5));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v15)+1)];
    v18 := -(1);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(2147483520);
    D.ResultWord(v18);
    PC := 7065;
    D.Invoke(D.Target(1),52);
    Exit;
  B7065:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7073); goto B7073 end;
  B7073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Reserve(4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Global(6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := SarLongInt(v7,1 and 31);
    D.Words[D.Check(Int64(v3)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v9) + (2));
    D.Words[D.Check(Int64(v3)+3)] := v10;
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := LongInt(Int64(v12) + (5));
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>31) then D.Trap('range');
    v15 := LongInt(Int64(v14) + (v14));
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(Int64(v16)+1)];
    v19 := -(1);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(2147483520);
    D.ResultWord(v19);
    PC := 7117;
    D.Invoke(D.Target(1),52);
    Exit;
  B7117:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7137); goto B7137 end;
  B7137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Bytes[D.ByteIndex(v8,v6)];
    v10 := Ord(v9 = 94);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(7173); goto B7173 end end else begin D.Step(7156); goto B7156 end;
  B7156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Bytes[D.ByteIndex(v8,v6)];
    v10 := Ord(v9 = 126);
    D.ResultWord(v10);
    begin D.Step(7173); goto B7173 end;
  B7173:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7175); goto B7175 end;
  B7175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Bytes[D.ByteIndex(v9,v7)];
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(7197); goto B7197 end else begin D.Step(7196); goto B7196 end;
  B7196:
    D.ReturnFrame();
    Exit;
  B7197:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 31);
    if v2=0 then begin D.Step(7273); goto B7273 end else begin D.Step(7203); goto B7203 end;
  B7203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+31;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7224;
    D.Invoke(D.Target(1),58);
    Exit;
  B7224:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) - (v7));
    v9 := LongInt(Int64(v8) - (4));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Reserve(4);
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v11)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := LongInt(Int64(v15) + (2));
    D.Words[D.Check(Int64(v11)+3)] := v16;
    v17 := D.Words[D.Global(6)];
    v18 := D.Pool()+32;
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(2);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v19)+0)] := v20;
    D.RestoreValues(v19);
    D.ResultWord(0);
    PC := 7270;
    D.Invoke(D.Target(1),52);
    Exit;
  B7270:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B7273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+33;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7294;
    D.Invoke(D.Target(1),58);
    Exit;
  B7294:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v4) - (v7));
    v9 := LongInt(Int64(v8) - (4));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Reserve(4);
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v11)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := LongInt(Int64(v15) + (2));
    D.Words[D.Check(Int64(v11)+3)] := v16;
    v17 := D.Words[D.Global(6)];
    v18 := D.Pool()+34;
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(3);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v19)+0)] := v20;
    D.RestoreValues(v19);
    D.ResultWord(0);
    PC := 7340;
    D.Invoke(D.Target(1),52);
    Exit;
  B7340:
    D.Release(5);
    begin D.Step(7342); goto B7342 end;
  B7342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B7343, B7352, B7364, B7369, B7378, B7383, B7387;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7343: goto B7343;
      7352: goto B7352;
      7364: goto B7364;
      7369: goto B7369;
      7378: goto B7378;
      7383: goto B7383;
      7387: goto B7387;
    else D.Trap('invalid continuation') end;
  B7343:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 7352;
    D.Invoke(D.Target(1),32);
    Exit;
  B7352:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+103)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7378); goto B7378 end else begin D.Step(7364); goto B7364 end;
  B7364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7369;
    D.Enter(91,D.Frame^);
    Exit;
  B7369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7364); goto B7364 end else begin D.Step(7378); goto B7378 end;
  B7378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 7383;
    D.Invoke(D.Target(1),32);
    Exit;
  B7383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7387;
    D.Invoke(D.Target(1),21);
    Exit;
  B7387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B7388, B7415, B7419, B7420, B7425, B7429, B7431, B7462, B7472, B7477, B7516, B7557, B7563, B7631, B7633, B7644, B7651, B7662, B7668, B7680, B7689, B7698, B7708, B7713, B7716, B7739, B7741, B7746, B7748, B7751;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      7388: goto B7388;
      7415: goto B7415;
      7419: goto B7419;
      7420: goto B7420;
      7425: goto B7425;
      7429: goto B7429;
      7431: goto B7431;
      7462: goto B7462;
      7472: goto B7472;
      7477: goto B7477;
      7516: goto B7516;
      7557: goto B7557;
      7563: goto B7563;
      7631: goto B7631;
      7633: goto B7633;
      7644: goto B7644;
      7651: goto B7651;
      7662: goto B7662;
      7668: goto B7668;
      7680: goto B7680;
      7689: goto B7689;
      7698: goto B7698;
      7708: goto B7708;
      7713: goto B7713;
      7716: goto B7716;
      7739: goto B7739;
      7741: goto B7741;
      7746: goto B7746;
      7748: goto B7748;
      7751: goto B7751;
    else D.Trap('invalid continuation') end;
  B7388:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 7415;
    D.Enter(57,D.Frame^);
    Exit;
  B7415:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7420); goto B7420 end else begin D.Step(7419); goto B7419 end;
  B7419:
    D.ReturnFrame();
    Exit;
  B7420:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7429); goto B7429 end else begin D.Step(7425); goto B7425 end;
  B7425:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(7431); goto B7431 end;
  B7429:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(7431); goto B7431 end;
  B7431:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+69);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>31) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v11)+1)];
    v14 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(2147483520);
    D.ResultWord(v14);
    PC := 7462;
    D.Invoke(D.Target(1),58);
    Exit;
  B7462:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+103)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(7477); goto B7477 end else begin D.Step(7472); goto B7472 end;
  B7472:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v1)+103)] := v2;
    begin D.Step(7477); goto B7477 end;
  B7477:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (2));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v11) + (5));
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    if (v14<0) or (v14>31) then D.Trap('range');
    v15 := LongInt(Int64(v14) + (v14));
    v16 := LongInt(Int64(v12) + (v15));
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Bytes[D.ByteIndex(v19,v17)];
    D.Words[D.Check(D.Frame^+10)] := v20;
    v21 := Ord(v20 = 126);
    if v21=0 then begin D.Step(7557); goto B7557 end else begin D.Step(7516); goto B7516 end;
  B7516:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+101)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 and not (v4);
    D.Words[D.Check(Int64(v1)+101)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+12)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    D.Bytes[D.ByteIndex(v13,v11)] := Byte(0);
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v14) + (5));
    v16 := D.Words[D.Check(D.Frame^+12)];
    if (v16<0) or (v16>31) then D.Trap('range');
    v17 := LongInt(Int64(v16) + (v16));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := LongInt(Int64(v19) + (2));
    v21 := D.Check(v18);
    if (v20<0) or (v20>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v22,v20)] := Byte(v23);
    begin D.Step(7633); goto B7633 end;
  B7557:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 94);
    if v2=0 then begin D.Step(7633); goto B7633 end else begin D.Step(7563); goto B7563 end;
  B7563:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+101)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+101)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+12)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    D.Bytes[D.ByteIndex(v13,v11)] := Byte(0);
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v14) + (5));
    v16 := D.Words[D.Check(D.Frame^+12)];
    if (v16<0) or (v16>31) then D.Trap('range');
    v17 := LongInt(Int64(v16) + (v16));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := LongInt(Int64(v19) + (2));
    v21 := D.Check(v18);
    if (v20<0) or (v20>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v22,v20)] := Byte(v23);
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := LongInt(Int64(v24) + (5));
    v26 := D.Words[D.Check(D.Frame^+12)];
    if (v26<0) or (v26>31) then D.Trap('range');
    v27 := LongInt(Int64(v26) + (v26));
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Check(D.Frame^+11)];
    v30 := D.Check(v28);
    if (v29<0) or (v29>D.Words[D.Check(v30+1)]) then D.Trap('dynamic array range');
    v31 := D.Words[v30];
    D.ResultWord(v31);
    D.ResultWord(v29);
    D.SaveValues();
    v32 := D.Words[D.Check(D.Frame^+13)];
    v33 := LongInt(Int64(v32) + (5));
    v34 := D.Words[D.Check(D.Frame^+12)];
    if (v34<0) or (v34>31) then D.Trap('range');
    v35 := LongInt(Int64(v34) + (v34));
    v36 := LongInt(Int64(v33) + (v35));
    v37 := D.Words[D.Check(D.Frame^+11)];
    v38 := D.Check(v36);
    if (v37<0) or (v37>D.Words[D.Check(v38+1)]) then D.Trap('dynamic array range');
    v39 := D.Words[v38];
    v40 := D.Bytes[D.ByteIndex(v39,v37)];
    D.ResultWord(v40);
    PC := 7631;
    D.Invoke(D.Target(17),3);
    Exit;
  B7631:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(7633); goto B7633 end;
  B7633:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+103)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7698); goto B7698 end else begin D.Step(7644); goto B7644 end;
  B7644:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+103)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(7668); goto B7668 end else begin D.Step(7651); goto B7651 end;
  B7651:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+69);
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(7668); goto B7668 end else begin D.Step(7662); goto B7662 end;
  B7662:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+103)] := v3;
    begin D.Step(7668); goto B7668 end;
  B7668:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(Int64(v2)+69);
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v1 < v5);
    if v6=0 then begin D.Step(7689); goto B7689 end else begin D.Step(7680); goto B7680 end;
  B7680:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+69);
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(7689); goto B7689 end;
  B7689:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7644); goto B7644 end else begin D.Step(7698); goto B7698 end;
  B7698:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7708;
    D.Invoke(D.Target(1),13);
    Exit;
  B7708:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    PC := 7713;
    D.Invoke(D.Target(1),6);
    Exit;
  B7713:
    PC := 7716;
    D.Invoke(D.Target(19),64);
    Exit;
  B7716:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+103)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Global(5)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v13);
    PC := 7739;
    D.Invoke(D.Target(1),9);
    Exit;
  B7739:
    PC := 7741;
    D.Enter(34,D.Frame^);
    Exit;
  B7741:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7746;
    D.Enter(92,D.Frame^);
    Exit;
  B7746:
    PC := 7748;
    D.Enter(33,D.Frame^);
    Exit;
  B7748:
    PC := 7751;
    D.Invoke(D.Target(19),64);
    Exit;
  B7751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B7752, B7787, B7827, B7839;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7752: goto B7752;
      7787: goto B7787;
      7827: goto B7827;
      7839: goto B7839;
    else D.Trap('invalid continuation') end;
  B7752:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+103)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := -(2);
    D.Words[D.Check(Int64(v5)+102)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+104)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+101)] := v9;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(7787); goto B7787 end;
  B7787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+69);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(7787); goto B7787 end else begin D.Step(7827); goto B7827 end;
  B7827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+35;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7839;
    D.Enter(93,D.Frame^);
    Exit;
  B7839:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B7842;
  var v1, v2: LongInt;
  begin
    case PC of
      7842: goto B7842;
    else D.Trap('invalid continuation') end;
  B7842:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B7847;
  begin
    case PC of
      7847: goto B7847;
    else D.Trap('invalid continuation') end;
  B7847:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B7849, B7862, B7891;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7849: goto B7849;
      7862: goto B7862;
      7891: goto B7891;
    else D.Trap('invalid continuation') end;
  B7849:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+37;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 7862;
    D.Invoke(D.Target(1),28);
    Exit;
  B7862:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (4));
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(31);
    PC := 7891;
    D.Enter(58,D.Frame^);
    Exit;
  B7891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B7892, B7907, B7913, B7915, B7916, B7956, B7979;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      7892: goto B7892;
      7907: goto B7907;
      7913: goto B7913;
      7915: goto B7915;
      7916: goto B7916;
      7956: goto B7956;
      7979: goto B7979;
    else D.Trap('invalid continuation') end;
  B7892:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+38;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 7907;
    D.Invoke(D.Target(1),28);
    Exit;
  B7907:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7916); goto B7916 end else begin D.Step(7913); goto B7913 end;
  B7913:
    PC := 7915;
    D.Enter(50,D.Frame^);
    Exit;
  B7915:
    D.ReturnFrame();
    Exit;
  B7916:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v9)+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v12) + (13));
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v19);
    PC := 7956;
    D.Invoke(D.Target(1),43);
    Exit;
  B7956:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 7979;
    D.Invoke(D.Target(1),44);
    Exit;
  B7979:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B7982, B7997, B8003, B8005, B8006, B8041;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      7982: goto B7982;
      7997: goto B7997;
      8003: goto B8003;
      8005: goto B8005;
      8006: goto B8006;
      8041: goto B8041;
    else D.Trap('invalid continuation') end;
  B7982:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+39;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 7997;
    D.Invoke(D.Target(1),28);
    Exit;
  B7997:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8006); goto B8006 end else begin D.Step(8003); goto B8003 end;
  B8003:
    PC := 8005;
    D.Enter(50,D.Frame^);
    Exit;
  B8005:
    D.ReturnFrame();
    Exit;
  B8006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := v11 and (2);
    v13 := Ord(v12 <> 0);
    v14 := D.Words[D.Check(D.Frame^+9)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := LongInt(Int64(v14) + (4));
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(31);
    PC := 8041;
    D.Enter(63,D.Frame^);
    Exit;
  B8041:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B8042, B8057, B8063, B8065, B8066, B8102;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      8042: goto B8042;
      8057: goto B8057;
      8063: goto B8063;
      8065: goto B8065;
      8066: goto B8066;
      8102: goto B8102;
    else D.Trap('invalid continuation') end;
  B8042:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+40;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 8057;
    D.Invoke(D.Target(1),28);
    Exit;
  B8057:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8066); goto B8066 end else begin D.Step(8063); goto B8063 end;
  B8063:
    PC := 8065;
    D.Enter(50,D.Frame^);
    Exit;
  B8065:
    D.ReturnFrame();
    Exit;
  B8066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := v11 and (2);
    v13 := Ord(v12 <> 0);
    v14 := D.Words[D.Global(15)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := LongInt(Int64(v15) + (4));
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(31);
    PC := 8102;
    D.Enter(60,D.Frame^);
    Exit;
  B8102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B8103, B8118, B8124, B8126, B8127, B8153, B8162, B8163, B8172;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8103: goto B8103;
      8118: goto B8118;
      8124: goto B8124;
      8126: goto B8126;
      8127: goto B8127;
      8153: goto B8153;
      8162: goto B8162;
      8163: goto B8163;
      8172: goto B8172;
    else D.Trap('invalid continuation') end;
  B8103:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+41;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 8118;
    D.Invoke(D.Target(1),28);
    Exit;
  B8118:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8127); goto B8127 end else begin D.Step(8124); goto B8124 end;
  B8124:
    PC := 8126;
    D.Enter(50,D.Frame^);
    Exit;
  B8126:
    D.ReturnFrame();
    Exit;
  B8127:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := v10 and (2);
    if v11=0 then begin D.Step(8163); goto B8163 end else begin D.Step(8153); goto B8153 end;
  B8153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Pool()+42;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8162;
    D.Enter(60,D.Frame^);
    Exit;
  B8162:
    D.ReturnFrame();
    Exit;
  B8163:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8172;
    D.Enter(60,D.Frame^);
    Exit;
  B8172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B8173, B8188, B8194, B8196, B8197, B8227, B8240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8173: goto B8173;
      8188: goto B8188;
      8194: goto B8194;
      8196: goto B8196;
      8197: goto B8197;
      8227: goto B8227;
      8240: goto B8240;
    else D.Trap('invalid continuation') end;
  B8173:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+44;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 8188;
    D.Invoke(D.Target(1),28);
    Exit;
  B8188:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8197); goto B8197 end else begin D.Step(8194); goto B8194 end;
  B8194:
    PC := 8196;
    D.Enter(50,D.Frame^);
    Exit;
  B8196:
    D.ReturnFrame();
    Exit;
  B8197:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (4));
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(31);
    PC := 8227;
    D.Enter(60,D.Frame^);
    Exit;
  B8227:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(15);
    PC := 8240;
    D.Enter(61,D.Frame^);
    Exit;
  B8240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B8241, B8267, B8286, B8306, B8309, B8328, B8348;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8241: goto B8241;
      8267: goto B8267;
      8286: goto B8286;
      8306: goto B8306;
      8309: goto B8309;
      8328: goto B8328;
      8348: goto B8348;
    else D.Trap('invalid continuation') end;
  B8241:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord(v10 = 2);
    if v11=0 then begin D.Step(8309); goto B8309 end else begin D.Step(8267); goto B8267 end;
  B8267:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v8);
    PC := 8286;
    D.Invoke(D.Target(1),39);
    Exit;
  B8286:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 8306;
    D.Invoke(D.Target(1),39);
    Exit;
  B8306:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8309:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 8328;
    D.Invoke(D.Target(1),39);
    Exit;
  B8328:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 8348;
    D.Invoke(D.Target(1),39);
    Exit;
  B8348:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B8351, B8365, B8368, B8372, B8376, B8380, B8384, B8388, B8392, B8396, B8400, B8404, B8408, B8412, B8416, B8420, B8424, B8425;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8351: goto B8351;
      8365: goto B8365;
      8368: goto B8368;
      8372: goto B8372;
      8376: goto B8376;
      8380: goto B8380;
      8384: goto B8384;
      8388: goto B8388;
      8392: goto B8392;
      8396: goto B8396;
      8400: goto B8400;
      8404: goto B8404;
      8408: goto B8408;
      8412: goto B8412;
      8416: goto B8416;
      8420: goto B8420;
      8424: goto B8424;
      8425: goto B8425;
    else D.Trap('invalid continuation') end;
  B8351:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+45;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=16));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(8424); goto B8424 end else begin D.Step(8365); goto B8365 end;
  B8365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8368:
    v1 := D.Token(0,98);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8372:
    v1 := D.Token(0,97);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8376:
    v1 := D.Token(0,101);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8380:
    v1 := D.Token(0,99);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8384:
    v1 := D.Token(0,100);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8388:
    v1 := D.Token(0,102);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8392:
    v1 := D.Token(0,103);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8396:
    v1 := D.Token(1,4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8400:
    v1 := D.Token(1,4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8404:
    v1 := D.Token(1,4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8408:
    v1 := D.Token(0,101);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8412:
    v1 := D.Token(1,4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8416:
    v1 := D.Token(1,4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8420:
    v1 := D.Token(1,4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8424:
    v1 := D.Argument();
    begin D.Step(8425); goto B8425 end;
  B8425:
    v1 := D.Token(0,96);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B8429, B8444, B8448, B8449, B8468, B8476, B8480, B8488, B8492, B8500, B8504, B8530, B8534, B8540, B8547, B8548, B8559, B8563, B8570, B8571, B8581, B8584, B8594, B8600, B8606, B8607, B8613, B8619, B8620, B8625, B8626, B8639, B8645, B8646, B8651, B8652;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8429: goto B8429;
      8444: goto B8444;
      8448: goto B8448;
      8449: goto B8449;
      8468: goto B8468;
      8476: goto B8476;
      8480: goto B8480;
      8488: goto B8488;
      8492: goto B8492;
      8500: goto B8500;
      8504: goto B8504;
      8530: goto B8530;
      8534: goto B8534;
      8540: goto B8540;
      8547: goto B8547;
      8548: goto B8548;
      8559: goto B8559;
      8563: goto B8563;
      8570: goto B8570;
      8571: goto B8571;
      8581: goto B8581;
      8584: goto B8584;
      8594: goto B8594;
      8600: goto B8600;
      8606: goto B8606;
      8607: goto B8607;
      8613: goto B8613;
      8619: goto B8619;
      8620: goto B8620;
      8625: goto B8625;
      8626: goto B8626;
      8639: goto B8639;
      8645: goto B8645;
      8646: goto B8646;
      8651: goto B8651;
      8652: goto B8652;
    else D.Trap('invalid continuation') end;
  B8429:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+64;
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(105);
    PC := 8444;
    D.Enter(54,D.Frame^);
    Exit;
  B8444:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8449); goto B8449 end else begin D.Step(8448); goto B8448 end;
  B8448:
    D.ReturnFrame();
    Exit;
  B8449:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(8476); goto B8476 end else begin D.Step(8468); goto B8468 end;
  B8468:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(8480); goto B8480 end;
  B8476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(8480); goto B8480 end;
  B8480:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(4096) shr (v1 and 31)));
    if v2=0 then begin D.Step(8492); goto B8492 end else begin D.Step(8488); goto B8488 end;
  B8488:
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(8492); goto B8492 end;
  B8492:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(4096) shr (v1 and 31)));
    if v2=0 then begin D.Step(8504); goto B8504 end else begin D.Step(8500); goto B8500 end;
  B8500:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(8504); goto B8504 end;
  B8504:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v9);
    PC := 8530;
    D.Enter(104,D.Frame^);
    Exit;
  B8530:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 8534;
    D.Invoke(D.Target(1),2);
    Exit;
  B8534:
    D.Release(4);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8548); goto B8548 end else begin D.Step(8540); goto B8540 end;
  B8540:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(105);
    PC := 8547;
    D.Invoke(D.Target(12),5);
    Exit;
  B8547:
    D.ReturnFrame();
    Exit;
  B8548:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+62;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 8559;
    D.Invoke(D.Target(1),27);
    Exit;
  B8559:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8571); goto B8571 end else begin D.Step(8563); goto B8563 end;
  B8563:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(105);
    PC := 8570;
    D.Invoke(D.Target(12),5);
    Exit;
  B8570:
    D.ReturnFrame();
    Exit;
  B8571:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(8651); goto B8651 end else begin D.Step(8581); goto B8581 end;
  B8581:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Pool()+63;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B8594:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8600;
    D.Enter(94,D.Frame^);
    Exit;
  B8600:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8606;
    D.Enter(92,D.Frame^);
    Exit;
  B8606:
    D.ReturnFrame();
    Exit;
  B8607:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8613;
    D.Enter(73,D.Frame^);
    Exit;
  B8613:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8619;
    D.Enter(72,D.Frame^);
    Exit;
  B8619:
    D.ReturnFrame();
    Exit;
  B8620:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8625;
    D.Enter(87,D.Frame^);
    Exit;
  B8625:
    D.ReturnFrame();
    Exit;
  B8626:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8639;
    D.Enter(75,D.Frame^);
    Exit;
  B8639:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8645;
    D.Enter(80,D.Frame^);
    Exit;
  B8645:
    D.ReturnFrame();
    Exit;
  B8646:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B8651:
    v1 := D.Argument();
    begin D.Step(8652); goto B8652 end;
  B8652:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B8653, B8674;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8653: goto B8653;
      8674: goto B8674;
    else D.Trap('invalid continuation') end;
  B8653:
    D.SaveValues();
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2147483520);
    PC := 8674;
    D.Enter(86,D.Frame^);
    Exit;
  B8674:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B8677, B8697, B8700, B8710, B8720, B8722, B8724, B8730, B8745, B8750, B8760, B8762, B8767, B8786, B8795, B8797, B8798, B8807;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8677: goto B8677;
      8697: goto B8697;
      8700: goto B8700;
      8710: goto B8710;
      8720: goto B8720;
      8722: goto B8722;
      8724: goto B8724;
      8730: goto B8730;
      8745: goto B8745;
      8750: goto B8750;
      8760: goto B8760;
      8762: goto B8762;
      8767: goto B8767;
      8786: goto B8786;
      8795: goto B8795;
      8797: goto B8797;
      8798: goto B8798;
      8807: goto B8807;
    else D.Trap('invalid continuation') end;
  B8677:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+76;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) - (11));
    v7 := Ord((v6>=0) and (v6<=2));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(8797); goto B8797 end else begin D.Step(8697); goto B8697 end;
  B8697:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+26);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8710;
    D.Enter(55,D.Frame^);
    Exit;
  B8710:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+28);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8720;
    D.Enter(55,D.Frame^);
    Exit;
  B8720:
    begin D.Step(8798); goto B8798 end;
  B8722:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(8724); goto B8724 end;
  B8724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(8750); goto B8750 end else begin D.Step(8730); goto B8730 end;
  B8730:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8745;
    D.Enter(55,D.Frame^);
    Exit;
  B8745:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8724); goto B8724 end;
  B8750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 8760;
    D.Enter(55,D.Frame^);
    Exit;
  B8760:
    begin D.Step(8798); goto B8798 end;
  B8762:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(8767); goto B8767 end;
  B8767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8786;
    D.Enter(55,D.Frame^);
    Exit;
  B8786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8767); goto B8767 end else begin D.Step(8795); goto B8795 end;
  B8795:
    begin D.Step(8798); goto B8798 end;
  B8797:
    v1 := D.Argument();
    begin D.Step(8798); goto B8798 end;
  B8798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(105);
    PC := 8807;
    D.Invoke(D.Target(12),5);
    Exit;
  B8807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B8808, B8824, B8830, B8832, B8833, B8838, B8842, B8852, B8854, B8860, B8862, B8866, B8870, B8871;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8808: goto B8808;
      8824: goto B8824;
      8830: goto B8830;
      8832: goto B8832;
      8833: goto B8833;
      8838: goto B8838;
      8842: goto B8842;
      8852: goto B8852;
      8854: goto B8854;
      8860: goto B8860;
      8862: goto B8862;
      8866: goto B8866;
      8870: goto B8870;
      8871: goto B8871;
    else D.Trap('invalid continuation') end;
  B8808:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+79;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 8824;
    D.Invoke(D.Target(1),28);
    Exit;
  B8824:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8833); goto B8833 end else begin D.Step(8830); goto B8830 end;
  B8830:
    PC := 8832;
    D.Enter(50,D.Frame^);
    Exit;
  B8832:
    D.ReturnFrame();
    Exit;
  B8833:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 8838;
    D.Enter(105,D.Frame^);
    Exit;
  B8838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8842;
    D.Invoke(D.Target(1),30);
    Exit;
  B8842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 8852;
    D.Invoke(D.Target(1),31);
    Exit;
  B8852:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8871); goto B8871 end else begin D.Step(8854); goto B8854 end;
  B8854:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8860;
    D.Enter(29,D.Frame^);
    Exit;
  B8860:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8842); goto B8842 end else begin D.Step(8862); goto B8862 end;
  B8862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8866;
    D.Enter(106,v2);
    Exit;
  B8866:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8842); goto B8842 end else begin D.Step(8870); goto B8870 end;
  B8870:
    D.ReturnFrame();
    Exit;
  B8871:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B8872, B8886, B8887, B8898, B8904, B8910, B8912, B8914, B8915, B8919, B8923, B8929, B8931;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8872: goto B8872;
      8886: goto B8886;
      8887: goto B8887;
      8898: goto B8898;
      8904: goto B8904;
      8910: goto B8910;
      8912: goto B8912;
      8914: goto B8914;
      8915: goto B8915;
      8919: goto B8919;
      8923: goto B8923;
      8929: goto B8929;
      8931: goto B8931;
    else D.Trap('invalid continuation') end;
  B8872:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8887); goto B8887 end else begin D.Step(8886); goto B8886 end;
  B8886:
    D.ReturnFrame();
    Exit;
  B8887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+80;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 8898;
    D.Invoke(D.Target(1),28);
    Exit;
  B8898:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8910); goto B8910 end end else begin D.Step(8904); goto B8904 end;
  B8904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8910); goto B8910 end;
  B8910:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8915); goto B8915 end else begin D.Step(8912); goto B8912 end;
  B8912:
    PC := 8914;
    D.Enter(47,D.Frame^);
    Exit;
  B8914:
    D.ReturnFrame();
    Exit;
  B8915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8919;
    D.Enter(106,D.Frame^);
    Exit;
  B8919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8923;
    D.Invoke(D.Target(1),3);
    Exit;
  B8923:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8931); goto B8931 end else begin D.Step(8929); goto B8929 end;
  B8929:
    PC := 8931;
    D.Enter(50,D.Frame^);
    Exit;
  B8931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B8932, B8942, B8944, B8945, B8955, B8961, B8967, B8969, B8971, B8972, B8976;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8932: goto B8932;
      8942: goto B8942;
      8944: goto B8944;
      8945: goto B8945;
      8955: goto B8955;
      8961: goto B8961;
      8967: goto B8967;
      8969: goto B8969;
      8971: goto B8971;
      8972: goto B8972;
      8976: goto B8976;
    else D.Trap('invalid continuation') end;
  B8932:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8945); goto B8945 end else begin D.Step(8942); goto B8942 end;
  B8942:
    PC := 8944;
    D.Enter(46,D.Frame^);
    Exit;
  B8944:
    D.ReturnFrame();
    Exit;
  B8945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+81;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 8955;
    D.Invoke(D.Target(1),28);
    Exit;
  B8955:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8967); goto B8967 end end else begin D.Step(8961); goto B8961 end;
  B8961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8967); goto B8967 end;
  B8967:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8972); goto B8972 end else begin D.Step(8969); goto B8969 end;
  B8969:
    PC := 8971;
    D.Enter(47,D.Frame^);
    Exit;
  B8971:
    D.ReturnFrame();
    Exit;
  B8972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8976;
    D.Invoke(D.Target(1),6);
    Exit;
  B8976:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B8977, B8987, B8989, B8990, B9000, B9006, B9012, B9014, B9016, B9017, B9021;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8977: goto B8977;
      8987: goto B8987;
      8989: goto B8989;
      8990: goto B8990;
      9000: goto B9000;
      9006: goto B9006;
      9012: goto B9012;
      9014: goto B9014;
      9016: goto B9016;
      9017: goto B9017;
      9021: goto B9021;
    else D.Trap('invalid continuation') end;
  B8977:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8990); goto B8990 end else begin D.Step(8987); goto B8987 end;
  B8987:
    PC := 8989;
    D.Enter(46,D.Frame^);
    Exit;
  B8989:
    D.ReturnFrame();
    Exit;
  B8990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+82;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 9000;
    D.Invoke(D.Target(1),28);
    Exit;
  B9000:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9012); goto B9012 end end else begin D.Step(9006); goto B9006 end;
  B9006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9012); goto B9012 end;
  B9012:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9017); goto B9017 end else begin D.Step(9014); goto B9014 end;
  B9014:
    PC := 9016;
    D.Enter(47,D.Frame^);
    Exit;
  B9016:
    D.ReturnFrame();
    Exit;
  B9017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9021;
    D.Invoke(D.Target(1),7);
    Exit;
  B9021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B9022, B9045, B9051, B9053, B9054, B9091, B9095, B9103, B9105, B9106, B9112, B9142, B9150, B9152, B9157, B9158, B9171, B9177, B9179, B9184;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      9022: goto B9022;
      9045: goto B9045;
      9051: goto B9051;
      9053: goto B9053;
      9054: goto B9054;
      9091: goto B9091;
      9095: goto B9095;
      9103: goto B9103;
      9105: goto B9105;
      9106: goto B9106;
      9112: goto B9112;
      9142: goto B9142;
      9150: goto B9150;
      9152: goto B9152;
      9157: goto B9157;
      9158: goto B9158;
      9171: goto B9171;
      9177: goto B9177;
      9179: goto B9179;
      9184: goto B9184;
    else D.Trap('invalid continuation') end;
  B9022:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.Words[D.Check(Int64(v4)+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Pool()+83;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := LongInt(Int64(v9) + (8));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(3);
    D.ResultWord(v10);
    PC := 9045;
    D.Invoke(D.Target(1),28);
    Exit;
  B9045:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9054); goto B9054 end else begin D.Step(9051); goto B9051 end;
  B9051:
    PC := 9053;
    D.Enter(50,D.Frame^);
    Exit;
  B9053:
    D.ReturnFrame();
    Exit;
  B9054:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(4);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v3)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v3)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+8)];
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.SaveValues();
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(v20)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.ResultWord(v23);
    PC := 9091;
    D.Enter(104,D.Frame^);
    Exit;
  B9091:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 9095;
    D.Invoke(D.Target(1),2);
    Exit;
  B9095:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9106); goto B9106 end else begin D.Step(9103); goto B9103 end;
  B9103:
    PC := 9105;
    D.Enter(50,D.Frame^);
    Exit;
  B9105:
    D.ReturnFrame();
    Exit;
  B9106:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    if v3=0 then begin D.Step(9158); goto B9158 end else begin D.Step(9112); goto B9112 end;
  B9112:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (13));
    D.Words[D.Check(Int64(v1)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (13));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Check(Int64(v13)+17);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v14);
    PC := 9142;
    D.Invoke(D.Target(1),35);
    Exit;
  B9142:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9158); goto B9158 end else begin D.Step(9150); goto B9150 end;
  B9150:
    PC := 9152;
    D.Enter(50,D.Frame^);
    Exit;
  B9152:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 9157;
    D.Invoke(D.Target(1),3);
    Exit;
  B9157:
    D.ReturnFrame();
    Exit;
  B9158:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v8);
    PC := 9171;
    D.Invoke(D.Target(1),27);
    Exit;
  B9171:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9184); goto B9184 end else begin D.Step(9177); goto B9177 end;
  B9177:
    PC := 9179;
    D.Enter(50,D.Frame^);
    Exit;
  B9179:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 9184;
    D.Invoke(D.Target(1),3);
    Exit;
  B9184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B9185, B9199, B9203, B9206, B9210, B9211, B9233, B9236, B9244, B9252, B9259, B9267, B9274, B9280, B9302, B9306, B9310, B9311, B9333, B9337, B9341, B9342, B9362, B9382, B9384, B9405, B9409, B9413, B9414, B9421, B9423, B9432, B9461, B9468, B9472, B9473, B9487, B9524, B9528, B9532, B9533, B9567, B9576, B9578, B9579, B9590, B9596, B9598, B9602;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      9185: goto B9185;
      9199: goto B9199;
      9203: goto B9203;
      9206: goto B9206;
      9210: goto B9210;
      9211: goto B9211;
      9233: goto B9233;
      9236: goto B9236;
      9244: goto B9244;
      9252: goto B9252;
      9259: goto B9259;
      9267: goto B9267;
      9274: goto B9274;
      9280: goto B9280;
      9302: goto B9302;
      9306: goto B9306;
      9310: goto B9310;
      9311: goto B9311;
      9333: goto B9333;
      9337: goto B9337;
      9341: goto B9341;
      9342: goto B9342;
      9362: goto B9362;
      9382: goto B9382;
      9384: goto B9384;
      9405: goto B9405;
      9409: goto B9409;
      9413: goto B9413;
      9414: goto B9414;
      9421: goto B9421;
      9423: goto B9423;
      9432: goto B9432;
      9461: goto B9461;
      9468: goto B9468;
      9472: goto B9472;
      9473: goto B9473;
      9487: goto B9487;
      9524: goto B9524;
      9528: goto B9528;
      9532: goto B9532;
      9533: goto B9533;
      9567: goto B9567;
      9576: goto B9576;
      9578: goto B9578;
      9579: goto B9579;
      9590: goto B9590;
      9596: goto B9596;
      9598: goto B9598;
      9602: goto B9602;
    else D.Trap('invalid continuation') end;
  B9185:
    D.Reserve(5);
    v1 := D.Pool()+85;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(105);
    PC := 9199;
    D.Enter(54,D.Frame^);
    Exit;
  B9199:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9206); goto B9206 end else begin D.Step(9203); goto B9203 end;
  B9203:
    D.Trap('TRAP 72');
    Exit;
  B9206:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9211); goto B9211 end else begin D.Step(9210); goto B9210 end;
  B9210:
    D.ReturnFrame();
    Exit;
  B9211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ForwardWords(v1,v4,105);
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) - (9));
    v8 := Ord((v7>=0) and (v7<=4));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(9578); goto B9578 end else begin D.Step(9233); goto B9233 end;
  B9233:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(9252); goto B9252 end else begin D.Step(9244); goto B9244 end;
  B9244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+22)] := v3;
    begin D.Step(9579); goto B9579 end;
  B9252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+22)] := 2147483520;
    begin D.Step(9579); goto B9579 end;
  B9259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(9274); goto B9274 end else begin D.Step(9267); goto B9267 end;
  B9267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(9579); goto B9579 end;
  B9274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    begin D.Step(9579); goto B9579 end;
  B9280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+28);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+29)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 9302;
    D.Enter(55,D.Frame^);
    Exit;
  B9302:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9311); goto B9311 end else begin D.Step(9306); goto B9306 end;
  B9306:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9310;
    D.Enter(105,D.Frame^);
    Exit;
  B9310:
    D.ReturnFrame();
    Exit;
  B9311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+26);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+27)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 9333;
    D.Enter(55,D.Frame^);
    Exit;
  B9333:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9342); goto B9342 end else begin D.Step(9337); goto B9337 end;
  B9337:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9341;
    D.Enter(105,D.Frame^);
    Exit;
  B9341:
    D.ReturnFrame();
    Exit;
  B9342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    v3 := D.Words[D.Check(Int64(v1)+29)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+28)];
    v8 := D.Words[D.Check(Int64(v6)+29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 9362;
    D.Enter(28,D.Frame^);
    Exit;
  B9362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+26)];
    v3 := D.Words[D.Check(Int64(v1)+27)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+26)];
    v8 := D.Words[D.Check(Int64(v6)+27)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 9382;
    D.Enter(28,D.Frame^);
    Exit;
  B9382:
    begin D.Step(9579); goto B9579 end;
  B9384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(8);
    PC := 9405;
    D.Enter(55,D.Frame^);
    Exit;
  B9405:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9414); goto B9414 end else begin D.Step(9409); goto B9409 end;
  B9409:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9413;
    D.Enter(105,D.Frame^);
    Exit;
  B9413:
    D.ReturnFrame();
    Exit;
  B9414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(9579); goto B9579 end else begin D.Step(9421); goto B9421 end;
  B9421:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(9423); goto B9423 end;
  B9423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(9579); goto B9579 end else begin D.Step(9432); goto B9432 end;
  B9432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (8));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(Int64(v16)+1)];
    v19 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(2147483520);
    D.ResultWord(v19);
    PC := 9461;
    D.Enter(57,D.Frame^);
    Exit;
  B9461:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9423); goto B9423 end else begin D.Step(9468); goto B9468 end;
  B9468:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9472;
    D.Enter(105,D.Frame^);
    Exit;
  B9472:
    D.ReturnFrame();
    Exit;
  B9473:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+103)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(9579); goto B9579 end else begin D.Step(9487); goto B9487 end;
  B9487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (5));
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v16);
    D.ResultWord(1);
    PC := 9524;
    D.Enter(55,D.Frame^);
    Exit;
  B9524:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9533); goto B9533 end else begin D.Step(9528); goto B9528 end;
  B9528:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9532;
    D.Enter(105,D.Frame^);
    Exit;
  B9532:
    D.ReturnFrame();
    Exit;
  B9533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (5));
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 9567;
    D.Enter(28,D.Frame^);
    Exit;
  B9567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9487); goto B9487 end else begin D.Step(9576); goto B9576 end;
  B9576:
    begin D.Step(9579); goto B9579 end;
  B9578:
    v1 := D.Argument();
    begin D.Step(9579); goto B9579 end;
  B9579:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Pool()+84;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 9590;
    D.Invoke(D.Target(1),27);
    Exit;
  B9590:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9602); goto B9602 end else begin D.Step(9596); goto B9596 end;
  B9596:
    PC := 9598;
    D.Enter(50,D.Frame^);
    Exit;
  B9598:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9602;
    D.Enter(105,D.Frame^);
    Exit;
  B9602:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B9603, B9614, B9618, B9619, B9621, B9625, B9629, B9630, B9634, B9644, B9646, B9652, B9654, B9662, B9666, B9667, B9672;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9603: goto B9603;
      9614: goto B9614;
      9618: goto B9618;
      9619: goto B9619;
      9621: goto B9621;
      9625: goto B9625;
      9629: goto B9629;
      9630: goto B9630;
      9634: goto B9634;
      9644: goto B9644;
      9646: goto B9646;
      9652: goto B9652;
      9654: goto B9654;
      9662: goto B9662;
      9666: goto B9666;
      9667: goto B9667;
      9672: goto B9672;
    else D.Trap('invalid continuation') end;
  B9603:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 9614;
    D.Enter(108,D.Frame^);
    Exit;
  B9614:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9618); goto B9618 end;
  B9618:
    D.ReturnFrame();
    Exit;
  B9619:
    PC := 9621;
    D.Enter(109,D.Frame^);
    Exit;
  B9621:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9630); goto B9630 end else begin D.Step(9625); goto B9625 end;
  B9625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9629;
    D.Invoke(D.Target(1),3);
    Exit;
  B9629:
    D.ReturnFrame();
    Exit;
  B9630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9634;
    D.Invoke(D.Target(1),30);
    Exit;
  B9634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 9644;
    D.Invoke(D.Target(1),31);
    Exit;
  B9644:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9667); goto B9667 end else begin D.Step(9646); goto B9646 end;
  B9646:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 9652;
    D.Enter(29,D.Frame^);
    Exit;
  B9652:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9634); goto B9634 end else begin D.Step(9654); goto B9654 end;
  B9654:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9662;
    D.Enter(107,v5);
    Exit;
  B9662:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9634); goto B9634 end else begin D.Step(9666); goto B9666 end;
  B9666:
    D.ReturnFrame();
    Exit;
  B9667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9672;
    D.Invoke(D.Target(1),6);
    Exit;
  B9672:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B9673, B9692, B9694, B9695, B9705, B9711, B9713, B9714, B9722, B9724, B9725, B9750, B9758, B9762, B9765;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9673: goto B9673;
      9692: goto B9692;
      9694: goto B9694;
      9695: goto B9695;
      9705: goto B9705;
      9711: goto B9711;
      9713: goto B9713;
      9714: goto B9714;
      9722: goto B9722;
      9724: goto B9724;
      9725: goto B9725;
      9750: goto B9750;
      9758: goto B9758;
      9762: goto B9762;
      9765: goto B9765;
    else D.Trap('invalid continuation') end;
  B9673:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(9695); goto B9695 end else begin D.Step(9692); goto B9692 end;
  B9692:
    PC := 9694;
    D.Enter(46,D.Frame^);
    Exit;
  B9694:
    D.ReturnFrame();
    Exit;
  B9695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+90;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 9705;
    D.Invoke(D.Target(1),28);
    Exit;
  B9705:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9714); goto B9714 end else begin D.Step(9711); goto B9711 end;
  B9711:
    PC := 9713;
    D.Enter(50,D.Frame^);
    Exit;
  B9713:
    D.ReturnFrame();
    Exit;
  B9714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(9725); goto B9725 end else begin D.Step(9722); goto B9722 end;
  B9722:
    PC := 9724;
    D.Enter(47,D.Frame^);
    Exit;
  B9724:
    D.ReturnFrame();
    Exit;
  B9725:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+91;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 9750;
    D.Invoke(D.Target(10),4);
    Exit;
  B9750:
    D.Release(3);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9758;
    D.Enter(107,D.Frame^);
    Exit;
  B9758:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9765); goto B9765 end else begin D.Step(9762); goto B9762 end;
  B9762:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 9765;
    D.Enter(3,D.Frame^);
    Exit;
  B9765:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B9766, B9776, B9778, B9781, B9791, B9797, B9803, B9805, B9807, B9810;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9766: goto B9766;
      9776: goto B9776;
      9778: goto B9778;
      9781: goto B9781;
      9791: goto B9791;
      9797: goto B9797;
      9803: goto B9803;
      9805: goto B9805;
      9807: goto B9807;
      9810: goto B9810;
    else D.Trap('invalid continuation') end;
  B9766:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9781); goto B9781 end else begin D.Step(9776); goto B9776 end;
  B9776:
    PC := 9778;
    D.Enter(46,D.Frame^);
    Exit;
  B9778:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B9781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+93;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 9791;
    D.Invoke(D.Target(1),28);
    Exit;
  B9791:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9803); goto B9803 end end else begin D.Step(9797); goto B9797 end;
  B9797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9803); goto B9803 end;
  B9803:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9810); goto B9810 end else begin D.Step(9805); goto B9805 end;
  B9805:
    PC := 9807;
    D.Enter(47,D.Frame^);
    Exit;
  B9807:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B9810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B9814, B9834, B9836, B9837, B9847, B9853, B9859, B9861, B9863, B9864, B9889, B9899, B9905, B9907;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9814: goto B9814;
      9834: goto B9834;
      9836: goto B9836;
      9837: goto B9837;
      9847: goto B9847;
      9853: goto B9853;
      9859: goto B9859;
      9861: goto B9861;
      9863: goto B9863;
      9864: goto B9864;
      9889: goto B9889;
      9899: goto B9899;
      9905: goto B9905;
      9907: goto B9907;
    else D.Trap('invalid continuation') end;
  B9814:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(9837); goto B9837 end else begin D.Step(9834); goto B9834 end;
  B9834:
    PC := 9836;
    D.Enter(46,D.Frame^);
    Exit;
  B9836:
    D.ReturnFrame();
    Exit;
  B9837:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+94;
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 9847;
    D.Invoke(D.Target(1),28);
    Exit;
  B9847:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9859); goto B9859 end end else begin D.Step(9853); goto B9853 end;
  B9853:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9859); goto B9859 end;
  B9859:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9864); goto B9864 end else begin D.Step(9861); goto B9861 end;
  B9861:
    PC := 9863;
    D.Enter(47,D.Frame^);
    Exit;
  B9863:
    D.ReturnFrame();
    Exit;
  B9864:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+95;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 9889;
    D.Invoke(D.Target(10),4);
    Exit;
  B9889:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 9899;
    D.Invoke(D.Target(1),28);
    Exit;
  B9899:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9907); goto B9907 end else begin D.Step(9905); goto B9905 end;
  B9905:
    PC := 9907;
    D.Enter(50,D.Frame^);
    Exit;
  B9907:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B9908;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9908: goto B9908;
    else D.Trap('invalid continuation') end;
  B9908:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B9918;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9918: goto B9918;
    else D.Trap('invalid continuation') end;
  B9918:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B9928;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9928: goto B9928;
    else D.Trap('invalid continuation') end;
  B9928:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B9938, B9956, B9958, B9959, B9969, B9975, B9981, B9983, B9985, B9986, B9996, B9999, B10016, B10026, B10028, B10046, B10052, B10054, B10072, B10076, B10077, B10079, B10083, B10085;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9938: goto B9938;
      9956: goto B9956;
      9958: goto B9958;
      9959: goto B9959;
      9969: goto B9969;
      9975: goto B9975;
      9981: goto B9981;
      9983: goto B9983;
      9985: goto B9985;
      9986: goto B9986;
      9996: goto B9996;
      9999: goto B9999;
      10016: goto B10016;
      10026: goto B10026;
      10028: goto B10028;
      10046: goto B10046;
      10052: goto B10052;
      10054: goto B10054;
      10072: goto B10072;
      10076: goto B10076;
      10077: goto B10077;
      10079: goto B10079;
      10083: goto B10083;
      10085: goto B10085;
    else D.Trap('invalid continuation') end;
  B9938:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+98;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 div 4+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.CopyWords(v5,v2,v4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(9959); goto B9959 end else begin D.Step(9956); goto B9956 end;
  B9956:
    PC := 9958;
    D.Enter(46,D.Frame^);
    Exit;
  B9958:
    D.ReturnFrame();
    Exit;
  B9959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+97;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 9969;
    D.Invoke(D.Target(1),28);
    Exit;
  B9969:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9981); goto B9981 end end else begin D.Step(9975); goto B9975 end;
  B9975:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9981); goto B9981 end;
  B9981:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9986); goto B9986 end else begin D.Step(9983); goto B9983 end;
  B9983:
    PC := 9985;
    D.Enter(47,D.Frame^);
    Exit;
  B9985:
    D.ReturnFrame();
    Exit;
  B9986:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(10076); goto B10076 end else begin D.Step(9996); goto B9996 end;
  B9996:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9999:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 10016;
    D.Enter(93,D.Frame^);
    Exit;
  B10016:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10026;
    D.Enter(92,D.Frame^);
    Exit;
  B10026:
    begin D.Step(10077); goto B10077 end;
  B10028:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 10046;
    D.Invoke(D.Target(10),4);
    Exit;
  B10046:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10052;
    D.Enter(72,D.Frame^);
    Exit;
  B10052:
    begin D.Step(10077); goto B10077 end;
  B10054:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 10072;
    D.Invoke(D.Target(10),4);
    Exit;
  B10072:
    D.Release(2);
    begin D.Step(10077); goto B10077 end;
  B10076:
    v1 := D.Argument();
    begin D.Step(10077); goto B10077 end;
  B10077:
    PC := 10079;
    D.Enter(34,D.Frame^);
    Exit;
  B10079:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 10083;
    D.Invoke(D.Target(1),21);
    Exit;
  B10083:
    PC := 10085;
    D.Enter(33,D.Frame^);
    Exit;
  B10085:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B10086;
  begin
    case PC of
      10086: goto B10086;
    else D.Trap('invalid continuation') end;
  B10086:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B10088, B10106, B10108, B10109, B10119, B10125, B10131, B10133, B10135, B10136, B10146, B10149, B10158, B10161, B10170, B10173;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10088: goto B10088;
      10106: goto B10106;
      10108: goto B10108;
      10109: goto B10109;
      10119: goto B10119;
      10125: goto B10125;
      10131: goto B10131;
      10133: goto B10133;
      10135: goto B10135;
      10136: goto B10136;
      10146: goto B10146;
      10149: goto B10149;
      10158: goto B10158;
      10161: goto B10161;
      10170: goto B10170;
      10173: goto B10173;
    else D.Trap('invalid continuation') end;
  B10088:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+111;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 div 4+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.CopyWords(v5,v2,v4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(10109); goto B10109 end else begin D.Step(10106); goto B10106 end;
  B10106:
    PC := 10108;
    D.Enter(46,D.Frame^);
    Exit;
  B10108:
    D.ReturnFrame();
    Exit;
  B10109:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+110;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10119;
    D.Invoke(D.Target(1),28);
    Exit;
  B10119:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10131); goto B10131 end end else begin D.Step(10125); goto B10125 end;
  B10125:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10131); goto B10131 end;
  B10131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10136); goto B10136 end else begin D.Step(10133); goto B10133 end;
  B10133:
    PC := 10135;
    D.Enter(47,D.Frame^);
    Exit;
  B10135:
    D.ReturnFrame();
    Exit;
  B10136:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (11));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(10173); goto B10173 end else begin D.Step(10146); goto B10146 end;
  B10146:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10149:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 10158;
    D.Enter(93,D.Frame^);
    Exit;
  B10158:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 10170;
    D.Enter(90,D.Frame^);
    Exit;
  B10170:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10173:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B10175;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10175: goto B10175;
    else D.Trap('invalid continuation') end;
  B10175:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B10181, B10196, B10198, B10199, B10209, B10215, B10221, B10223, B10225, B10226, B10244, B10247, B10257, B10260, B10264, B10265, B10266;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      10181: goto B10181;
      10196: goto B10196;
      10198: goto B10198;
      10199: goto B10199;
      10209: goto B10209;
      10215: goto B10215;
      10221: goto B10221;
      10223: goto B10223;
      10225: goto B10225;
      10226: goto B10226;
      10244: goto B10244;
      10247: goto B10247;
      10257: goto B10257;
      10260: goto B10260;
      10264: goto B10264;
      10265: goto B10265;
      10266: goto B10266;
    else D.Trap('invalid continuation') end;
  B10181:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+114;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(10199); goto B10199 end else begin D.Step(10196); goto B10196 end;
  B10196:
    PC := 10198;
    D.Enter(46,D.Frame^);
    Exit;
  B10198:
    D.ReturnFrame();
    Exit;
  B10199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+113;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10209;
    D.Invoke(D.Target(1),28);
    Exit;
  B10209:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10221); goto B10221 end end else begin D.Step(10215); goto B10215 end;
  B10215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10221); goto B10221 end;
  B10221:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10226); goto B10226 end else begin D.Step(10223); goto B10223 end;
  B10223:
    PC := 10225;
    D.Enter(47,D.Frame^);
    Exit;
  B10225:
    D.ReturnFrame();
    Exit;
  B10226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and not (v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) - (8));
    v8 := Ord((v7>=0) and (v7<=2));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(10265); goto B10265 end else begin D.Step(10244); goto B10244 end;
  B10244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 10257;
    D.Enter(75,D.Frame^);
    Exit;
  B10257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 10260;
    D.Enter(76,D.Frame^);
    Exit;
  B10260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10264;
    D.Enter(80,D.Frame^);
    Exit;
  B10264:
    D.ReturnFrame();
    Exit;
  B10265:
    v1 := D.Argument();
    begin D.Step(10266); goto B10266 end;
  B10266:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B10267, B10278, B10280, B10281, B10291, B10297, B10303, B10305, B10307, B10308;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10267: goto B10267;
      10278: goto B10278;
      10280: goto B10280;
      10281: goto B10281;
      10291: goto B10291;
      10297: goto B10297;
      10303: goto B10303;
      10305: goto B10305;
      10307: goto B10307;
      10308: goto B10308;
    else D.Trap('invalid continuation') end;
  B10267:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(10281); goto B10281 end else begin D.Step(10278); goto B10278 end;
  B10278:
    PC := 10280;
    D.Enter(46,D.Frame^);
    Exit;
  B10280:
    D.ReturnFrame();
    Exit;
  B10281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+117;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10291;
    D.Invoke(D.Target(1),28);
    Exit;
  B10291:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10303); goto B10303 end end else begin D.Step(10297); goto B10297 end;
  B10297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10303); goto B10303 end;
  B10303:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10308); goto B10308 end else begin D.Step(10305); goto B10305 end;
  B10305:
    PC := 10307;
    D.Enter(47,D.Frame^);
    Exit;
  B10307:
    D.ReturnFrame();
    Exit;
  B10308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B10314, B10328, B10330, B10331, B10341, B10347, B10353, B10355, B10357, B10358, B10368, B10371, B10383, B10384;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10314: goto B10314;
      10328: goto B10328;
      10330: goto B10330;
      10331: goto B10331;
      10341: goto B10341;
      10347: goto B10347;
      10353: goto B10353;
      10355: goto B10355;
      10357: goto B10357;
      10358: goto B10358;
      10368: goto B10368;
      10371: goto B10371;
      10383: goto B10383;
      10384: goto B10384;
    else D.Trap('invalid continuation') end;
  B10314:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+119;
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10331); goto B10331 end else begin D.Step(10328); goto B10328 end;
  B10328:
    PC := 10330;
    D.Enter(46,D.Frame^);
    Exit;
  B10330:
    D.ReturnFrame();
    Exit;
  B10331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+118;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10341;
    D.Invoke(D.Target(1),28);
    Exit;
  B10341:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10353); goto B10353 end end else begin D.Step(10347); goto B10347 end;
  B10347:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10353); goto B10353 end;
  B10353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10358); goto B10358 end else begin D.Step(10355); goto B10355 end;
  B10355:
    PC := 10357;
    D.Enter(47,D.Frame^);
    Exit;
  B10357:
    D.ReturnFrame();
    Exit;
  B10358:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(10384); goto B10384 end else begin D.Step(10368); goto B10368 end;
  B10368:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10371:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 10383;
    D.Enter(72,D.Frame^);
    Exit;
  B10383:
    D.ReturnFrame();
    Exit;
  B10384:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B10386, B10398, B10400, B10401, B10411, B10417, B10423, B10425, B10427, B10428, B10435, B10441, B10443, B10450, B10456, B10458, B10459, B10462, B10466;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10386: goto B10386;
      10398: goto B10398;
      10400: goto B10400;
      10401: goto B10401;
      10411: goto B10411;
      10417: goto B10417;
      10423: goto B10423;
      10425: goto B10425;
      10427: goto B10427;
      10428: goto B10428;
      10435: goto B10435;
      10441: goto B10441;
      10443: goto B10443;
      10450: goto B10450;
      10456: goto B10456;
      10458: goto B10458;
      10459: goto B10459;
      10462: goto B10462;
      10466: goto B10466;
    else D.Trap('invalid continuation') end;
  B10386:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(10401); goto B10401 end else begin D.Step(10398); goto B10398 end;
  B10398:
    PC := 10400;
    D.Enter(46,D.Frame^);
    Exit;
  B10400:
    D.ReturnFrame();
    Exit;
  B10401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+120;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10411;
    D.Invoke(D.Target(1),28);
    Exit;
  B10411:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10423); goto B10423 end end else begin D.Step(10417); goto B10417 end;
  B10417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10423); goto B10423 end;
  B10423:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10428); goto B10428 end else begin D.Step(10425); goto B10425 end;
  B10425:
    PC := 10427;
    D.Enter(47,D.Frame^);
    Exit;
  B10427:
    D.ReturnFrame();
    Exit;
  B10428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(10 = v2);
    if v3=0 then begin D.Step(10443); goto B10443 end else begin D.Step(10435); goto B10435 end;
  B10435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10441;
    D.Enter(75,D.Frame^);
    Exit;
  B10441:
    begin D.Step(10459); goto B10459 end;
  B10443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(8 = v2);
    if v3=0 then begin D.Step(10458); goto B10458 end else begin D.Step(10450); goto B10450 end;
  B10450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 10456;
    D.Enter(75,D.Frame^);
    Exit;
  B10456:
    begin D.Step(10459); goto B10459 end;
  B10458:
    D.ReturnFrame();
    Exit;
  B10459:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 10462;
    D.Enter(76,D.Frame^);
    Exit;
  B10462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10466;
    D.Enter(80,D.Frame^);
    Exit;
  B10466:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B10467, B10482, B10484, B10485, B10495, B10501, B10507, B10509, B10511, B10512, B10522, B10525, B10530, B10534, B10536, B10538, B10539, B10546, B10551, B10553, B10558, B10560, B10561, B10562;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10467: goto B10467;
      10482: goto B10482;
      10484: goto B10484;
      10485: goto B10485;
      10495: goto B10495;
      10501: goto B10501;
      10507: goto B10507;
      10509: goto B10509;
      10511: goto B10511;
      10512: goto B10512;
      10522: goto B10522;
      10525: goto B10525;
      10530: goto B10530;
      10534: goto B10534;
      10536: goto B10536;
      10538: goto B10538;
      10539: goto B10539;
      10546: goto B10546;
      10551: goto B10551;
      10553: goto B10553;
      10558: goto B10558;
      10560: goto B10560;
      10561: goto B10561;
      10562: goto B10562;
    else D.Trap('invalid continuation') end;
  B10467:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+122;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(10485); goto B10485 end else begin D.Step(10482); goto B10482 end;
  B10482:
    PC := 10484;
    D.Enter(46,D.Frame^);
    Exit;
  B10484:
    D.ReturnFrame();
    Exit;
  B10485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+121;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10495;
    D.Invoke(D.Target(1),28);
    Exit;
  B10495:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10507); goto B10507 end end else begin D.Step(10501); goto B10501 end;
  B10501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10507); goto B10507 end;
  B10507:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10512); goto B10512 end else begin D.Step(10509); goto B10509 end;
  B10509:
    PC := 10511;
    D.Enter(47,D.Frame^);
    Exit;
  B10511:
    D.ReturnFrame();
    Exit;
  B10512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(10561); goto B10561 end else begin D.Step(10522); goto B10522 end;
  B10522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10534); goto B10534 end end else begin D.Step(10530); goto B10530 end;
  B10530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 30);
    D.ResultWord(v2);
    begin D.Step(10534); goto B10534 end;
  B10534:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10539); goto B10539 end else begin D.Step(10536); goto B10536 end;
  B10536:
    PC := 10538;
    D.Enter(46,D.Frame^);
    Exit;
  B10538:
    D.ReturnFrame();
    Exit;
  B10539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    D.ReturnFrame();
    Exit;
  B10546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B10551:
    PC := 10553;
    D.Enter(34,D.Frame^);
    Exit;
  B10553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10558;
    D.Enter(83,D.Frame^);
    Exit;
  B10558:
    PC := 10560;
    D.Enter(33,D.Frame^);
    Exit;
  B10560:
    D.ReturnFrame();
    Exit;
  B10561:
    v1 := D.Argument();
    begin D.Step(10562); goto B10562 end;
  B10562:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B10563, B10578, B10580, B10581, B10591, B10597, B10603, B10605, B10607, B10608, B10618, B10621, B10627, B10633, B10640, B10641;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10563: goto B10563;
      10578: goto B10578;
      10580: goto B10580;
      10581: goto B10581;
      10591: goto B10591;
      10597: goto B10597;
      10603: goto B10603;
      10605: goto B10605;
      10607: goto B10607;
      10608: goto B10608;
      10618: goto B10618;
      10621: goto B10621;
      10627: goto B10627;
      10633: goto B10633;
      10640: goto B10640;
      10641: goto B10641;
    else D.Trap('invalid continuation') end;
  B10563:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+128;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(10581); goto B10581 end else begin D.Step(10578); goto B10578 end;
  B10578:
    PC := 10580;
    D.Enter(46,D.Frame^);
    Exit;
  B10580:
    D.ReturnFrame();
    Exit;
  B10581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+127;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10591;
    D.Invoke(D.Target(1),28);
    Exit;
  B10591:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10603); goto B10603 end end else begin D.Step(10597); goto B10597 end;
  B10597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10603); goto B10603 end;
  B10603:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10608); goto B10608 end else begin D.Step(10605); goto B10605 end;
  B10605:
    PC := 10607;
    D.Enter(47,D.Frame^);
    Exit;
  B10607:
    D.ReturnFrame();
    Exit;
  B10608:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := Ord((v3>=0) and (v3<=4));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(10640); goto B10640 end else begin D.Step(10618); goto B10618 end;
  B10618:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B10627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B10633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+104)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B10640:
    v1 := D.Argument();
    begin D.Step(10641); goto B10641 end;
  B10641:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B10642, B10654, B10656, B10657, B10667, B10673, B10679, B10681, B10683, B10684, B10691, B10694, B10708, B10721;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10642: goto B10642;
      10654: goto B10654;
      10656: goto B10656;
      10657: goto B10657;
      10667: goto B10667;
      10673: goto B10673;
      10679: goto B10679;
      10681: goto B10681;
      10683: goto B10683;
      10684: goto B10684;
      10691: goto B10691;
      10694: goto B10694;
      10708: goto B10708;
      10721: goto B10721;
    else D.Trap('invalid continuation') end;
  B10642:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(10657); goto B10657 end else begin D.Step(10654); goto B10654 end;
  B10654:
    PC := 10656;
    D.Enter(46,D.Frame^);
    Exit;
  B10656:
    D.ReturnFrame();
    Exit;
  B10657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+133;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10667;
    D.Invoke(D.Target(1),28);
    Exit;
  B10667:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10679); goto B10679 end end else begin D.Step(10673); goto B10673 end;
  B10673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10679); goto B10679 end;
  B10679:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10684); goto B10684 end else begin D.Step(10681); goto B10681 end;
  B10681:
    PC := 10683;
    D.Enter(47,D.Frame^);
    Exit;
  B10683:
    D.ReturnFrame();
    Exit;
  B10684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(10721); goto B10721 end else begin D.Step(10691); goto B10691 end;
  B10691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(10708); goto B10708 end else begin D.Step(10694); goto B10694 end;
  B10694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+102)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v3 and not (v6);
    D.Words[D.Check(Int64(v1)+102)] := v7;
    D.ReturnFrame();
    Exit;
  B10708:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+102)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v3 or (v6);
    D.Words[D.Check(Int64(v1)+102)] := v7;
    begin D.Step(10721); goto B10721 end;
  B10721:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B10722, B10736, B10738, B10739, B10749, B10755, B10761, B10763, B10765, B10766, B10782, B10785, B10789, B10790, B10794, B10795, B10799, B10800, B10804, B10805, B10809, B10810, B10811;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10722: goto B10722;
      10736: goto B10736;
      10738: goto B10738;
      10739: goto B10739;
      10749: goto B10749;
      10755: goto B10755;
      10761: goto B10761;
      10763: goto B10763;
      10765: goto B10765;
      10766: goto B10766;
      10782: goto B10782;
      10785: goto B10785;
      10789: goto B10789;
      10790: goto B10790;
      10794: goto B10794;
      10795: goto B10795;
      10799: goto B10799;
      10800: goto B10800;
      10804: goto B10804;
      10805: goto B10805;
      10809: goto B10809;
      10810: goto B10810;
      10811: goto B10811;
    else D.Trap('invalid continuation') end;
  B10722:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+135;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(10739); goto B10739 end else begin D.Step(10736); goto B10736 end;
  B10736:
    PC := 10738;
    D.Enter(46,D.Frame^);
    Exit;
  B10738:
    D.ReturnFrame();
    Exit;
  B10739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+134;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10749;
    D.Invoke(D.Target(1),28);
    Exit;
  B10749:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10761); goto B10761 end end else begin D.Step(10755); goto B10755 end;
  B10755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10761); goto B10761 end;
  B10761:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10766); goto B10766 end else begin D.Step(10763); goto B10763 end;
  B10763:
    PC := 10765;
    D.Enter(47,D.Frame^);
    Exit;
  B10765:
    D.ReturnFrame();
    Exit;
  B10766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) - (5));
    v7 := Ord((v6>=0) and (v6<=8));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(10810); goto B10810 end else begin D.Step(10782); goto B10782 end;
  B10782:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10789;
    D.Enter(84,D.Frame^);
    Exit;
  B10789:
    D.ReturnFrame();
    Exit;
  B10790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10794;
    D.Enter(84,D.Frame^);
    Exit;
  B10794:
    D.ReturnFrame();
    Exit;
  B10795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10799;
    D.Enter(65,D.Frame^);
    Exit;
  B10799:
    D.ReturnFrame();
    Exit;
  B10800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10804;
    D.Enter(66,D.Frame^);
    Exit;
  B10804:
    D.ReturnFrame();
    Exit;
  B10805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10809;
    D.Enter(70,D.Frame^);
    Exit;
  B10809:
    D.ReturnFrame();
    Exit;
  B10810:
    v1 := D.Argument();
    begin D.Step(10811); goto B10811 end;
  B10811:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B10812, B10819;
  var v1, v2: LongInt;
  begin
    case PC of
      10812: goto B10812;
      10819: goto B10819;
    else D.Trap('invalid continuation') end;
  B10812:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B10819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B10820, B10840, B10842, B10843, B10853, B10859, B10865, B10867, B10869, B10870, B10880, B10883, B10896, B10900, B10901, B10914, B10918, B10919, B10931, B10935, B10936;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10820: goto B10820;
      10840: goto B10840;
      10842: goto B10842;
      10843: goto B10843;
      10853: goto B10853;
      10859: goto B10859;
      10865: goto B10865;
      10867: goto B10867;
      10869: goto B10869;
      10870: goto B10870;
      10880: goto B10880;
      10883: goto B10883;
      10896: goto B10896;
      10900: goto B10900;
      10901: goto B10901;
      10914: goto B10914;
      10918: goto B10918;
      10919: goto B10919;
      10931: goto B10931;
      10935: goto B10935;
      10936: goto B10936;
    else D.Trap('invalid continuation') end;
  B10820:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+145;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(10843); goto B10843 end else begin D.Step(10840); goto B10840 end;
  B10840:
    PC := 10842;
    D.Enter(46,D.Frame^);
    Exit;
  B10842:
    D.ReturnFrame();
    Exit;
  B10843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+144;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10853;
    D.Invoke(D.Target(1),28);
    Exit;
  B10853:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10865); goto B10865 end end else begin D.Step(10859); goto B10859 end;
  B10859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10865); goto B10865 end;
  B10865:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10870); goto B10870 end else begin D.Step(10867); goto B10867 end;
  B10867:
    PC := 10869;
    D.Enter(47,D.Frame^);
    Exit;
  B10869:
    D.ReturnFrame();
    Exit;
  B10870:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(10936); goto B10936 end else begin D.Step(10880); goto B10880 end;
  B10880:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10883:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+28);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 10896;
    D.Enter(55,D.Frame^);
    Exit;
  B10896:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10901); goto B10901 end else begin D.Step(10900); goto B10900 end;
  B10900:
    D.ReturnFrame();
    Exit;
  B10901:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+26);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 10914;
    D.Enter(55,D.Frame^);
    Exit;
  B10914:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10919); goto B10919 end else begin D.Step(10918); goto B10918 end;
  B10918:
    D.ReturnFrame();
    Exit;
  B10919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    v3 := D.Words[D.Check(Int64(v1)+29)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10931;
    D.Enter(28,D.Frame^);
    Exit;
  B10931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10935;
    D.Enter(69,D.Frame^);
    Exit;
  B10935:
    D.ReturnFrame();
    Exit;
  B10936:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B10938, B10954, B10956, B10957, B10967, B10973, B10979, B10981, B10983, B10984, B10994, B10997, B11009, B11010;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10938: goto B10938;
      10954: goto B10954;
      10956: goto B10956;
      10957: goto B10957;
      10967: goto B10967;
      10973: goto B10973;
      10979: goto B10979;
      10981: goto B10981;
      10983: goto B10983;
      10984: goto B10984;
      10994: goto B10994;
      10997: goto B10997;
      11009: goto B11009;
      11010: goto B11010;
    else D.Trap('invalid continuation') end;
  B10938:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+147;
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(10957); goto B10957 end else begin D.Step(10954); goto B10954 end;
  B10954:
    PC := 10956;
    D.Enter(46,D.Frame^);
    Exit;
  B10956:
    D.ReturnFrame();
    Exit;
  B10957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+146;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 10967;
    D.Invoke(D.Target(1),28);
    Exit;
  B10967:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10979); goto B10979 end end else begin D.Step(10973); goto B10973 end;
  B10973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10979); goto B10979 end;
  B10979:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10984); goto B10984 end else begin D.Step(10981); goto B10981 end;
  B10981:
    PC := 10983;
    D.Enter(47,D.Frame^);
    Exit;
  B10983:
    D.ReturnFrame();
    Exit;
  B10984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(11010); goto B11010 end else begin D.Step(10994); goto B10994 end;
  B10994:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+28)];
    v5 := D.Words[D.Check(Int64(v3)+29)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11009;
    D.Enter(28,D.Frame^);
    Exit;
  B11009:
    D.ReturnFrame();
    Exit;
  B11010:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B11018, B11030, B11032, B11033, B11043, B11049, B11055, B11057, B11059, B11060, B11067, B11072, B11074, B11085;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11018: goto B11018;
      11030: goto B11030;
      11032: goto B11032;
      11033: goto B11033;
      11043: goto B11043;
      11049: goto B11049;
      11055: goto B11055;
      11057: goto B11057;
      11059: goto B11059;
      11060: goto B11060;
      11067: goto B11067;
      11072: goto B11072;
      11074: goto B11074;
      11085: goto B11085;
    else D.Trap('invalid continuation') end;
  B11018:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(11033); goto B11033 end else begin D.Step(11030); goto B11030 end;
  B11030:
    PC := 11032;
    D.Enter(46,D.Frame^);
    Exit;
  B11032:
    D.ReturnFrame();
    Exit;
  B11033:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+148;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 11043;
    D.Invoke(D.Target(1),28);
    Exit;
  B11043:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(11055); goto B11055 end end else begin D.Step(11049); goto B11049 end;
  B11049:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11055); goto B11055 end;
  B11055:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11060); goto B11060 end else begin D.Step(11057); goto B11057 end;
  B11057:
    PC := 11059;
    D.Enter(47,D.Frame^);
    Exit;
  B11059:
    D.ReturnFrame();
    Exit;
  B11060:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11072); goto B11072 end end else begin D.Step(11067); goto B11067 end;
  B11067:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    begin D.Step(11072); goto B11072 end;
  B11072:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11085); goto B11085 end else begin D.Step(11074); goto B11074 end;
  B11074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B11085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B11094, B11108, B11117, B11123, B11132;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11094: goto B11094;
      11108: goto B11108;
      11117: goto B11117;
      11123: goto B11123;
      11132: goto B11132;
    else D.Trap('invalid continuation') end;
  B11094:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(11132); goto B11132 end else begin D.Step(11108); goto B11108 end;
  B11108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := Ord(v1 < v5);
    if v6=0 then begin D.Step(11123); goto B11123 end else begin D.Step(11117); goto B11117 end;
  B11117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(11123); goto B11123 end;
  B11123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11108); goto B11108 end else begin D.Step(11132); goto B11132 end;
  B11132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B11134, B11149, B11151, B11152, B11268, B11276, B11280;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55: LongInt;
  begin
    case PC of
      11134: goto B11134;
      11149: goto B11149;
      11151: goto B11151;
      11152: goto B11152;
      11268: goto B11268;
      11276: goto B11276;
      11280: goto B11280;
    else D.Trap('invalid continuation') end;
  B11134:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(11152); goto B11152 end else begin D.Step(11149); goto B11149 end;
  B11149:
    PC := 11151;
    D.Enter(46,D.Frame^);
    Exit;
  B11151:
    D.ReturnFrame();
    Exit;
  B11152:
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Global(13)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v12 := D.ExternalWord(D.Target(11),4);
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := LongInt(Int64(v12) + (12));
    v14 := D.Words[D.Global(14)];
    v15 := D.Check(v13);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Check(Int64(v16)+Int64(v14)*3);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+2)] := v22;
    v23 := D.ExternalWord(D.Target(11),4);
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := LongInt(Int64(v23) + (12));
    v25 := D.Words[D.Global(15)];
    v26 := D.Check(v24);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    v28 := D.Check(Int64(v27)+Int64(v25)*3);
    D.Words[D.Check(D.Frame^+5)] := v28;
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(v29) + (v29));
    D.Words[D.Check(Int64(v28)+0)] := v30;
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := LongInt(Int64(v32) + (v32));
    D.Words[D.Check(Int64(v31)+1)] := v33;
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := LongInt(Int64(v35) + (v35));
    D.Words[D.Check(Int64(v34)+2)] := v36;
    v37 := D.ExternalWord(D.Target(11),4);
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := LongInt(Int64(v37) + (12));
    v39 := D.Words[D.Global(16)];
    v40 := D.Check(v38);
    if (v39<0) or (v39>D.Words[D.Check(v40+1)]) then D.Trap('dynamic array range');
    v41 := D.Words[v40];
    v42 := D.Check(Int64(v41)+Int64(v39)*3);
    D.Words[D.Check(D.Frame^+5)] := v42;
    v43 := D.Words[D.Check(D.Frame^+4)];
    v44 := LongInt(Int64(v43) * (3));
    D.Words[D.Check(Int64(v42)+0)] := v44;
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.Words[D.Check(D.Frame^+4)];
    v47 := LongInt(Int64(v46) * (3));
    D.Words[D.Check(Int64(v45)+1)] := v47;
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Words[D.Check(D.Frame^+4)];
    v50 := LongInt(Int64(v49) * (3));
    D.Words[D.Check(Int64(v48)+2)] := v50;
    v51 := D.ExternalWord(D.Target(11),4);
    if v51=$7FFFFF80 then D.Trap('NIL');
    v52 := LongInt(Int64(v51) + (12));
    v53 := D.ExternalWord(D.Target(11),4);
    if v53=$7FFFFF80 then D.Trap('NIL');
    v54 := D.Words[D.Check(Int64(v53)+13)];
    v55 := LongInt(Int64(v54) + (1));
    D.ResultWord(v52);
    D.ResultWord(0);
    D.ResultWord(v55);
    PC := 11268;
    D.Invoke(D.Target(11),4);
    Exit;
  B11268:
    v1 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11280); goto B11280 end else begin D.Step(11276); goto B11276 end;
  B11276:
    v1 := D.ExternalWord(D.Target(11),3);
    D.Words[D.Global(4)] := v1;
    begin D.Step(11280); goto B11280 end;
  B11280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B11281, B11316, B11322, B11326, B11330, B11339, B11345, B11347, B11351, B11360, B11366, B11368, B11374, B11378, B11382, B11415, B11443, B11452, B11461, B11463;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      11281: goto B11281;
      11316: goto B11316;
      11322: goto B11322;
      11326: goto B11326;
      11330: goto B11330;
      11339: goto B11339;
      11345: goto B11345;
      11347: goto B11347;
      11351: goto B11351;
      11360: goto B11360;
      11366: goto B11366;
      11368: goto B11368;
      11374: goto B11374;
      11378: goto B11378;
      11382: goto B11382;
      11415: goto B11415;
      11443: goto B11443;
      11452: goto B11452;
      11461: goto B11461;
      11463: goto B11463;
    else D.Trap('invalid continuation') end;
  B11281:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(17)] := 1279611712;
    v1 := D.ExternalWord(D.Target(15),4);
    D.Words[D.Global(18)] := v1;
    v2 := D.Global(6);
    v3 := D.Pool()+149;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 11316;
    D.Invoke(D.Target(8),3);
    Exit;
  B11316:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11326); goto B11326 end else begin D.Step(11322); goto B11322 end;
  B11322:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(6)] := v1;
    begin D.Step(11326); goto B11326 end;
  B11326:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 11330;
    D.Invoke(D.Target(8),6);
    Exit;
  B11330:
    v1 := D.Global(7);
    v2 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 11339;
    D.Invoke(D.Target(8),3);
    Exit;
  B11339:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11347); goto B11347 end else begin D.Step(11345); goto B11345 end;
  B11345:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(11347); goto B11347 end;
  B11347:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 11351;
    D.Invoke(D.Target(8),6);
    Exit;
  B11351:
    v1 := D.Global(8);
    v2 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 11360;
    D.Invoke(D.Target(8),3);
    Exit;
  B11360:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11368); goto B11368 end else begin D.Step(11366); goto B11366 end;
  B11366:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(11368); goto B11368 end;
  B11368:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11378); goto B11378 end else begin D.Step(11374); goto B11374 end;
  B11374:
    v1 := D.ExternalWord(D.Target(8),4);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B11378:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 11382;
    D.Invoke(D.Target(8),6);
    Exit;
  B11382:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Reserve(5);
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Global(6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    v8 := D.Words[D.Global(6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v3)+2)] := v9;
    v10 := D.Words[D.Global(7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v3)+3)] := v11;
    v12 := D.Words[D.Global(7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v3)+4)] := v13;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 11415;
    D.Enter(110,D.Frame^);
    Exit;
  B11415:
    D.Release(5);
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Global(5)] := v2;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 2;
    D.Words[D.Global(14)] := 1;
    D.Words[D.Global(16)] := 3;
    v3 := D.Words[D.Global(15)];
    v4 := 3 or (v3);
    v5 := D.Words[D.Global(14)];
    v6 := v4 or (v5);
    v7 := D.Words[D.Global(13)];
    v8 := v6 or (v7);
    D.Words[D.Global(12)] := v8;
    D.Words[D.Global(19)] := 0;
    PC := 11443;
    D.Invoke(D.Target(14),8);
    Exit;
  B11443:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(11461); goto B11461 end else begin D.Step(11452); goto B11452 end;
  B11452:
    v1 := D.ExternalWord(D.Target(14),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Global(11)] := v4;
    begin D.Step(11461); goto B11461 end;
  B11461:
    PC := 11463;
    D.Enter(111,D.Frame^);
    Exit;
  B11463:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    448..498: Routine28;
    499..541: Routine29;
    542..583: Routine30;
    585..718: Routine31;
    719..734: Routine1;
    735..755: Routine32;
    756..761: Routine33;
    762..774: Routine34;
    775..779: Routine35;
    786..808: Routine36;
    813..850: Routine37;
    851..910: Routine38;
    911..974: Routine39;
    977..1043: Routine40;
    1045..1147: Routine41;
    1148..1245: Routine42;
    1247..1311: Routine43;
    1313..1396: Routine44;
    1397..1432: Routine45;
    1433..1433: Routine46;
    1439..1439: Routine47;
    1445..1445: Routine48;
    1452..1452: Routine49;
    1459..1459: Routine50;
    1466..1466: Routine51;
    1472..1472: Routine52;
    1478..1478: Routine53;
    1484..1505: Routine54;
    1506..1526: Routine55;
    1527..1527: Routine56;
    1545..1599: Routine57;
    1602..1909: Routine58;
    1912..2090: Routine59;
    2093..2217: Routine60;
    2220..2312: Routine61;
    2318..2344: Routine62;
    2345..2574: Routine63;
    2577..2904: Routine64;
    2907..3053: Routine65;
    3054..3134: Routine66;
    3135..3181: Routine67;
    3187..3345: Routine68;
    3347..3504: Routine69;
    3505..3599: Routine71;
    3602..3908: Routine70;
    3909..4365: Routine72;
    4366..4366: Routine73;
    4447..4447: Routine74;
    4471..4496: Routine75;
    4553..4704: Routine76;
    4705..4757: Routine77;
    4760..4844: Routine78;
    4847..5085: Routine79;
    5088..5515: Routine80;
    5516..5685: Routine81;
    5689..5793: Routine83;
    5794..5917: Routine85;
    5918..6123: Routine84;
    6124..6289: Routine88;
    6328..6340: Routine87;
    6341..6516: Routine89;
    6517..6721: Routine90;
    6724..6904: Routine82;
    6905..7342: Routine91;
    7343..7387: Routine92;
    7388..7751: Routine93;
    7752..7839: Routine94;
    7842..7842: Routine95;
    7847..7847: Routine96;
    7849..7891: Routine97;
    7892..7979: Routine98;
    7982..8041: Routine99;
    8042..8102: Routine100;
    8103..8172: Routine101;
    8173..8240: Routine102;
    8241..8348: Routine103;
    8351..8425: Routine104;
    8429..8652: Routine86;
    8653..8674: Routine2;
    8677..8807: Routine105;
    8808..8871: Routine106;
    8872..8931: Routine3;
    8932..8976: Routine4;
    8977..9021: Routine5;
    9022..9184: Routine108;
    9185..9602: Routine109;
    9603..9672: Routine107;
    9673..9765: Routine6;
    9766..9810: Routine7;
    9814..9907: Routine8;
    9908..9908: Routine9;
    9918..9918: Routine10;
    9928..9928: Routine11;
    9938..10085: Routine12;
    10086..10086: Routine13;
    10088..10173: Routine14;
    10175..10175: Routine15;
    10181..10266: Routine16;
    10267..10308: Routine17;
    10314..10384: Routine20;
    10386..10466: Routine18;
    10467..10562: Routine22;
    10563..10641: Routine23;
    10642..10721: Routine21;
    10722..10811: Routine24;
    10812..10819: Routine25;
    10820..10936: Routine26;
    10938..11010: Routine27;
    11018..11085: Routine19;
    11094..11132: Routine110;
    11134..11280: Routine111;
    11281..11463: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

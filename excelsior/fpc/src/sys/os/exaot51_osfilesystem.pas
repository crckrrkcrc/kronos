unit ExAot51_osFileSystem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from os/osFileSystem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init51(var Image: TCodeModule);
procedure Run51(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init51(var Image: TCodeModule);
  const DataBytes: array[0..955] of Byte = (
    111,115,70,105,108,101,83,121,115,116,101,109,0,0,0,0,69,88,67,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,83,89,83,76,79,71,0,0,
    92,110,68,73,83,75,32,87,82,73,84,69,32,69,82,82,79,82,32,34,37,115,34,91,37,100,93,32,98,108,111,99,
    107,61,37,48,53,100,32,37,48,56,104,32,91,115,101,99,37,48,53,100,32,101,114,114,37,48,56,104,93,92,110,0,
    99,97,115,104,32,109,101,109,111,114,121,32,115,101,103,109,101,110,116,32,111,118,101,114,108,97,112,115,32,37,48,56,
    104,46,46,37,48,56,104,92,110,0,0,0,99,97,115,104,32,109,101,109,111,114,121,32,101,114,114,111,114,32,97,116,
    32,97,100,100,114,101,115,115,32,37,48,56,104,92,110,0,46,46,0,0,83,89,83,84,69,77,46,66,79,79,84,0,
    66,65,68,46,66,76,79,67,75,83,0,0,46,46,0,0,46,46,0,0,0,0,0,0,0,0,0,0,46,46,0,0,
    46,46,0,0,46,46,0,0,46,46,0,0,46,46,0,0,46,46,0,0,46,0,0,0,46,46,0,0,46,0,0,0,
    22,77,0,0,28,77,0,0,34,77,0,0,40,77,0,0,46,77,0,0,52,77,0,0,58,77,0,0,88,77,0,0,
    94,77,0,0,100,77,0,0,106,77,0,0,112,77,0,0,113,77,0,0,69,88,67,0,69,88,67,0,0,0,0,0,
    206,78,0,0,12,2,0,0,166,3,0,0,111,4,0,0,181,4,0,0,44,5,0,0,59,51,0,0,71,4,0,0,
    195,48,0,0,39,56,0,0,149,56,0,0,97,5,0,0,24,6,0,0,196,8,0,0,252,3,0,0,176,2,0,0,
    250,2,0,0,112,3,0,0,99,5,0,0,105,5,0,0,34,9,0,0,248,5,0,0,186,7,0,0,32,8,0,0,
    115,9,0,0,218,9,0,0,234,9,0,0,181,13,0,0,170,24,0,0,21,10,0,0,44,10,0,0,52,10,0,0,
    104,11,0,0,118,11,0,0,182,11,0,0,139,12,0,0,237,12,0,0,127,13,0,0,86,15,0,0,84,16,0,0,
    226,16,0,0,130,17,0,0,244,17,0,0,202,19,0,0,81,20,0,0,170,20,0,0,3,21,0,0,68,21,0,0,
    127,21,0,0,141,21,0,0,162,21,0,0,150,21,0,0,95,26,0,0,149,26,0,0,31,28,0,0,148,28,0,0,
    113,29,0,0,125,29,0,0,197,29,0,0,59,31,0,0,201,31,0,0,249,31,0,0,101,32,0,0,162,32,0,0,
    244,33,0,0,181,34,0,0,229,34,0,0,80,35,0,0,216,35,0,0,88,36,0,0,44,36,0,0,42,37,0,0,
    203,37,0,0,176,37,0,0,123,40,0,0,213,40,0,0,78,41,0,0,127,42,0,0,205,41,0,0,64,42,0,0,
    26,44,0,0,157,44,0,0,182,44,0,0,225,44,0,0,152,45,0,0,249,45,0,0,245,46,0,0,161,47,0,0,
    20,48,0,0,151,48,0,0,107,55,0,0,225,48,0,0,63,49,0,0,90,49,0,0,255,49,0,0,131,49,0,0,
    115,51,0,0,66,52,0,0,20,53,0,0,111,67,0,0,96,63,0,0,230,53,0,0,18,57,0,0,20,58,0,0,
    87,59,0,0,16,60,0,0,131,61,0,0,198,61,0,0,223,61,0,0,38,64,0,0,117,64,0,0,161,68,0,0,
    52,69,0,0,146,69,0,0,16,70,0,0,83,71,0,0,157,72,0,0,17,73,0,0,109,73,0,0,141,75,0,0,
    221,75,0,0,53,76,0,0,148,76,0,0,4,77,0,0,70,77,0,0,129,77,0,0,192,77,0,0,199,77,0,0,
    205,77,0,0,231,77,0,0,240,77,0,0,27,0,0,0,4,0,0,0,26,0,0,0,27,0,0,0,25,0,0,0,
    4,0,0,0,21,0,0,0,4,0,0,0,20,0,0,0,5,0,0,0,19,0,0,0,64,0,0,0,15,0,0,0,
    4,0,0,0,13,0,0,0,4,0,0,0,11,0,0,0,2,0,0,0,8,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'osFileSystem'; Path := Name+'.pas';
    Pool := 88; Procs := 131; Code := Procs;
    Multi := 10; Extra := 122;
    Globals := 37; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 33;
    Imports[1].Target := 34;
    Imports[2].Target := 35;
    Imports[3].Target := 55;
    Imports[4].Target := 56;
    Imports[5].Target := 0;
    Imports[6].Target := 50;
    Imports[7].Target := 58;
  end end;

procedure Run51(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B524, B545, B548, B552, B554, B559, B568, B574, B579, B583, B586, B595, B600, B604, B607, B613, B624, B628, B637, B641, B643, B676, B686;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      524: goto B524;
      545: goto B545;
      548: goto B548;
      552: goto B552;
      554: goto B554;
      559: goto B559;
      568: goto B568;
      574: goto B574;
      579: goto B579;
      583: goto B583;
      586: goto B586;
      595: goto B595;
      600: goto B600;
      604: goto B604;
      607: goto B607;
      613: goto B613;
      624: goto B624;
      628: goto B628;
      637: goto B637;
      641: goto B641;
      643: goto B643;
      676: goto B676;
      686: goto B686;
    else D.Trap('invalid continuation') end;
  B524:
    D.Reserve(6);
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
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Pool()+5;
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(548); goto B548 end else begin D.Step(545); goto B545 end;
  B545:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B548:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 552;
    D.Invoke(D.Target(3),15);
    Exit;
  B552:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(574); goto B574 end else begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(574); goto B574 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(554); goto B554 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(586); goto B586 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 583;
    D.Invoke(D.Target(3),12);
    Exit;
  B583:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B586:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 595;
    D.Invoke(D.Target(3),28);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(607); goto B607 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 604;
    D.Invoke(D.Target(3),12);
    Exit;
  B604:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 613;
    D.Invoke(D.Target(3),33);
    Exit;
  B613:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Token(0,14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 624;
    D.Invoke(D.Target(3),40);
    Exit;
  B624:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(643); goto B643 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 637;
    D.Invoke(D.Target(3),29);
    Exit;
  B637:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 641;
    D.Invoke(D.Target(3),12);
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 76167;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v3,v4,5);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 676;
    D.Invoke(D.Target(7),3);
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    PC := 686;
    D.Invoke(D.Target(3),12);
    Exit;
  B686:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B688, B701, B704, B708, B711, B717, B727, B735, B741, B747, B751, B757, B760;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      688: goto B688;
      701: goto B701;
      704: goto B704;
      708: goto B708;
      711: goto B711;
      717: goto B717;
      727: goto B727;
      735: goto B735;
      741: goto B741;
      747: goto B747;
      751: goto B751;
      757: goto B757;
      760: goto B760;
    else D.Trap('invalid continuation') end;
  B688:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+6;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(704); goto B704 end else begin D.Step(701); goto B701 end;
  B701:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B704:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 708;
    D.Invoke(D.Target(3),15);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(735); goto B735 end else begin D.Step(717); goto B717 end;
  B717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(735); goto B735 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(711); goto B711 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(747); goto B747 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 751;
    D.Invoke(D.Target(3),12);
    Exit;
  B751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(760); goto B760 end else begin D.Step(757); goto B757 end;
  B757:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B760:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B762, B773, B788, B794, B796, B800, B801, B805, B811, B816, B824, B830, B834, B835, B840, B847, B854, B867, B875, B879;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      762: goto B762;
      773: goto B773;
      788: goto B788;
      794: goto B794;
      796: goto B796;
      800: goto B800;
      801: goto B801;
      805: goto B805;
      811: goto B811;
      816: goto B816;
      824: goto B824;
      830: goto B830;
      834: goto B834;
      835: goto B835;
      840: goto B840;
      847: goto B847;
      854: goto B854;
      867: goto B867;
      875: goto B875;
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B762:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 773;
    D.Invoke(D.Target(3),15);
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(794); goto B794 end end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 > 0);
    D.ResultWord(v4);
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Argument();
    if v1=0 then begin D.Step(801); goto B801 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 800;
    D.Invoke(D.Target(3),12);
    Exit;
  B800:
    D.ReturnFrame();
    Exit;
  B801:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(824); goto B824 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(824); goto B824 end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(805); goto B805 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(835); goto B835 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 834;
    D.Invoke(D.Target(3),12);
    Exit;
  B834:
    D.ReturnFrame();
    Exit;
  B835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(847); goto B847 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(9)] := v3;
    begin D.Step(854); goto B854 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    PC := 867;
    D.Invoke(D.Target(3),12);
    Exit;
  B867:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 875;
    D.Invoke(D.Target(3),29);
    Exit;
  B875:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 879;
    D.Invoke(D.Target(3),12);
    Exit;
  B879:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B880, B890, B891, B895, B897, B902, B909, B915, B920, B924, B925, B929, B933;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      880: goto B880;
      890: goto B890;
      891: goto B891;
      895: goto B895;
      897: goto B897;
      902: goto B902;
      909: goto B909;
      915: goto B915;
      920: goto B920;
      924: goto B924;
      925: goto B925;
      929: goto B929;
      933: goto B933;
    else D.Trap('invalid continuation') end;
  B880:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(891); goto B891 end else begin D.Step(890); goto B890 end;
  B890:
    D.ReturnFrame();
    Exit;
  B891:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 895;
    D.Invoke(D.Target(3),15);
    Exit;
  B895:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(915); goto B915 end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(915); goto B915 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(897); goto B897 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(925); goto B925 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 924;
    D.Invoke(D.Target(3),12);
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  B925:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 929;
    D.Invoke(D.Target(3),12);
    Exit;
  B929:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 933;
    D.Enter(16,D.Frame^);
    Exit;
  B933:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B934, B948, B954, B956, B959, B963, B965, B970, B979, B985, B990, B994, B997, B1014, B1018;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      934: goto B934;
      948: goto B948;
      954: goto B954;
      956: goto B956;
      959: goto B959;
      963: goto B963;
      965: goto B965;
      970: goto B970;
      979: goto B979;
      985: goto B985;
      990: goto B990;
      994: goto B994;
      997: goto B997;
      1014: goto B1014;
      1018: goto B1018;
    else D.Trap('invalid continuation') end;
  B934:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+7;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(954); goto B954 end end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Argument();
    if v1=0 then begin D.Step(959); goto B959 end else begin D.Step(956); goto B956 end;
  B956:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B959:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 963;
    D.Invoke(D.Target(3),15);
    Exit;
  B963:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(985); goto B985 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(985); goto B985 end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(965); goto B965 end;
  B985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(997); goto B997 end else begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 994;
    D.Invoke(D.Target(3),12);
    Exit;
  B994:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := v5 or (1);
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Global(8)];
    D.ResultWord(v7);
    PC := 1014;
    D.Invoke(D.Target(3),12);
    Exit;
  B1014:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1018;
    D.Enter(16,D.Frame^);
    Exit;
  B1018:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1020, B1030, B1032, B1037, B1044, B1048, B1054, B1059, B1063, B1064, B1085, B1089, B1094;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1020: goto B1020;
      1030: goto B1030;
      1032: goto B1032;
      1037: goto B1037;
      1044: goto B1044;
      1048: goto B1048;
      1054: goto B1054;
      1059: goto B1059;
      1063: goto B1063;
      1064: goto B1064;
      1085: goto B1085;
      1089: goto B1089;
      1094: goto B1094;
    else D.Trap('invalid continuation') end;
  B1020:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1030;
    D.Invoke(D.Target(3),15);
    Exit;
  B1030:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1044;
    D.Invoke(D.Target(3),33);
    Exit;
  B1044:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1032); goto B1032 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1063;
    D.Invoke(D.Target(3),12);
    Exit;
  B1063:
    D.ReturnFrame();
    Exit;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := v7 or (1);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Global(8)];
    D.ResultWord(v9);
    PC := 1085;
    D.Invoke(D.Target(3),12);
    Exit;
  B1085:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1089;
    D.Enter(16,D.Frame^);
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 1094;
    D.Invoke(D.Target(3),15);
    Exit;
  B1094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1095, B1104, B1109, B1113, B1116, B1118, B1125, B1130, B1133;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1095: goto B1095;
      1104: goto B1104;
      1109: goto B1109;
      1113: goto B1113;
      1116: goto B1116;
      1118: goto B1118;
      1125: goto B1125;
      1130: goto B1130;
      1133: goto B1133;
    else D.Trap('invalid continuation') end;
  B1095:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 1104;
    D.Invoke(D.Target(3),6);
    Exit;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 1109;
    D.Enter(15,D.Frame^);
    Exit;
  B1109:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1113); goto B1113 end;
  B1113:
    PC := 1116;
    D.Invoke(D.Target(3),7);
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1125;
    D.IndirectCall();
    Exit;
  B1125:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 1130;
    D.Enter(16,D.Frame^);
    Exit;
  B1130:
    PC := 1133;
    D.Invoke(D.Target(3),7);
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1135, B1168, B1175, B1179, B1182, B1184, B1195, B1200, B1203;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1135: goto B1135;
      1168: goto B1168;
      1175: goto B1175;
      1179: goto B1179;
      1182: goto B1182;
      1184: goto B1184;
      1195: goto B1195;
      1200: goto B1200;
      1203: goto B1203;
    else D.Trap('invalid continuation') end;
  B1135:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 div 4+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+7)] := v10;
    D.CopyWords(v10,v7,v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := v12+1;
    v14 := D.Reserve(v13);
    D.Words[D.Check(D.Frame^+5)] := v14;
    D.CopyWords(v14,v11,v13);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 1168;
    D.Invoke(D.Target(3),6);
    Exit;
  B1168:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1175;
    D.Enter(15,D.Frame^);
    Exit;
  B1175:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1179); goto B1179 end;
  B1179:
    PC := 1182;
    D.Invoke(D.Target(3),7);
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1195;
    D.IndirectCall();
    Exit;
  B1195:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 1200;
    D.Enter(16,D.Frame^);
    Exit;
  B1200:
    PC := 1203;
    D.Invoke(D.Target(3),7);
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1205, B1237, B1245, B1248, B1254, B1262, B1265, B1268, B1275, B1279, B1282, B1284, B1309, B1315, B1319, B1322;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1205: goto B1205;
      1237: goto B1237;
      1245: goto B1245;
      1248: goto B1248;
      1254: goto B1254;
      1262: goto B1262;
      1265: goto B1265;
      1268: goto B1268;
      1275: goto B1275;
      1279: goto B1279;
      1282: goto B1282;
      1284: goto B1284;
      1309: goto B1309;
      1315: goto B1315;
      1319: goto B1319;
      1322: goto B1322;
    else D.Trap('invalid continuation') end;
  B1205:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := v8 div 4+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+8)] := v10;
    D.CopyWords(v10,v7,v9);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := Ord(v11 <> 2147483520);
    if v12=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1245); goto B1245 end;
  B1245:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^-4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1262); goto B1262 end;
  B1262:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B1265:
    PC := 1268;
    D.Invoke(D.Target(3),6);
    Exit;
  B1268:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1275;
    D.Enter(15,D.Frame^);
    Exit;
  B1275:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1279); goto B1279 end;
  B1279:
    PC := 1282;
    D.Invoke(D.Target(3),7);
    Exit;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(3);
    v4 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v12);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1309;
    D.IndirectCall();
    Exit;
  B1309:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1315); goto B1315 end;
  B1315:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 1319;
    D.Enter(16,D.Frame^);
    Exit;
  B1319:
    PC := 1322;
    D.Invoke(D.Target(3),7);
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1324, B1335, B1340, B1342, B1345, B1352, B1360, B1364, B1367, B1369, B1372, B1375;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1324: goto B1324;
      1335: goto B1335;
      1340: goto B1340;
      1342: goto B1342;
      1345: goto B1345;
      1352: goto B1352;
      1360: goto B1360;
      1364: goto B1364;
      1367: goto B1367;
      1369: goto B1369;
      1372: goto B1372;
      1375: goto B1375;
    else D.Trap('invalid continuation') end;
  B1324:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1340); goto B1340 end end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1342); goto B1342 end;
  B1342:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 1352;
    D.Invoke(D.Target(3),6);
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+26)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1360;
    D.IndirectCall();
    Exit;
  B1360:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1364); goto B1364 end;
  B1364:
    PC := 1367;
    D.Invoke(D.Target(3),7);
    Exit;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1372;
    D.Enter(17,D.Frame^);
    Exit;
  B1372:
    PC := 1375;
    D.Invoke(D.Target(3),7);
    Exit;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1377;
  var v1: LongInt;
  begin
    case PC of
      1377: goto B1377;
    else D.Trap('invalid continuation') end;
  B1377:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1379;
  var v1, v2: LongInt;
  begin
    case PC of
      1379: goto B1379;
    else D.Trap('invalid continuation') end;
  B1379:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 144;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1385, B1400, B1402, B1420, B1426, B1433, B1437, B1443, B1445, B1448, B1472, B1478, B1480, B1483, B1491, B1499, B1505, B1512, B1520, B1526;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1385: goto B1385;
      1400: goto B1400;
      1402: goto B1402;
      1420: goto B1420;
      1426: goto B1426;
      1433: goto B1433;
      1437: goto B1437;
      1443: goto B1443;
      1445: goto B1445;
      1448: goto B1448;
      1472: goto B1472;
      1478: goto B1478;
      1480: goto B1480;
      1483: goto B1483;
      1491: goto B1491;
      1499: goto B1499;
      1505: goto B1505;
      1512: goto B1512;
      1520: goto B1520;
      1526: goto B1526;
    else D.Trap('invalid continuation') end;
  B1385:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 256);
    if v5=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1400); goto B1400 end;
  B1400:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v7);
    PC := 1420;
    D.Invoke(D.Target(3),15);
    Exit;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1426;
    D.IndirectCall();
    Exit;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 1433;
    D.Invoke(D.Target(3),12);
    Exit;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1443); goto B1443 end end else begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 64);
    D.ResultWord(v3);
    begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1448); goto B1448 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(RolDWord(Cardinal(1),v9 and 31));
    D.Words[D.Check(Int64(v7)+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    v13 := Ord(v12 < 128);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(1478); goto B1478 end end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 > 4096);
    D.ResultWord(v3);
    begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1483); goto B1483 end else begin D.Step(1480); goto B1480 end;
  B1480:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (256);
    if v3=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1491); goto B1491 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 or (8);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(1505); goto B1505 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and not (8);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (64);
    if v3=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 or (4);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(1526); goto B1526 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and not (4);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(1526); goto B1526 end;
  B1526:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1528, B1536, B1548, B1559;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1528: goto B1528;
      1536: goto B1536;
      1548: goto B1548;
      1559: goto B1559;
    else D.Trap('invalid continuation') end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (2);
    if v4=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1548;
    D.Invoke(D.Target(3),29);
    Exit;
  B1548:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(40);
    PC := 1559;
    D.Invoke(D.Target(3),29);
    Exit;
  B1559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1560, B1597, B1600, B1606, B1612, B1619, B1622, B1626, B1629, B1634, B1644, B1650, B1655, B1659, B1662, B1672, B1677, B1681, B1684, B1700, B1705, B1707, B1726, B1733, B1735, B1739, B1742, B1751, B1753, B1756, B1761, B1770, B1776, B1781, B1783, B1787, B1790, B1796, B1802, B1813, B1817, B1819, B1823, B1825, B1834, B1862, B1972, B1976;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1560: goto B1560;
      1597: goto B1597;
      1600: goto B1600;
      1606: goto B1606;
      1612: goto B1612;
      1619: goto B1619;
      1622: goto B1622;
      1626: goto B1626;
      1629: goto B1629;
      1634: goto B1634;
      1644: goto B1644;
      1650: goto B1650;
      1655: goto B1655;
      1659: goto B1659;
      1662: goto B1662;
      1672: goto B1672;
      1677: goto B1677;
      1681: goto B1681;
      1684: goto B1684;
      1700: goto B1700;
      1705: goto B1705;
      1707: goto B1707;
      1726: goto B1726;
      1733: goto B1733;
      1735: goto B1735;
      1739: goto B1739;
      1742: goto B1742;
      1751: goto B1751;
      1753: goto B1753;
      1756: goto B1756;
      1761: goto B1761;
      1770: goto B1770;
      1776: goto B1776;
      1781: goto B1781;
      1783: goto B1783;
      1787: goto B1787;
      1790: goto B1790;
      1796: goto B1796;
      1802: goto B1802;
      1813: goto B1813;
      1817: goto B1817;
      1819: goto B1819;
      1823: goto B1823;
      1825: goto B1825;
      1834: goto B1834;
      1862: goto B1862;
      1972: goto B1972;
      1976: goto B1976;
    else D.Trap('invalid continuation') end;
  B1560:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := v8 div 4+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+8)] := v10;
    D.CopyWords(v10,v7,v9);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Pool()+8;
    D.CompareText(v11,v12,v13,v14);
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1597); goto B1597 end;
  B1597:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 64);
    if v2=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 128);
    if v2=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 256);
    if v2=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1619); goto B1619 end;
  B1619:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1622:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1626;
    D.Invoke(D.Target(3),15);
    Exit;
  B1626:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1629); goto B1629 end;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1634); goto B1634 end;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1629); goto B1629 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1659;
    D.Invoke(D.Target(3),12);
    Exit;
  B1659:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B1662:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(40);
    PC := 1672;
    D.Invoke(D.Target(3),28);
    Exit;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1677); goto B1677 end;
  B1677:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1681;
    D.Invoke(D.Target(3),12);
    Exit;
  B1681:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+9;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1705); goto B1705 end end else begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1753); goto B1753 end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 or (2);
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.ExternalWord(D.Target(3),9);
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (7));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1726;
    D.Invoke(D.Target(3),28);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1733); goto B1733 end;
  B1733:
    PC := 1735;
    D.Enter(21,D.Frame^);
    Exit;
  B1735:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1739;
    D.Invoke(D.Target(3),12);
    Exit;
  B1739:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1751;
    D.Invoke(D.Target(3),11);
    Exit;
  B1751:
    begin D.Step(1796); goto B1796 end;
  B1753:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1756); goto B1756 end;
  B1756:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1770); goto B1770 end;
  B1770:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1756); goto B1756 end;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1781); goto B1781 end;
  B1781:
    PC := 1783;
    D.Enter(21,D.Frame^);
    Exit;
  B1783:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1787;
    D.Invoke(D.Target(3),12);
    Exit;
  B1787:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1802;
    D.Invoke(D.Target(3),33);
    Exit;
  B1802:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Token(0,20);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1813;
    D.Invoke(D.Target(3),40);
    Exit;
  B1813:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(1825); goto B1825 end else begin D.Step(1817); goto B1817 end;
  B1817:
    PC := 1819;
    D.Enter(21,D.Frame^);
    Exit;
  B1819:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1823;
    D.Invoke(D.Target(3),12);
    Exit;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+20);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1834;
    D.Invoke(D.Target(3),11);
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+10)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (3));
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v9);
    D.ResultWord(7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1862;
    D.Invoke(D.Target(7),3);
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+15)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v9)+11)] := 0;
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+12)] := 0;
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v11)+13)] := 0;
    v12 := D.Words[D.Check(D.Frame^+9)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v12)+31)] := 0;
    v13 := D.Words[D.Check(D.Frame^+9)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v13)+18)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+9)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v14)+16)] := 0;
    v15 := D.Words[D.Check(D.Frame^+9)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v15)+24)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+9)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v16)+19)] := 0;
    v17 := D.Words[D.Check(D.Frame^+9)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v17)+25)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+9)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := -(1);
    D.Words[D.Check(Int64(v18)+26)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v20)+28)] := 2147483520;
    v21 := D.Words[D.Check(D.Frame^+9)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := -(1);
    D.Words[D.Check(Int64(v21)+29)] := v22;
    v23 := D.Words[D.Check(D.Frame^+9)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := -(1);
    D.Words[D.Check(Int64(v23)+32)] := v24;
    v25 := D.Words[D.Check(D.Frame^+9)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v25)+34)] := 0;
    v26 := D.Words[D.Check(D.Frame^+9)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := -(2);
    D.Words[D.Check(Int64(v26)+33)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v28)+35)] := 0;
    v29 := D.Words[D.Check(D.Frame^+9)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Check(Int64(v29)+36);
    D.ResultWord(v30);
    D.ResultWord(3);
    PC := 1972;
    D.Invoke(D.Target(6),5);
    Exit;
  B1972:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1976;
    D.Invoke(D.Target(3),12);
    Exit;
  B1976:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1978, B1991, B1994, B1998, B2002, B2008, B2018, B2026, B2032, B2038, B2042, B2048, B2051, B2059, B2061, B2065, B2069, B2078;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1978: goto B1978;
      1991: goto B1991;
      1994: goto B1994;
      1998: goto B1998;
      2002: goto B2002;
      2008: goto B2008;
      2018: goto B2018;
      2026: goto B2026;
      2032: goto B2032;
      2038: goto B2038;
      2042: goto B2042;
      2048: goto B2048;
      2051: goto B2051;
      2059: goto B2059;
      2061: goto B2061;
      2065: goto B2065;
      2069: goto B2069;
      2078: goto B2078;
    else D.Trap('invalid continuation') end;
  B1978:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+10;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1994); goto B1994 end else begin D.Step(1991); goto B1991 end;
  B1991:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B1994:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1998;
    D.Invoke(D.Target(3),15);
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2026); goto B2026 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2026); goto B2026 end else begin D.Step(2018); goto B2018 end;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2002); goto B2002 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2038); goto B2038 end else begin D.Step(2032); goto B2032 end;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(2038); goto B2038 end;
  B2038:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2042;
    D.Invoke(D.Target(3),12);
    Exit;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2051); goto B2051 end else begin D.Step(2048); goto B2048 end;
  B2048:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(2061); goto B2061 end else begin D.Step(2059); goto B2059 end;
  B2059:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2065;
    D.Enter(19,D.Frame^);
    Exit;
  B2065:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2078); goto B2078 end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    begin D.Step(2078); goto B2078 end;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2080, B2091, B2099, B2107, B2112, B2121, B2127, B2129, B2133, B2134, B2139, B2145, B2150, B2158, B2164, B2168, B2169, B2174, B2182, B2189, B2197, B2209, B2230, B2239, B2243;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2080: goto B2080;
      2091: goto B2091;
      2099: goto B2099;
      2107: goto B2107;
      2112: goto B2112;
      2121: goto B2121;
      2127: goto B2127;
      2129: goto B2129;
      2133: goto B2133;
      2134: goto B2134;
      2139: goto B2139;
      2145: goto B2145;
      2150: goto B2150;
      2158: goto B2158;
      2164: goto B2164;
      2168: goto B2168;
      2169: goto B2169;
      2174: goto B2174;
      2182: goto B2182;
      2189: goto B2189;
      2197: goto B2197;
      2209: goto B2209;
      2230: goto B2230;
      2239: goto B2239;
      2243: goto B2243;
    else D.Trap('invalid continuation') end;
  B2080:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 2091;
    D.Invoke(D.Target(3),15);
    Exit;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2107); goto B2107 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(2112); goto B2112 end;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+10)] := 0;
    begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2127); goto B2127 end end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 > 0);
    D.ResultWord(v4);
    begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2133;
    D.Invoke(D.Target(3),12);
    Exit;
  B2133:
    D.ReturnFrame();
    Exit;
  B2134:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2145); goto B2145 end;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2150); goto B2150 end;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(2139); goto B2139 end;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2168;
    D.Invoke(D.Target(3),12);
    Exit;
  B2168:
    D.ReturnFrame();
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2174); goto B2174 end;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(16)] := v3;
    begin D.Step(2189); goto B2189 end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (2);
    if v4=0 then begin D.Step(2209); goto B2209 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2209;
    D.Invoke(D.Target(3),29);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.ExternalWord(D.Target(3),9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+18);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+19)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2230;
    D.Invoke(D.Target(3),29);
    Exit;
  B2230:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(40);
    PC := 2239;
    D.Invoke(D.Target(3),29);
    Exit;
  B2239:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2243;
    D.Invoke(D.Target(3),12);
    Exit;
  B2243:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2244, B2258, B2261, B2265, B2268, B2273, B2282, B2288, B2293, B2297, B2300, B2332, B2336;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2244: goto B2244;
      2258: goto B2258;
      2261: goto B2261;
      2265: goto B2265;
      2268: goto B2268;
      2273: goto B2273;
      2282: goto B2282;
      2288: goto B2288;
      2293: goto B2293;
      2297: goto B2297;
      2300: goto B2300;
      2332: goto B2332;
      2336: goto B2336;
    else D.Trap('invalid continuation') end;
  B2244:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+11;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2261); goto B2261 end else begin D.Step(2258); goto B2258 end;
  B2258:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B2261:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2265;
    D.Invoke(D.Target(3),15);
    Exit;
  B2265:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2282); goto B2282 end;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2268); goto B2268 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2300); goto B2300 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2297;
    D.Invoke(D.Target(3),12);
    Exit;
  B2297:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B2300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Token(0,18);
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := v7 or (1);
    D.Words[D.Check(Int64(v5)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Pool()+12;
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Global(15)];
    D.ResultWord(v13);
    PC := 2332;
    D.Invoke(D.Target(3),12);
    Exit;
  B2332:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2336;
    D.Enter(23,D.Frame^);
    Exit;
  B2336:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2338, B2342, B2346, B2349, B2354, B2361, B2365, B2371, B2376, B2380, B2381, B2413, B2417;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2338: goto B2338;
      2342: goto B2342;
      2346: goto B2346;
      2349: goto B2349;
      2354: goto B2354;
      2361: goto B2361;
      2365: goto B2365;
      2371: goto B2371;
      2376: goto B2376;
      2380: goto B2380;
      2381: goto B2381;
      2413: goto B2413;
      2417: goto B2417;
    else D.Trap('invalid continuation') end;
  B2338:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2346;
    D.Invoke(D.Target(3),15);
    Exit;
  B2346:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2361;
    D.Invoke(D.Target(3),33);
    Exit;
  B2361:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2349); goto B2349 end;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2380;
    D.Invoke(D.Target(3),12);
    Exit;
  B2380:
    D.ReturnFrame();
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Token(0,18);
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := v7 or (1);
    D.Words[D.Check(Int64(v5)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Pool()+13;
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Global(15)];
    D.ResultWord(v13);
    PC := 2413;
    D.Invoke(D.Target(3),12);
    Exit;
  B2413:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 2417;
    D.Enter(23,D.Frame^);
    Exit;
  B2417:
    begin D.Step(2342); goto B2342 end;
  end;
  procedure Routine24;
  label B2419, B2433, B2438, B2445, B2464, B2472, B2502, B2508, B2515, B2521;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2419: goto B2419;
      2433: goto B2433;
      2438: goto B2438;
      2445: goto B2445;
      2464: goto B2464;
      2472: goto B2472;
      2502: goto B2502;
      2508: goto B2508;
      2515: goto B2515;
      2521: goto B2521;
    else D.Trap('invalid continuation') end;
  B2419:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(2433); goto B2433 end;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2521); goto B2521 end else begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2521); goto B2521 end else begin D.Step(2445); goto B2445 end;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.ForwardWords(v1,v3,2);
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v4,6)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Pool()+14;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2464); goto B2464 end;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 128);
    if v3=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+7)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v14);
    PC := 2502;
    D.Invoke(D.Target(3),15);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 2508;
    D.IndirectCall();
    Exit;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 2515;
    D.Invoke(D.Target(3),12);
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2433); goto B2433 end;
  B2521:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2522, B2535;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2522: goto B2522;
      2535: goto B2535;
    else D.Trap('invalid continuation') end;
  B2522:
    D.SaveValues();
    D.Store(0);
    v1 := D.Token(0,24);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2535;
    D.Invoke(D.Target(8),1);
    Exit;
  B2535:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2538, B2574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2538: goto B2538;
      2574: goto B2574;
    else D.Trap('invalid continuation') end;
  B2538:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+16;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (3));
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+14)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+15)];
    D.Store(v15);
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(5);
    PC := 2574;
    D.Enter(25,D.Frame^);
    Exit;
  B2574:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2581, B2597, B2601;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2581: goto B2581;
      2597: goto B2597;
      2601: goto B2601;
    else D.Trap('invalid continuation') end;
  B2581:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 2597;
    D.Invoke(D.Target(3),20);
    Exit;
  B2597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2601;
    D.Invoke(D.Target(3),19);
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2604, B2610;
  var v1, v2: LongInt;
  begin
    case PC of
      2604: goto B2604;
      2610: goto B2610;
    else D.Trap('invalid continuation') end;
  B2604:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2610;
    D.Enter(27,D.Frame^);
    Exit;
  B2610:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2612, B2630, B2635, B2656, B2674, B2683, B2686, B2692, B2699, B2738, B2757, B2758, B2761, B2768, B2774, B2792, B2803, B2813, B2820, B2830, B2846, B2851, B2861, B2881, B2892, B2919;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2612: goto B2612;
      2630: goto B2630;
      2635: goto B2635;
      2656: goto B2656;
      2674: goto B2674;
      2683: goto B2683;
      2686: goto B2686;
      2692: goto B2692;
      2699: goto B2699;
      2738: goto B2738;
      2757: goto B2757;
      2758: goto B2758;
      2761: goto B2761;
      2768: goto B2768;
      2774: goto B2774;
      2792: goto B2792;
      2803: goto B2803;
      2813: goto B2813;
      2820: goto B2820;
      2830: goto B2830;
      2846: goto B2846;
      2851: goto B2851;
      2861: goto B2861;
      2881: goto B2881;
      2892: goto B2892;
      2919: goto B2919;
    else D.Trap('invalid continuation') end;
  B2612:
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
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Global(20)];
    D.ResultWord(v4);
    PC := 2630;
    D.Invoke(D.Target(3),19);
    Exit;
  B2630:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2635;
    D.Invoke(D.Target(3),15);
    Exit;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := v2 and (63);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 = v7);
    v9 := v4 and (v8);
    v10 := Ord(v9 <> 0);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(2683); goto B2683 end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2683); goto B2683 end;
  B2683:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2686); goto B2686 end;
  B2686:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2699); goto B2699 end else begin D.Step(2692); goto B2692 end;
  B2692:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Global(17)] := v2;
    begin D.Step(2738); goto B2738 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Global(17)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+10)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v11)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v13)+10)] := v14;
    v15 := D.Words[D.Global(17)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v17)+9)] := v18;
    begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (4));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2757;
    D.Enter(29,D.Frame^);
    Exit;
  B2757:
    D.ReturnFrame();
    Exit;
  B2758:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2761); goto B2761 end;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2768); goto B2768 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2761); goto B2761 end;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Abs(v4);
    v6 := v5 and (63);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(2881); goto B2881 end else begin D.Step(2792); goto B2792 end;
  B2792:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2813); goto B2813 end else begin D.Step(2803); goto B2803 end;
  B2803:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2830); goto B2830 end else begin D.Step(2820); goto B2820 end;
  B2820:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(2846); goto B2846 end;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+12)] := v7;
    begin D.Step(2846); goto B2846 end;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2861); goto B2861 end else begin D.Step(2851); goto B2851 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+12)] := v4;
    begin D.Step(2881); goto B2881 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+11)] := v10;
    begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 2892;
    D.Enter(30,D.Frame^);
    Exit;
  B2892:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+13)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Global(20)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (4));
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2919;
    D.Enter(29,D.Frame^);
    Exit;
  B2919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2920, B2928, B2933;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2920: goto B2920;
      2928: goto B2928;
      2933: goto B2933;
    else D.Trap('invalid continuation') end;
  B2920:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 2928;
    D.Invoke(D.Target(3),20);
    Exit;
  B2928:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2933;
    D.Invoke(D.Target(3),12);
    Exit;
  B2933:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2934, B2944, B2947, B2954, B2961, B2964, B2972, B2982, B2987, B2993, B2996, B2997;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2934: goto B2934;
      2944: goto B2944;
      2947: goto B2947;
      2954: goto B2954;
      2961: goto B2961;
      2964: goto B2964;
      2972: goto B2972;
      2982: goto B2982;
      2987: goto B2987;
      2993: goto B2993;
      2996: goto B2996;
      2997: goto B2997;
    else D.Trap('invalid continuation') end;
  B2934:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v2);
    PC := 2944;
    D.Invoke(D.Target(3),19);
    Exit;
  B2944:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2947); goto B2947 end;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2972); goto B2972 end else begin D.Step(2954); goto B2954 end;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2972); goto B2972 end else begin D.Step(2961); goto B2961 end;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2964;
    D.Enter(30,D.Frame^);
    Exit;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+2)] := 0;
    begin D.Step(2972); goto B2972 end;
  B2972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2947); goto B2947 end else begin D.Step(2982); goto B2982 end;
  B2982:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 2987;
    D.Invoke(D.Target(3),20);
    Exit;
  B2987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    if v2=0 then begin D.Step(2997); goto B2997 end else begin D.Step(2993); goto B2993 end;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2996;
    D.Enter(28,D.Frame^);
    Exit;
  B2996:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2997); goto B2997 end;
  B2997:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2998, B3009, B3014, B3021, B3030, B3035, B3038, B3086, B3092, B3102, B3126, B3136, B3150, B3176, B3183, B3188, B3202, B3207, B3210;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2998: goto B2998;
      3009: goto B3009;
      3014: goto B3014;
      3021: goto B3021;
      3030: goto B3030;
      3035: goto B3035;
      3038: goto B3038;
      3086: goto B3086;
      3092: goto B3092;
      3102: goto B3102;
      3126: goto B3126;
      3136: goto B3136;
      3150: goto B3150;
      3176: goto B3176;
      3183: goto B3183;
      3188: goto B3188;
      3202: goto B3202;
      3207: goto B3207;
      3210: goto B3210;
    else D.Trap('invalid continuation') end;
  B2998:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 3009;
    D.Invoke(D.Target(3),6);
    Exit;
  B3009:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 3014;
    D.Invoke(D.Target(3),19);
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 1024);
    if v2=0 then begin D.Step(3202); goto B3202 end else begin D.Step(3021); goto B3021 end;
  B3021:
    v1 := D.Words[D.Global(22)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    PC := 3030;
    D.Invoke(D.Target(3),28);
    Exit;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3038); goto B3038 end else begin D.Step(3035); goto B3035 end;
  B3035:
    PC := 3038;
    D.Invoke(D.Target(6),7);
    Exit;
  B3038:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+15)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+14)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+16)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Check(Int64(v11)+17);
    D.ResultWord(v12);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 3086;
    D.Invoke(D.Target(3),11);
    Exit;
  B3086:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+10)] := v4;
    begin D.Step(3126); goto B3126 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v3)+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+9)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+10)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    begin D.Step(3126); goto B3126 end;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3150); goto B3150 end else begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+12)] := v6;
    begin D.Step(3176); goto B3176 end;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.Words[D.Check(Int64(v4)+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+11)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+12)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+11)] := v13;
    begin D.Step(3176); goto B3176 end;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 3183;
    D.Invoke(D.Target(3),18);
    Exit;
  B3183:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 3188;
    D.Invoke(D.Target(3),12);
    Exit;
  B3188:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1024);
    begin D.Step(3014); goto B3014 end;
  B3202:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 3207;
    D.Invoke(D.Target(3),20);
    Exit;
  B3207:
    PC := 3210;
    D.Invoke(D.Target(3),7);
    Exit;
  B3210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3211, B3218, B3221, B3226, B3232, B3233, B3239, B3242, B3245, B3249, B3252, B3257, B3265, B3271, B3279, B3286, B3289, B3297, B3303, B3307;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3211: goto B3211;
      3218: goto B3218;
      3221: goto B3221;
      3226: goto B3226;
      3232: goto B3232;
      3233: goto B3233;
      3239: goto B3239;
      3242: goto B3242;
      3245: goto B3245;
      3249: goto B3249;
      3252: goto B3252;
      3257: goto B3257;
      3265: goto B3265;
      3271: goto B3271;
      3279: goto B3279;
      3286: goto B3286;
      3289: goto B3289;
      3297: goto B3297;
      3303: goto B3303;
      3307: goto B3307;
    else D.Trap('invalid continuation') end;
  B3211:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3218;
    D.Invoke(D.Target(3),6);
    Exit;
  B3218:
    PC := 3221;
    D.Invoke(D.Target(3),1);
    Exit;
  B3221:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 3226;
    D.Invoke(D.Target(3),5);
    Exit;
  B3226:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(200);
    D.ResultWord(v1);
    PC := 3232;
    D.Invoke(D.Target(3),16);
    Exit;
  B3232:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3245); goto B3245 end else begin D.Step(3239); goto B3239 end;
  B3239:
    D.ResultWord(2147483520);
    PC := 3242;
    D.Enter(27,D.Frame^);
    Exit;
  B3242:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3233); goto B3233 end;
  B3245:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 3249;
    D.Invoke(D.Target(3),15);
    Exit;
  B3249:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3252); goto B3252 end;
  B3252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3303); goto B3303 end else begin D.Step(3257); goto B3257 end;
  B3257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 64);
    if v3=0 then begin D.Step(3297); goto B3297 end else begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    if v2=0 then begin D.Step(3297); goto B3297 end else begin D.Step(3271); goto B3271 end;
  B3271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3297); goto B3297 end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+20);
    D.ResultWord(v2);
    PC := 3286;
    D.Invoke(D.Target(3),15);
    Exit;
  B3286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3289;
    D.Enter(28,D.Frame^);
    Exit;
  B3289:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+20);
    D.ResultWord(v3);
    PC := 3297;
    D.Invoke(D.Target(3),12);
    Exit;
  B3297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(3252); goto B3252 end;
  B3303:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 3307;
    D.Invoke(D.Target(3),12);
    Exit;
  B3307:
    begin D.Step(3226); goto B3226 end;
  end;
  procedure Routine36;
  label B3309, B3336, B3344, B3350, B3356, B3396, B3399, B3405, B3418, B3442, B3448, B3452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3309: goto B3309;
      3336: goto B3336;
      3344: goto B3344;
      3350: goto B3350;
      3356: goto B3356;
      3396: goto B3396;
      3399: goto B3399;
      3405: goto B3405;
      3418: goto B3418;
      3442: goto B3442;
      3448: goto B3448;
      3452: goto B3452;
    else D.Trap('invalid continuation') end;
  B3309:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := v8 or (v9);
    D.Words[D.Check(Int64(v6)+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+15)];
    v13 := Ord(v12 <> 2147483520);
    if v13=0 then begin D.Step(3399); goto B3399 end else begin D.Step(3336); goto B3336 end;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3396); goto B3396 end else begin D.Step(3344); goto B3344 end;
  B3344:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3356); goto B3356 end else begin D.Step(3350); goto B3350 end;
  B3350:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Global(18)] := v2;
    begin D.Step(3356); goto B3356 end;
  B3356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.Words[D.Check(Int64(v2)+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+14)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+15)];
    D.Words[D.Check(Int64(v6)+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v9)+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Global(18)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+14)];
    D.Words[D.Check(Int64(v11)+14)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+14)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+15)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+15)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v18)+14)] := v19;
    begin D.Step(3396); goto B3396 end;
  B3396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B3399:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3418); goto B3418 end else begin D.Step(3405); goto B3405 end;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+14)] := v5;
    begin D.Step(3442); goto B3442 end;
  B3418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(18)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+14)];
    D.Words[D.Check(Int64(v3)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+14)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+15)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+14)] := v11;
    begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(3452); goto B3452 end else begin D.Step(3448); goto B3448 end;
  B3448:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3452;
    D.Invoke(D.Target(3),12);
    Exit;
  B3452:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3455, B3465, B3478, B3499, B3506;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3455: goto B3455;
      3465: goto B3465;
      3478: goto B3478;
      3499: goto B3499;
      3506: goto B3506;
    else D.Trap('invalid continuation') end;
  B3455:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+15)];
    if v4=0 then begin D.Step(3478); goto B3478 end else begin D.Step(3465); goto B3465 end;
  B3465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 3478;
    D.Enter(26,D.Frame^);
    Exit;
  B3478:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+16)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(3506); goto B3506 end else begin D.Step(3499); goto B3499 end;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    PC := 3506;
    D.Invoke(D.Target(3),12);
    Exit;
  B3506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3509, B3530, B3533, B3538, B3542, B3548, B3555, B3557, B3570, B3577, B3582, B3588, B3594, B3610, B3618, B3622, B3626, B3646, B3669, B3673, B3706, B3711, B3717, B3727, B3733, B3735, B3748, B3752, B3754, B3787, B3793, B3800, B3809, B3814, B3818, B3821, B3823, B3829, B3834, B3840, B3850, B3856, B3887, B3893, B3900, B3904, B3916, B3921, B3924;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      3509: goto B3509;
      3530: goto B3530;
      3533: goto B3533;
      3538: goto B3538;
      3542: goto B3542;
      3548: goto B3548;
      3555: goto B3555;
      3557: goto B3557;
      3570: goto B3570;
      3577: goto B3577;
      3582: goto B3582;
      3588: goto B3588;
      3594: goto B3594;
      3610: goto B3610;
      3618: goto B3618;
      3622: goto B3622;
      3626: goto B3626;
      3646: goto B3646;
      3669: goto B3669;
      3673: goto B3673;
      3706: goto B3706;
      3711: goto B3711;
      3717: goto B3717;
      3727: goto B3727;
      3733: goto B3733;
      3735: goto B3735;
      3748: goto B3748;
      3752: goto B3752;
      3754: goto B3754;
      3787: goto B3787;
      3793: goto B3793;
      3800: goto B3800;
      3809: goto B3809;
      3814: goto B3814;
      3818: goto B3818;
      3821: goto B3821;
      3823: goto B3823;
      3829: goto B3829;
      3834: goto B3834;
      3840: goto B3840;
      3850: goto B3850;
      3856: goto B3856;
      3887: goto B3887;
      3893: goto B3893;
      3900: goto B3900;
      3904: goto B3904;
      3916: goto B3916;
      3921: goto B3921;
      3924: goto B3924;
    else D.Trap('invalid continuation') end;
  B3509:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+15);
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(3533); goto B3533 end else begin D.Step(3530); goto B3530 end;
  B3530:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3533); goto B3533 end;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3542); goto B3542 end else begin D.Step(3538); goto B3538 end;
  B3538:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=0 then begin D.Step(3557); goto B3557 end else begin D.Step(3548); goto B3548 end;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    PC := 3555;
    D.Invoke(D.Target(3),15);
    Exit;
  B3555:
    begin D.Step(3542); goto B3542 end;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Check(v2);
    v4 := D.Words[v3];
    D.Words[v3] := 0;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(3618); goto B3618 end else begin D.Step(3570); goto B3570 end;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3577); goto B3577 end;
  B3577:
    D.Words[D.Global(18)] := 2147483520;
    begin D.Step(3610); goto B3610 end;
  B3582:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3594); goto B3594 end else begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Global(18)] := v2;
    begin D.Step(3594); goto B3594 end;
  B3594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.Words[D.Check(Int64(v2)+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+14)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+15)];
    D.Words[D.Check(Int64(v6)+15)] := v8;
    begin D.Step(3610); goto B3610 end;
  B3610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+15)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+14)] := 2147483520;
    begin D.Step(3618); goto B3618 end;
  B3618:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3626); goto B3626 end else begin D.Step(3622); goto B3622 end;
  B3622:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+16)] := 1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := v6 and (4);
    if v7=0 then begin D.Step(3673); goto B3673 end else begin D.Step(3646); goto B3646 end;
  B3646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+15)] := -2147482623;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(12) - (v6));
    v8 := LongInt(Cardinal(v4) shl (v7 and 31));
    D.Words[D.Check(Int64(v2)+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 3669;
    D.Enter(37,D.Frame^);
    Exit;
  B3669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B3673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(12) - (v7));
    v9 := LongInt(Cardinal(1) shl (v8 and 31));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+12)];
    v14 := LongInt(Int64(12) - (v13));
    v15 := LongInt(Cardinal(v11) shl (v14 and 31));
    D.Words[D.Check(D.Frame^+9)] := v15;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3711); goto B3711 end;
  B3711:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3717); goto B3717 end;
  B3717:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(3706); goto B3706 end;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3733); goto B3733 end;
  B3733:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(3735); goto B3735 end;
  B3735:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3752); goto B3752 end end else begin D.Step(3748); goto B3748 end;
  B3748:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3752); goto B3752 end;
  B3752:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3735); goto B3735 end else begin D.Step(3754); goto B3754 end;
  B3754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := LongInt(Int64(v10) - (2));
    v12 := LongInt(Cardinal(v8) shl (v11 and 31));
    v13 := LongInt(Int64(v7) + (v12));
    D.Words[D.Check(Int64(v5)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := LongInt(Int64(v15) - (v16));
    D.Words[D.Check(Int64(v14)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+2)] := 0;
    v19 := D.Words[D.Check(D.Frame^+5)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+7)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v20);
    PC := 3787;
    D.Invoke(D.Target(3),15);
    Exit;
  B3787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3793;
    D.IndirectCall();
    Exit;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 3800;
    D.Invoke(D.Target(3),12);
    Exit;
  B3800:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(3706); goto B3706 end else begin D.Step(3809); goto B3809 end;
  B3809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3706); goto B3706 end;
  B3814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3823); goto B3823 end else begin D.Step(3818); goto B3818 end;
  B3818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3821;
    D.Enter(37,D.Frame^);
    Exit;
  B3821:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3823:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(3829); goto B3829 end;
  B3829:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3850); goto B3850 end else begin D.Step(3834); goto B3834 end;
  B3834:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3850); goto B3850 end else begin D.Step(3840); goto B3840 end;
  B3840:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(3829); goto B3829 end;
  B3850:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3921); goto B3921 end else begin D.Step(3856); goto B3856 end;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := LongInt(Int64(v10) - (2));
    v12 := LongInt(Cardinal(v8) shl (v11 and 31));
    v13 := LongInt(Int64(v7) + (v12));
    D.Words[D.Check(Int64(v5)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+6)] := 1;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+2)] := 0;
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v17);
    PC := 3887;
    D.Invoke(D.Target(3),15);
    Exit;
  B3887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3893;
    D.IndirectCall();
    Exit;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 3900;
    D.Invoke(D.Target(3),12);
    Exit;
  B3900:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(3916); goto B3916 end else begin D.Step(3904); goto B3904 end;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+15)] := v7;
    begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3829); goto B3829 end;
  B3921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3924;
    D.Enter(37,D.Frame^);
    Exit;
  B3924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3926, B3975, B3981, B4033, B4039, B4046, B4060, B4067, B4117, B4122, B4136, B4142, B4149, B4153, B4157, B4177;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      3926: goto B3926;
      3975: goto B3975;
      3981: goto B3981;
      4033: goto B4033;
      4039: goto B4039;
      4046: goto B4046;
      4060: goto B4060;
      4067: goto B4067;
      4117: goto B4117;
      4122: goto B4122;
      4136: goto B4136;
      4142: goto B4142;
      4149: goto B4149;
      4153: goto B4153;
      4157: goto B4157;
      4177: goto B4177;
    else D.Trap('invalid continuation') end;
  B3926:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := SarLongInt(v10,v12 and 31);
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := v16 and not (v17);
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+12)];
    v21 := SarLongInt(v18,v20 and 31);
    D.Words[D.Check(D.Frame^+10)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := Ord(v22 <= v24);
    if v25=0 then begin D.Step(3981); goto B3981 end else begin D.Step(3975); goto B3975 end;
  B3975:
    v1 := D.Global(6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3981:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(12) - (v6));
    v8 := LongInt(Cardinal(v4) shl (v7 and 31));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v2)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+11)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+12)];
    v20 := LongInt(Int64(v19) - (2));
    v21 := LongInt(Cardinal(v17) shl (v20 and 31));
    v22 := LongInt(Int64(v16) + (v21));
    D.Words[D.Check(Int64(v14)+4)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v23)+5)] := 0;
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v24)+2)] := 0;
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Int64(v26) - (v27));
    D.Words[D.Check(Int64(v25)+6)] := v28;
    v29 := D.Words[D.Check(D.Frame^+11)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+7)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v30);
    PC := 4033;
    D.Invoke(D.Target(3),15);
    Exit;
  B4033:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 4039;
    D.IndirectCall();
    Exit;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 4046;
    D.Invoke(D.Target(3),12);
    Exit;
  B4046:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Global(6);
    v5 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4067); goto B4067 end else begin D.Step(4060); goto B4060 end;
  B4060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 3;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(12) - (v7));
    v9 := LongInt(Cardinal(v5) shl (v8 and 31));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v3)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v12)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(D.Frame^+11)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+12)];
    v21 := LongInt(Int64(v20) - (2));
    v22 := LongInt(Cardinal(v18) shl (v21 and 31));
    v23 := LongInt(Int64(v17) + (v22));
    D.Words[D.Check(Int64(v15)+4)] := v23;
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v24)+5)] := 0;
    v25 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+2)] := 0;
    v26 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v26)+6)] := 1;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := LongInt(Int64(v27) - (v28));
    D.Words[D.Check(D.Frame^+10)] := v29;
    begin D.Step(4117); goto B4117 end;
  B4117:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4122); goto B4122 end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,14);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    PC := 4136;
    D.Invoke(D.Target(3),15);
    Exit;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 4142;
    D.IndirectCall();
    Exit;
  B4142:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 4149;
    D.Invoke(D.Target(3),12);
    Exit;
  B4149:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(4157); goto B4157 end else begin D.Step(4153); goto B4153 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(4157); goto B4157 end;
  B4157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := LongInt(Cardinal(1) shl (v5 and 31));
    Inc(D.Words[D.Check(v2)],v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (3));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v9)],1);
    begin D.Step(4117); goto B4117 end;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4180, B4196, B4202, B4239, B4243, B4246, B4249, B4256, B4258, B4292, B4293, B4320;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      4180: goto B4180;
      4196: goto B4196;
      4202: goto B4202;
      4239: goto B4239;
      4243: goto B4243;
      4246: goto B4246;
      4249: goto B4249;
      4256: goto B4256;
      4258: goto B4258;
      4292: goto B4292;
      4293: goto B4293;
      4320: goto B4320;
    else D.Trap('invalid continuation') end;
  B4180:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(4202); goto B4202 end else begin D.Step(4196); goto B4196 end;
  B4196:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B4202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := SarLongInt(v1,v3 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+12)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := SarLongInt(v8,v10 and 31);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+13)];
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := v19 and not (v20);
    D.Words[D.Check(D.Frame^+10)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := Ord(v23 < v24);
    if v25=0 then begin D.Step(4243); goto B4243 end else begin D.Step(4239); goto B4239 end;
  B4239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(4243); goto B4243 end;
  B4243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4256); goto B4256 end end else begin D.Step(4246); goto B4246 end;
  B4246:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4256); goto B4256 end end else begin D.Step(4249); goto B4249 end;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (8);
    D.ResultWord(v4);
    begin D.Step(4256); goto B4256 end;
  B4256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4293); goto B4293 end else begin D.Step(4258); goto B4258 end;
  B4258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>31) then D.Trap('range');
    D.Store(v5);
    if (v4<0) or (v4>31) then D.Trap('range');
    v6 := LongInt(Int64(v5) - (v4));
    v7 := Ord(v6 >= 0);
    v8 := LongInt(RorDWord(Cardinal(v7),1 and 31));
    v9 := SarLongInt(v8,v6 and 31);
    v10 := D.Take();
    v11 := LongInt(Int64(31) - (v10));
    v12 := LongInt(RorDWord(Cardinal(v9),v11 and 31));
    v13 := v3 or (v12);
    D.Words[D.Check(Int64(v1)+13)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v14);
    PC := 4292;
    D.Enter(27,D.Frame^);
    Exit;
  B4292:
    D.ReturnFrame();
    Exit;
  B4293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Store(v3);
    if (v2<0) or (v2>31) then D.Trap('range');
    v4 := LongInt(Int64(v3) - (v2));
    v5 := Ord(v4 >= 0);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    v7 := SarLongInt(v6,v4 and 31);
    v8 := D.Take();
    v9 := LongInt(Int64(31) - (v8));
    v10 := LongInt(RorDWord(Cardinal(v7),v9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4320;
    D.Enter(36,D.Frame^);
    Exit;
  B4320:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4322, B4343, B4349, B4378, B4388, B4391, B4394, B4401, B4403, B4456, B4462, B4469, B4475, B4480;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      4322: goto B4322;
      4343: goto B4343;
      4349: goto B4349;
      4378: goto B4378;
      4388: goto B4388;
      4391: goto B4391;
      4394: goto B4394;
      4401: goto B4401;
      4403: goto B4403;
      4456: goto B4456;
      4462: goto B4462;
      4469: goto B4469;
      4475: goto B4475;
      4480: goto B4480;
    else D.Trap('invalid continuation') end;
  B4322:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := v7 and (4);
    if v8=0 then begin D.Step(4349); goto B4349 end else begin D.Step(4343); goto B4343 end;
  B4343:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B4349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := SarLongInt(v1,v4 and 31);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := LongInt(Cardinal(v5) shl (v8 and 31));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+13)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := Ord(v11 < v16);
    if v17=0 then begin D.Step(4388); goto B4388 end else begin D.Step(4378); goto B4378 end;
  B4378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    begin D.Step(4388); goto B4388 end;
  B4388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4401); goto B4401 end end else begin D.Step(4391); goto B4391 end;
  B4391:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4401); goto B4401 end end else begin D.Step(4394); goto B4394 end;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (8);
    D.ResultWord(v4);
    begin D.Step(4401); goto B4401 end;
  B4401:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4475); goto B4475 end else begin D.Step(4403); goto B4403 end;
  B4403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(12) - (v6));
    v8 := LongInt(Cardinal(v4) shl (v7 and 31));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v2)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(Int64(v14)+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+5)] := 0;
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v20)+6)] := 1;
    v21 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v21)+2)] := 0;
    v22 := D.Words[D.Check(D.Frame^+6)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := LongInt(Int64(v22) + (13));
    v24 := D.Words[D.Check(D.Frame^+9)];
    if (v24<0) or (v24>31) then D.Trap('range');
    v25 := D.Check(v23);
    if Cardinal(v24)>31 then D.Trap('set element');
    D.Words[v25] := D.Words[v25] and not (1 shl v24);
    v26 := D.Words[D.Check(D.Frame^+8)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := D.Words[D.Check(Int64(v26)+7)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v27);
    PC := 4456;
    D.Invoke(D.Target(3),15);
    Exit;
  B4456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 4462;
    D.IndirectCall();
    Exit;
  B4462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 4469;
    D.Invoke(D.Target(3),12);
    Exit;
  B4469:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4475:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4480;
    D.Enter(36,D.Frame^);
    Exit;
  B4480:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4482, B4524, B4529, B4577, B4583, B4590;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      4482: goto B4482;
      4524: goto B4524;
      4529: goto B4529;
      4577: goto B4577;
      4583: goto B4583;
      4590: goto B4590;
    else D.Trap('invalid continuation') end;
  B4482:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(v8) - (2));
    v10 := SarLongInt(v6,v9 and 31);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := LongInt(Cardinal(v10) shl (v13 and 31));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    v16 := D.Words[D.Check(D.Frame^+8)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+13)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := Ord(v18 <= v20);
    if v21=0 then begin D.Step(4529); goto B4529 end else begin D.Step(4524); goto B4524 end;
  B4524:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := LongInt(Int64(12) - (v8));
    v10 := LongInt(Cardinal(v6) shl (v9 and 31));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v4)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v13)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v18) + (v19));
    D.Words[D.Check(Int64(v16)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v21)+5)] := 0;
    v22 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v22)+6)] := 1;
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v23)+2)] := 0;
    v24 := D.Words[D.Check(D.Frame^+8)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+7)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v25);
    PC := 4577;
    D.Invoke(D.Target(3),15);
    Exit;
  B4577:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 4583;
    D.IndirectCall();
    Exit;
  B4583:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 4590;
    D.Invoke(D.Target(3),12);
    Exit;
  B4590:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4596, B4612, B4619, B4621, B4631, B4643, B4655, B4667, B4679, B4685, B4687, B4696, B4703, B4713, B4725, B4737, B4749, B4758, B4765, B4775, B4787, B4799, B4811, B4821, B4831, B4835, B4837, B4846, B4856, B4860, B4862, B4867, B4877, B4883, B4889, B4891, B4897, B4905, B4911, B4913, B4921, B4929, B4939, B4941, B4949, B4958, B4960, B4984, B4988, B4998, B5010, B5034, B5049, B5053, B5064;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4596: goto B4596;
      4612: goto B4612;
      4619: goto B4619;
      4621: goto B4621;
      4631: goto B4631;
      4643: goto B4643;
      4655: goto B4655;
      4667: goto B4667;
      4679: goto B4679;
      4685: goto B4685;
      4687: goto B4687;
      4696: goto B4696;
      4703: goto B4703;
      4713: goto B4713;
      4725: goto B4725;
      4737: goto B4737;
      4749: goto B4749;
      4758: goto B4758;
      4765: goto B4765;
      4775: goto B4775;
      4787: goto B4787;
      4799: goto B4799;
      4811: goto B4811;
      4821: goto B4821;
      4831: goto B4831;
      4835: goto B4835;
      4837: goto B4837;
      4846: goto B4846;
      4856: goto B4856;
      4860: goto B4860;
      4862: goto B4862;
      4867: goto B4867;
      4877: goto B4877;
      4883: goto B4883;
      4889: goto B4889;
      4891: goto B4891;
      4897: goto B4897;
      4905: goto B4905;
      4911: goto B4911;
      4913: goto B4913;
      4921: goto B4921;
      4929: goto B4929;
      4939: goto B4939;
      4941: goto B4941;
      4949: goto B4949;
      4958: goto B4958;
      4960: goto B4960;
      4984: goto B4984;
      4988: goto B4988;
      4998: goto B4998;
      5010: goto B5010;
      5034: goto B5034;
      5049: goto B5049;
      5053: goto B5053;
      5064: goto B5064;
    else D.Trap('invalid continuation') end;
  B4596:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 4612;
    D.Invoke(D.Target(7),12);
    Exit;
  B4612:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4621); goto B4621 end else begin D.Step(4619); goto B4619 end;
  B4619:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 67);
    if v5=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4631); goto B4631 end;
  B4631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 65);
    if v6=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4643); goto B4643 end;
  B4643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 83);
    if v6=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4655); goto B4655 end;
  B4655:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 72);
    if v6=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4667); goto B4667 end;
  B4667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4687); goto B4687 end;
  B4685:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 4696;
    D.Invoke(D.Target(7),12);
    Exit;
  B4696:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4758); goto B4758 end else begin D.Step(4703); goto B4703 end;
  B4703:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 77);
    if v5=0 then begin D.Step(4758); goto B4758 end else begin D.Step(4713); goto B4713 end;
  B4713:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 69);
    if v6=0 then begin D.Step(4758); goto B4758 end else begin D.Step(4725); goto B4725 end;
  B4725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 77);
    if v6=0 then begin D.Step(4758); goto B4758 end else begin D.Step(4737); goto B4737 end;
  B4737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(4758); goto B4758 end else begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    begin D.Step(4837); goto B4837 end;
  B4758:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4821); goto B4821 end else begin D.Step(4765); goto B4765 end;
  B4765:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 83);
    if v5=0 then begin D.Step(4821); goto B4821 end else begin D.Step(4775); goto B4775 end;
  B4775:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 89);
    if v6=0 then begin D.Step(4821); goto B4821 end else begin D.Step(4787); goto B4787 end;
  B4787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 78);
    if v6=0 then begin D.Step(4821); goto B4821 end else begin D.Step(4799); goto B4799 end;
  B4799:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 67);
    if v6=0 then begin D.Step(4821); goto B4821 end else begin D.Step(4811); goto B4811 end;
  B4811:
    D.Words[D.Global(12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4831;
    D.Invoke(D.Target(7),15);
    Exit;
  B4831:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4837); goto B4837 end else begin D.Step(4835); goto B4835 end;
  B4835:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4837:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 4846;
    D.Invoke(D.Target(7),12);
    Exit;
  B4846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4856;
    D.Invoke(D.Target(7),15);
    Exit;
  B4856:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4862); goto B4862 end else begin D.Step(4860); goto B4860 end;
  B4860:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4862:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4883); goto B4883 end else begin D.Step(4867); goto B4867 end;
  B4867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 75);
    if v5=0 then begin D.Step(4883); goto B4883 end else begin D.Step(4877); goto B4877 end;
  B4877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4883); goto B4883 end;
  B4883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(4891); goto B4891 end else begin D.Step(4889); goto B4889 end;
  B4889:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4913); goto B4913 end else begin D.Step(4897); goto B4897 end;
  B4897:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4905;
    D.Invoke(D.Target(3),28);
    Exit;
  B4905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4913); goto B4913 end else begin D.Step(4911); goto B4911 end;
  B4911:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4913:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4998); goto B4998 end else begin D.Step(4921); goto B4921 end;
  B4921:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4939); goto B4939 end end else begin D.Step(4929); goto B4929 end;
  B4929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1024));
    v6 := Ord(v2 < v5);
    D.ResultWord(v6);
    begin D.Step(4939); goto B4939 end;
  B4939:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4958); goto B4958 end end else begin D.Step(4941); goto B4941 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4949); goto B4949 end;
  B4949:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 < v7);
    D.ResultWord(v8);
    begin D.Step(4958); goto B4958 end;
  B4958:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4988); goto B4988 end else begin D.Step(4960); goto B4960 end;
  B4960:
    v1 := D.Pool()+32;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Store(v10);
    v11 := D.ExternalWord(D.Target(3),14);
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4984;
    D.IndirectCall();
    Exit;
  B4984:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4988:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(4921); goto B4921 end else begin D.Step(4998); goto B4998 end;
  B4998:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5064); goto B5064 end else begin D.Step(5010); goto B5010 end;
  B5010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+0)] := 305419896;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 <> 305419896);
    if v7=0 then begin D.Step(5053); goto B5053 end else begin D.Step(5034); goto B5034 end;
  B5034:
    v1 := D.Pool()+43;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(3),14);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5049;
    D.IndirectCall();
    Exit;
  B5049:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (256));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5010); goto B5010 end else begin D.Step(5064); goto B5064 end;
  B5064:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5066, B5081, B5088, B5089, B5099, B5111, B5123, B5135, B5147, B5153, B5154, B5163, B5174, B5179, B5180, B5198;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5066: goto B5066;
      5081: goto B5081;
      5088: goto B5088;
      5089: goto B5089;
      5099: goto B5099;
      5111: goto B5111;
      5123: goto B5123;
      5135: goto B5135;
      5147: goto B5147;
      5153: goto B5153;
      5154: goto B5154;
      5163: goto B5163;
      5174: goto B5174;
      5179: goto B5179;
      5180: goto B5180;
      5198: goto B5198;
    else D.Trap('invalid continuation') end;
  B5066:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 5081;
    D.Invoke(D.Target(7),12);
    Exit;
  B5081:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5089); goto B5089 end else begin D.Step(5088); goto B5088 end;
  B5088:
    D.ReturnFrame();
    Exit;
  B5089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 82);
    if v5=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5099); goto B5099 end;
  B5099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 79);
    if v6=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5111); goto B5111 end;
  B5111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 79);
    if v6=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5123); goto B5123 end;
  B5123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 84);
    if v6=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5135); goto B5135 end;
  B5135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(5153); goto B5153 end else begin D.Step(5147); goto B5147 end;
  B5147:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5154); goto B5154 end;
  B5153:
    D.ReturnFrame();
    Exit;
  B5154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 5163;
    D.Invoke(D.Target(7),12);
    Exit;
  B5163:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 5174;
    D.Invoke(D.Target(7),13);
    Exit;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5180); goto B5180 end else begin D.Step(5179); goto B5179 end;
  B5179:
    D.ReturnFrame();
    Exit;
  B5180:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 5198;
    D.Invoke(D.Target(7),9);
    Exit;
  B5198:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5201, B5212, B5219, B5221, B5229, B5231, B5240, B5252, B5254, B5258, B5260, B5265, B5277, B5282, B5285, B5289;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5201: goto B5201;
      5212: goto B5212;
      5219: goto B5219;
      5221: goto B5221;
      5229: goto B5229;
      5231: goto B5231;
      5240: goto B5240;
      5252: goto B5252;
      5254: goto B5254;
      5258: goto B5258;
      5260: goto B5260;
      5265: goto B5265;
      5277: goto B5277;
      5282: goto B5282;
      5285: goto B5285;
      5289: goto B5289;
    else D.Trap('invalid continuation') end;
  B5201:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5212); goto B5212 end;
  B5212:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5219;
    D.Invoke(D.Target(3),52);
    Exit;
  B5219:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5260); goto B5260 end else begin D.Step(5221); goto B5221 end;
  B5221:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5229;
    D.Enter(42,D.Frame^);
    Exit;
  B5229:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5254); goto B5254 end else begin D.Step(5231); goto B5231 end;
  B5231:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5212); goto B5212 end else begin D.Step(5240); goto B5240 end;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 5252;
    D.Enter(34,D.Frame^);
    Exit;
  B5252:
    begin D.Step(5212); goto B5212 end;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5258;
    D.Enter(43,D.Frame^);
    Exit;
  B5258:
    begin D.Step(5212); goto B5212 end;
  B5260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(5289); goto B5289 end else begin D.Step(5265); goto B5265 end;
  B5265:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    v1 := D.Words[D.Global(22)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5277;
    D.Invoke(D.Target(3),28);
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5285); goto B5285 end else begin D.Step(5282); goto B5282 end;
  B5282:
    PC := 5285;
    D.Invoke(D.Target(6),7);
    Exit;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5289;
    D.Enter(34,D.Frame^);
    Exit;
  B5289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5290, B5299, B5306, B5317, B5334, B5339, B5342, B5345, B5347, B5358, B5362, B5366, B5378;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5290: goto B5290;
      5299: goto B5299;
      5306: goto B5306;
      5317: goto B5317;
      5334: goto B5334;
      5339: goto B5339;
      5342: goto B5342;
      5345: goto B5345;
      5347: goto B5347;
      5358: goto B5358;
      5362: goto B5362;
      5366: goto B5366;
      5378: goto B5378;
    else D.Trap('invalid continuation') end;
  B5290:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 5299;
    D.Invoke(D.Target(3),18);
    Exit;
  B5299:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5306;
    D.Invoke(D.Target(3),11);
    Exit;
  B5306:
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 63;
    begin D.Step(5317); goto B5317 end;
  B5317:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5317); goto B5317 end else begin D.Step(5334); goto B5334 end;
  B5334:
    v1 := D.Global(22);
    D.ResultWord(v1);
    PC := 5339;
    D.Invoke(D.Target(3),26);
    Exit;
  B5339:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5345); goto B5345 end else begin D.Step(5342); goto B5342 end;
  B5342:
    D.Trap('TRAP 72');
    Exit;
  B5345:
    PC := 5347;
    D.Enter(44,D.Frame^);
    Exit;
  B5347:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Token(0,35);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 5358;
    D.Invoke(D.Target(3),41);
    Exit;
  B5358:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(5366); goto B5366 end else begin D.Step(5362); goto B5362 end;
  B5362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 5378;
    D.Invoke(D.Target(3),2);
    Exit;
  B5378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5379, B5395, B5398, B5428, B5434, B5441;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5379: goto B5379;
      5395: goto B5395;
      5398: goto B5398;
      5428: goto B5428;
      5434: goto B5434;
      5441: goto B5441;
    else D.Trap('invalid continuation') end;
  B5379:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := Ord(v6 <> 64);
    if v7=0 then begin D.Step(5398); goto B5398 end else begin D.Step(5395); goto B5395 end;
  B5395:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B5398:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v13);
    PC := 5428;
    D.Invoke(D.Target(3),15);
    Exit;
  B5428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 5434;
    D.IndirectCall();
    Exit;
  B5434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 5441;
    D.Invoke(D.Target(3),12);
    Exit;
  B5441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5444, B5458, B5459, B5489, B5495, B5502;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5444: goto B5444;
      5458: goto B5458;
      5459: goto B5459;
      5489: goto B5489;
      5495: goto B5495;
      5502: goto B5502;
    else D.Trap('invalid continuation') end;
  B5444:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 <> 64);
    if v5=0 then begin D.Step(5459); goto B5459 end else begin D.Step(5458); goto B5458 end;
  B5458:
    D.ReturnFrame();
    Exit;
  B5459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+4)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v11);
    PC := 5489;
    D.Invoke(D.Target(3),15);
    Exit;
  B5489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 5495;
    D.IndirectCall();
    Exit;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 5502;
    D.Invoke(D.Target(3),12);
    Exit;
  B5502:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5503, B5511;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5503: goto B5503;
      5511: goto B5511;
    else D.Trap('invalid continuation') end;
  B5503:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+20);
    D.ResultWord(v3);
    PC := 5511;
    D.Invoke(D.Target(3),15);
    Exit;
  B5511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B5517, B5525;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5517: goto B5517;
      5525: goto B5525;
    else D.Trap('invalid continuation') end;
  B5517:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+20);
    D.ResultWord(v3);
    PC := 5525;
    D.Invoke(D.Target(3),12);
    Exit;
  B5525:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5526, B5537;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5526: goto B5526;
      5537: goto B5537;
    else D.Trap('invalid continuation') end;
  B5526:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5537;
    D.Invoke(D.Target(3),29);
    Exit;
  B5537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5538, B5556, B5563, B5566, B5572, B5581, B5582, B5597, B5602, B5609, B5624, B5626, B5632, B5642, B5651, B5653, B5654, B5660, B5669, B5671, B5672, B5690, B5699, B5714, B5719, B5726, B5762, B5768, B5781, B5787, B5789, B5790, B5803, B5805, B5812, B5850, B5852, B5859, B5896, B5905, B5916, B5921, B5928, B5969, B5975, B5988, B5994, B5996, B5997, B6099, B6107, B6151, B6166, B6184, B6191, B6194, B6210, B6220, B6237, B6245, B6259, B6264, B6274, B6279, B6293, B6298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43: LongInt;
  begin
    case PC of
      5538: goto B5538;
      5556: goto B5556;
      5563: goto B5563;
      5566: goto B5566;
      5572: goto B5572;
      5581: goto B5581;
      5582: goto B5582;
      5597: goto B5597;
      5602: goto B5602;
      5609: goto B5609;
      5624: goto B5624;
      5626: goto B5626;
      5632: goto B5632;
      5642: goto B5642;
      5651: goto B5651;
      5653: goto B5653;
      5654: goto B5654;
      5660: goto B5660;
      5669: goto B5669;
      5671: goto B5671;
      5672: goto B5672;
      5690: goto B5690;
      5699: goto B5699;
      5714: goto B5714;
      5719: goto B5719;
      5726: goto B5726;
      5762: goto B5762;
      5768: goto B5768;
      5781: goto B5781;
      5787: goto B5787;
      5789: goto B5789;
      5790: goto B5790;
      5803: goto B5803;
      5805: goto B5805;
      5812: goto B5812;
      5850: goto B5850;
      5852: goto B5852;
      5859: goto B5859;
      5896: goto B5896;
      5905: goto B5905;
      5916: goto B5916;
      5921: goto B5921;
      5928: goto B5928;
      5969: goto B5969;
      5975: goto B5975;
      5988: goto B5988;
      5994: goto B5994;
      5996: goto B5996;
      5997: goto B5997;
      6099: goto B6099;
      6107: goto B6107;
      6151: goto B6151;
      6166: goto B6166;
      6184: goto B6184;
      6191: goto B6191;
      6194: goto B6194;
      6210: goto B6210;
      6220: goto B6220;
      6237: goto B6237;
      6245: goto B6245;
      6259: goto B6259;
      6264: goto B6264;
      6274: goto B6274;
      6279: goto B6279;
      6293: goto B6293;
      6298: goto B6298;
    else D.Trap('invalid continuation') end;
  B5538:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := Ord(v6 <> 64);
    if v7=0 then begin D.Step(5563); goto B5563 end else begin D.Step(5556); goto B5556 end;
  B5556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 142;
    D.ReturnFrame();
    Exit;
  B5563:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5566;
    D.Enter(33,D.Frame^);
    Exit;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 5572;
    D.Enter(19,D.Frame^);
    Exit;
  B5572:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+34)];
    if v5=0 then begin D.Step(5582); goto B5582 end else begin D.Step(5581); goto B5581 end;
  B5581:
    D.ReturnFrame();
    Exit;
  B5582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.ExternalWord(D.Target(3),9);
    v5 := D.Check(D.Frame^+10);
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5597;
    D.Invoke(D.Target(3),28);
    Exit;
  B5597:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5609); goto B5609 end else begin D.Step(5602); goto B5602 end;
  B5602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 128;
    D.ReturnFrame();
    Exit;
  B5609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5626); goto B5626 end else begin D.Step(5624); goto B5624 end;
  B5624:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(5626); goto B5626 end;
  B5626:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5632;
    D.Invoke(D.Target(6),1);
    Exit;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5642;
    D.Enter(46,D.Frame^);
    Exit;
  B5642:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+34)];
    if v5=0 then begin D.Step(5654); goto B5654 end else begin D.Step(5651); goto B5651 end;
  B5651:
    PC := 5653;
    D.Enter(51,D.Frame^);
    Exit;
  B5653:
    D.ReturnFrame();
    Exit;
  B5654:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 5660;
    D.Enter(19,D.Frame^);
    Exit;
  B5660:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+34)];
    if v5=0 then begin D.Step(5672); goto B5672 end else begin D.Step(5669); goto B5669 end;
  B5669:
    PC := 5671;
    D.Enter(51,D.Frame^);
    Exit;
  B5671:
    D.ReturnFrame();
    Exit;
  B5672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(Int64(v1)+31)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := Ord(v6 <> v8);
    if v9=0 then begin D.Step(5726); goto B5726 end else begin D.Step(5690); goto B5690 end;
  B5690:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5699;
    D.Invoke(D.Target(3),29);
    Exit;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.ExternalWord(D.Target(3),9);
    v5 := D.Check(D.Frame^+10);
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5714;
    D.Invoke(D.Target(3),28);
    Exit;
  B5714:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5726); goto B5726 end else begin D.Step(5719); goto B5719 end;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 128;
    D.ReturnFrame();
    Exit;
  B5726:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(12) - (v6));
    v8 := LongInt(Cardinal(1) shl (v7 and 31));
    D.Words[D.Check(Int64(v4)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+6)] := 1;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+2)] := 0;
    v15 := D.Words[D.Check(D.Frame^+6)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+7)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v16);
    PC := 5762;
    D.Invoke(D.Target(3),15);
    Exit;
  B5762:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 5768;
    D.IndirectCall();
    Exit;
  B5768:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+34)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    PC := 5781;
    D.Invoke(D.Target(3),12);
    Exit;
  B5781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    if v2=0 then begin D.Step(5790); goto B5790 end else begin D.Step(5787); goto B5787 end;
  B5787:
    PC := 5789;
    D.Enter(51,D.Frame^);
    Exit;
  B5789:
    D.ReturnFrame();
    Exit;
  B5790:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 4544579);
    if v3=0 then begin D.Step(5812); goto B5812 end else begin D.Step(5803); goto B5803 end;
  B5803:
    PC := 5805;
    D.Enter(51,D.Frame^);
    Exit;
  B5805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 164;
    D.ReturnFrame();
    Exit;
  B5812:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+12)];
    v10 := LongInt(Cardinal(1024) shl (v9 and 31));
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Check(Int64(v11)+31);
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Check(Int64(v14)+31);
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := LongInt(Int64(v16) - (512));
    v18 := Ord(v15 >= v17);
    if v18=0 then begin D.Step(5859); goto B5859 end else begin D.Step(5850); goto B5850 end;
  B5850:
    PC := 5852;
    D.Enter(51,D.Frame^);
    Exit;
  B5852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 165;
    D.ReturnFrame();
    Exit;
  B5859:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+31);
    v3 := SarLongInt(v2,5 and 31);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Check(Int64(v7)+16);
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+13)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+6)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+13)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := v13 and not (v16);
    v18 := SarLongInt(v17,2 and 31);
    D.Words[D.Check(D.Frame^+15)] := v18;
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(5997); goto B5997 end else begin D.Step(5896); goto B5896 end;
  B5896:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5905;
    D.Invoke(D.Target(3),29);
    Exit;
  B5905:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.ExternalWord(D.Target(3),9);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5916;
    D.Invoke(D.Target(3),28);
    Exit;
  B5916:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5928); goto B5928 end else begin D.Step(5921); goto B5921 end;
  B5921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 128;
    D.ReturnFrame();
    Exit;
  B5928:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := LongInt(Int64(12) - (v5));
    v7 := LongInt(Cardinal(1) shl (v6 and 31));
    D.Words[D.Check(Int64(v3)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+31)];
    v18 := SarLongInt(v15,v17 and 31);
    D.Words[D.Check(Int64(v14)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+7)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v20);
    PC := 5969;
    D.Invoke(D.Target(3),15);
    Exit;
  B5969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 5975;
    D.IndirectCall();
    Exit;
  B5975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+34)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    PC := 5988;
    D.Invoke(D.Target(3),12);
    Exit;
  B5988:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    if v2=0 then begin D.Step(5997); goto B5997 end else begin D.Step(5994); goto B5994 end;
  B5994:
    PC := 5996;
    D.Enter(51,D.Frame^);
    Exit;
  B5996:
    D.ReturnFrame();
    Exit;
  B5997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+24)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+16);
    D.Words[D.Check(Int64(v7)+28)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Check(Int64(v11)+16);
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Check(Int64(v13)+31);
    v15 := SarLongInt(v14,5 and 31);
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(Int64(v10)+25)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(D.Frame^+14)];
    v19 := D.Check(Int64(v18)+31);
    v20 := SarLongInt(v19,5 and 31);
    v21 := LongInt(Int64(v20) - (1));
    D.Words[D.Check(Int64(v17)+29)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Check(Int64(v23)+31);
    v25 := SarLongInt(v24,5 and 31);
    v26 := LongInt(Int64(v25) - (1));
    D.Words[D.Check(Int64(v22)+26)] := v26;
    v27 := D.Words[D.Check(D.Frame^+6)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(D.Frame^+6)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(Int64(v28)+19)];
    v30 := LongInt(Int64(v29) + (1023));
    v31 := SarLongInt(v30,10 and 31);
    v32 := LongInt(Int64(1) + (v31));
    D.Words[D.Check(Int64(v27)+32)] := v32;
    v33 := D.Words[D.Check(D.Frame^+6)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(D.Frame^+6)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(Int64(v34)+32)];
    v36 := D.Words[D.Check(D.Frame^+13)];
    v37 := D.Check(Int64(v36)+63);
    v38 := SarLongInt(v37,6 and 31);
    v39 := LongInt(Int64(v35) + (v38));
    v40 := LongInt(Int64(v39) - (1));
    D.Words[D.Check(Int64(v33)+33)] := v40;
    v41 := D.Words[D.Check(D.Frame^+6)];
    if v41=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v41)+34)] := 0;
    v42 := D.Words[D.Check(D.Frame^+6)];
    if v42=$7FFFFF80 then D.Trap('NIL');
    v43 := D.Check(Int64(v42)+36);
    D.ResultWord(v43);
    D.ResultWord(3);
    PC := 6099;
    D.Invoke(D.Target(6),5);
    Exit;
  B6099:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (31);
    D.Words[D.Check(D.Frame^+15)] := v2;
    if v2=0 then begin D.Step(6151); goto B6151 end else begin D.Step(6107); goto B6107 end;
  B6107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+29)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+28)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+29)];
    if (v8<0) or (v8>65535) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+15)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Int64(31) - (v10));
    v12 := Ord(v11 >= 0);
    v13 := LongInt(RorDWord(Cardinal(v12),1 and 31));
    v14 := SarLongInt(v13,v11 and 31);
    v15 := v9 and not (v14);
    D.Words[D.Check(Int64(v2)+(v4))] := v15;
    begin D.Step(6151); goto B6151 end;
  B6151:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+29)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6220); goto B6220 end else begin D.Step(6166); goto B6166 end;
  B6166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := -(1);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(6191); goto B6191 end else begin D.Step(6184); goto B6184 end;
  B6184:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],32);
    begin D.Step(6210); goto B6210 end;
  B6191:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6194); goto B6194 end;
  B6194:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := v2 and (1);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := v4 and not (1);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(6194); goto B6194 end else begin D.Step(6210); goto B6210 end;
  B6210:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6166); goto B6166 end else begin D.Step(6220); goto B6220 end;
  B6220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(12) - (v6));
    v8 := LongInt(Cardinal(v4) shl (v7 and 31));
    v9 := LongInt(Int64(v3) - (v8));
    D.Words[D.Check(Int64(v1)+16)] := v9;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(6237); goto B6237 end;
  B6237:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+29)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6264); goto B6264 end else begin D.Step(6245); goto B6245 end;
  B6245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6264); goto B6264 end else begin D.Step(6259); goto B6259 end;
  B6259:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6237); goto B6237 end;
  B6264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+30)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+26)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(6274); goto B6274 end;
  B6274:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6298); goto B6298 end else begin D.Step(6279); goto B6279 end;
  B6279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+25)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6298); goto B6298 end else begin D.Step(6293); goto B6293 end;
  B6293:
    v1 := D.Check(D.Frame^+15);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(6274); goto B6274 end;
  B6298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+26)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v1)+27)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+34)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B6314, B6344, B6346, B6353, B6378, B6382, B6421, B6426, B6434, B6455, B6461, B6463, B6495, B6501, B6503, B6542, B6548, B6555, B6564, B6569, B6573, B6582, B6595, B6600, B6608, B6629, B6635, B6672, B6678, B6685, B6689, B6700, B6729, B6733, B6742, B6749;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      6314: goto B6314;
      6344: goto B6344;
      6346: goto B6346;
      6353: goto B6353;
      6378: goto B6378;
      6382: goto B6382;
      6421: goto B6421;
      6426: goto B6426;
      6434: goto B6434;
      6455: goto B6455;
      6461: goto B6461;
      6463: goto B6463;
      6495: goto B6495;
      6501: goto B6501;
      6503: goto B6503;
      6542: goto B6542;
      6548: goto B6548;
      6555: goto B6555;
      6564: goto B6564;
      6569: goto B6569;
      6573: goto B6573;
      6582: goto B6582;
      6595: goto B6595;
      6600: goto B6600;
      6608: goto B6608;
      6629: goto B6629;
      6635: goto B6635;
      6672: goto B6672;
      6678: goto B6678;
      6685: goto B6685;
      6689: goto B6689;
      6700: goto B6700;
      6729: goto B6729;
      6733: goto B6733;
      6742: goto B6742;
      6749: goto B6749;
    else D.Trap('invalid continuation') end;
  B6314:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+36);
    D.ForwardWords(v3,v5,4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := v7 or (v9);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := v10 or (v12);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := v13 or (v15);
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(6346); goto B6346 end else begin D.Step(6344); goto B6344 end;
  B6344:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(6382); goto B6382 end else begin D.Step(6353); goto B6353 end;
  B6353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+15)] := -2147482623;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(12) - (v4));
    v6 := LongInt(Cardinal(1) shl (v5 and 31));
    D.Words[D.Check(Int64(v2)+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+15)];
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(v9);
    PC := 6378;
    D.Enter(26,D.Frame^);
    Exit;
  B6378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B6382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+35)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+31)];
    v6 := SarLongInt(v3,v5 and 31);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 4;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Check(Int64(v12)+36);
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v14;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(6421); goto B6421 end;
  B6421:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6455); goto B6455 end else begin D.Step(6426); goto B6426 end;
  B6426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6455); goto B6455 end else begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := v5 and (1);
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 and (1);
    Inc(D.Words[D.Check(v7)],v9);
    begin D.Step(6421); goto B6421 end;
  B6455:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 >= v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6569); goto B6569 end else begin D.Step(6461); goto B6461 end;
  B6461:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(6463); goto B6463 end;
  B6463:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(RolDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := v10 and (1);
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.Check(D.Frame^+9);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := v13 and (1);
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := Ord(v15 = v16);
    if v17<>0 then begin D.ResultWord(1); begin D.Step(6501); goto B6501 end end else begin D.Step(6495); goto B6495 end;
  B6495:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(6501); goto B6501 end;
  B6501:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6463); goto B6463 end else begin D.Step(6503); goto B6503 end;
  B6503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(12) - (v7));
    v9 := LongInt(Cardinal(1) shl (v8 and 31));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v5)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+2)] := 0;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+18)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+31)];
    v19 := LongInt(Cardinal(v16) shl (v18 and 31));
    v20 := LongInt(Int64(v15) + (v19));
    D.Words[D.Check(Int64(v13)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+7)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v22);
    PC := 6542;
    D.Invoke(D.Target(3),15);
    Exit;
  B6542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 6548;
    D.IndirectCall();
    Exit;
  B6548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 6555;
    D.Invoke(D.Target(3),12);
    Exit;
  B6555:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(6421); goto B6421 end else begin D.Step(6564); goto B6564 end;
  B6564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(6421); goto B6421 end;
  B6569:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6582); goto B6582 end else begin D.Step(6573); goto B6573 end;
  B6573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+36);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v2,v3,4);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6582:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+36);
    D.ForwardWords(v1,v3,4);
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(6595); goto B6595 end;
  B6595:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6629); goto B6629 end else begin D.Step(6600); goto B6600 end;
  B6600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6629); goto B6629 end else begin D.Step(6608); goto B6608 end;
  B6608:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := v5 and (1);
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 and (1);
    Inc(D.Words[D.Check(v7)],v9);
    begin D.Step(6595); goto B6595 end;
  B6629:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 >= v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6729); goto B6729 end else begin D.Step(6635); goto B6635 end;
  B6635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(12) - (v4));
    v6 := LongInt(Cardinal(1) shl (v5 and 31));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v2)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+2)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+18)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+31)];
    v16 := LongInt(Cardinal(v13) shl (v15 and 31));
    v17 := LongInt(Int64(v12) + (v16));
    D.Words[D.Check(Int64(v10)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+7)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v19);
    PC := 6672;
    D.Invoke(D.Target(3),15);
    Exit;
  B6672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 6678;
    D.IndirectCall();
    Exit;
  B6678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 6685;
    D.Invoke(D.Target(3),12);
    Exit;
  B6685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(6700); goto B6700 end else begin D.Step(6689); goto B6689 end;
  B6689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+15)] := v6;
    begin D.Step(6700); goto B6700 end;
  B6700:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(RolDWord(Cardinal(v7),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Check(D.Frame^+8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := v10 and (1);
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.Check(D.Frame^+9);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := v13 and (1);
    Inc(D.Words[D.Check(v12)],v14);
    begin D.Step(6595); goto B6595 end;
  B6729:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6742); goto B6742 end else begin D.Step(6733); goto B6733 end;
  B6733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+36);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v2,v3,4);
    begin D.Step(6749); goto B6749 end;
  B6742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6749;
    D.Enter(26,D.Frame^);
    Exit;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6751, B6755, B6769, B6804;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6751: goto B6751;
      6755: goto B6755;
      6769: goto B6769;
      6804: goto B6804;
    else D.Trap('invalid continuation') end;
  B6751:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 6755;
    D.Enter(33,D.Frame^);
    Exit;
  B6755:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+18);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+19)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6769;
    D.Invoke(D.Target(3),29);
    Exit;
  B6769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+19)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+26)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+29)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+28)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+25)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+24)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 6804;
    D.Enter(47,D.Frame^);
    Exit;
  B6804:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B6805, B6814, B6819, B6826, B6838, B6844, B6850, B6854, B6856, B6863, B6868, B6873, B6880, B6888, B6895, B6918, B6925, B6983, B6991, B7003, B7014, B7022, B7078, B7183, B7198;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      6805: goto B6805;
      6814: goto B6814;
      6819: goto B6819;
      6826: goto B6826;
      6838: goto B6838;
      6844: goto B6844;
      6850: goto B6850;
      6854: goto B6854;
      6856: goto B6856;
      6863: goto B6863;
      6868: goto B6868;
      6873: goto B6873;
      6880: goto B6880;
      6888: goto B6888;
      6895: goto B6895;
      6918: goto B6918;
      6925: goto B6925;
      6983: goto B6983;
      6991: goto B6991;
      7003: goto B7003;
      7014: goto B7014;
      7022: goto B7022;
      7078: goto B7078;
      7183: goto B7183;
      7198: goto B7198;
    else D.Trap('invalid continuation') end;
  B6805:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(6814); goto B6814 end;
  B6814:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6868); goto B6868 end else begin D.Step(6819); goto B6819 end;
  B6819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(6868); goto B6868 end else begin D.Step(6826); goto B6826 end;
  B6826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 = 32);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6854); goto B6854 end end else begin D.Step(6838); goto B6838 end;
  B6838:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 47);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6854); goto B6854 end end else begin D.Step(6844); goto B6844 end;
  B6844:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6854); goto B6854 end end else begin D.Step(6850); goto B6850 end;
  B6850:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 92);
    D.ResultWord(v2);
    begin D.Step(6854); goto B6854 end;
  B6854:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6863); goto B6863 end else begin D.Step(6856); goto B6856 end;
  B6856:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 131;
    D.ReturnFrame();
    Exit;
  B6863:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6814); goto B6814 end;
  B6868:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(6880); goto B6880 end else begin D.Step(6873); goto B6873 end;
  B6873:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 131;
    D.ReturnFrame();
    Exit;
  B6880:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6895); goto B6895 end else begin D.Step(6888); goto B6888 end;
  B6888:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 164;
    D.ReturnFrame();
    Exit;
  B6895:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Cardinal(1024) shl (v2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+31);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(Int64(v7)+31);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) - (512));
    v11 := Ord(v8 >= v10);
    if v11=0 then begin D.Step(6925); goto B6925 end else begin D.Step(6918); goto B6918 end;
  B6918:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 165;
    D.ReturnFrame();
    Exit;
  B6925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(Int64(v1)+31)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v5)+31);
    v7 := SarLongInt(v6,5 and 31);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Check(Int64(v8)+31);
    v10 := SarLongInt(v9,5 and 31);
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Check(Int64(v11)+16);
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+13)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+8)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+13)];
    v22 := LongInt(Int64(v21) - (1));
    v23 := v19 and not (v22);
    v24 := SarLongInt(v23,2 and 31);
    D.Words[D.Check(Int64(v14)+19)] := v24;
    v25 := D.ExternalWord(D.Target(3),9);
    v26 := D.Words[D.Check(D.Frame^+8)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := D.Check(Int64(v26)+18);
    v28 := D.Words[D.Check(D.Frame^+8)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(Int64(v28)+19)];
    D.ResultWord(v25);
    D.ResultWord(v27);
    D.ResultWord(v29);
    PC := 6983;
    D.Invoke(D.Target(3),28);
    Exit;
  B6983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7003); goto B7003 end else begin D.Step(6991); goto B6991 end;
  B6991:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 128;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+19)] := 0;
    D.ReturnFrame();
    Exit;
  B7003:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7014;
    D.Invoke(D.Target(6),3);
    Exit;
  B7014:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+36);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 7022;
    D.Invoke(D.Target(6),5);
    Exit;
  B7022:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+6)] := 4544579;
    v9 := D.Words[D.Check(D.Frame^+11)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.ExternalWord(D.Target(3),6);
    v11 := KronosDivide(v10,1342177279,kdMod);
    v12 := D.ExternalWord(D.Target(3),4);
    v13 := KronosDivide(v12,1342177279,kdMod);
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v9)+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v15);
    D.ResultWord(7);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 7078;
    D.Invoke(D.Target(7),3);
    Exit;
  B7078:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(Int64(v1)+28)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Check(Int64(v7)+16);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(Int64(v9)+31);
    v11 := SarLongInt(v10,5 and 31);
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(Int64(v5)+25)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Check(Int64(v14)+31);
    v16 := SarLongInt(v15,5 and 31);
    v17 := LongInt(Int64(v16) - (1));
    D.Words[D.Check(Int64(v13)+29)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Check(Int64(v19)+31);
    v21 := SarLongInt(v20,5 and 31);
    v22 := LongInt(Int64(v21) - (1));
    D.Words[D.Check(Int64(v18)+26)] := v22;
    v23 := D.Words[D.Check(D.Frame^+8)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v23)+27)] := 0;
    v24 := D.Words[D.Check(D.Frame^+8)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v24)+30)] := 0;
    v25 := D.Words[D.Check(D.Frame^+8)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+8)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := D.Words[D.Check(Int64(v26)+19)];
    v28 := LongInt(Int64(v27) + (1023));
    v29 := SarLongInt(v28,10 and 31);
    v30 := LongInt(Int64(1) + (v29));
    D.Words[D.Check(Int64(v25)+32)] := v30;
    v31 := D.Words[D.Check(D.Frame^+8)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(D.Frame^+8)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(Int64(v32)+32)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Check(Int64(v34)+63);
    v36 := SarLongInt(v35,6 and 31);
    v37 := LongInt(Int64(v33) + (v36));
    v38 := LongInt(Int64(v37) - (1));
    D.Words[D.Check(Int64(v31)+33)] := v38;
    v39 := D.Words[D.Check(D.Frame^+8)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    v40 := D.Words[D.Check(Int64(v39)+28)];
    v41 := D.Words[D.Check(D.Frame^+8)];
    if v41=$7FFFFF80 then D.Trap('NIL');
    v42 := D.Words[D.Check(Int64(v41)+29)];
    v43 := LongInt(Int64(v42) + (1));
    v44 := -(1);
    D.ResultWord(v40);
    D.ResultWord(v43);
    D.ResultWord(v44);
    PC := 7183;
    D.Invoke(D.Target(6),4);
    Exit;
  B7183:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+26)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7198;
    D.Invoke(D.Target(6),4);
    Exit;
  B7198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B7199, B7215, B7227, B7239, B7244, B7301, B7315;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      7199: goto B7199;
      7215: goto B7215;
      7227: goto B7227;
      7239: goto B7239;
      7244: goto B7244;
      7301: goto B7301;
      7315: goto B7315;
    else D.Trap('invalid continuation') end;
  B7199:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(7315); goto B7315 end else begin D.Step(7215); goto B7215 end;
  B7215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(7301); goto B7301 end else begin D.Step(7227); goto B7227 end;
  B7227:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+30)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(7244); goto B7244 end else begin D.Step(7239); goto B7239 end;
  B7239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+30)] := v2;
    begin D.Step(7244); goto B7244 end;
  B7244:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := v5 and (31);
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Check(Int64(v8)+16);
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+12)];
    v12 := LongInt(Int64(12) - (v11));
    v13 := LongInt(Cardinal(1) shl (v12 and 31));
    Dec(D.Words[D.Check(v9)],v13);
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Check(Int64(v14)+16);
    v16 := D.Words[D.Check(D.Frame^+8)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+31)];
    v18 := SarLongInt(v15,v17 and 31);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Check(Int64(v19)+36);
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := SarLongInt(v21,5 and 31);
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+11)];
    v25 := v24 and (31);
    if (v25<0) or (v25>31) then D.Trap('range');
    v26 := D.Check(v23);
    if Cardinal(v25)>31 then D.Trap('set element');
    D.Words[v26] := D.Words[v26] or (1 shl v25);
    v27 := D.Words[D.Check(D.Frame^+8)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v27)+35)] := 1;
    begin D.Step(7301); goto B7301 end;
  B7301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(7215); goto B7215 end else begin D.Step(7315); goto B7315 end;
  B7315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B7316, B7335, B7350, B7379, B7381, B7385, B7390, B7395, B7398, B7403, B7410, B7417, B7426, B7433, B7438, B7452, B7459, B7466, B7536;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      7316: goto B7316;
      7335: goto B7335;
      7350: goto B7350;
      7379: goto B7379;
      7381: goto B7381;
      7385: goto B7385;
      7390: goto B7390;
      7395: goto B7395;
      7398: goto B7398;
      7403: goto B7403;
      7410: goto B7410;
      7417: goto B7417;
      7426: goto B7426;
      7433: goto B7433;
      7438: goto B7438;
      7452: goto B7452;
      7459: goto B7459;
      7466: goto B7466;
      7536: goto B7536;
    else D.Trap('invalid continuation') end;
  B7316:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(7350); goto B7350 end else begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(7335); goto B7335 end else begin D.Step(7350); goto B7350 end;
  B7350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+30)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+29)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+28)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+16)] := v11;
    v12 := Ord(v7 <= v11);
    if v12=0 then begin D.Step(7536); goto B7536 end else begin D.Step(7379); goto B7379 end;
  B7379:
    begin D.Step(7385); goto B7385 end;
  B7381:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(7385); goto B7385 end;
  B7385:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(7395); goto B7395 end end else begin D.Step(7390); goto B7390 end;
  B7390:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(7395); goto B7395 end;
  B7395:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7381); goto B7381 end else begin D.Step(7398); goto B7398 end;
  B7398:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(7417); goto B7417 end else begin D.Step(7403); goto B7403 end;
  B7403:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7410;
    D.Enter(54,D.Frame^);
    Exit;
  B7410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 167;
    D.ReturnFrame();
    Exit;
  B7417:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    begin D.Step(7433); goto B7433 end;
  B7426:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v3;
    begin D.Step(7433); goto B7433 end;
  B7433:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7438); goto B7438 end;
  B7438:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(7466); goto B7466 end else begin D.Step(7452); goto B7452 end;
  B7452:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7459;
    D.Enter(54,D.Frame^);
    Exit;
  B7459:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 164;
    D.ReturnFrame();
    Exit;
  B7466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v6);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] and not (1 shl v7);
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Check(Int64(v9)+16);
    v11 := D.Words[D.Check(D.Frame^+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := LongInt(Int64(12) - (v12));
    v14 := LongInt(Cardinal(1) shl (v13 and 31));
    Inc(D.Words[D.Check(v10)],v14);
    v15 := D.Words[D.Check(D.Frame^+8)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v15)+30)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Check(Int64(v17)+16);
    v19 := D.Words[D.Check(D.Frame^+8)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+31)];
    v21 := SarLongInt(v18,v20 and 31);
    D.Words[D.Check(D.Frame^+13)] := v21;
    v22 := D.Words[D.Check(D.Frame^+8)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Check(Int64(v22)+36);
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := SarLongInt(v24,5 and 31);
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(D.Frame^+13)];
    v28 := v27 and (31);
    if (v28<0) or (v28>31) then D.Trap('range');
    v29 := D.Check(v26);
    if Cardinal(v28)>31 then D.Trap('set element');
    D.Words[v29] := D.Words[v29] or (1 shl v28);
    v30 := D.Words[D.Check(D.Frame^+8)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v30)+35)] := 1;
    v31 := D.Words[D.Check(D.Frame^+12)];
    v32 := LongInt(Int64(v31) + (1));
    D.Words[D.Check(D.Frame^+12)] := v32;
    v33 := D.Words[D.Check(D.Frame^+16)];
    v34 := Ord(v32 > v33);
    if v34=0 then begin D.Step(7385); goto B7385 end else begin D.Step(7536); goto B7536 end;
  B7536:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7537, B7548;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7537: goto B7537;
      7548: goto B7548;
    else D.Trap('invalid continuation') end;
  B7537:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7548;
    D.Invoke(D.Target(6),6);
    Exit;
  B7548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7549, B7555, B7564, B7572, B7574, B7586, B7587, B7600, B7610, B7620;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7549: goto B7549;
      7555: goto B7555;
      7564: goto B7564;
      7572: goto B7572;
      7574: goto B7574;
      7586: goto B7586;
      7587: goto B7587;
      7600: goto B7600;
      7610: goto B7610;
      7620: goto B7620;
    else D.Trap('invalid continuation') end;
  B7549:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 8;
    begin D.Step(7555); goto B7555 end;
  B7555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7572); goto B7572 end end else begin D.Step(7564); goto B7564 end;
  B7564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    D.ResultWord(v5);
    begin D.Step(7572); goto B7572 end;
  B7572:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7555); goto B7555 end else begin D.Step(7574); goto B7574 end;
  B7574:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(7587); goto B7587 end else begin D.Step(7586); goto B7586 end;
  B7586:
    D.ReturnFrame();
    Exit;
  B7587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 7600;
    D.Enter(55,D.Frame^);
    Exit;
  B7600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7620); goto B7620 end else begin D.Step(7610); goto B7610 end;
  B7610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(7620); goto B7620 end;
  B7620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7621, B7636, B7646, B7648, B7657, B7665, B7667, B7672, B7686, B7692, B7696, B7699, B7708, B7716, B7725, B7732, B7734, B7740, B7742, B7746, B7759, B7760, B7767, B7775, B7784, B7788, B7794, B7806, B7819, B7828, B7829, B7839, B7853, B7865, B7872, B7875, B7881, B7887, B7891, B7894, B7903, B7916, B7925, B7928, B7929, B7945, B7949, B7964, B7967, B7976, B7979, B7989, B7994;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7621: goto B7621;
      7636: goto B7636;
      7646: goto B7646;
      7648: goto B7648;
      7657: goto B7657;
      7665: goto B7665;
      7667: goto B7667;
      7672: goto B7672;
      7686: goto B7686;
      7692: goto B7692;
      7696: goto B7696;
      7699: goto B7699;
      7708: goto B7708;
      7716: goto B7716;
      7725: goto B7725;
      7732: goto B7732;
      7734: goto B7734;
      7740: goto B7740;
      7742: goto B7742;
      7746: goto B7746;
      7759: goto B7759;
      7760: goto B7760;
      7767: goto B7767;
      7775: goto B7775;
      7784: goto B7784;
      7788: goto B7788;
      7794: goto B7794;
      7806: goto B7806;
      7819: goto B7819;
      7828: goto B7828;
      7829: goto B7829;
      7839: goto B7839;
      7853: goto B7853;
      7865: goto B7865;
      7872: goto B7872;
      7875: goto B7875;
      7881: goto B7881;
      7887: goto B7887;
      7891: goto B7891;
      7894: goto B7894;
      7903: goto B7903;
      7916: goto B7916;
      7925: goto B7925;
      7928: goto B7928;
      7929: goto B7929;
      7945: goto B7945;
      7949: goto B7949;
      7964: goto B7964;
      7967: goto B7967;
      7976: goto B7976;
      7979: goto B7979;
      7989: goto B7989;
      7994: goto B7994;
    else D.Trap('invalid continuation') end;
  B7621:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 8192);
    if v4=0 then begin D.Step(7646); goto B7646 end else begin D.Step(7636); goto B7636 end;
  B7636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+34)] := 165;
    D.ReturnFrame();
    Exit;
  B7646:
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(7648); goto B7648 end;
  B7648:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7665); goto B7665 end end else begin D.Step(7657); goto B7657 end;
  B7657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    D.ResultWord(v5);
    begin D.Step(7665); goto B7665 end;
  B7665:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7648); goto B7648 end else begin D.Step(7667); goto B7667 end;
  B7667:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7742); goto B7742 end else begin D.Step(7672); goto B7672 end;
  B7672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7686;
    D.Enter(31,D.Frame^);
    Exit;
  B7686:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 7692;
    D.Enter(38,D.Frame^);
    Exit;
  B7692:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(7708); goto B7708 end else begin D.Step(7696); goto B7696 end;
  B7696:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 7699;
    D.Enter(32,D.Frame^);
    Exit;
  B7699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B7708:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1024;
    begin D.Step(7716); goto B7716 end;
  B7716:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7732); goto B7732 end end else begin D.Step(7725); goto B7725 end;
  B7725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := -(1);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(7732); goto B7732 end;
  B7732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7716); goto B7716 end else begin D.Step(7734); goto B7734 end;
  B7734:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    PC := 7740;
    D.Enter(32,D.Frame^);
    Exit;
  B7740:
    begin D.Step(7746); goto B7746 end;
  B7742:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7746); goto B7746 end;
  B7746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (10 and 31));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v1) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := Ord(v6 <= 0);
    if v7=0 then begin D.Step(7760); goto B7760 end else begin D.Step(7759); goto B7759 end;
  B7759:
    D.ReturnFrame();
    Exit;
  B7760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7767); goto B7767 end;
  B7767:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7989); goto B7989 end;
  B7775:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 <= 1024);
    if v4=0 then begin D.Step(7788); goto B7788 end else begin D.Step(7784); goto B7784 end;
  B7784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(7794); goto B7794 end;
  B7788:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(1024) - (v1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(7794); goto B7794 end;
  B7794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <= 0);
    D.Words[D.Check(D.Frame^+7)] := v5;
    if v5=0 then begin D.Step(7839); goto B7839 end else begin D.Step(7806); goto B7806 end;
  B7806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(7);
    PC := 7819;
    D.Enter(55,D.Frame^);
    Exit;
  B7819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    if v3=0 then begin D.Step(7829); goto B7829 end else begin D.Step(7828); goto B7828 end;
  B7828:
    D.ReturnFrame();
    Exit;
  B7829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(7839); goto B7839 end;
  B7839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7853;
    D.Enter(31,D.Frame^);
    Exit;
  B7853:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(7881); goto B7881 end else begin D.Step(7865); goto B7865 end;
  B7865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 7872;
    D.Enter(56,D.Frame^);
    Exit;
  B7872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(7903); goto B7903 end else begin D.Step(7875); goto B7875 end;
  B7875:
    D.Words[D.Check(D.Frame^+10)] := 4096;
    begin D.Step(7903); goto B7903 end;
  B7881:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7887;
    D.Enter(38,D.Frame^);
    Exit;
  B7887:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(7903); goto B7903 end else begin D.Step(7891); goto B7891 end;
  B7891:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 7894;
    D.Enter(32,D.Frame^);
    Exit;
  B7894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B7903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1023);
    PC := 7916;
    D.Enter(55,D.Frame^);
    Exit;
  B7916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    if v3=0 then begin D.Step(7929); goto B7929 end else begin D.Step(7925); goto B7925 end;
  B7925:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 7928;
    D.Enter(32,D.Frame^);
    Exit;
  B7928:
    D.ReturnFrame();
    Exit;
  B7929:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := v6 and (32);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 7945;
    D.Enter(39,D.Frame^);
    Exit;
  B7945:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(7976); goto B7976 end else begin D.Step(7949); goto B7949 end;
  B7949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1023);
    PC := 7964;
    D.Enter(54,D.Frame^);
    Exit;
  B7964:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 7967;
    D.Enter(32,D.Frame^);
    Exit;
  B7967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B7976:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 7979;
    D.Enter(32,D.Frame^);
    Exit;
  B7979:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(7989); goto B7989 end;
  B7989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7775); goto B7775 end else begin D.Step(7994); goto B7994 end;
  B7994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7995, B8012, B8015, B8019, B8029, B8038, B8039, B8049, B8060, B8069, B8085, B8089, B8092, B8102, B8111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7995: goto B7995;
      8012: goto B8012;
      8015: goto B8015;
      8019: goto B8019;
      8029: goto B8029;
      8038: goto B8038;
      8039: goto B8039;
      8049: goto B8049;
      8060: goto B8060;
      8069: goto B8069;
      8085: goto B8085;
      8089: goto B8089;
      8092: goto B8092;
      8102: goto B8102;
      8111: goto B8111;
    else D.Trap('invalid continuation') end;
  B7995:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v4 and (4);
    if v5=0 then begin D.Step(8015); goto B8015 end else begin D.Step(8012); goto B8012 end;
  B8012:
    D.Trap('TRAP 79');
    Exit;
  B8015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8019;
    D.Enter(56,D.Frame^);
    Exit;
  B8019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 8029;
    D.Enter(55,D.Frame^);
    Exit;
  B8029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    if v3=0 then begin D.Step(8039); goto B8039 end else begin D.Step(8038); goto B8038 end;
  B8038:
    D.ReturnFrame();
    Exit;
  B8039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8049;
    D.Enter(31,D.Frame^);
    Exit;
  B8049:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(1023);
    PC := 8060;
    D.Enter(56,D.Frame^);
    Exit;
  B8060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 8069;
    D.Invoke(D.Target(6),1);
    Exit;
  B8069:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 and (32);
    v5 := Ord(v4 <> 0);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4096);
    D.ResultWord(v5);
    PC := 8085;
    D.Enter(39,D.Frame^);
    Exit;
  B8085:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 8089;
    D.Enter(32,D.Frame^);
    Exit;
  B8089:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(8111); goto B8111 end else begin D.Step(8092); goto B8092 end;
  B8092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 8102;
    D.Enter(54,D.Frame^);
    Exit;
  B8102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B8111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v2,v3,8);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := v6 or (4);
    D.Words[D.Check(Int64(v4)+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+33)];
    v11 := v10 or (1);
    D.Words[D.Check(Int64(v8)+33)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B8137, B8146, B8154, B8157, B8166, B8167, B8175, B8179, B8180, B8184;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8137: goto B8137;
      8146: goto B8146;
      8154: goto B8154;
      8157: goto B8157;
      8166: goto B8166;
      8167: goto B8167;
      8175: goto B8175;
      8179: goto B8179;
      8180: goto B8180;
      8184: goto B8184;
    else D.Trap('invalid continuation') end;
  B8137:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 7);
    if v4=0 then begin D.Step(8167); goto B8167 end else begin D.Step(8146); goto B8146 end;
  B8146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8167); goto B8167 end else begin D.Step(8154); goto B8154 end;
  B8154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8157;
    D.Enter(59,D.Frame^);
    Exit;
  B8157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    if v3=0 then begin D.Step(8167); goto B8167 end else begin D.Step(8166); goto B8166 end;
  B8166:
    D.ReturnFrame();
    Exit;
  B8167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8180); goto B8180 end else begin D.Step(8175); goto B8175 end;
  B8175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8179;
    D.Enter(57,D.Frame^);
    Exit;
  B8179:
    D.ReturnFrame();
    Exit;
  B8180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8184;
    D.Enter(58,D.Frame^);
    Exit;
  B8184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B8185, B8195, B8199, B8208, B8213, B8219, B8229, B8241, B8249, B8251, B8263, B8271, B8282, B8286, B8292;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8185: goto B8185;
      8195: goto B8195;
      8199: goto B8199;
      8208: goto B8208;
      8213: goto B8213;
      8219: goto B8219;
      8229: goto B8229;
      8241: goto B8241;
      8249: goto B8249;
      8251: goto B8251;
      8263: goto B8263;
      8271: goto B8271;
      8282: goto B8282;
      8286: goto B8286;
      8292: goto B8292;
    else D.Trap('invalid continuation') end;
  B8185:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(8199); goto B8199 end else begin D.Step(8195); goto B8195 end;
  B8195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B8199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 33554432);
    if v2=0 then begin D.Step(8213); goto B8213 end else begin D.Step(8208); goto B8208 end;
  B8208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 165;
    D.ReturnFrame();
    Exit;
  B8213:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 8219;
    D.Enter(48,D.Frame^);
    Exit;
  B8219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 8229;
    D.Enter(60,D.Frame^);
    Exit;
  B8229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(12)];
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8249); goto B8249 end end else begin D.Step(8241); goto B8241 end;
  B8241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (8);
    D.ResultWord(v4);
    begin D.Step(8249); goto B8249 end;
  B8249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8282); goto B8282 end else begin D.Step(8251); goto B8251 end;
  B8251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(v4);
    PC := 8263;
    D.Enter(28,D.Frame^);
    Exit;
  B8263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(8286); goto B8286 end else begin D.Step(8271); goto B8271 end;
  B8271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(8286); goto B8286 end;
  B8282:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 8286;
    D.Invoke(D.Target(3),12);
    Exit;
  B8286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 8292;
    D.Enter(49,D.Frame^);
    Exit;
  B8292:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B8293, B8299, B8308, B8316, B8318, B8327, B8328, B8343;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8293: goto B8293;
      8299: goto B8299;
      8308: goto B8308;
      8316: goto B8316;
      8318: goto B8318;
      8327: goto B8327;
      8328: goto B8328;
      8343: goto B8343;
    else D.Trap('invalid continuation') end;
  B8293:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 8;
    begin D.Step(8299); goto B8299 end;
  B8299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8316); goto B8316 end end else begin D.Step(8308); goto B8308 end;
  B8308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    D.ResultWord(v5);
    begin D.Step(8316); goto B8316 end;
  B8316:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8299); goto B8299 end else begin D.Step(8318); goto B8318 end;
  B8318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(8328); goto B8328 end else begin D.Step(8327); goto B8327 end;
  B8327:
    D.ReturnFrame();
    Exit;
  B8328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 8343;
    D.Enter(54,D.Frame^);
    Exit;
  B8343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B8354, B8364, B8373, B8381, B8383, B8388, B8407, B8421, B8431, B8435, B8438, B8447, B8451, B8459, B8466, B8468, B8474, B8478, B8491, B8501, B8510, B8511, B8515, B8523, B8533, B8538, B8542, B8544, B8554, B8568, B8578, B8582, B8585, B8594, B8609, B8629, B8633, B8639, B8652, B8662, B8665, B8674, B8686, B8691;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8354: goto B8354;
      8364: goto B8364;
      8373: goto B8373;
      8381: goto B8381;
      8383: goto B8383;
      8388: goto B8388;
      8407: goto B8407;
      8421: goto B8421;
      8431: goto B8431;
      8435: goto B8435;
      8438: goto B8438;
      8447: goto B8447;
      8451: goto B8451;
      8459: goto B8459;
      8466: goto B8466;
      8468: goto B8468;
      8474: goto B8474;
      8478: goto B8478;
      8491: goto B8491;
      8501: goto B8501;
      8510: goto B8510;
      8511: goto B8511;
      8515: goto B8515;
      8523: goto B8523;
      8533: goto B8533;
      8538: goto B8538;
      8542: goto B8542;
      8544: goto B8544;
      8554: goto B8554;
      8568: goto B8568;
      8578: goto B8578;
      8582: goto B8582;
      8585: goto B8585;
      8594: goto B8594;
      8609: goto B8609;
      8629: goto B8629;
      8633: goto B8633;
      8639: goto B8639;
      8652: goto B8652;
      8662: goto B8662;
      8665: goto B8665;
      8674: goto B8674;
      8686: goto B8686;
      8691: goto B8691;
    else D.Trap('invalid continuation') end;
  B8354:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(8364); goto B8364 end;
  B8364:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8381); goto B8381 end end else begin D.Step(8373); goto B8373 end;
  B8373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    D.ResultWord(v5);
    begin D.Step(8381); goto B8381 end;
  B8381:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8364); goto B8364 end else begin D.Step(8383); goto B8383 end;
  B8383:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8407); goto B8407 end else begin D.Step(8388); goto B8388 end;
  B8388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and not (4);
    D.Words[D.Check(Int64(v1)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := v7 or (1);
    D.Words[D.Check(Int64(v5)+33)] := v8;
    D.ReturnFrame();
    Exit;
  B8407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8421;
    D.Enter(31,D.Frame^);
    Exit;
  B8421:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 8431;
    D.Enter(38,D.Frame^);
    Exit;
  B8431:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(8447); goto B8447 end else begin D.Step(8435); goto B8435 end;
  B8435:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 8438;
    D.Enter(32,D.Frame^);
    Exit;
  B8438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B8447:
    D.Words[D.Check(D.Frame^+8)] := 1024;
    begin D.Step(8451); goto B8451 end;
  B8451:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8466); goto B8466 end end else begin D.Step(8459); goto B8459 end;
  B8459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := -(1);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(8466); goto B8466 end;
  B8466:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8451); goto B8451 end else begin D.Step(8468); goto B8468 end;
  B8468:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 8474;
    D.Enter(32,D.Frame^);
    Exit;
  B8474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8501); goto B8501 end else begin D.Step(8478); goto B8478 end;
  B8478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(7);
    PC := 8491;
    D.Enter(54,D.Frame^);
    Exit;
  B8491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(8501); goto B8501 end;
  B8501:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (10 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(8511); goto B8511 end else begin D.Step(8510); goto B8510 end;
  B8510:
    D.ReturnFrame();
    Exit;
  B8511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8523); goto B8523 end else begin D.Step(8515); goto B8515 end;
  B8515:
    D.Words[D.Check(D.Frame^+8)] := 1024;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(8523); goto B8523 end;
  B8523:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (10 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(8686); goto B8686 end;
  B8533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(8542); goto B8542 end else begin D.Step(8538); goto B8538 end;
  B8538:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8544); goto B8544 end;
  B8542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8544); goto B8544 end;
  B8544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(8674); goto B8674 end else begin D.Step(8554); goto B8554 end;
  B8554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8568;
    D.Enter(31,D.Frame^);
    Exit;
  B8568:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 8578;
    D.Enter(38,D.Frame^);
    Exit;
  B8578:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(8594); goto B8594 end else begin D.Step(8582); goto B8582 end;
  B8582:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 8585;
    D.Enter(32,D.Frame^);
    Exit;
  B8585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B8594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1023);
    PC := 8609;
    D.Enter(54,D.Frame^);
    Exit;
  B8609:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+33)];
    v10 := v9 and (32);
    v11 := Ord(v10 <> 0);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 8629;
    D.Enter(39,D.Frame^);
    Exit;
  B8629:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 8633;
    D.Enter(32,D.Frame^);
    Exit;
  B8633:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8662); goto B8662 end else begin D.Step(8639); goto B8639 end;
  B8639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(7);
    PC := 8652;
    D.Enter(54,D.Frame^);
    Exit;
  B8652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(8662); goto B8662 end;
  B8662:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(8674); goto B8674 end else begin D.Step(8665); goto B8665 end;
  B8665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B8674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 1024;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(8686); goto B8686 end;
  B8686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(8533); goto B8533 end else begin D.Step(8691); goto B8691 end;
  B8691:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B8692, B8703, B8712, B8720, B8722, B8727, B8746, B8751, B8761, B8774, B8783, B8787, B8790, B8799, B8803, B8812, B8818, B8820, B8825, B8828, B8838, B8851, B8884;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      8692: goto B8692;
      8703: goto B8703;
      8712: goto B8712;
      8720: goto B8720;
      8722: goto B8722;
      8727: goto B8727;
      8746: goto B8746;
      8751: goto B8751;
      8761: goto B8761;
      8774: goto B8774;
      8783: goto B8783;
      8787: goto B8787;
      8790: goto B8790;
      8799: goto B8799;
      8803: goto B8803;
      8812: goto B8812;
      8818: goto B8818;
      8820: goto B8820;
      8825: goto B8825;
      8828: goto B8828;
      8838: goto B8838;
      8851: goto B8851;
      8884: goto B8884;
    else D.Trap('invalid continuation') end;
  B8692:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 8;
    begin D.Step(8703); goto B8703 end;
  B8703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8720); goto B8720 end end else begin D.Step(8712); goto B8712 end;
  B8712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    D.ResultWord(v5);
    begin D.Step(8720); goto B8720 end;
  B8720:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8703); goto B8703 end else begin D.Step(8722); goto B8722 end;
  B8722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8746); goto B8746 end else begin D.Step(8727); goto B8727 end;
  B8727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and not (4);
    D.Words[D.Check(Int64(v1)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := v7 or (1);
    D.Words[D.Check(Int64(v5)+33)] := v8;
    D.ReturnFrame();
    Exit;
  B8746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8761); goto B8761 end else begin D.Step(8751); goto B8751 end;
  B8751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+34)] := 164;
    D.ReturnFrame();
    Exit;
  B8761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8774;
    D.Enter(31,D.Frame^);
    Exit;
  B8774:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 8783;
    D.Enter(38,D.Frame^);
    Exit;
  B8783:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(8799); goto B8799 end else begin D.Step(8787); goto B8787 end;
  B8787:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 8790;
    D.Enter(32,D.Frame^);
    Exit;
  B8790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+34)] := v3;
    D.ReturnFrame();
    Exit;
  B8799:
    D.Words[D.Check(D.Frame^+5)] := 1024;
    begin D.Step(8803); goto B8803 end;
  B8803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8818); goto B8818 end end else begin D.Step(8812); goto B8812 end;
  B8812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    D.ResultWord(v4);
    begin D.Step(8818); goto B8818 end;
  B8818:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8803); goto B8803 end else begin D.Step(8820); goto B8820 end;
  B8820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(8838); goto B8838 end else begin D.Step(8825); goto B8825 end;
  B8825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 8828;
    D.Enter(32,D.Frame^);
    Exit;
  B8828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+34)] := 164;
    D.ReturnFrame();
    Exit;
  B8838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 8851;
    D.Enter(54,D.Frame^);
    Exit;
  B8851:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ForwardWords(v4,v5,8);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := v8 and not (4);
    D.Words[D.Check(Int64(v6)+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+33)];
    v13 := v12 or (1);
    D.Words[D.Check(Int64(v10)+33)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v14);
    PC := 8884;
    D.Enter(32,D.Frame^);
    Exit;
  B8884:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B8885, B8897, B8901, B8903, B8907, B8917, B8922, B8929, B8932;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8885: goto B8885;
      8897: goto B8897;
      8901: goto B8901;
      8903: goto B8903;
      8907: goto B8907;
      8917: goto B8917;
      8922: goto B8922;
      8929: goto B8929;
      8932: goto B8932;
    else D.Trap('invalid continuation') end;
  B8885:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v4 and (4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(8903); goto B8903 end else begin D.Step(8897); goto B8897 end;
  B8897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8901;
    D.Enter(62,D.Frame^);
    Exit;
  B8901:
    begin D.Step(8907); goto B8907 end;
  B8903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8907;
    D.Enter(63,D.Frame^);
    Exit;
  B8907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8932); goto B8932 end else begin D.Step(8917); goto B8917 end;
  B8917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 8);
    if v2=0 then begin D.Step(8932); goto B8932 end else begin D.Step(8922); goto B8922 end;
  B8922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(8932); goto B8932 end else begin D.Step(8929); goto B8929 end;
  B8929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8932;
    D.Enter(64,D.Frame^);
    Exit;
  B8932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B8933, B8943, B8945, B8954, B8960, B8966, B8976, B8988, B8996, B8998, B9010, B9018, B9029, B9033, B9039;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8933: goto B8933;
      8943: goto B8943;
      8945: goto B8945;
      8954: goto B8954;
      8960: goto B8960;
      8966: goto B8966;
      8976: goto B8976;
      8988: goto B8988;
      8996: goto B8996;
      8998: goto B8998;
      9010: goto B9010;
      9018: goto B9018;
      9029: goto B9029;
      9033: goto B9033;
      9039: goto B9039;
    else D.Trap('invalid continuation') end;
  B8933:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(8945); goto B8945 end else begin D.Step(8943); goto B8943 end;
  B8943:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(8945); goto B8945 end;
  B8945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 33554432);
    if v2=0 then begin D.Step(8960); goto B8960 end else begin D.Step(8954); goto B8954 end;
  B8954:
    D.Words[D.Check(D.Frame^+5)] := 33554432;
    begin D.Step(8960); goto B8960 end;
  B8960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 8966;
    D.Enter(48,D.Frame^);
    Exit;
  B8966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 8976;
    D.Enter(65,D.Frame^);
    Exit;
  B8976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(12)];
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8996); goto B8996 end end else begin D.Step(8988); goto B8988 end;
  B8988:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (8);
    D.ResultWord(v4);
    begin D.Step(8996); goto B8996 end;
  B8996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9029); goto B9029 end else begin D.Step(8998); goto B8998 end;
  B8998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(v4);
    PC := 9010;
    D.Enter(28,D.Frame^);
    Exit;
  B9010:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(9033); goto B9033 end else begin D.Step(9018); goto B9018 end;
  B9018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(9033); goto B9033 end;
  B9029:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 9033;
    D.Invoke(D.Target(3),12);
    Exit;
  B9033:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 9039;
    D.Enter(49,D.Frame^);
    Exit;
  B9039:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B9040, B9063, B9066, B9071, B9076, B9079, B9084, B9091, B9100, B9107, B9112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      9040: goto B9040;
      9063: goto B9063;
      9066: goto B9066;
      9071: goto B9071;
      9076: goto B9076;
      9079: goto B9079;
      9084: goto B9084;
      9091: goto B9091;
      9100: goto B9100;
      9107: goto B9107;
      9112: goto B9112;
    else D.Trap('invalid continuation') end;
  B9040:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+26)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+27)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+25)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    begin D.Step(9066); goto B9066 end;
  B9063:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(9066); goto B9066 end;
  B9066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(9076); goto B9076 end end else begin D.Step(9071); goto B9071 end;
  B9071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(9076); goto B9076 end;
  B9076:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9063); goto B9063 end else begin D.Step(9079); goto B9079 end;
  B9079:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9091); goto B9091 end else begin D.Step(9084); goto B9084 end;
  B9084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+34)] := 168;
    D.ReturnFrame();
    Exit;
  B9091:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(9107); goto B9107 end;
  B9100:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(9107); goto B9107 end;
  B9107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(9100); goto B9100 end else begin D.Step(9112); goto B9112 end;
  B9112:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Check(v3);
    if Cardinal(v4)>31 then D.Trap('set element');
    D.Words[v5] := D.Words[v5] and not (1 shl v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+26)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(Int64(v6)+27)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Cardinal(v12) shl (5 and 31));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(Int64(v11)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Check(Int64(v16)+16);
    v18 := D.Words[D.Check(D.Frame^+5)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+29)];
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Int64(v20) + (1));
    v22 := D.Words[D.Check(D.Frame^+5)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+31)];
    v24 := SarLongInt(v21,v23 and 31);
    D.Words[D.Check(D.Frame^+7)] := v24;
    v25 := D.Words[D.Check(D.Frame^+5)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Check(Int64(v25)+36);
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := SarLongInt(v27,5 and 31);
    v29 := LongInt(Int64(v26) + (v28));
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := v30 and (31);
    if (v31<0) or (v31>31) then D.Trap('range');
    v32 := D.Check(v29);
    if Cardinal(v31)>31 then D.Trap('set element');
    D.Words[v32] := D.Words[v32] or (1 shl v31);
    v33 := D.Words[D.Check(D.Frame^+5)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v33)+35)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B9176, B9212, B9222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      9176: goto B9176;
      9212: goto B9212;
      9222: goto B9222;
    else D.Trap('invalid continuation') end;
  B9176:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+25)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := v9 and (31);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v8);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+26)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+27)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := Ord(v12 > v17);
    if v18=0 then begin D.Step(9222); goto B9222 end else begin D.Step(9212); goto B9212 end;
  B9212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+26)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v1)+27)] := v5;
    begin D.Step(9222); goto B9222 end;
  B9222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+29)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+31)];
    v9 := SarLongInt(v6,v8 and 31);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Check(Int64(v10)+36);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := SarLongInt(v12,5 and 31);
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := v15 and (31);
    if (v16<0) or (v16>31) then D.Trap('range');
    v17 := D.Check(v14);
    if Cardinal(v16)>31 then D.Trap('set element');
    D.Words[v17] := D.Words[v17] or (1 shl v16);
    v18 := D.Words[D.Check(D.Frame^+5)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v18)+35)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B9260, B9265, B9277, B9285;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9260: goto B9260;
      9265: goto B9265;
      9277: goto B9277;
      9285: goto B9285;
    else D.Trap('invalid continuation') end;
  B9260:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9265;
    D.Enter(65,D.Frame^);
    Exit;
  B9265:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+32)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 9277;
    D.Enter(68,D.Frame^);
    Exit;
  B9277:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 9285;
    D.Enter(56,D.Frame^);
    Exit;
  B9285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+33)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+32)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B9304, B9315, B9321, B9332, B9340, B9357, B9383, B9393, B9406, B9418, B9419, B9424, B9428, B9441, B9443, B9449, B9450, B9453, B9461, B9463, B9471, B9477, B9479, B9485, B9488, B9492, B9497, B9507, B9513;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9304: goto B9304;
      9315: goto B9315;
      9321: goto B9321;
      9332: goto B9332;
      9340: goto B9340;
      9357: goto B9357;
      9383: goto B9383;
      9393: goto B9393;
      9406: goto B9406;
      9418: goto B9418;
      9419: goto B9419;
      9424: goto B9424;
      9428: goto B9428;
      9441: goto B9441;
      9443: goto B9443;
      9449: goto B9449;
      9450: goto B9450;
      9453: goto B9453;
      9461: goto B9461;
      9463: goto B9463;
      9471: goto B9471;
      9477: goto B9477;
      9479: goto B9479;
      9485: goto B9485;
      9488: goto B9488;
      9492: goto B9492;
      9497: goto B9497;
      9507: goto B9507;
      9513: goto B9513;
    else D.Trap('invalid continuation') end;
  B9304:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(9321); goto B9321 end else begin D.Step(9315); goto B9315 end;
  B9315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+12)] := 0;
    begin D.Step(9340); goto B9340 end;
  B9321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 > 33554432);
    if v3=0 then begin D.Step(9340); goto B9340 end else begin D.Step(9332); goto B9332 end;
  B9332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+12)] := 33554432;
    begin D.Step(9340); goto B9340 end;
  B9340:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 9357;
    D.Enter(56,D.Frame^);
    Exit;
  B9357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+32)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+33)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+34)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+21)];
    D.ResultWord(v7);
    PC := 9383;
    D.Enter(48,D.Frame^);
    Exit;
  B9383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9393;
    D.Enter(67,D.Frame^);
    Exit;
  B9393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(9419); goto B9419 end else begin D.Step(9406); goto B9406 end;
  B9406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+32)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(v4);
    PC := 9418;
    D.Enter(49,D.Frame^);
    Exit;
  B9418:
    D.ReturnFrame();
    Exit;
  B9419:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9450); goto B9450 end else begin D.Step(9424); goto B9424 end;
  B9424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9428;
    D.Enter(60,D.Frame^);
    Exit;
  B9428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(9450); goto B9450 end else begin D.Step(9441); goto B9441 end;
  B9441:
    PC := 9443;
    D.Enter(70,D.Frame^);
    Exit;
  B9443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 9449;
    D.Enter(49,D.Frame^);
    Exit;
  B9449:
    D.ReturnFrame();
    Exit;
  B9450:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9461); goto B9461 end end else begin D.Step(9453); goto B9453 end;
  B9453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (8);
    D.ResultWord(v4);
    begin D.Step(9461); goto B9461 end;
  B9461:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9488); goto B9488 end else begin D.Step(9463); goto B9463 end;
  B9463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v3);
    PC := 9471;
    D.Enter(28,D.Frame^);
    Exit;
  B9471:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(9492); goto B9492 end else begin D.Step(9477); goto B9477 end;
  B9477:
    PC := 9479;
    D.Enter(70,D.Frame^);
    Exit;
  B9479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 9485;
    D.Enter(28,D.Frame^);
    Exit;
  B9485:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(9492); goto B9492 end;
  B9488:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 9492;
    D.Invoke(D.Target(3),12);
    Exit;
  B9492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9507); goto B9507 end else begin D.Step(9497); goto B9497 end;
  B9497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(9507); goto B9507 end;
  B9507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 9513;
    D.Enter(49,D.Frame^);
    Exit;
  B9513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B9514, B9524, B9528, B9547, B9550, B9558, B9560, B9572, B9580, B9591, B9595, B9601, B9606, B9636, B9637;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9514: goto B9514;
      9524: goto B9524;
      9528: goto B9528;
      9547: goto B9547;
      9550: goto B9550;
      9558: goto B9558;
      9560: goto B9560;
      9572: goto B9572;
      9580: goto B9580;
      9591: goto B9591;
      9595: goto B9595;
      9601: goto B9601;
      9606: goto B9606;
      9636: goto B9636;
      9637: goto B9637;
    else D.Trap('invalid continuation') end;
  B9514:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(v4);
    PC := 9524;
    D.Enter(48,D.Frame^);
    Exit;
  B9524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9528;
    D.Enter(65,D.Frame^);
    Exit;
  B9528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+32)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 9547;
    D.Enter(68,D.Frame^);
    Exit;
  B9547:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9558); goto B9558 end end else begin D.Step(9550); goto B9550 end;
  B9550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (8);
    D.ResultWord(v4);
    begin D.Step(9558); goto B9558 end;
  B9558:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9591); goto B9591 end else begin D.Step(9560); goto B9560 end;
  B9560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(v4);
    PC := 9572;
    D.Enter(28,D.Frame^);
    Exit;
  B9572:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(9595); goto B9595 end else begin D.Step(9580); goto B9580 end;
  B9580:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(9595); goto B9595 end;
  B9591:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 9595;
    D.Invoke(D.Target(3),12);
    Exit;
  B9595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 9601;
    D.Enter(49,D.Frame^);
    Exit;
  B9601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9637); goto B9637 end else begin D.Step(9606); goto B9606 end;
  B9606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+31)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+32)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+12)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (2));
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 9636;
    D.Enter(56,D.Frame^);
    Exit;
  B9636:
    D.ReturnFrame();
    Exit;
  B9637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (4);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B9648, B9664, B9674;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9648: goto B9648;
      9664: goto B9664;
      9674: goto B9674;
    else D.Trap('invalid continuation') end;
  B9648:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+18);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+19)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 9664;
    D.Invoke(D.Target(3),29);
    Exit;
  B9664:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+19)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(v4);
    PC := 9674;
    D.Enter(49,D.Frame^);
    Exit;
  B9674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B9675, B9719, B9722, B9729, B9732, B9735, B9738, B9742, B9744, B9759, B9762, B9785, B9788, B9791, B9799, B9805, B9807, B9812, B9827, B9858, B9863, B9883, B9903, B9936, B9942, B9959, B9965, B9970, B9977, B10146, B10152, B10164, B10178, B10184, B10196, B10210, B10224, B10240, B10244, B10247, B10249, B10259, B10269, B10278, B10357, B10361;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49: LongInt;
  begin
    case PC of
      9675: goto B9675;
      9719: goto B9719;
      9722: goto B9722;
      9729: goto B9729;
      9732: goto B9732;
      9735: goto B9735;
      9738: goto B9738;
      9742: goto B9742;
      9744: goto B9744;
      9759: goto B9759;
      9762: goto B9762;
      9785: goto B9785;
      9788: goto B9788;
      9791: goto B9791;
      9799: goto B9799;
      9805: goto B9805;
      9807: goto B9807;
      9812: goto B9812;
      9827: goto B9827;
      9858: goto B9858;
      9863: goto B9863;
      9883: goto B9883;
      9903: goto B9903;
      9936: goto B9936;
      9942: goto B9942;
      9959: goto B9959;
      9965: goto B9965;
      9970: goto B9970;
      9977: goto B9977;
      10146: goto B10146;
      10152: goto B10152;
      10164: goto B10164;
      10178: goto B10178;
      10184: goto B10184;
      10196: goto B10196;
      10210: goto B10210;
      10224: goto B10224;
      10240: goto B10240;
      10244: goto B10244;
      10247: goto B10247;
      10249: goto B10249;
      10259: goto B10259;
      10269: goto B10269;
      10278: goto B10278;
      10357: goto B10357;
      10361: goto B10361;
    else D.Trap('invalid continuation') end;
  B9675:
    D.SaveValues();
    D.Reserve(14);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v1 := D.Reserve(35);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(35);
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Reserve(35);
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Reserve(35);
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+33)];
    v9 := v8 and (64);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(9722); goto B9722 end else begin D.Step(9719); goto B9719 end;
  B9719:
    D.ResultWord(166);
    D.ReturnFrame();
    Exit;
  B9722:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9732); goto B9732 end else begin D.Step(9729); goto B9729 end;
  B9729:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B9732:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 9735;
    D.Enter(33,D.Frame^);
    Exit;
  B9735:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 9738;
    D.Enter(19,D.Frame^);
    Exit;
  B9738:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(9744); goto B9744 end else begin D.Step(9742); goto B9742 end;
  B9742:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B9744:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(12) - (v4));
    v6 := SarLongInt(v2,v5 and 31);
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := Ord(v6 < 4);
    if v7=0 then begin D.Step(9762); goto B9762 end else begin D.Step(9759); goto B9759 end;
  B9759:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B9762:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Check(Int64(v4)+63);
    v6 := SarLongInt(v5,6 and 31);
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    D.Words[D.Check(D.Frame^+16)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(9788); goto B9788 end else begin D.Step(9785); goto B9785 end;
  B9785:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B9788:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 9791;
    D.Enter(48,D.Frame^);
    Exit;
  B9791:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9799;
    D.Enter(53,D.Frame^);
    Exit;
  B9799:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    if v2=0 then begin D.Step(9812); goto B9812 end else begin D.Step(9805); goto B9805 end;
  B9805:
    PC := 9807;
    D.Enter(73,D.Frame^);
    Exit;
  B9807:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B9812:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+23)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(9858); goto B9858 end else begin D.Step(9827); goto B9827 end;
  B9827:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+28)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] and not (1 shl v7);
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+23)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(9827); goto B9827 end else begin D.Step(9858); goto B9858 end;
  B9858:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 2;
    begin D.Step(9863); goto B9863 end;
  B9863:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+25)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(9863); goto B9863 end else begin D.Step(9883); goto B9883 end;
  B9883:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+31)];
    v5 := SarLongInt(v2,v4 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+23)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(9936); goto B9936 end else begin D.Step(9903); goto B9903 end;
  B9903:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+36);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    v9 := D.Words[D.Check(D.Frame^+15)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v9)+35)] := 1;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+13)] := v11;
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(9903); goto B9903 end else begin D.Step(9936); goto B9936 end;
  B9936:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 9942;
    D.Enter(28,D.Frame^);
    Exit;
  B9942:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+15)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+32)];
    D.Words[D.Check(D.Frame^+21)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+33)];
    D.Words[D.Check(D.Frame^+22)] := v7;
    PC := 9959;
    D.Enter(73,D.Frame^);
    Exit;
  B9959:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    if v2=0 then begin D.Step(9970); goto B9970 end else begin D.Step(9965); goto B9965 end;
  B9965:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B9970:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 9977;
    D.Enter(56,D.Frame^);
    Exit;
  B9977:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+12)] := 0;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+14)] := 0;
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v6)+15)] := 0;
    v7 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v7)+17)] := 0;
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.ExternalWord(D.Target(3),6);
    v10 := v9 and (1073741823);
    v11 := D.ExternalWord(D.Target(3),4);
    v12 := v11 and (1073741823);
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(Int64(v8)+16)] := v13;
    v14 := D.Words[D.Check(D.Frame^+18)];
    v15 := D.Words[D.Check(D.Frame^+17)];
    D.ForwardWords(v14,v15,35);
    v16 := D.Words[D.Check(D.Frame^+18)];
    v17 := LongInt(Int64(v16) + (2));
    v18 := D.Words[D.Check(D.Frame^+22)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+0)] := v19;
    v20 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v20)+10)] := 2;
    v21 := D.Words[D.Check(D.Frame^+18)];
    v22 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v21)+13)] := v22;
    v23 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v23)+12)] := 192;
    v24 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v24)+11)] := 1;
    v25 := D.Words[D.Check(D.Frame^+18)];
    v26 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v25)+14)] := v26;
    v27 := D.Words[D.Check(D.Frame^+20)];
    v28 := D.Words[D.Check(D.Frame^+17)];
    D.ForwardWords(v27,v28,35);
    v29 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v29)+11)] := 1;
    v30 := D.Words[D.Check(D.Frame^+20)];
    v31 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v30)+13)] := v31;
    v32 := D.Words[D.Check(D.Frame^+20)];
    v33 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v32)+14)] := v33;
    v34 := D.Words[D.Check(D.Frame^+20)];
    v35 := D.Words[D.Check(Int64(v34)+16)];
    v36 := SarLongInt(v35,1 and 31);
    D.Words[D.Check(Int64(v34)+16)] := v36;
    v37 := D.Words[D.Check(D.Frame^+19)];
    v38 := D.Words[D.Check(D.Frame^+17)];
    D.ForwardWords(v37,v38,35);
    v39 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v39)+11)] := 1;
    v40 := D.Words[D.Check(D.Frame^+19)];
    v41 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v40)+13)] := v41;
    v42 := D.Words[D.Check(D.Frame^+19)];
    v43 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v42)+14)] := v43;
    v44 := D.Words[D.Check(D.Frame^+19)];
    v45 := D.Words[D.Check(Int64(v44)+16)];
    v46 := KronosDivide(v45,3,kdDiv);
    D.Words[D.Check(Int64(v44)+16)] := v46;
    v47 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+13)] := v47;
    v48 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+23)] := v48;
    v49 := Ord(v47 <= v48);
    if v49=0 then begin D.Step(10259); goto B10259 end else begin D.Step(10146); goto B10146 end;
  B10146:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10152;
    D.Enter(31,D.Frame^);
    Exit;
  B10152:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 10164;
    D.Invoke(D.Target(6),1);
    Exit;
  B10164:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1008);
    PC := 10178;
    D.Invoke(D.Target(6),1);
    Exit;
  B10178:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(10224); goto B10224 end else begin D.Step(10184); goto B10184 end;
  B10184:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 10196;
    D.Invoke(D.Target(6),1);
    Exit;
  B10196:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(16);
    PC := 10210;
    D.Invoke(D.Target(6),1);
    Exit;
  B10210:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(Int64(v2)+32);
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(16);
    PC := 10224;
    D.Invoke(D.Target(6),1);
    Exit;
  B10224:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 and (32);
    v5 := Ord(v4 <> 0);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4096);
    D.ResultWord(v5);
    PC := 10240;
    D.Enter(39,D.Frame^);
    Exit;
  B10240:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 10244;
    D.Enter(32,D.Frame^);
    Exit;
  B10244:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(10249); goto B10249 end else begin D.Step(10247); goto B10247 end;
  B10247:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10249:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10146); goto B10146 end else begin D.Step(10259); goto B10259 end;
  B10259:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10269;
    D.Enter(31,D.Frame^);
    Exit;
  B10269:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 10278;
    D.Invoke(D.Target(6),3);
    Exit;
  B10278:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Pool()+52;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+12)] := 0;
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+13)] := 12;
    v7 := D.Words[D.Check(D.Frame^+10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Check(Int64(v8)+16);
    D.Words[D.Check(D.Frame^+11)] := v9;
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Pool()+53;
    D.ForwardWords(v9,v10,3);
    v11 := D.Words[D.Check(D.Frame^+11)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v11)+12)] := 1;
    v12 := D.Words[D.Check(D.Frame^+11)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v12)+13)] := 42;
    v13 := D.Words[D.Check(D.Frame^+10)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Check(Int64(v14)+32);
    D.Words[D.Check(D.Frame^+11)] := v15;
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Pool()+56;
    D.ForwardWords(v15,v16,3);
    v17 := D.Words[D.Check(D.Frame^+11)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v17)+12)] := 2;
    v18 := D.Words[D.Check(D.Frame^+11)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v18)+13)] := 42;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+33)];
    v22 := v21 and (32);
    v23 := Ord(v22 <> 0);
    D.ResultWord(v19);
    D.ResultWord(0);
    D.ResultWord(4096);
    D.ResultWord(v23);
    PC := 10357;
    D.Enter(39,D.Frame^);
    Exit;
  B10357:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 10361;
    D.Enter(32,D.Frame^);
    Exit;
  B10361:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B10363, B10390, B10399, B10401, B10404, B10413, B10426, B10431, B10448, B10451;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10363: goto B10363;
      10390: goto B10390;
      10399: goto B10399;
      10401: goto B10401;
      10404: goto B10404;
      10413: goto B10413;
      10426: goto B10426;
      10431: goto B10431;
      10448: goto B10448;
      10451: goto B10451;
    else D.Trap('invalid continuation') end;
  B10363:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+32)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := SarLongInt(v3,6 and 31);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+32)];
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 < 0);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(10399); goto B10399 end end else begin D.Step(10390); goto B10390 end;
  B10390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := Ord(v1 > v4);
    D.ResultWord(v5);
    begin D.Step(10399); goto B10399 end;
  B10399:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10404); goto B10404 end else begin D.Step(10401); goto B10401 end;
  B10401:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B10404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10413;
    D.Enter(31,D.Frame^);
    Exit;
  B10413:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 10426;
    D.Enter(38,D.Frame^);
    Exit;
  B10426:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10448); goto B10448 end else begin D.Step(10431); goto B10431 end;
  B10431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (14));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+16)] := v9;
    begin D.Step(10448); goto B10448 end;
  B10448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10451;
    D.Enter(32,D.Frame^);
    Exit;
  B10451:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B10453, B10480, B10489, B10491, B10494, B10503, B10516, B10521, B10537, B10549, B10556, B10569, B10572;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10453: goto B10453;
      10480: goto B10480;
      10489: goto B10489;
      10491: goto B10491;
      10494: goto B10494;
      10503: goto B10503;
      10516: goto B10516;
      10521: goto B10521;
      10537: goto B10537;
      10549: goto B10549;
      10556: goto B10556;
      10569: goto B10569;
      10572: goto B10572;
    else D.Trap('invalid continuation') end;
  B10453:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+32)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := SarLongInt(v3,6 and 31);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+32)];
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 < 0);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(10489); goto B10489 end end else begin D.Step(10480); goto B10480 end;
  B10480:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := Ord(v1 > v4);
    D.ResultWord(v5);
    begin D.Step(10489); goto B10489 end;
  B10489:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10494); goto B10494 end else begin D.Step(10491); goto B10491 end;
  B10491:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B10494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10503;
    D.Enter(31,D.Frame^);
    Exit;
  B10503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 10516;
    D.Enter(38,D.Frame^);
    Exit;
  B10516:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10549); goto B10549 end else begin D.Step(10521); goto B10521 end;
  B10521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(16);
    PC := 10537;
    D.Invoke(D.Target(6),1);
    Exit;
  B10537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 and not (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(10569); goto B10569 end;
  B10549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 10556;
    D.Enter(56,D.Frame^);
    Exit;
  B10556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+33)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+10)] := 0;
    begin D.Step(10569); goto B10569 end;
  B10569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10572;
    D.Enter(32,D.Frame^);
    Exit;
  B10572:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B10574, B10601, B10610, B10612, B10615, B10624, B10637, B10641, B10644, B10646, B10662, B10669, B10674, B10686, B10696, B10699;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10574: goto B10574;
      10601: goto B10601;
      10610: goto B10610;
      10612: goto B10612;
      10615: goto B10615;
      10624: goto B10624;
      10637: goto B10637;
      10641: goto B10641;
      10644: goto B10644;
      10646: goto B10646;
      10662: goto B10662;
      10669: goto B10669;
      10674: goto B10674;
      10686: goto B10686;
      10696: goto B10696;
      10699: goto B10699;
    else D.Trap('invalid continuation') end;
  B10574:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+32)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := SarLongInt(v3,6 and 31);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+32)];
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 < 0);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(10610); goto B10610 end end else begin D.Step(10601); goto B10601 end;
  B10601:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+33)];
    v5 := Ord(v1 > v4);
    D.ResultWord(v5);
    begin D.Step(10610); goto B10610 end;
  B10610:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10615); goto B10615 end else begin D.Step(10612); goto B10612 end;
  B10612:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B10615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10624;
    D.Enter(31,D.Frame^);
    Exit;
  B10624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 10637;
    D.Enter(38,D.Frame^);
    Exit;
  B10637:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(10646); goto B10646 end else begin D.Step(10641); goto B10641 end;
  B10641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10644;
    D.Enter(32,D.Frame^);
    Exit;
  B10644:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(16);
    PC := 10662;
    D.Invoke(D.Target(6),1);
    Exit;
  B10662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 10669;
    D.Enter(40,D.Frame^);
    Exit;
  B10669:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10686); goto B10686 end else begin D.Step(10674); goto B10674 end;
  B10674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 and not (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(10696); goto B10696 end;
  B10686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (4);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(10696); goto B10696 end;
  B10696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10699;
    D.Enter(32,D.Frame^);
    Exit;
  B10699:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B10701, B10711, B10723, B10735, B10744, B10746, B10760, B10767, B10778, B10782, B10785, B10797, B10807, B10814;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10701: goto B10701;
      10711: goto B10711;
      10723: goto B10723;
      10735: goto B10735;
      10744: goto B10744;
      10746: goto B10746;
      10760: goto B10760;
      10767: goto B10767;
      10778: goto B10778;
      10782: goto B10782;
      10785: goto B10785;
      10797: goto B10797;
      10807: goto B10807;
      10814: goto B10814;
    else D.Trap('invalid continuation') end;
  B10701:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(v4);
    PC := 10711;
    D.Enter(48,D.Frame^);
    Exit;
  B10711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 10723;
    D.Enter(55,D.Frame^);
    Exit;
  B10723:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(12)];
    if v5<>0 then begin D.ResultWord(1); begin D.Step(10744); goto B10744 end end else begin D.Step(10735); goto B10735 end;
  B10735:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := v4 and (8);
    D.ResultWord(v5);
    begin D.Step(10744); goto B10744 end;
  B10744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10778); goto B10778 end else begin D.Step(10746); goto B10746 end;
  B10746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    D.ResultWord(v6);
    PC := 10760;
    D.Enter(28,D.Frame^);
    Exit;
  B10760:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+34)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(10782); goto B10782 end else begin D.Step(10767); goto B10767 end;
  B10767:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+34)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(10782); goto B10782 end;
  B10778:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 10782;
    D.Invoke(D.Target(3),12);
    Exit;
  B10782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(10807); goto B10807 end else begin D.Step(10785); goto B10785 end;
  B10785:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 10797;
    D.Enter(54,D.Frame^);
    Exit;
  B10797:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    begin D.Step(10807); goto B10807 end;
  B10807:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v3);
    PC := 10814;
    D.Enter(49,D.Frame^);
    Exit;
  B10814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B10816, B10825, B10843, B10846, B10855, B10857, B10864, B10867, B10871, B10878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10816: goto B10816;
      10825: goto B10825;
      10843: goto B10843;
      10846: goto B10846;
      10855: goto B10855;
      10857: goto B10857;
      10864: goto B10864;
      10867: goto B10867;
      10871: goto B10871;
      10878: goto B10878;
    else D.Trap('invalid continuation') end;
  B10816:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v3);
    PC := 10825;
    D.Enter(48,D.Frame^);
    Exit;
  B10825:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 > 0);
    v8 := LongInt(Int64(1) + (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 10843;
    D.Enter(54,D.Frame^);
    Exit;
  B10843:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(10855); goto B10855 end end else begin D.Step(10846); goto B10846 end;
  B10846:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := v4 and (8);
    D.ResultWord(v5);
    begin D.Step(10855); goto B10855 end;
  B10855:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10867); goto B10867 end else begin D.Step(10857); goto B10857 end;
  B10857:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v3);
    PC := 10864;
    D.Enter(28,D.Frame^);
    Exit;
  B10864:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(10871); goto B10871 end;
  B10867:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 10871;
    D.Invoke(D.Target(3),12);
    Exit;
  B10871:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v3);
    PC := 10878;
    D.Enter(49,D.Frame^);
    Exit;
  B10878:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B10879, B10896, B10899, B10919, B10924, B10927, B10935, B10937, B10940, B10943, B10945, B10953, B10965, B10977, B10980, B10983, B10988, B11012, B11014, B11017, B11039, B11043, B11046, B11049, B11053, B11055, B11081, B11092, B11118, B11122, B11126, B11142, B11144, B11154, B11156, B11172, B11180, B11184, B11187, B11189, B11205, B11218, B11220, B11224, B11227, B11230, B11234, B11237, B11239, B11262, B11267, B11273, B11285, B11288;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      10879: goto B10879;
      10896: goto B10896;
      10899: goto B10899;
      10919: goto B10919;
      10924: goto B10924;
      10927: goto B10927;
      10935: goto B10935;
      10937: goto B10937;
      10940: goto B10940;
      10943: goto B10943;
      10945: goto B10945;
      10953: goto B10953;
      10965: goto B10965;
      10977: goto B10977;
      10980: goto B10980;
      10983: goto B10983;
      10988: goto B10988;
      11012: goto B11012;
      11014: goto B11014;
      11017: goto B11017;
      11039: goto B11039;
      11043: goto B11043;
      11046: goto B11046;
      11049: goto B11049;
      11053: goto B11053;
      11055: goto B11055;
      11081: goto B11081;
      11092: goto B11092;
      11118: goto B11118;
      11122: goto B11122;
      11126: goto B11126;
      11142: goto B11142;
      11144: goto B11144;
      11154: goto B11154;
      11156: goto B11156;
      11172: goto B11172;
      11180: goto B11180;
      11184: goto B11184;
      11187: goto B11187;
      11189: goto B11189;
      11205: goto B11205;
      11218: goto B11218;
      11220: goto B11220;
      11224: goto B11224;
      11227: goto B11227;
      11230: goto B11230;
      11234: goto B11234;
      11237: goto B11237;
      11239: goto B11239;
      11262: goto B11262;
      11267: goto B11267;
      11273: goto B11273;
      11285: goto B11285;
      11288: goto B11288;
    else D.Trap('invalid continuation') end;
  B10879:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 >= 8192);
    if v3=0 then begin D.Step(10899); goto B10899 end else begin D.Step(10896); goto B10896 end;
  B10896:
    D.ResultWord(165);
    D.ReturnFrame();
    Exit;
  B10899:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := v8 and (4);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(10945); goto B10945 end else begin D.Step(10919); goto B10919 end;
  B10919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(10945); goto B10945 end else begin D.Step(10924); goto B10924 end;
  B10924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(10937); goto B10937 end else begin D.Step(10927); goto B10927 end;
  B10927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10935;
    D.Enter(61,D.Frame^);
    Exit;
  B10935:
    begin D.Step(10940); goto B10940 end;
  B10937:
    D.Words[D.Check(D.Frame^+11)] := 163;
    begin D.Step(10940); goto B10940 end;
  B10940:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(10945); goto B10945 end else begin D.Step(10943); goto B10943 end;
  B10943:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10945:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(11017); goto B11017 end else begin D.Step(10953); goto B10953 end;
  B10953:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(10977); goto B10977 end else begin D.Step(10965); goto B10965 end;
  B10965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B10977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(11014); goto B11014 end else begin D.Step(10980); goto B10980 end;
  B10980:
    D.ResultWord(1);
    PC := 10983;
    D.Enter(78,D.Frame^);
    Exit;
  B10983:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11012); goto B11012 end else begin D.Step(10988); goto B10988 end;
  B10988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v5)+(v6))] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+33)];
    v12 := v11 or (1);
    D.Words[D.Check(Int64(v9)+33)] := v12;
    begin D.Step(11012); goto B11012 end;
  B11012:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11014:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B11017:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := Ord(v8 <= 0);
    if v9=0 then begin D.Step(11156); goto B11156 end else begin D.Step(11039); goto B11039 end;
  B11039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11046); goto B11046 end else begin D.Step(11043); goto B11043 end;
  B11043:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B11046:
    D.ResultWord(2);
    PC := 11049;
    D.Enter(78,D.Frame^);
    Exit;
  B11049:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(11055); goto B11055 end else begin D.Step(11053); goto B11053 end;
  B11053:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11055:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+21)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>7) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Check(D.Frame^+9);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 11081;
    D.Enter(31,D.Frame^);
    Exit;
  B11081:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(1023);
    PC := 11092;
    D.Enter(56,D.Frame^);
    Exit;
  B11092:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := v7 and (32);
    v9 := Ord(v8 <> 0);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(4096);
    D.ResultWord(v9);
    PC := 11118;
    D.Enter(39,D.Frame^);
    Exit;
  B11118:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 11122;
    D.Enter(32,D.Frame^);
    Exit;
  B11122:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11142); goto B11142 end else begin D.Step(11126); goto B11126 end;
  B11126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := v6 or (1);
    D.Words[D.Check(Int64(v4)+33)] := v7;
    begin D.Step(11154); goto B11154 end;
  B11142:
    PC := 11144;
    D.Enter(79,D.Frame^);
    Exit;
  B11144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    begin D.Step(11154); goto B11154 end;
  B11154:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11156:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 11172;
    D.Enter(31,D.Frame^);
    Exit;
  B11172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 11180;
    D.Enter(38,D.Frame^);
    Exit;
  B11180:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(11189); goto B11189 end else begin D.Step(11184); goto B11184 end;
  B11184:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 11187;
    D.Enter(32,D.Frame^);
    Exit;
  B11187:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11189:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(11220); goto B11220 end else begin D.Step(11205); goto B11205 end;
  B11205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    PC := 11218;
    D.Enter(32,D.Frame^);
    Exit;
  B11218:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11227); goto B11227 end else begin D.Step(11224); goto B11224 end;
  B11224:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B11227:
    D.ResultWord(1);
    PC := 11230;
    D.Enter(78,D.Frame^);
    Exit;
  B11230:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(11239); goto B11239 end else begin D.Step(11234); goto B11234 end;
  B11234:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 11237;
    D.Enter(32,D.Frame^);
    Exit;
  B11237:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11239:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+33)];
    v9 := v8 and (32);
    v10 := Ord(v9 <> 0);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 11262;
    D.Enter(40,D.Frame^);
    Exit;
  B11262:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11273); goto B11273 end else begin D.Step(11267); goto B11267 end;
  B11267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(11285); goto B11285 end;
  B11273:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    PC := 11285;
    D.Enter(79,D.Frame^);
    Exit;
  B11285:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 11288;
    D.Enter(32,D.Frame^);
    Exit;
  B11288:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B11290, B11298, B11301, B11309, B11323, B11327, B11332, B11337, B11343, B11368, B11371, B11390, B11394, B11398, B11400, B11403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      11290: goto B11290;
      11298: goto B11298;
      11301: goto B11301;
      11309: goto B11309;
      11323: goto B11323;
      11327: goto B11327;
      11332: goto B11332;
      11337: goto B11337;
      11343: goto B11343;
      11368: goto B11368;
      11371: goto B11371;
      11390: goto B11390;
      11394: goto B11394;
      11398: goto B11398;
      11400: goto B11400;
      11403: goto B11403;
    else D.Trap('invalid continuation') end;
  B11290:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(11301); goto B11301 end else begin D.Step(11298); goto B11298 end;
  B11298:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+59;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(11323); goto B11323 end else begin D.Step(11309); goto B11309 end;
  B11309:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+60;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11323:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(11327); goto B11327 end;
  B11327:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(11390); goto B11390 end else begin D.Step(11332); goto B11332 end;
  B11332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(11390); goto B11390 end else begin D.Step(11337); goto B11337 end;
  B11337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(11390); goto B11390 end else begin D.Step(11343); goto B11343 end;
  B11343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 = 32);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v5 = 47);
    v7 := v4 or (v6);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v8 = 58);
    v10 := v7 or (v9);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v11 = 92);
    v13 := v10 or (v12);
    if v13=0 then begin D.Step(11371); goto B11371 end else begin D.Step(11368); goto B11368 end;
  B11368:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (32));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    begin D.Step(11327); goto B11327 end;
  B11390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(11398); goto B11398 end end else begin D.Step(11394); goto B11394 end;
  B11394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(11398); goto B11398 end;
  B11398:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11403); goto B11403 end else begin D.Step(11400); goto B11400 end;
  B11400:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Abs(v3);
    v5 := v4 and (63);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Abs(v6);
    v8 := SarLongInt(v7,5 and 31);
    v9 := LongInt(Int64(v5) + (v8));
    v10 := v9 and (63);
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B11421, B11428, B11431, B11437, B11441, B11444;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11421: goto B11421;
      11428: goto B11428;
      11431: goto B11431;
      11437: goto B11437;
      11441: goto B11441;
      11444: goto B11444;
    else D.Trap('invalid continuation') end;
  B11421:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(11431); goto B11431 end else begin D.Step(11428); goto B11428 end;
  B11428:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B11431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11437;
    D.Enter(80,D.Frame^);
    Exit;
  B11437:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(11444); goto B11444 end else begin D.Step(11441); goto B11441 end;
  B11441:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B11444:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B11446, B11458, B11462, B11464, B11472, B11479, B11483, B11487;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11446: goto B11446;
      11458: goto B11458;
      11462: goto B11462;
      11464: goto B11464;
      11472: goto B11472;
      11479: goto B11479;
      11483: goto B11483;
      11487: goto B11487;
    else D.Trap('invalid continuation') end;
  B11446:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 11458;
    D.Enter(77,D.Frame^);
    Exit;
  B11458:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(11464); goto B11464 end else begin D.Step(11462); goto B11462 end;
  B11462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11472;
    D.Enter(31,D.Frame^);
    Exit;
  B11472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 11479;
    D.Enter(38,D.Frame^);
    Exit;
  B11479:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(11487); goto B11487 end else begin D.Step(11483); goto B11483 end;
  B11483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 11487;
    D.Enter(32,D.Frame^);
    Exit;
  B11487:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B11489, B11507, B11513, B11516, B11524, B11527, B11543, B11549, B11555, B11559, B11561, B11568, B11574, B11584, B11586, B11588, B11607, B11613, B11621, B11633, B11635, B11643, B11647, B11651, B11656, B11659, B11669;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11489: goto B11489;
      11507: goto B11507;
      11513: goto B11513;
      11516: goto B11516;
      11524: goto B11524;
      11527: goto B11527;
      11543: goto B11543;
      11549: goto B11549;
      11555: goto B11555;
      11559: goto B11559;
      11561: goto B11561;
      11568: goto B11568;
      11574: goto B11574;
      11584: goto B11584;
      11586: goto B11586;
      11588: goto B11588;
      11607: goto B11607;
      11613: goto B11613;
      11621: goto B11621;
      11633: goto B11633;
      11635: goto B11635;
      11643: goto B11643;
      11647: goto B11647;
      11651: goto B11651;
      11656: goto B11656;
      11659: goto B11659;
      11669: goto B11669;
    else D.Trap('invalid continuation') end;
  B11489:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11507;
    D.Enter(80,D.Frame^);
    Exit;
  B11507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(11516); goto B11516 end else begin D.Step(11513); goto B11513 end;
  B11513:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B11516:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := v2 and (63);
    if v3=0 then begin D.Step(11527); goto B11527 end else begin D.Step(11524); goto B11524 end;
  B11524:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B11527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := SarLongInt(v2,6 and 31);
    D.Words[D.Check(D.Frame^+17)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    begin D.Step(11543); goto B11543 end;
  B11543:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11669); goto B11669 end else begin D.Step(11549); goto B11549 end;
  B11549:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11555;
    D.Enter(82,D.Frame^);
    Exit;
  B11555:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(11561); goto B11561 end else begin D.Step(11559); goto B11559 end;
  B11559:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11561:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 > 64);
    if v2=0 then begin D.Step(11574); goto B11574 end else begin D.Step(11568); goto B11568 end;
  B11568:
    D.Words[D.Check(D.Frame^+18)] := 64;
    begin D.Step(11586); goto B11586 end;
  B11574:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(11586); goto B11586 end else begin D.Step(11584); goto B11584 end;
  B11584:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(11586); goto B11586 end;
  B11586:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(11588); goto B11588 end;
  B11588:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+16)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(11635); goto B11635 end else begin D.Step(11607); goto B11607 end;
  B11607:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (22);
    if v2=0 then begin D.Step(11635); goto B11635 end else begin D.Step(11613); goto B11613 end;
  B11613:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(11635); goto B11635 end else begin D.Step(11621); goto B11621 end;
  B11621:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v6);
    PC := 11633;
    D.Enter(32,D.Frame^);
    Exit;
  B11633:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11635:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(11647); goto B11647 end else begin D.Step(11643); goto B11643 end;
  B11643:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(11651); goto B11651 end;
  B11647:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(11651); goto B11651 end;
  B11651:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(11588); goto B11588 end else begin D.Step(11656); goto B11656 end;
  B11656:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 11659;
    D.Enter(32,D.Frame^);
    Exit;
  B11659:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Check(D.Frame^+18)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(11543); goto B11543 end;
  B11669:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B11672, B11706, B11718, B11749, B11761, B11768;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      11672: goto B11672;
      11706: goto B11706;
      11718: goto B11718;
      11749: goto B11749;
      11761: goto B11761;
      11768: goto B11768;
    else D.Trap('invalid continuation') end;
  B11672:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v6)+18)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+31)] := 1;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+21)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (10));
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(24)];
    v13 := Ord(v12 = 2147483520);
    if v13=0 then begin D.Step(11718); goto B11718 end else begin D.Step(11706); goto B11706 end;
  B11706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+20)] := v4;
    begin D.Step(11749); goto B11749 end;
  B11718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.Words[D.Check(Int64(v1)+20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v4)+19)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+19)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+20)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+20)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+19)] := v11;
    begin D.Step(11749); goto B11749 end;
  B11749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(24)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 11761;
    D.Invoke(D.Target(3),11);
    Exit;
  B11761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+26);
    D.ResultWord(v2);
    PC := 11768;
    D.Invoke(D.Target(3),18);
    Exit;
  B11768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B11769, B11788, B11791, B11805, B11816, B11829, B11840, B11843, B11848, B11864, B11873, B11876, B11884, B11893, B11896, B11901, B11902, B11913, B11922, B11928, B11931, B11972, B11976, B11985, B11990, B12000, B12009, B12015, B12019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      11769: goto B11769;
      11788: goto B11788;
      11791: goto B11791;
      11805: goto B11805;
      11816: goto B11816;
      11829: goto B11829;
      11840: goto B11840;
      11843: goto B11843;
      11848: goto B11848;
      11864: goto B11864;
      11873: goto B11873;
      11876: goto B11876;
      11884: goto B11884;
      11893: goto B11893;
      11896: goto B11896;
      11901: goto B11901;
      11902: goto B11902;
      11913: goto B11913;
      11922: goto B11922;
      11928: goto B11928;
      11931: goto B11931;
      11972: goto B11972;
      11976: goto B11976;
      11985: goto B11985;
      11990: goto B11990;
      12000: goto B12000;
      12009: goto B12009;
      12015: goto B12015;
      12019: goto B12019;
    else D.Trap('invalid continuation') end;
  B11769:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(11791); goto B11791 end else begin D.Step(11788); goto B11788 end;
  B11788:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B11791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.CompareText(v3,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(11829); goto B11829 end else begin D.Step(11805); goto B11805 end;
  B11805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(11829); goto B11829 end else begin D.Step(11816); goto B11816 end;
  B11816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 = v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(11843); goto B11843 end else begin D.Step(11829); goto B11829 end;
  B11829:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(11791); goto B11791 end else begin D.Step(11840); goto B11840 end;
  B11840:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B11843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(11848); goto B11848 end;
  B11848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+32)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v6 = v8);
    v10 := v4 and (v9);
    if v10=0 then begin D.Step(11902); goto B11902 end else begin D.Step(11864); goto B11864 end;
  B11864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(11876); goto B11876 end else begin D.Step(11873); goto B11873 end;
  B11873:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B11876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11893); goto B11893 end else begin D.Step(11884); goto B11884 end;
  B11884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(11896); goto B11896 end;
  B11893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(11896); goto B11896 end;
  B11896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 11901;
    D.Invoke(D.Target(2),15);
    Exit;
  B11901:
    D.ReturnFrame();
    Exit;
  B11902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(11848); goto B11848 end else begin D.Step(11913); goto B11913 end;
  B11913:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 11922;
    D.Invoke(D.Target(3),28);
    Exit;
  B11922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11931); goto B11931 end else begin D.Step(11928); goto B11928 end;
  B11928:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B11931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+21)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+32)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v9)+10)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v11)+33)] := 0;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v13)+18)] := 0;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+34)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.ResultWord(v19);
    PC := 11972;
    D.Enter(75,D.Frame^);
    Exit;
  B11972:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(11990); goto B11990 end else begin D.Step(11976); goto B11976 end;
  B11976:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 11985;
    D.Invoke(D.Target(3),29);
    Exit;
  B11985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B11990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(12015); goto B12015 end else begin D.Step(12000); goto B12000 end;
  B12000:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 12009;
    D.Invoke(D.Target(3),29);
    Exit;
  B12009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B12015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12019;
    D.Enter(84,D.Frame^);
    Exit;
  B12019:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B12021, B12034, B12049, B12057, B12072, B12075, B12078, B12083, B12084, B12087, B12095, B12106, B12108, B12117, B12123, B12126, B12165, B12169, B12173, B12182, B12187, B12191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      12021: goto B12021;
      12034: goto B12034;
      12049: goto B12049;
      12057: goto B12057;
      12072: goto B12072;
      12075: goto B12075;
      12078: goto B12078;
      12083: goto B12083;
      12084: goto B12084;
      12087: goto B12087;
      12095: goto B12095;
      12106: goto B12106;
      12108: goto B12108;
      12117: goto B12117;
      12123: goto B12123;
      12126: goto B12126;
      12165: goto B12165;
      12169: goto B12169;
      12173: goto B12173;
      12182: goto B12182;
      12187: goto B12187;
      12191: goto B12191;
    else D.Trap('invalid continuation') end;
  B12021:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12108); goto B12108 end else begin D.Step(12034); goto B12034 end;
  B12034:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+32)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 = v7);
    v9 := v4 and (v8);
    if v9=0 then begin D.Step(12095); goto B12095 end else begin D.Step(12049); goto B12049 end;
  B12049:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(12084); goto B12084 end else begin D.Step(12057); goto B12057 end;
  B12057:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Global(7)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(12087); goto B12087 end else begin D.Step(12072); goto B12072 end;
  B12072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(12078); goto B12078 end else begin D.Step(12075); goto B12075 end;
  B12075:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B12078:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12083;
    D.Invoke(D.Target(2),15);
    Exit;
  B12083:
    D.ReturnFrame();
    Exit;
  B12084:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(12087); goto B12087 end;
  B12087:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+31);
    Inc(D.Words[D.Check(v3)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12095:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(12034); goto B12034 end else begin D.Step(12106); goto B12106 end;
  B12106:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(12108); goto B12108 end;
  B12108:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 12117;
    D.Invoke(D.Target(3),28);
    Exit;
  B12117:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(12126); goto B12126 end else begin D.Step(12123); goto B12123 end;
  B12123:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B12126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+21)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+32)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+10)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+33)] := 0;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v12)+18)] := 0;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v14)+34)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    if v17=0 then begin D.Step(12187); goto B12187 end else begin D.Step(12165); goto B12165 end;
  B12165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12169;
    D.Enter(75,D.Frame^);
    Exit;
  B12169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(12187); goto B12187 end else begin D.Step(12173); goto B12173 end;
  B12173:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 12182;
    D.Invoke(D.Target(3),29);
    Exit;
  B12182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B12187:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12191;
    D.Enter(84,D.Frame^);
    Exit;
  B12191:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B12193, B12206, B12216, B12223, B12232, B12238, B12244, B12251, B12257, B12262, B12284, B12307;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12193: goto B12193;
      12206: goto B12206;
      12216: goto B12216;
      12223: goto B12223;
      12232: goto B12232;
      12238: goto B12238;
      12244: goto B12244;
      12251: goto B12251;
      12257: goto B12257;
      12262: goto B12262;
      12284: goto B12284;
      12307: goto B12307;
    else D.Trap('invalid continuation') end;
  B12193:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(12216); goto B12216 end else begin D.Step(12206); goto B12206 end;
  B12206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(12223); goto B12223 end;
  B12216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+10)] := 0;
    begin D.Step(12223); goto B12223 end;
  B12223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(12238); goto B12238 end else begin D.Step(12232); goto B12232 end;
  B12232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 12238;
    D.Enter(33,D.Frame^);
    Exit;
  B12238:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12251); goto B12251 end else begin D.Step(12244); goto B12244 end;
  B12244:
    v1 := D.Words[D.Global(24)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Global(24)] := v2;
    begin D.Step(12251); goto B12251 end;
  B12251:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12262); goto B12262 end else begin D.Step(12257); goto B12257 end;
  B12257:
    D.Words[D.Global(24)] := 2147483520;
    begin D.Step(12284); goto B12284 end;
  B12262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.Words[D.Check(Int64(v2)+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+20)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+19)];
    D.Words[D.Check(Int64(v6)+19)] := v8;
    begin D.Step(12284); goto B12284 end;
  B12284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+18)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.ExternalWord(D.Target(3),9);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(35);
    PC := 12307;
    D.Invoke(D.Target(3),29);
    Exit;
  B12307:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B12308, B12321, B12325, B12330, B12360, B12386, B12394, B12409, B12418, B12434, B12437;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      12308: goto B12308;
      12321: goto B12321;
      12325: goto B12325;
      12330: goto B12330;
      12360: goto B12360;
      12386: goto B12386;
      12394: goto B12394;
      12409: goto B12409;
      12418: goto B12418;
      12434: goto B12434;
      12437: goto B12437;
    else D.Trap('invalid continuation') end;
  B12308:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12321;
    D.Enter(86,D.Frame^);
    Exit;
  B12321:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(12330); goto B12330 end else begin D.Step(12325); goto B12325 end;
  B12325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B12330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 568 and (v3);
    D.Words[D.Check(Int64(v2)+33)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+11)] := 999;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+12)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := Ord(v10 = 64);
    if v11=0 then begin D.Step(12386); goto B12386 end else begin D.Step(12360); goto B12360 end;
  B12360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Cardinal(v4) shl (v6 and 31));
    D.Words[D.Check(Int64(v2)+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+33)];
    v13 := v12 or (64);
    D.Words[D.Check(Int64(v9)+33)] := v13;
    begin D.Step(12437); goto B12437 end;
  B12386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 128);
    if v3=0 then begin D.Step(12409); goto B12409 end else begin D.Step(12394); goto B12394 end;
  B12394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (128);
    D.Words[D.Check(Int64(v2)+33)] := v6;
    begin D.Step(12437); goto B12437 end;
  B12409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 256);
    if v3=0 then begin D.Step(12434); goto B12434 end else begin D.Step(12418); goto B12418 end;
  B12418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (256);
    D.Words[D.Check(Int64(v2)+33)] := v6;
    begin D.Step(12437); goto B12437 end;
  B12434:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B12437:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B12439, B12455, B12461, B12466, B12471, B12472, B12476, B12481;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      12439: goto B12439;
      12455: goto B12455;
      12461: goto B12461;
      12466: goto B12466;
      12471: goto B12471;
      12472: goto B12472;
      12476: goto B12476;
      12481: goto B12481;
    else D.Trap('invalid continuation') end;
  B12439:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v2);
    PC := 12455;
    D.Invoke(D.Target(3),15);
    Exit;
  B12455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12461;
    D.Enter(22,D.Frame^);
    Exit;
  B12461:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12472); goto B12472 end else begin D.Step(12466); goto B12466 end;
  B12466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12471;
    D.Enter(88,D.Frame^);
    Exit;
  B12471:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(12472); goto B12472 end;
  B12472:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 12476;
    D.Enter(23,D.Frame^);
    Exit;
  B12476:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 12481;
    D.Invoke(D.Target(3),12);
    Exit;
  B12481:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B12483, B12502, B12507, B12511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12483: goto B12483;
      12502: goto B12502;
      12507: goto B12507;
      12511: goto B12511;
    else D.Trap('invalid continuation') end;
  B12483:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Check(D.Frame^+8);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 12502;
    D.Enter(89,D.Frame^);
    Exit;
  B12502:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12511); goto B12511 end else begin D.Step(12507); goto B12507 end;
  B12507:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(12511); goto B12511 end;
  B12511:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B12513, B12526, B12529, B12536, B12539, B12546, B12554, B12557, B12559, B12566, B12570, B12572, B12581, B12585, B12589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12513: goto B12513;
      12526: goto B12526;
      12529: goto B12529;
      12536: goto B12536;
      12539: goto B12539;
      12546: goto B12546;
      12554: goto B12554;
      12557: goto B12557;
      12559: goto B12559;
      12566: goto B12566;
      12570: goto B12570;
      12572: goto B12572;
      12581: goto B12581;
      12585: goto B12585;
      12589: goto B12589;
    else D.Trap('invalid continuation') end;
  B12513:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 <> 64);
    if v6=0 then begin D.Step(12529); goto B12529 end else begin D.Step(12526); goto B12526 end;
  B12526:
    D.ResultWord(166);
    D.ReturnFrame();
    Exit;
  B12529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(12559); goto B12559 end else begin D.Step(12536); goto B12536 end;
  B12536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 12539;
    D.Enter(48,D.Frame^);
    Exit;
  B12539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 12546;
    D.Enter(50,D.Frame^);
    Exit;
  B12546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+34)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 12554;
    D.Enter(49,D.Frame^);
    Exit;
  B12554:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(12559); goto B12559 end else begin D.Step(12557); goto B12557 end;
  B12557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B12559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 12566;
    D.Enter(86,D.Frame^);
    Exit;
  B12566:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(12572); goto B12572 end else begin D.Step(12570); goto B12570 end;
  B12570:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B12572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and (2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(12589); goto B12589 end else begin D.Step(12581); goto B12581 end;
  B12581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12585;
    D.Enter(90,D.Frame^);
    Exit;
  B12585:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B12589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 568 and (v6);
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v2)+33)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B12607, B12617, B12621, B12622, B12628, B12633;
  var v1, v2: LongInt;
  begin
    case PC of
      12607: goto B12607;
      12617: goto B12617;
      12621: goto B12621;
      12622: goto B12622;
      12628: goto B12628;
      12633: goto B12633;
    else D.Trap('invalid continuation') end;
  B12607:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 12617;
    D.Enter(22,D.Frame^);
    Exit;
  B12617:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(12622); goto B12622 end else begin D.Step(12621); goto B12621 end;
  B12621:
    D.ReturnFrame();
    Exit;
  B12622:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 12628;
    D.Enter(91,D.Frame^);
    Exit;
  B12628:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 12633;
    D.Enter(23,D.Frame^);
    Exit;
  B12633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B12634, B12654, B12660, B12666, B12670, B12673;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12634: goto B12634;
      12654: goto B12654;
      12660: goto B12660;
      12666: goto B12666;
      12670: goto B12670;
      12673: goto B12673;
    else D.Trap('invalid continuation') end;
  B12634:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(25)];
    D.ResultWord(v6);
    PC := 12654;
    D.Invoke(D.Target(3),15);
    Exit;
  B12654:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12660;
    D.Enter(85,D.Frame^);
    Exit;
  B12660:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v2);
    PC := 12666;
    D.Invoke(D.Target(3),12);
    Exit;
  B12666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12673); goto B12673 end else begin D.Step(12670); goto B12670 end;
  B12670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(12673); goto B12673 end;
  B12673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B12675, B12706, B12712, B12713, B12721, B12729, B12738, B12742, B12751, B12753, B12757, B12761, B12762;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      12675: goto B12675;
      12706: goto B12706;
      12712: goto B12712;
      12713: goto B12713;
      12721: goto B12721;
      12729: goto B12729;
      12738: goto B12738;
      12742: goto B12742;
      12751: goto B12751;
      12753: goto B12753;
      12757: goto B12757;
      12761: goto B12761;
      12762: goto B12762;
    else D.Trap('invalid continuation') end;
  B12675:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Check(D.Frame^+5);
    D.ResultWord(v11);
    D.ResultWord(31);
    D.ResultWord(v12);
    PC := 12706;
    D.Enter(22,D.Frame^);
    Exit;
  B12706:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    if v5=0 then begin D.Step(12713); goto B12713 end else begin D.Step(12712); goto B12712 end;
  B12712:
    D.ReturnFrame();
    Exit;
  B12713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 64);
    if v3=0 then begin D.Step(12742); goto B12742 end else begin D.Step(12721); goto B12721 end;
  B12721:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := 512 and (v2);
    if v3=0 then begin D.Step(12742); goto B12742 end else begin D.Step(12729); goto B12729 end;
  B12729:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 12738;
    D.Enter(91,D.Frame^);
    Exit;
  B12738:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    begin D.Step(12753); goto B12753 end;
  B12742:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 12751;
    D.Enter(88,D.Frame^);
    Exit;
  B12751:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    begin D.Step(12753); goto B12753 end;
  B12753:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 12757;
    D.Enter(23,D.Frame^);
    Exit;
  B12757:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(12762); goto B12762 end else begin D.Step(12761); goto B12761 end;
  B12761:
    D.ReturnFrame();
    Exit;
  B12762:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.Words[D.Check(Int64(v3)+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+13)];
    D.Words[D.Check(Int64(v9)+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+11)];
    D.Words[D.Check(Int64(v15)+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+9)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+14)];
    D.Words[D.Check(Int64(v21)+14)] := v24;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B12799, B12811, B12819, B12821, B12832, B12839, B12845, B12849, B12851, B12856, B12861, B12867, B12871, B12873, B12878, B12887, B12893, B12895, B12898, B12905, B12912, B12921, B12929, B12933, B12943, B12944, B12948, B12954, B12959, B12962, B12970, B12972, B12974, B12980, B12985, B12988, B12993, B12996, B13001, B13015, B13031, B13036, B13040, B13045, B13047, B13051, B13058, B13066, B13074, B13079, B13090, B13096, B13098, B13101, B13107, B13112, B13113;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12799: goto B12799;
      12811: goto B12811;
      12819: goto B12819;
      12821: goto B12821;
      12832: goto B12832;
      12839: goto B12839;
      12845: goto B12845;
      12849: goto B12849;
      12851: goto B12851;
      12856: goto B12856;
      12861: goto B12861;
      12867: goto B12867;
      12871: goto B12871;
      12873: goto B12873;
      12878: goto B12878;
      12887: goto B12887;
      12893: goto B12893;
      12895: goto B12895;
      12898: goto B12898;
      12905: goto B12905;
      12912: goto B12912;
      12921: goto B12921;
      12929: goto B12929;
      12933: goto B12933;
      12943: goto B12943;
      12944: goto B12944;
      12948: goto B12948;
      12954: goto B12954;
      12959: goto B12959;
      12962: goto B12962;
      12970: goto B12970;
      12972: goto B12972;
      12974: goto B12974;
      12980: goto B12980;
      12985: goto B12985;
      12988: goto B12988;
      12993: goto B12993;
      12996: goto B12996;
      13001: goto B13001;
      13015: goto B13015;
      13031: goto B13031;
      13036: goto B13036;
      13040: goto B13040;
      13045: goto B13045;
      13047: goto B13047;
      13051: goto B13051;
      13058: goto B13058;
      13066: goto B13066;
      13074: goto B13074;
      13079: goto B13079;
      13090: goto B13090;
      13096: goto B13096;
      13098: goto B13098;
      13101: goto B13101;
      13107: goto B13107;
      13112: goto B13112;
      13113: goto B13113;
    else D.Trap('invalid continuation') end;
  B12799:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(12821); goto B12821 end else begin D.Step(12811); goto B12811 end;
  B12811:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+62;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(12821); goto B12821 end else begin D.Step(12819); goto B12819 end;
  B12819:
    PC := 12821;
    D.Enter(92,D.Frame^);
    Exit;
  B12821:
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(12873); goto B12873 end else begin D.Step(12832); goto B12832 end;
  B12832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := 512 and (v1);
    if v2=0 then begin D.Step(12873); goto B12873 end else begin D.Step(12839); goto B12839 end;
  B12839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12845;
    D.Enter(22,D.Frame^);
    Exit;
  B12845:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(12851); goto B12851 end else begin D.Step(12849); goto B12849 end;
  B12849:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B12851:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 12856;
    D.Invoke(D.Target(3),15);
    Exit;
  B12856:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12861;
    D.Enter(91,D.Frame^);
    Exit;
  B12861:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v2);
    PC := 12867;
    D.Invoke(D.Target(3),12);
    Exit;
  B12867:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 12871;
    D.Enter(23,D.Frame^);
    Exit;
  B12871:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B12873:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(12893); goto B12893 end end else begin D.Step(12878); goto B12878 end;
  B12878:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(12893); goto B12893 end end else begin D.Step(12887); goto B12887 end;
  B12887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(12893); goto B12893 end;
  B12893:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12898); goto B12898 end else begin D.Step(12895); goto B12895 end;
  B12895:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B12898:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 12905;
    D.Invoke(D.Target(3),15);
    Exit;
  B12905:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 12912;
    D.Invoke(D.Target(3),15);
    Exit;
  B12912:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12921;
    D.Enter(83,D.Frame^);
    Exit;
  B12921:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 12929;
    D.Invoke(D.Target(3),12);
    Exit;
  B12929:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12944); goto B12944 end else begin D.Step(12933); goto B12933 end;
  B12933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 12943;
    D.Enter(86,D.Frame^);
    Exit;
  B12943:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(12944); goto B12944 end;
  B12944:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(12954); goto B12954 end end else begin D.Step(12948); goto B12948 end;
  B12948:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(12954); goto B12954 end;
  B12954:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12974); goto B12974 end else begin D.Step(12959); goto B12959 end;
  B12959:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(12980); goto B12980 end else begin D.Step(12962); goto B12962 end;
  B12962:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and (8);
    if v4=0 then begin D.Step(12980); goto B12980 end else begin D.Step(12970); goto B12970 end;
  B12970:
    PC := 12972;
    D.Enter(95,D.Frame^);
    Exit;
  B12972:
    begin D.Step(12980); goto B12980 end;
  B12974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (512);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(12980); goto B12980 end;
  B12980:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 12985;
    D.Invoke(D.Target(3),12);
    Exit;
  B12985:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(12993); goto B12993 end else begin D.Step(12988); goto B12988 end;
  B12988:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(13031); goto B13031 end;
  B12993:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(13031); goto B13031 end else begin D.Step(12996); goto B12996 end;
  B12996:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := 8 and (v1);
    if v2=0 then begin D.Step(13015); goto B13015 end else begin D.Step(13001); goto B13001 end;
  B13001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (1024);
    D.Words[D.Check(Int64(v2)+33)] := v6;
    begin D.Step(13015); goto B13015 end;
  B13015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 568 and (v6);
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v2)+33)] := v8;
    begin D.Step(13031); goto B13031 end;
  B13031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13047); goto B13047 end else begin D.Step(13036); goto B13036 end;
  B13036:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13040;
    D.Invoke(D.Target(2),14);
    Exit;
  B13040:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13047); goto B13047 end else begin D.Step(13045); goto B13045 end;
  B13045:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(13047); goto B13047 end;
  B13047:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13098); goto B13098 end else begin D.Step(13051); goto B13051 end;
  B13051:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13098); goto B13098 end else begin D.Step(13058); goto B13058 end;
  B13058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+63;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13098); goto B13098 end else begin D.Step(13066); goto B13066 end;
  B13066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    D.ResultWord(v3);
    PC := 13074;
    D.Invoke(D.Target(2),15);
    Exit;
  B13074:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13096); goto B13096 end else begin D.Step(13079); goto B13079 end;
  B13079:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 13090;
    D.Invoke(D.Target(2),14);
    Exit;
  B13090:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(13098); goto B13098 end;
  B13096:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(13098); goto B13098 end;
  B13098:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(13113); goto B13113 end else begin D.Step(13101); goto B13101 end;
  B13101:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(13113); goto B13113 end else begin D.Step(13107); goto B13107 end;
  B13107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13112;
    D.Invoke(D.Target(2),14);
    Exit;
  B13112:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(13113); goto B13113 end;
  B13113:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B13115, B13125, B13136, B13141, B13144, B13146, B13153, B13156, B13168;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      13115: goto B13115;
      13125: goto B13125;
      13136: goto B13136;
      13141: goto B13141;
      13144: goto B13144;
      13146: goto B13146;
      13153: goto B13153;
      13156: goto B13156;
      13168: goto B13168;
    else D.Trap('invalid continuation') end;
  B13115:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(13146); goto B13146 end else begin D.Step(13125); goto B13125 end;
  B13125:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 13136;
    D.Enter(94,D.Frame^);
    Exit;
  B13136:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13144); goto B13144 end else begin D.Step(13141); goto B13141 end;
  B13141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(13144); goto B13144 end;
  B13144:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B13146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(13156); goto B13156 end else begin D.Step(13153); goto B13153 end;
  B13153:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B13156:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 13168;
    D.IndirectCall();
    Exit;
  B13168:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B13171, B13183, B13192, B13198, B13200, B13203, B13213, B13219, B13222, B13231, B13237, B13240, B13243, B13257, B13264, B13269, B13275, B13286, B13290, B13291, B13294, B13303, B13308, B13364, B13368, B13373, B13376;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      13171: goto B13171;
      13183: goto B13183;
      13192: goto B13192;
      13198: goto B13198;
      13200: goto B13200;
      13203: goto B13203;
      13213: goto B13213;
      13219: goto B13219;
      13222: goto B13222;
      13231: goto B13231;
      13237: goto B13237;
      13240: goto B13240;
      13243: goto B13243;
      13257: goto B13257;
      13264: goto B13264;
      13269: goto B13269;
      13275: goto B13275;
      13286: goto B13286;
      13290: goto B13290;
      13291: goto B13291;
      13294: goto B13294;
      13303: goto B13303;
      13308: goto B13308;
      13364: goto B13364;
      13368: goto B13368;
      13373: goto B13373;
      13376: goto B13376;
    else D.Trap('invalid continuation') end;
  B13171:
    D.SaveValues();
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13198); goto B13198 end end else begin D.Step(13183); goto B13183 end;
  B13183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13198); goto B13198 end end else begin D.Step(13192); goto B13192 end;
  B13192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(13198); goto B13198 end;
  B13198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13203); goto B13203 end else begin D.Step(13200); goto B13200 end;
  B13200:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B13203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(13219); goto B13219 end else begin D.Step(13213); goto B13213 end;
  B13213:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B13219:
    PC := 13222;
    D.Invoke(D.Target(3),6);
    Exit;
  B13222:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 13231;
    D.Invoke(D.Target(3),28);
    Exit;
  B13231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(13243); goto B13243 end else begin D.Step(13237); goto B13237 end;
  B13237:
    PC := 13240;
    D.Invoke(D.Target(3),7);
    Exit;
  B13240:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B13243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.Words[D.Check(Int64(v2)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(13264); goto B13264 end else begin D.Step(13257); goto B13257 end;
  B13257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+12)] := 0;
    begin D.Step(13269); goto B13269 end;
  B13264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+12)] := v3;
    begin D.Step(13269); goto B13269 end;
  B13269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13275;
    D.Enter(69,D.Frame^);
    Exit;
  B13275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+34)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(13291); goto B13291 end else begin D.Step(13286); goto B13286 end;
  B13286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13290;
    D.Enter(74,D.Frame^);
    Exit;
  B13290:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(13291); goto B13291 end;
  B13291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(13308); goto B13308 end else begin D.Step(13294); goto B13294 end;
  B13294:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 13303;
    D.Invoke(D.Target(3),29);
    Exit;
  B13303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(13373); goto B13373 end;
  B13308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+15)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+12)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v6)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v9)+11)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v11)+14)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v14)+17)] := 0;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+33)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := 568 and (v20);
    v22 := v19 or (v21);
    D.Words[D.Check(Int64(v16)+33)] := v22;
    v23 := D.Words[D.Global(25)];
    D.ResultWord(v23);
    PC := 13364;
    D.Invoke(D.Target(3),15);
    Exit;
  B13364:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13368;
    D.Enter(84,D.Frame^);
    Exit;
  B13368:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 13373;
    D.Invoke(D.Target(3),12);
    Exit;
  B13373:
    PC := 13376;
    D.Invoke(D.Target(3),7);
    Exit;
  B13376:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B13378, B13394, B13401, B13403, B13406, B13414, B13417, B13427, B13433, B13436, B13445, B13451, B13454, B13457, B13484, B13488, B13492, B13493, B13496, B13505, B13511, B13513, B13569, B13574, B13578, B13583, B13586;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      13378: goto B13378;
      13394: goto B13394;
      13401: goto B13401;
      13403: goto B13403;
      13406: goto B13406;
      13414: goto B13414;
      13417: goto B13417;
      13427: goto B13427;
      13433: goto B13433;
      13436: goto B13436;
      13445: goto B13445;
      13451: goto B13451;
      13454: goto B13454;
      13457: goto B13457;
      13484: goto B13484;
      13488: goto B13488;
      13492: goto B13492;
      13493: goto B13493;
      13496: goto B13496;
      13505: goto B13505;
      13511: goto B13511;
      13513: goto B13513;
      13569: goto B13569;
      13574: goto B13574;
      13578: goto B13578;
      13583: goto B13583;
      13586: goto B13586;
    else D.Trap('invalid continuation') end;
  B13378:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13401); goto B13401 end end else begin D.Step(13394); goto B13394 end;
  B13394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13401); goto B13401 end;
  B13401:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13406); goto B13406 end else begin D.Step(13403); goto B13403 end;
  B13403:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B13406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(13417); goto B13417 end else begin D.Step(13414); goto B13414 end;
  B13414:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B13417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(13433); goto B13433 end else begin D.Step(13427); goto B13427 end;
  B13427:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B13433:
    PC := 13436;
    D.Invoke(D.Target(3),6);
    Exit;
  B13436:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 13445;
    D.Invoke(D.Target(3),28);
    Exit;
  B13445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(13457); goto B13457 end else begin D.Step(13451); goto B13451 end;
  B13451:
    PC := 13454;
    D.Invoke(D.Target(3),7);
    Exit;
  B13454:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B13457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.Words[D.Check(Int64(v2)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+12)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+34)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Check(D.Frame^+8);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 13484;
    D.Enter(69,D.Frame^);
    Exit;
  B13484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13493); goto B13493 end else begin D.Step(13488); goto B13488 end;
  B13488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13492;
    D.Enter(74,D.Frame^);
    Exit;
  B13492:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(13493); goto B13493 end;
  B13493:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(13513); goto B13513 end else begin D.Step(13496); goto B13496 end;
  B13496:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 13505;
    D.Invoke(D.Target(3),29);
    Exit;
  B13505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    PC := 13511;
    D.Invoke(D.Target(3),7);
    Exit;
  B13511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B13513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+33)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+10)] := 8;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+15)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v8)+13)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v11)+11)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v13)+14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v16)+17)] := 0;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := LongInt(Int64(v18) + (2));
    D.Words[D.Check(D.Frame^+9)] := v19;
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v19);
    D.ResultWord(31);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 13569;
    D.Invoke(D.Target(7),3);
    Exit;
  B13569:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 13574;
    D.Invoke(D.Target(3),15);
    Exit;
  B13574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13578;
    D.Enter(84,D.Frame^);
    Exit;
  B13578:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 13583;
    D.Invoke(D.Target(3),12);
    Exit;
  B13583:
    PC := 13586;
    D.Invoke(D.Target(3),7);
    Exit;
  B13586:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B13588, B13607, B13614, B13616, B13619, B13627, B13630, B13640, B13646, B13649, B13656, B13661, B13697, B13702, B13712, B13721, B13759, B13763, B13767, B13771, B13772, B13775, B13781, B13785, B13790, B13793, B13796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      13588: goto B13588;
      13607: goto B13607;
      13614: goto B13614;
      13616: goto B13616;
      13619: goto B13619;
      13627: goto B13627;
      13630: goto B13630;
      13640: goto B13640;
      13646: goto B13646;
      13649: goto B13649;
      13656: goto B13656;
      13661: goto B13661;
      13697: goto B13697;
      13702: goto B13702;
      13712: goto B13712;
      13721: goto B13721;
      13759: goto B13759;
      13763: goto B13763;
      13767: goto B13767;
      13771: goto B13771;
      13772: goto B13772;
      13775: goto B13775;
      13781: goto B13781;
      13785: goto B13785;
      13790: goto B13790;
      13793: goto B13793;
      13796: goto B13796;
    else D.Trap('invalid continuation') end;
  B13588:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Reserve(152);
    D.Release(152);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(13614); goto B13614 end end else begin D.Step(13607); goto B13607 end;
  B13607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13614); goto B13614 end;
  B13614:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13619); goto B13619 end else begin D.Step(13616); goto B13616 end;
  B13616:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B13619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(13630); goto B13630 end else begin D.Step(13627); goto B13627 end;
  B13627:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B13630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(13646); goto B13646 end else begin D.Step(13640); goto B13640 end;
  B13640:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B13646:
    PC := 13649;
    D.Invoke(D.Target(3),6);
    Exit;
  B13649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 13656;
    D.Enter(96,D.Frame^);
    Exit;
  B13656:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13790); goto B13790 end else begin D.Step(13661); goto B13661 end;
  B13661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := v5 or (2);
    D.Words[D.Check(Int64(v2)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+12)] := 64;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+33)];
    v14 := v13 or (1);
    D.Words[D.Check(Int64(v10)+33)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Check(D.Frame^+9);
    D.ResultWord(v16);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.ResultWord(0);
    PC := 13697;
    D.Enter(77,D.Frame^);
    Exit;
  B13697:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13772); goto B13772 end else begin D.Step(13702); goto B13702 end;
  B13702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 13712;
    D.Enter(31,D.Frame^);
    Exit;
  B13712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 13721;
    D.Invoke(D.Target(6),3);
    Exit;
  B13721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Pool()+64;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+32)];
    D.Words[D.Check(Int64(v5)+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+13)] := 12;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+33)];
    v12 := v11 and (32);
    v13 := Ord(v12 <> 0);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(4096);
    D.ResultWord(v13);
    PC := 13759;
    D.Enter(39,D.Frame^);
    Exit;
  B13759:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 13763;
    D.Enter(32,D.Frame^);
    Exit;
  B13763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13772); goto B13772 end else begin D.Step(13767); goto B13767 end;
  B13767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13771;
    D.Enter(76,D.Frame^);
    Exit;
  B13771:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(13772); goto B13772 end;
  B13772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(13793); goto B13793 end else begin D.Step(13775); goto B13775 end;
  B13775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13781;
    D.Enter(71,D.Frame^);
    Exit;
  B13781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 13785;
    D.Enter(87,D.Frame^);
    Exit;
  B13785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(13793); goto B13793 end;
  B13790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(13793); goto B13793 end;
  B13793:
    PC := 13796;
    D.Invoke(D.Target(3),7);
    Exit;
  B13796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B13798, B13820, B13828, B13838, B13847, B13852, B13859, B13868, B13874, B13876, B13879, B13891, B13894, B13904, B13910, B13916, B13925, B13928, B13934, B13941, B13943, B13946, B13957, B13961, B13964, B13966, B13973, B13976, B13984, B13987, B13991, B13994, B14001, B14005, B14008, B14012, B14014, B14022, B14026, B14031, B14035, B14039, B14041, B14046, B14053, B14060, B14065, B14074, B14083, B14088, B14097, B14106, B14108, B14113, B14139, B14140, B14147, B14152, B14155, B14160, B14171, B14172, B14175, B14180, B14182, B14185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      13798: goto B13798;
      13820: goto B13820;
      13828: goto B13828;
      13838: goto B13838;
      13847: goto B13847;
      13852: goto B13852;
      13859: goto B13859;
      13868: goto B13868;
      13874: goto B13874;
      13876: goto B13876;
      13879: goto B13879;
      13891: goto B13891;
      13894: goto B13894;
      13904: goto B13904;
      13910: goto B13910;
      13916: goto B13916;
      13925: goto B13925;
      13928: goto B13928;
      13934: goto B13934;
      13941: goto B13941;
      13943: goto B13943;
      13946: goto B13946;
      13957: goto B13957;
      13961: goto B13961;
      13964: goto B13964;
      13966: goto B13966;
      13973: goto B13973;
      13976: goto B13976;
      13984: goto B13984;
      13987: goto B13987;
      13991: goto B13991;
      13994: goto B13994;
      14001: goto B14001;
      14005: goto B14005;
      14008: goto B14008;
      14012: goto B14012;
      14014: goto B14014;
      14022: goto B14022;
      14026: goto B14026;
      14031: goto B14031;
      14035: goto B14035;
      14039: goto B14039;
      14041: goto B14041;
      14046: goto B14046;
      14053: goto B14053;
      14060: goto B14060;
      14065: goto B14065;
      14074: goto B14074;
      14083: goto B14083;
      14088: goto B14088;
      14097: goto B14097;
      14106: goto B14106;
      14108: goto B14108;
      14113: goto B14113;
      14139: goto B14139;
      14140: goto B14140;
      14147: goto B14147;
      14152: goto B14152;
      14155: goto B14155;
      14160: goto B14160;
      14171: goto B14171;
      14172: goto B14172;
      14175: goto B14175;
      14180: goto B14180;
      14182: goto B14182;
      14185: goto B14185;
    else D.Trap('invalid continuation') end;
  B13798:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Reserve(256);
    D.Release(256);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13820); goto B13820 end;
  B13820:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13828); goto B13828 end;
  B13828:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13838); goto B13838 end;
  B13838:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13847); goto B13847 end;
  B13847:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13852); goto B13852 end;
  B13852:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13859); goto B13859 end;
  B13859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13874); goto B13874 end end else begin D.Step(13868); goto B13868 end;
  B13868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(13874); goto B13874 end;
  B13874:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13879); goto B13879 end else begin D.Step(13876); goto B13876 end;
  B13876:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B13879:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(13894); goto B13894 end else begin D.Step(13891); goto B13891 end;
  B13891:
    D.ResultWord(161);
    D.ReturnFrame();
    Exit;
  B13894:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(13910); goto B13910 end else begin D.Step(13904); goto B13904 end;
  B13904:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B13910:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(13928); goto B13928 end else begin D.Step(13916); goto B13916 end;
  B13916:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Pool()+65;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13928); goto B13928 end else begin D.Step(13925); goto B13925 end;
  B13925:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B13928:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(13943); goto B13943 end else begin D.Step(13934); goto B13934 end;
  B13934:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13943); goto B13943 end else begin D.Step(13941); goto B13941 end;
  B13941:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B13943:
    PC := 13946;
    D.Invoke(D.Target(3),6);
    Exit;
  B13946:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 13957;
    D.Enter(94,D.Frame^);
    Exit;
  B13957:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(13966); goto B13966 end else begin D.Step(13961); goto B13961 end;
  B13961:
    PC := 13964;
    D.Invoke(D.Target(3),7);
    Exit;
  B13964:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B13966:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(13976); goto B13976 end else begin D.Step(13973); goto B13973 end;
  B13973:
    D.ResultWord(161);
    D.ReturnFrame();
    Exit;
  B13976:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(13994); goto B13994 end else begin D.Step(13984); goto B13984 end;
  B13984:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 13987;
    D.Enter(90,D.Frame^);
    Exit;
  B13987:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 13991;
    D.Invoke(D.Target(3),7);
    Exit;
  B13991:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B13994:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14001;
    D.Enter(99,D.Frame^);
    Exit;
  B14001:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(14014); goto B14014 end else begin D.Step(14005); goto B14005 end;
  B14005:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 14008;
    D.Enter(90,D.Frame^);
    Exit;
  B14008:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 14012;
    D.Invoke(D.Target(3),7);
    Exit;
  B14012:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B14014:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14022;
    D.Enter(100,D.Frame^);
    Exit;
  B14022:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(14041); goto B14041 end else begin D.Step(14026); goto B14026 end;
  B14026:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14031;
    D.Enter(100,D.Frame^);
    Exit;
  B14031:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 14035;
    D.Enter(90,D.Frame^);
    Exit;
  B14035:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 14039;
    D.Invoke(D.Target(3),7);
    Exit;
  B14039:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B14041:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14046;
    D.Invoke(D.Target(3),15);
    Exit;
  B14046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 14053;
    D.Invoke(D.Target(3),15);
    Exit;
  B14053:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 14060;
    D.Enter(77,D.Frame^);
    Exit;
  B14060:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14140); goto B14140 end else begin D.Step(14065); goto B14065 end;
  B14065:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 14074;
    D.Enter(31,D.Frame^);
    Exit;
  B14074:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 14083;
    D.Enter(38,D.Frame^);
    Exit;
  B14083:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14140); goto B14140 end else begin D.Step(14088); goto B14088 end;
  B14088:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Pool()+66;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(14106); goto B14106 end end else begin D.Step(14097); goto B14097 end;
  B14097:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+32)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(14106); goto B14106 end;
  B14106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14113); goto B14113 end else begin D.Step(14108); goto B14108 end;
  B14108:
    D.Words[D.Check(D.Frame^+10)] := 164;
    begin D.Step(14140); goto B14140 end;
  B14113:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+32)];
    D.Words[D.Check(Int64(v1)+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+33)];
    v9 := v6 or (v8);
    v10 := v9 and (32);
    v11 := Ord(v10 <> 0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v11);
    PC := 14139;
    D.Enter(40,D.Frame^);
    Exit;
  B14139:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(14140); goto B14140 end;
  B14140:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 14147;
    D.Invoke(D.Target(3),12);
    Exit;
  B14147:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14152;
    D.Invoke(D.Target(3),12);
    Exit;
  B14152:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(14172); goto B14172 end else begin D.Step(14155); goto B14155 end;
  B14155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14160;
    D.Enter(100,D.Frame^);
    Exit;
  B14160:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 14171;
    D.Enter(99,D.Frame^);
    Exit;
  B14171:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(14172); goto B14172 end;
  B14172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 14175;
    D.Enter(90,D.Frame^);
    Exit;
  B14175:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14182); goto B14182 end else begin D.Step(14180); goto B14180 end;
  B14180:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(14182); goto B14182 end;
  B14182:
    PC := 14185;
    D.Invoke(D.Target(3),7);
    Exit;
  B14185:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B14187, B14201, B14208, B14210, B14213, B14218, B14225, B14235, B14242, B14247, B14258, B14269, B14275, B14279, B14290, B14297, B14302, B14312, B14324, B14327, B14328, B14331, B14336, B14340, B14342, B14346, B14353, B14356, B14359, B14361, B14368, B14373;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      14187: goto B14187;
      14201: goto B14201;
      14208: goto B14208;
      14210: goto B14210;
      14213: goto B14213;
      14218: goto B14218;
      14225: goto B14225;
      14235: goto B14235;
      14242: goto B14242;
      14247: goto B14247;
      14258: goto B14258;
      14269: goto B14269;
      14275: goto B14275;
      14279: goto B14279;
      14290: goto B14290;
      14297: goto B14297;
      14302: goto B14302;
      14312: goto B14312;
      14324: goto B14324;
      14327: goto B14327;
      14328: goto B14328;
      14331: goto B14331;
      14336: goto B14336;
      14340: goto B14340;
      14342: goto B14342;
      14346: goto B14346;
      14353: goto B14353;
      14356: goto B14356;
      14359: goto B14359;
      14361: goto B14361;
      14368: goto B14368;
      14373: goto B14373;
    else D.Trap('invalid continuation') end;
  B14187:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(128);
    D.Release(128);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14208); goto B14208 end end else begin D.Step(14201); goto B14201 end;
  B14201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14208); goto B14208 end;
  B14208:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14213); goto B14213 end else begin D.Step(14210); goto B14210 end;
  B14210:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14213:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14218;
    D.Invoke(D.Target(3),15);
    Exit;
  B14218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 14225;
    D.Invoke(D.Target(3),15);
    Exit;
  B14225:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(14242); goto B14242 end else begin D.Step(14235); goto B14235 end;
  B14235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+31);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(14247); goto B14247 end;
  B14242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+31)] := 0;
    begin D.Step(14247); goto B14247 end;
  B14247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5=0);
    if v6=0 then begin D.ResultWord(0); begin D.Step(14275); goto B14275 end end else begin D.Step(14258); goto B14258 end;
  B14258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (450);
    v4 := Ord(v3=0);
    if v4=0 then begin D.ResultWord(0); begin D.Step(14275); goto B14275 end end else begin D.Step(14269); goto B14269 end;
  B14269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (8);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(14275); goto B14275 end;
  B14275:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(14312); goto B14312 end else begin D.Step(14279); goto B14279 end;
  B14279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(14297); goto B14297 end else begin D.Step(14290); goto B14290 end;
  B14290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+16)] := 0;
    begin D.Step(14302); goto B14302 end;
  B14297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(14302); goto B14302 end;
  B14302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    begin D.Step(14312); goto B14312 end;
  B14312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (449);
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(14328); goto B14328 end else begin D.Step(14324); goto B14324 end;
  B14324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 14327;
    D.Enter(76,D.Frame^);
    Exit;
  B14327:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(14328); goto B14328 end;
  B14328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(14342); goto B14342 end else begin D.Step(14331); goto B14331 end;
  B14331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14336;
    D.Enter(71,D.Frame^);
    Exit;
  B14336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14342); goto B14342 end else begin D.Step(14340); goto B14340 end;
  B14340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(14342); goto B14342 end;
  B14342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14361); goto B14361 end else begin D.Step(14346); goto B14346 end;
  B14346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14361); goto B14361 end else begin D.Step(14353); goto B14353 end;
  B14353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 14356;
    D.Enter(87,D.Frame^);
    Exit;
  B14356:
    PC := 14359;
    D.Invoke(D.Target(3),7);
    Exit;
  B14359:
    begin D.Step(14368); goto B14368 end;
  B14361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 14368;
    D.Invoke(D.Target(3),12);
    Exit;
  B14368:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14373;
    D.Invoke(D.Target(3),12);
    Exit;
  B14373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B14375, B14385, B14392, B14397, B14399, B14402, B14413, B14416, B14426, B14429, B14440, B14443, B14448, B14460, B14465, B14478, B14483;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      14375: goto B14375;
      14385: goto B14385;
      14392: goto B14392;
      14397: goto B14397;
      14399: goto B14399;
      14402: goto B14402;
      14413: goto B14413;
      14416: goto B14416;
      14426: goto B14426;
      14429: goto B14429;
      14440: goto B14440;
      14443: goto B14443;
      14448: goto B14448;
      14460: goto B14460;
      14465: goto B14465;
      14478: goto B14478;
      14483: goto B14483;
    else D.Trap('invalid continuation') end;
  B14375:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14397); goto B14397 end end else begin D.Step(14385); goto B14385 end;
  B14385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14397); goto B14397 end end else begin D.Step(14392); goto B14392 end;
  B14392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14397); goto B14397 end;
  B14397:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14402); goto B14402 end else begin D.Step(14399); goto B14399 end;
  B14399:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(14416); goto B14416 end else begin D.Step(14413); goto B14413 end;
  B14413:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (64);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14429); goto B14429 end else begin D.Step(14426); goto B14426 end;
  B14426:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B14429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 64);
    if v4=0 then begin D.Step(14443); goto B14443 end else begin D.Step(14440); goto B14440 end;
  B14440:
    D.ResultWord(166);
    D.ReturnFrame();
    Exit;
  B14443:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14448;
    D.Invoke(D.Target(3),15);
    Exit;
  B14448:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(14465); goto B14465 end else begin D.Step(14460); goto B14460 end;
  B14460:
    D.Words[D.Check(D.Frame^+6)] := 130;
    begin D.Step(14478); goto B14478 end;
  B14465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+31);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (10));
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(14478); goto B14478 end;
  B14478:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14483;
    D.Invoke(D.Target(3),12);
    Exit;
  B14483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B14485, B14495, B14502, B14507, B14509, B14512, B14523, B14526, B14536, B14539, B14550, B14553, B14559, B14566, B14574, B14581, B14586, B14593, B14596, B14599, B14601, B14608;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      14485: goto B14485;
      14495: goto B14495;
      14502: goto B14502;
      14507: goto B14507;
      14509: goto B14509;
      14512: goto B14512;
      14523: goto B14523;
      14526: goto B14526;
      14536: goto B14536;
      14539: goto B14539;
      14550: goto B14550;
      14553: goto B14553;
      14559: goto B14559;
      14566: goto B14566;
      14574: goto B14574;
      14581: goto B14581;
      14586: goto B14586;
      14593: goto B14593;
      14596: goto B14596;
      14599: goto B14599;
      14601: goto B14601;
      14608: goto B14608;
    else D.Trap('invalid continuation') end;
  B14485:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14507); goto B14507 end end else begin D.Step(14495); goto B14495 end;
  B14495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14507); goto B14507 end end else begin D.Step(14502); goto B14502 end;
  B14502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14507); goto B14507 end;
  B14507:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14512); goto B14512 end else begin D.Step(14509); goto B14509 end;
  B14509:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(14526); goto B14526 end else begin D.Step(14523); goto B14523 end;
  B14523:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (64);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14539); goto B14539 end else begin D.Step(14536); goto B14536 end;
  B14536:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B14539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 64);
    if v4=0 then begin D.Step(14553); goto B14553 end else begin D.Step(14550); goto B14550 end;
  B14550:
    D.ResultWord(166);
    D.ReturnFrame();
    Exit;
  B14553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+21);
    D.ResultWord(v2);
    PC := 14559;
    D.Enter(23,D.Frame^);
    Exit;
  B14559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 14566;
    D.Invoke(D.Target(3),15);
    Exit;
  B14566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(14581); goto B14581 end else begin D.Step(14574); goto B14574 end;
  B14574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+31);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(14586); goto B14586 end;
  B14581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+31)] := 0;
    begin D.Step(14586); goto B14586 end;
  B14586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14601); goto B14601 end else begin D.Step(14593); goto B14593 end;
  B14593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14596;
    D.Enter(87,D.Frame^);
    Exit;
  B14596:
    PC := 14599;
    D.Invoke(D.Target(3),7);
    Exit;
  B14599:
    begin D.Step(14608); goto B14608 end;
  B14601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 14608;
    D.Invoke(D.Target(3),12);
    Exit;
  B14608:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B14610, B14631, B14639, B14645, B14647, B14650, B14662, B14665, B14675, B14678, B14689, B14692, B14697, B14707, B14712, B14718, B14749, B14763, B14766, B14778, B14780, B14791, B14796, B14804, B14807, B14812, B14816, B14822, B14827, B14831, B14849, B14852, B14866;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      14610: goto B14610;
      14631: goto B14631;
      14639: goto B14639;
      14645: goto B14645;
      14647: goto B14647;
      14650: goto B14650;
      14662: goto B14662;
      14665: goto B14665;
      14675: goto B14675;
      14678: goto B14678;
      14689: goto B14689;
      14692: goto B14692;
      14697: goto B14697;
      14707: goto B14707;
      14712: goto B14712;
      14718: goto B14718;
      14749: goto B14749;
      14763: goto B14763;
      14766: goto B14766;
      14778: goto B14778;
      14780: goto B14780;
      14791: goto B14791;
      14796: goto B14796;
      14804: goto B14804;
      14807: goto B14807;
      14812: goto B14812;
      14816: goto B14816;
      14822: goto B14822;
      14827: goto B14827;
      14831: goto B14831;
      14849: goto B14849;
      14852: goto B14852;
      14866: goto B14866;
    else D.Trap('invalid continuation') end;
  B14610:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := Ord(v6 = 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(14645); goto B14645 end end else begin D.Step(14631); goto B14631 end;
  B14631:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14645); goto B14645 end end else begin D.Step(14639); goto B14639 end;
  B14639:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14645); goto B14645 end;
  B14645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14650); goto B14650 end else begin D.Step(14647); goto B14647 end;
  B14647:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14650:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(14665); goto B14665 end else begin D.Step(14662); goto B14662 end;
  B14662:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14665:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (64);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14678); goto B14678 end else begin D.Step(14675); goto B14675 end;
  B14675:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B14678:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 64);
    if v4=0 then begin D.Step(14692); goto B14692 end else begin D.Step(14689); goto B14689 end;
  B14689:
    D.ResultWord(166);
    D.ReturnFrame();
    Exit;
  B14692:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14697;
    D.Invoke(D.Target(3),15);
    Exit;
  B14697:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(14712); goto B14712 end else begin D.Step(14707); goto B14707 end;
  B14707:
    D.Words[D.Check(D.Frame^+11)] := 130;
    begin D.Step(14763); goto B14763 end;
  B14712:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 14718;
    D.Enter(48,D.Frame^);
    Exit;
  B14718:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+21)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := v8 and not (4);
    v10 := v9 and not (8);
    D.Words[D.Check(Int64(v5)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+21)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 14749;
    D.Enter(50,D.Frame^);
    Exit;
  B14749:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+34)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    D.ResultWord(v5);
    PC := 14763;
    D.Enter(49,D.Frame^);
    Exit;
  B14763:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(14780); goto B14780 end else begin D.Step(14766); goto B14766 end;
  B14766:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Global(25)];
    D.ResultWord(v4);
    PC := 14778;
    D.Invoke(D.Target(3),12);
    Exit;
  B14778:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B14780:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 14791;
    D.Enter(86,D.Frame^);
    Exit;
  B14791:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14812); goto B14812 end else begin D.Step(14796); goto B14796 end;
  B14796:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14812); goto B14812 end else begin D.Step(14804); goto B14804 end;
  B14804:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 14807;
    D.Enter(87,D.Frame^);
    Exit;
  B14807:
    D.Words[D.Check(D.Frame^+11)] := 162;
    begin D.Step(14822); goto B14822 end;
  B14812:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14822); goto B14822 end else begin D.Step(14816); goto B14816 end;
  B14816:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+34)] := v2;
    begin D.Step(14822); goto B14822 end;
  B14822:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 14827;
    D.Invoke(D.Target(3),12);
    Exit;
  B14827:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14866); goto B14866 end else begin D.Step(14831); goto B14831 end;
  B14831:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+24)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 14849;
    D.Invoke(D.Target(7),3);
    Exit;
  B14849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(14866); goto B14866 end else begin D.Step(14852); goto B14852 end;
  B14852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := v5 or (4);
    D.Words[D.Check(Int64(v2)+9)] := v6;
    begin D.Step(14866); goto B14866 end;
  B14866:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B14868, B14889, B14897, B14899, B14902, B14911, B14914, B14917, B14928, B14933, B14940, B14945, B14953, B14958, B14968, B14973, B14981, B14986, B14998, B15001, B15004, B15008, B15009, B15012, B15015, B15017, B15027, B15032, B15040, B15047, B15051, B15053, B15057, B15061, B15064, B15067, B15071, B15073, B15099, B15105, B15108, B15112, B15116, B15118, B15123, B15130, B15138, B15143, B15159, B15166, B15171, B15174, B15177, B15181, B15185, B15186, B15189;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      14868: goto B14868;
      14889: goto B14889;
      14897: goto B14897;
      14899: goto B14899;
      14902: goto B14902;
      14911: goto B14911;
      14914: goto B14914;
      14917: goto B14917;
      14928: goto B14928;
      14933: goto B14933;
      14940: goto B14940;
      14945: goto B14945;
      14953: goto B14953;
      14958: goto B14958;
      14968: goto B14968;
      14973: goto B14973;
      14981: goto B14981;
      14986: goto B14986;
      14998: goto B14998;
      15001: goto B15001;
      15004: goto B15004;
      15008: goto B15008;
      15009: goto B15009;
      15012: goto B15012;
      15015: goto B15015;
      15017: goto B15017;
      15027: goto B15027;
      15032: goto B15032;
      15040: goto B15040;
      15047: goto B15047;
      15051: goto B15051;
      15053: goto B15053;
      15057: goto B15057;
      15061: goto B15061;
      15064: goto B15064;
      15067: goto B15067;
      15071: goto B15071;
      15073: goto B15073;
      15099: goto B15099;
      15105: goto B15105;
      15108: goto B15108;
      15112: goto B15112;
      15116: goto B15116;
      15118: goto B15118;
      15123: goto B15123;
      15130: goto B15130;
      15138: goto B15138;
      15143: goto B15143;
      15159: goto B15159;
      15166: goto B15166;
      15171: goto B15171;
      15174: goto B15174;
      15177: goto B15177;
      15181: goto B15181;
      15185: goto B15185;
      15186: goto B15186;
      15189: goto B15189;
    else D.Trap('invalid continuation') end;
  B14868:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^-6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14897); goto B14897 end end else begin D.Step(14889); goto B14889 end;
  B14889:
    v1 := D.Words[D.Check(D.Frame^-6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14897); goto B14897 end;
  B14897:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14902); goto B14902 end else begin D.Step(14899); goto B14899 end;
  B14899:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B14902:
    v1 := D.Words[D.Check(D.Frame^-6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14914); goto B14914 end else begin D.Step(14911); goto B14911 end;
  B14911:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B14914:
    PC := 14917;
    D.Invoke(D.Target(3),6);
    Exit;
  B14917:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 14928;
    D.Enter(94,D.Frame^);
    Exit;
  B14928:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15009); goto B15009 end else begin D.Step(14933); goto B14933 end;
  B14933:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(14945); goto B14945 end else begin D.Step(14940); goto B14940 end;
  B14940:
    D.Words[D.Check(D.Frame^+9)] := 130;
    begin D.Step(15001); goto B15001 end;
  B14945:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14958); goto B14958 end else begin D.Step(14953); goto B14953 end;
  B14953:
    D.Words[D.Check(D.Frame^+9)] := 162;
    begin D.Step(15001); goto B15001 end;
  B14958:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (512);
    if v3=0 then begin D.Step(14973); goto B14973 end else begin D.Step(14968); goto B14968 end;
  B14968:
    D.Words[D.Check(D.Frame^+9)] := 135;
    begin D.Step(15001); goto B15001 end;
  B14973:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(14986); goto B14986 end else begin D.Step(14981); goto B14981 end;
  B14981:
    D.Words[D.Check(D.Frame^+9)] := 130;
    begin D.Step(15001); goto B15001 end;
  B14986:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^-6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(15001); goto B15001 end else begin D.Step(14998); goto B14998 end;
  B14998:
    D.Words[D.Check(D.Frame^+9)] := 161;
    begin D.Step(15001); goto B15001 end;
  B15001:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(15009); goto B15009 end else begin D.Step(15004); goto B15004 end;
  B15004:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 15008;
    D.Invoke(D.Target(2),14);
    Exit;
  B15008:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(15009); goto B15009 end;
  B15009:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(15017); goto B15017 end else begin D.Step(15012); goto B15012 end;
  B15012:
    PC := 15015;
    D.Invoke(D.Target(3),7);
    Exit;
  B15015:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15017:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Pool()+67;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 15027;
    D.Enter(94,D.Frame^);
    Exit;
  B15027:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15061); goto B15061 end else begin D.Step(15032); goto B15032 end;
  B15032:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15051); goto B15051 end end else begin D.Step(15040); goto B15040 end;
  B15040:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15051); goto B15051 end end else begin D.Step(15047); goto B15047 end;
  B15047:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^-6)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(15051); goto B15051 end;
  B15051:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15061); goto B15061 end else begin D.Step(15053); goto B15053 end;
  B15053:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 15057;
    D.Invoke(D.Target(2),14);
    Exit;
  B15057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 164;
    begin D.Step(15061); goto B15061 end;
  B15061:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(15073); goto B15073 end else begin D.Step(15064); goto B15064 end;
  B15064:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 15067;
    D.Enter(90,D.Frame^);
    Exit;
  B15067:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 15071;
    D.Invoke(D.Target(3),7);
    Exit;
  B15071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15073:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+14);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 15099;
    D.Enter(4,D.Frame^);
    Exit;
  B15099:
    D.Release(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(15118); goto B15118 end else begin D.Step(15105); goto B15105 end;
  B15105:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 15108;
    D.Enter(90,D.Frame^);
    Exit;
  B15108:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 15112;
    D.Enter(90,D.Frame^);
    Exit;
  B15112:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 15116;
    D.Invoke(D.Target(3),7);
    Exit;
  B15116:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15118:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15123;
    D.Invoke(D.Target(3),15);
    Exit;
  B15123:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15130;
    D.Invoke(D.Target(3),15);
    Exit;
  B15130:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(15143); goto B15143 end else begin D.Step(15138); goto B15138 end;
  B15138:
    D.Words[D.Check(D.Frame^+9)] := 130;
    begin D.Step(15159); goto B15159 end;
  B15143:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (2);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    begin D.Step(15159); goto B15159 end;
  B15159:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15166;
    D.Invoke(D.Target(3),12);
    Exit;
  B15166:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15171;
    D.Invoke(D.Target(3),12);
    Exit;
  B15171:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(15186); goto B15186 end else begin D.Step(15174); goto B15174 end;
  B15174:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 15177;
    D.Enter(90,D.Frame^);
    Exit;
  B15177:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    PC := 15181;
    D.Enter(90,D.Frame^);
    Exit;
  B15181:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 15185;
    D.Enter(5,D.Frame^);
    Exit;
  B15185:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(15186); goto B15186 end;
  B15186:
    PC := 15189;
    D.Invoke(D.Target(3),7);
    Exit;
  B15189:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B15191, B15202, B15209, B15211, B15214, B15219, B15222, B15228, B15233, B15241, B15252, B15256, B15261, B15264, B15267, B15272, B15283, B15290, B15298, B15306, B15308, B15318, B15320, B15328, B15338, B15344, B15354, B15357, B15359, B15369, B15374;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      15191: goto B15191;
      15202: goto B15202;
      15209: goto B15209;
      15211: goto B15211;
      15214: goto B15214;
      15219: goto B15219;
      15222: goto B15222;
      15228: goto B15228;
      15233: goto B15233;
      15241: goto B15241;
      15252: goto B15252;
      15256: goto B15256;
      15261: goto B15261;
      15264: goto B15264;
      15267: goto B15267;
      15272: goto B15272;
      15283: goto B15283;
      15290: goto B15290;
      15298: goto B15298;
      15306: goto B15306;
      15308: goto B15308;
      15318: goto B15318;
      15320: goto B15320;
      15328: goto B15328;
      15338: goto B15338;
      15344: goto B15344;
      15354: goto B15354;
      15357: goto B15357;
      15359: goto B15359;
      15369: goto B15369;
      15374: goto B15374;
    else D.Trap('invalid continuation') end;
  B15191:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15209); goto B15209 end end else begin D.Step(15202); goto B15202 end;
  B15202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(15209); goto B15209 end;
  B15209:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15214); goto B15214 end else begin D.Step(15211); goto B15211 end;
  B15211:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B15214:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15219;
    D.Invoke(D.Target(3),15);
    Exit;
  B15219:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(15222); goto B15222 end;
  B15222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(15283); goto B15283 end else begin D.Step(15228); goto B15228 end;
  B15228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(15272); goto B15272 end else begin D.Step(15233); goto B15233 end;
  B15233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(15272); goto B15272 end else begin D.Step(15241); goto B15241 end;
  B15241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(15272); goto B15272 end else begin D.Step(15252); goto B15252 end;
  B15252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15264); goto B15264 end else begin D.Step(15256); goto B15256 end;
  B15256:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15261;
    D.Invoke(D.Target(3),12);
    Exit;
  B15261:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B15264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 15267;
    D.Enter(87,D.Frame^);
    Exit;
  B15267:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(15222); goto B15222 end;
  B15272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(15222); goto B15222 end else begin D.Step(15283); goto B15283 end;
  B15283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15290;
    D.Invoke(D.Target(3),15);
    Exit;
  B15290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(15306); goto B15306 end end else begin D.Step(15298); goto B15298 end;
  B15298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 > 1);
    D.ResultWord(v4);
    begin D.Step(15306); goto B15306 end;
  B15306:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15320); goto B15320 end else begin D.Step(15308); goto B15308 end;
  B15308:
    D.Words[D.Check(D.Frame^+7)] := 130;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15318;
    D.Invoke(D.Target(3),12);
    Exit;
  B15318:
    begin D.Step(15369); goto B15369 end;
  B15320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(15359); goto B15359 end else begin D.Step(15328); goto B15328 end;
  B15328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(15359); goto B15359 end else begin D.Step(15338); goto B15338 end;
  B15338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 15344;
    D.Enter(52,D.Frame^);
    Exit;
  B15344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+10)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 15354;
    D.Enter(87,D.Frame^);
    Exit;
  B15354:
    PC := 15357;
    D.Invoke(D.Target(3),7);
    Exit;
  B15357:
    begin D.Step(15369); goto B15369 end;
  B15359:
    D.Words[D.Check(D.Frame^+7)] := 130;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15369;
    D.Invoke(D.Target(3),12);
    Exit;
  B15369:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15374;
    D.Invoke(D.Target(3),12);
    Exit;
  B15374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B15376, B15402, B15411, B15417, B15419, B15422, B15427, B15434, B15443, B15451, B15454, B15459, B15461, B15469, B15474, B15482, B15488, B15490, B15501, B15505, B15510, B15517, B15519, B15524, B15527, B15535, B15540, B15543, B15556, B15559, B15565, B15570, B15578, B15589, B15593, B15598, B15601, B15606, B15609, B15612, B15617, B15628, B15635, B15643, B15651, B15653, B15663, B15665, B15673, B15683, B15689, B15704, B15707, B15710, B15712, B15722, B15724, B15727, B15732, B15740, B15745;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      15376: goto B15376;
      15402: goto B15402;
      15411: goto B15411;
      15417: goto B15417;
      15419: goto B15419;
      15422: goto B15422;
      15427: goto B15427;
      15434: goto B15434;
      15443: goto B15443;
      15451: goto B15451;
      15454: goto B15454;
      15459: goto B15459;
      15461: goto B15461;
      15469: goto B15469;
      15474: goto B15474;
      15482: goto B15482;
      15488: goto B15488;
      15490: goto B15490;
      15501: goto B15501;
      15505: goto B15505;
      15510: goto B15510;
      15517: goto B15517;
      15519: goto B15519;
      15524: goto B15524;
      15527: goto B15527;
      15535: goto B15535;
      15540: goto B15540;
      15543: goto B15543;
      15556: goto B15556;
      15559: goto B15559;
      15565: goto B15565;
      15570: goto B15570;
      15578: goto B15578;
      15589: goto B15589;
      15593: goto B15593;
      15598: goto B15598;
      15601: goto B15601;
      15606: goto B15606;
      15609: goto B15609;
      15612: goto B15612;
      15617: goto B15617;
      15628: goto B15628;
      15635: goto B15635;
      15643: goto B15643;
      15651: goto B15651;
      15653: goto B15653;
      15663: goto B15663;
      15665: goto B15665;
      15673: goto B15673;
      15683: goto B15683;
      15689: goto B15689;
      15704: goto B15704;
      15707: goto B15707;
      15710: goto B15710;
      15712: goto B15712;
      15722: goto B15722;
      15724: goto B15724;
      15727: goto B15727;
      15732: goto B15732;
      15740: goto B15740;
      15745: goto B15745;
    else D.Trap('invalid continuation') end;
  B15376:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v5 := D.Reserve(128);
    D.Release(128);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6 = 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(15417); goto B15417 end end else begin D.Step(15402); goto B15402 end;
  B15402:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15417); goto B15417 end end else begin D.Step(15411); goto B15411 end;
  B15411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(15417); goto B15417 end;
  B15417:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15422); goto B15422 end else begin D.Step(15419); goto B15419 end;
  B15419:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B15422:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15427;
    D.Invoke(D.Target(3),15);
    Exit;
  B15427:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15434;
    D.Invoke(D.Target(3),15);
    Exit;
  B15434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+14);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 15443;
    D.Enter(83,D.Frame^);
    Exit;
  B15443:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 15451;
    D.Invoke(D.Target(3),12);
    Exit;
  B15451:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(15461); goto B15461 end else begin D.Step(15454); goto B15454 end;
  B15454:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15459;
    D.Invoke(D.Target(3),12);
    Exit;
  B15459:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(15469); goto B15469 end;
  B15469:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(15505); goto B15505 end else begin D.Step(15474); goto B15474 end;
  B15474:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15488); goto B15488 end end else begin D.Step(15482); goto B15482 end;
  B15482:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+32)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(15488); goto B15488 end;
  B15488:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15505); goto B15505 end else begin D.Step(15490); goto B15490 end;
  B15490:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(15469); goto B15469 end else begin D.Step(15501); goto B15501 end;
  B15501:
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    begin D.Step(15469); goto B15469 end;
  B15505:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(15517); goto B15517 end end else begin D.Step(15510); goto B15510 end;
  B15510:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(15517); goto B15517 end;
  B15517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15527); goto B15527 end else begin D.Step(15519); goto B15519 end;
  B15519:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15524;
    D.Invoke(D.Target(3),12);
    Exit;
  B15524:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B15527:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(15543); goto B15543 end else begin D.Step(15535); goto B15535 end;
  B15535:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15540;
    D.Invoke(D.Target(3),12);
    Exit;
  B15540:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B15543:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(15724); goto B15724 end else begin D.Step(15556); goto B15556 end;
  B15556:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(15559); goto B15559 end;
  B15559:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(15628); goto B15628 end else begin D.Step(15565); goto B15565 end;
  B15565:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(15617); goto B15617 end else begin D.Step(15570); goto B15570 end;
  B15570:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(15617); goto B15617 end else begin D.Step(15578); goto B15578 end;
  B15578:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(15617); goto B15617 end else begin D.Step(15589); goto B15589 end;
  B15589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15601); goto B15601 end else begin D.Step(15593); goto B15593 end;
  B15593:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15598;
    D.Invoke(D.Target(3),12);
    Exit;
  B15598:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B15601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(15609); goto B15609 end else begin D.Step(15606); goto B15606 end;
  B15606:
    D.Words[D.Check(D.Frame^+13)] := 130;
    begin D.Step(15609); goto B15609 end;
  B15609:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 15612;
    D.Enter(87,D.Frame^);
    Exit;
  B15612:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(15559); goto B15559 end;
  B15617:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(15559); goto B15559 end else begin D.Step(15628); goto B15628 end;
  B15628:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15635;
    D.Invoke(D.Target(3),15);
    Exit;
  B15635:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(15651); goto B15651 end end else begin D.Step(15643); goto B15643 end;
  B15643:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 > 1);
    D.ResultWord(v4);
    begin D.Step(15651); goto B15651 end;
  B15651:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15665); goto B15665 end else begin D.Step(15653); goto B15653 end;
  B15653:
    D.Words[D.Check(D.Frame^+13)] := 130;
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15663;
    D.Invoke(D.Target(3),12);
    Exit;
  B15663:
    begin D.Step(15740); goto B15740 end;
  B15665:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(15712); goto B15712 end else begin D.Step(15673); goto B15673 end;
  B15673:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(15712); goto B15712 end else begin D.Step(15683); goto B15683 end;
  B15683:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 15689;
    D.Enter(52,D.Frame^);
    Exit;
  B15689:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+31);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+10)] := 1;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    PC := 15704;
    D.Enter(87,D.Frame^);
    Exit;
  B15704:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 15707;
    D.Enter(87,D.Frame^);
    Exit;
  B15707:
    PC := 15710;
    D.Invoke(D.Target(3),7);
    Exit;
  B15710:
    begin D.Step(15740); goto B15740 end;
  B15712:
    D.Words[D.Check(D.Frame^+13)] := 130;
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15722;
    D.Invoke(D.Target(3),12);
    Exit;
  B15722:
    begin D.Step(15740); goto B15740 end;
  B15724:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15727;
    D.Enter(5,D.Frame^);
    Exit;
  B15727:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15740); goto B15740 end else begin D.Step(15732); goto B15732 end;
  B15732:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+31);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    PC := 15740;
    D.Enter(87,D.Frame^);
    Exit;
  B15740:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 15745;
    D.Invoke(D.Target(3),12);
    Exit;
  B15745:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B15747, B15761, B15768, B15770, B15773, B15782, B15793, B15801, B15804, B15805, B15812;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      15747: goto B15747;
      15761: goto B15761;
      15768: goto B15768;
      15770: goto B15770;
      15773: goto B15773;
      15782: goto B15782;
      15793: goto B15793;
      15801: goto B15801;
      15804: goto B15804;
      15805: goto B15805;
      15812: goto B15812;
    else D.Trap('invalid continuation') end;
  B15747:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(128);
    D.Release(128);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15768); goto B15768 end end else begin D.Step(15761); goto B15761 end;
  B15761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(15768); goto B15768 end;
  B15768:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15773); goto B15773 end else begin D.Step(15770); goto B15770 end;
  B15770:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B15773:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15782;
    D.Invoke(D.Target(3),15);
    Exit;
  B15782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(15805); goto B15805 end else begin D.Step(15793); goto B15793 end;
  B15793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(15805); goto B15805 end else begin D.Step(15801); goto B15801 end;
  B15801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15804;
    D.Enter(76,D.Frame^);
    Exit;
  B15804:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(15805); goto B15805 end;
  B15805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 15812;
    D.Invoke(D.Target(3),12);
    Exit;
  B15812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B15814, B15820, B15827, B15829, B15832;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      15814: goto B15814;
      15820: goto B15820;
      15827: goto B15827;
      15829: goto B15829;
      15832: goto B15832;
    else D.Trap('invalid continuation') end;
  B15814:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(15827); goto B15827 end end else begin D.Step(15820); goto B15820 end;
  B15820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(15827); goto B15827 end;
  B15827:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15832); goto B15832 end else begin D.Step(15829); goto B15829 end;
  B15829:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B15832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+31);
    Inc(D.Words[D.Check(v2)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B15839, B15863, B15869, B15876, B15880, B15882, B15888, B15893, B15900, B15902, B15908, B15927, B15934, B15941, B15953, B15958, B15971, B15975, B15978, B15983, B15991, B16000, B16008, B16011, B16014, B16052, B16056, B16059, B16061, B16069, B16077, B16082, B16111, B16116, B16118, B16121, B16123, B16132, B16150, B16156, B16163, B16189, B16191, B16198, B16202, B16206, B16212, B16215, B16221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      15839: goto B15839;
      15863: goto B15863;
      15869: goto B15869;
      15876: goto B15876;
      15880: goto B15880;
      15882: goto B15882;
      15888: goto B15888;
      15893: goto B15893;
      15900: goto B15900;
      15902: goto B15902;
      15908: goto B15908;
      15927: goto B15927;
      15934: goto B15934;
      15941: goto B15941;
      15953: goto B15953;
      15958: goto B15958;
      15971: goto B15971;
      15975: goto B15975;
      15978: goto B15978;
      15983: goto B15983;
      15991: goto B15991;
      16000: goto B16000;
      16008: goto B16008;
      16011: goto B16011;
      16014: goto B16014;
      16052: goto B16052;
      16056: goto B16056;
      16059: goto B16059;
      16061: goto B16061;
      16069: goto B16069;
      16077: goto B16077;
      16082: goto B16082;
      16111: goto B16111;
      16116: goto B16116;
      16118: goto B16118;
      16121: goto B16121;
      16123: goto B16123;
      16132: goto B16132;
      16150: goto B16150;
      16156: goto B16156;
      16163: goto B16163;
      16189: goto B16189;
      16191: goto B16191;
      16198: goto B16198;
      16202: goto B16202;
      16206: goto B16206;
      16212: goto B16212;
      16215: goto B16215;
      16221: goto B16221;
    else D.Trap('invalid continuation') end;
  B15839:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := SarLongInt(v7,6 and 31);
    D.Words[D.Check(D.Frame^+10)] := v8;
    begin D.Step(15863); goto B15863 end;
  B15863:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(16221); goto B16221 end else begin D.Step(15869); goto B15869 end;
  B15869:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 15876;
    D.Enter(82,D.Frame^);
    Exit;
  B15876:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=0 then begin D.Step(15882); goto B15882 end else begin D.Step(15880); goto B15880 end;
  B15880:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15882:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 64);
    if v2=0 then begin D.Step(15893); goto B15893 end else begin D.Step(15888); goto B15888 end;
  B15888:
    D.Words[D.Check(D.Frame^+12)] := 64;
    begin D.Step(15902); goto B15902 end;
  B15893:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(15902); goto B15902 end else begin D.Step(15900); goto B15900 end;
  B15900:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(15902); goto B15902 end;
  B15902:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(15908); goto B15908 end;
  B15908:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+14)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(16191); goto B16191 end else begin D.Step(15927); goto B15927 end;
  B15927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (22);
    if v2=0 then begin D.Step(16191); goto B16191 end else begin D.Step(15934); goto B15934 end;
  B15934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(15958); goto B15958 end else begin D.Step(15941); goto B15941 end;
  B15941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (6 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(16191); goto B16191 end else begin D.Step(15953); goto B15953 end;
  B15953:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(16191); goto B16191 end;
  B15958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 15971;
    D.Enter(86,D.Frame^);
    Exit;
  B15971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=0 then begin D.Step(15983); goto B15983 end else begin D.Step(15975); goto B15975 end;
  B15975:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 15978;
    D.Enter(32,D.Frame^);
    Exit;
  B15978:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B15983:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and (2);
    if v4=0 then begin D.Step(16014); goto B16014 end else begin D.Step(15991); goto B15991 end;
  B15991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 > 64);
    if v4=0 then begin D.Step(16014); goto B16014 end else begin D.Step(16000); goto B16000 end;
  B16000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(16014); goto B16014 end else begin D.Step(16008); goto B16008 end;
  B16008:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 16011;
    D.Enter(32,D.Frame^);
    Exit;
  B16011:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B16014:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+14)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    D.Bytes[D.ByteIndex(v5,31)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+14)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Bytes[D.ByteIndex(v8,0)] := Byte(0);
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+33)];
    v15 := v14 and (32);
    v16 := Ord(v15 <> 0);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v16);
    PC := 16052;
    D.Enter(40,D.Frame^);
    Exit;
  B16052:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=0 then begin D.Step(16061); goto B16061 end else begin D.Step(16056); goto B16056 end;
  B16056:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 16059;
    D.Enter(32,D.Frame^);
    Exit;
  B16059:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(16077); goto B16077 end else begin D.Step(16069); goto B16069 end;
  B16069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (11));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(16082); goto B16082 end;
  B16077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(16082); goto B16082 end;
  B16082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (1);
    D.Words[D.Check(Int64(v2)+33)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+33)];
    v12 := v11 or (1);
    D.Words[D.Check(Int64(v8)+33)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := Ord(v13 > 0);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(16116); goto B16116 end end else begin D.Step(16111); goto B16111 end;
  B16111:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(16116); goto B16116 end;
  B16116:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16123); goto B16123 end else begin D.Step(16118); goto B16118 end;
  B16118:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 16121;
    D.Enter(32,D.Frame^);
    Exit;
  B16121:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16123:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 < 0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(16163); goto B16163 end else begin D.Step(16132); goto B16132 end;
  B16132:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+14)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(16123); goto B16123 end else begin D.Step(16150); goto B16150 end;
  B16150:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (22);
    if v2=0 then begin D.Step(16123); goto B16123 end else begin D.Step(16156); goto B16156 end;
  B16156:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (6 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(16163); goto B16163 end;
  B16163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := Ord(v4 <> v7);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Cardinal(v12) shl (6 and 31));
    D.Words[D.Check(Int64(v10)+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v14);
    PC := 16189;
    D.Enter(32,D.Frame^);
    Exit;
  B16189:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16191:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(16202); goto B16202 end else begin D.Step(16198); goto B16198 end;
  B16198:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(16206); goto B16206 end;
  B16202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(16206); goto B16206 end;
  B16206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(15908); goto B15908 end else begin D.Step(16212); goto B16212 end;
  B16212:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 16215;
    D.Enter(32,D.Frame^);
    Exit;
  B16215:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(15863); goto B15863 end;
  B16221:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B16224, B16245, B16254, B16260, B16262, B16265, B16273, B16279, B16281, B16284, B16294, B16300, B16307, B16313, B16316, B16319, B16324, B16331, B16339, B16344, B16352, B16361, B16364, B16365, B16372, B16377, B16382, B16389, B16399, B16407, B16410, B16415, B16417, B16420;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      16224: goto B16224;
      16245: goto B16245;
      16254: goto B16254;
      16260: goto B16260;
      16262: goto B16262;
      16265: goto B16265;
      16273: goto B16273;
      16279: goto B16279;
      16281: goto B16281;
      16284: goto B16284;
      16294: goto B16294;
      16300: goto B16300;
      16307: goto B16307;
      16313: goto B16313;
      16316: goto B16316;
      16319: goto B16319;
      16324: goto B16324;
      16331: goto B16331;
      16339: goto B16339;
      16344: goto B16344;
      16352: goto B16352;
      16361: goto B16361;
      16364: goto B16364;
      16365: goto B16365;
      16372: goto B16372;
      16377: goto B16377;
      16382: goto B16382;
      16389: goto B16389;
      16399: goto B16399;
      16407: goto B16407;
      16410: goto B16410;
      16415: goto B16415;
      16417: goto B16417;
      16420: goto B16420;
    else D.Trap('invalid continuation') end;
  B16224:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(128);
    D.Release(128);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(16260); goto B16260 end end else begin D.Step(16245); goto B16245 end;
  B16245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(16260); goto B16260 end end else begin D.Step(16254); goto B16254 end;
  B16254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(16260); goto B16260 end;
  B16260:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16265); goto B16265 end else begin D.Step(16262); goto B16262 end;
  B16262:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B16265:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+68;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(16279); goto B16279 end end else begin D.Step(16273); goto B16273 end;
  B16273:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+69;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(16279); goto B16279 end;
  B16279:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16284); goto B16284 end else begin D.Step(16281); goto B16281 end;
  B16281:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B16284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(16300); goto B16300 end else begin D.Step(16294); goto B16294 end;
  B16294:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B16300:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 16307;
    D.Enter(80,D.Frame^);
    Exit;
  B16307:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(16316); goto B16316 end else begin D.Step(16313); goto B16313 end;
  B16313:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B16316:
    PC := 16319;
    D.Invoke(D.Target(3),6);
    Exit;
  B16319:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 16324;
    D.Invoke(D.Target(3),15);
    Exit;
  B16324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 16331;
    D.Invoke(D.Target(3),15);
    Exit;
  B16331:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 16339;
    D.Enter(108,D.Frame^);
    Exit;
  B16339:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16365); goto B16365 end else begin D.Step(16344); goto B16344 end;
  B16344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(16365); goto B16365 end else begin D.Step(16352); goto B16352 end;
  B16352:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=0 then begin D.Step(16365); goto B16365 end else begin D.Step(16361); goto B16361 end;
  B16361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 16364;
    D.Enter(76,D.Frame^);
    Exit;
  B16364:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(16365); goto B16365 end;
  B16365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 16372;
    D.Invoke(D.Target(3),12);
    Exit;
  B16372:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 16377;
    D.Invoke(D.Target(3),12);
    Exit;
  B16377:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(16417); goto B16417 end else begin D.Step(16382); goto B16382 end;
  B16382:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (8);
    if v3=0 then begin D.Step(16407); goto B16407 end else begin D.Step(16389); goto B16389 end;
  B16389:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 16399;
    D.Invoke(D.Target(6),6);
    Exit;
  B16399:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+12)] := 0;
    begin D.Step(16407); goto B16407 end;
  B16407:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 16410;
    D.Enter(90,D.Frame^);
    Exit;
  B16410:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(16417); goto B16417 end else begin D.Step(16415); goto B16415 end;
  B16415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(16417); goto B16417 end;
  B16417:
    PC := 16420;
    D.Invoke(D.Target(3),7);
    Exit;
  B16420:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B16422, B16436, B16441, B16487, B16491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      16422: goto B16422;
      16436: goto B16436;
      16441: goto B16441;
      16487: goto B16487;
      16491: goto B16491;
    else D.Trap('invalid continuation') end;
  B16422:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 16436;
    D.Enter(82,D.Frame^);
    Exit;
  B16436:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16491); goto B16491 end else begin D.Step(16441); goto B16441 end;
  B16441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := v7 or (1);
    D.Words[D.Check(Int64(v6)+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Bytes[D.ByteIndex(v10,0)];
    D.Bytes[D.ByteIndex(v9,31)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v12,0)] := Byte(0);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    v16 := LongInt(Cardinal(v15) shl (4 and 31));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+8)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+33)];
    v20 := v19 and (32);
    v21 := Ord(v20 <> 0);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v21);
    PC := 16487;
    D.Enter(40,D.Frame^);
    Exit;
  B16487:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 16491;
    D.Enter(32,D.Frame^);
    Exit;
  B16491:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Words[D.Check(Int64(v3)+12)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B16501, B16525, B16531, B16539, B16543, B16545, B16551, B16556, B16561, B16567, B16571, B16578, B16599, B16607, B16615, B16621, B16624, B16627, B16640, B16644, B16647, B16652, B16667, B16670, B16673, B16681, B16690, B16698, B16701, B16704, B16708, B16732, B16744, B16761, B16765, B16768, B16770, B16778, B16786, B16791, B16832, B16837, B16843, B16845, B16848, B16850, B16860, B16880, B16887, B16895, B16898, B16921, B16934, B16938, B16943, B16949, B16952, B16954, B16976, B16993, B16997, B17000, B17002, B17065, B17070, B17078, B17083, B17089, B17096, B17099, B17105, B17109, B17111, B17121, B17124, B17141, B17145, B17147, B17158, B17167, B17193, B17214, B17218, B17221, B17223;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      16501: goto B16501;
      16525: goto B16525;
      16531: goto B16531;
      16539: goto B16539;
      16543: goto B16543;
      16545: goto B16545;
      16551: goto B16551;
      16556: goto B16556;
      16561: goto B16561;
      16567: goto B16567;
      16571: goto B16571;
      16578: goto B16578;
      16599: goto B16599;
      16607: goto B16607;
      16615: goto B16615;
      16621: goto B16621;
      16624: goto B16624;
      16627: goto B16627;
      16640: goto B16640;
      16644: goto B16644;
      16647: goto B16647;
      16652: goto B16652;
      16667: goto B16667;
      16670: goto B16670;
      16673: goto B16673;
      16681: goto B16681;
      16690: goto B16690;
      16698: goto B16698;
      16701: goto B16701;
      16704: goto B16704;
      16708: goto B16708;
      16732: goto B16732;
      16744: goto B16744;
      16761: goto B16761;
      16765: goto B16765;
      16768: goto B16768;
      16770: goto B16770;
      16778: goto B16778;
      16786: goto B16786;
      16791: goto B16791;
      16832: goto B16832;
      16837: goto B16837;
      16843: goto B16843;
      16845: goto B16845;
      16848: goto B16848;
      16850: goto B16850;
      16860: goto B16860;
      16880: goto B16880;
      16887: goto B16887;
      16895: goto B16895;
      16898: goto B16898;
      16921: goto B16921;
      16934: goto B16934;
      16938: goto B16938;
      16943: goto B16943;
      16949: goto B16949;
      16952: goto B16952;
      16954: goto B16954;
      16976: goto B16976;
      16993: goto B16993;
      16997: goto B16997;
      17000: goto B17000;
      17002: goto B17002;
      17065: goto B17065;
      17070: goto B17070;
      17078: goto B17078;
      17083: goto B17083;
      17089: goto B17089;
      17096: goto B17096;
      17099: goto B17099;
      17105: goto B17105;
      17109: goto B17109;
      17111: goto B17111;
      17121: goto B17121;
      17124: goto B17124;
      17141: goto B17141;
      17145: goto B17145;
      17147: goto B17147;
      17158: goto B17158;
      17167: goto B17167;
      17193: goto B17193;
      17214: goto B17214;
      17218: goto B17218;
      17221: goto B17221;
      17223: goto B17223;
    else D.Trap('invalid continuation') end;
  B16501:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := SarLongInt(v5,6 and 31);
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(16525); goto B16525 end;
  B16525:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(17105); goto B17105 end else begin D.Step(16531); goto B16531 end;
  B16531:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 16539;
    D.Enter(82,D.Frame^);
    Exit;
  B16539:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(16545); goto B16545 end else begin D.Step(16543); goto B16543 end;
  B16543:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16545:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 64);
    if v2=0 then begin D.Step(16556); goto B16556 end else begin D.Step(16551); goto B16551 end;
  B16551:
    D.Words[D.Check(D.Frame^+11)] := 64;
    begin D.Step(16571); goto B16571 end;
  B16556:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(16567); goto B16567 end else begin D.Step(16561); goto B16561 end;
  B16561:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(16571); goto B16571 end;
  B16567:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(16571); goto B16571 end;
  B16571:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    begin D.Step(16578); goto B16578 end;
  B16578:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(D.Frame^+19)] := v6;
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(16938); goto B16938 end else begin D.Step(16599); goto B16599 end;
  B16599:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (22);
    if v2=0 then begin D.Step(16938); goto B16938 end else begin D.Step(16607); goto B16607 end;
  B16607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(16921); goto B16921 end else begin D.Step(16615); goto B16615 end;
  B16615:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(16627); goto B16627 end else begin D.Step(16621); goto B16621 end;
  B16621:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16624;
    D.Enter(32,D.Frame^);
    Exit;
  B16624:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B16627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 16640;
    D.Enter(86,D.Frame^);
    Exit;
  B16640:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(16652); goto B16652 end else begin D.Step(16644); goto B16644 end;
  B16644:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16647;
    D.Enter(32,D.Frame^);
    Exit;
  B16647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B16652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and (2);
    v5 := Ord(v4=0);
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := v6 and (4);
    v8 := Ord(v7=0);
    v9 := Ord(v5 <> v8);
    if v9=0 then begin D.Step(16673); goto B16673 end else begin D.Step(16667); goto B16667 end;
  B16667:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16670;
    D.Enter(32,D.Frame^);
    Exit;
  B16670:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B16673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and (2);
    if v4=0 then begin D.Step(16704); goto B16704 end else begin D.Step(16681); goto B16681 end;
  B16681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 > 64);
    if v4=0 then begin D.Step(16704); goto B16704 end else begin D.Step(16690); goto B16690 end;
  B16690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(16704); goto B16704 end else begin D.Step(16698); goto B16698 end;
  B16698:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16701;
    D.Enter(32,D.Frame^);
    Exit;
  B16701:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B16704:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(16732); goto B16732 end else begin D.Step(16708); goto B16708 end;
  B16708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+12)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    D.Bytes[D.ByteIndex(v5,31)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+12)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Bytes[D.ByteIndex(v8,0)] := Byte(0);
    begin D.Step(16744); goto B16744 end;
  B16732:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+32)];
    D.Words[D.Check(Int64(v1)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+13)] := v6;
    begin D.Step(16744); goto B16744 end;
  B16744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := v6 and (32);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 16761;
    D.Enter(40,D.Frame^);
    Exit;
  B16761:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(16770); goto B16770 end else begin D.Step(16765); goto B16765 end;
  B16765:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16768;
    D.Enter(32,D.Frame^);
    Exit;
  B16768:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16770:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(16786); goto B16786 end else begin D.Step(16778); goto B16778 end;
  B16778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (11));
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(16791); goto B16791 end;
  B16786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(16791); goto B16791 end;
  B16791:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (1);
    D.Words[D.Check(Int64(v2)+33)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+33)];
    v12 := v11 or (1);
    D.Words[D.Check(Int64(v8)+33)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+33)];
    v18 := v17 or (1);
    D.Words[D.Check(Int64(v14)+33)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+13)];
    v21 := Ord(v20=0);
    if v21<>0 then begin D.ResultWord(1); begin D.Step(16843); goto B16843 end end else begin D.Step(16832); goto B16832 end;
  B16832:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(16843); goto B16843 end end else begin D.Step(16837); goto B16837 end;
  B16837:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(16843); goto B16843 end;
  B16843:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16850); goto B16850 end else begin D.Step(16845); goto B16845 end;
  B16845:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16848;
    D.Enter(32,D.Frame^);
    Exit;
  B16848:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16850:
    v1 := D.Check(D.Frame^+16);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v2 < 0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(16895); goto B16895 end else begin D.Step(16860); goto B16860 end;
  B16860:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(D.Frame^+19)] := v6;
    v7 := v6 and (1);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(16850); goto B16850 end else begin D.Step(16880); goto B16880 end;
  B16880:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (22);
    if v2=0 then begin D.Step(16850); goto B16850 end else begin D.Step(16887); goto B16887 end;
  B16887:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Cardinal(v1) shl (6 and 31));
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(16895); goto B16895 end;
  B16895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 16898;
    D.Enter(32,D.Frame^);
    Exit;
  B16898:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := Ord(v4 <> v7);
    D.Words[D.Check(Int64(v1)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Cardinal(v12) shl (6 and 31));
    D.Words[D.Check(Int64(v10)+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v14);
    D.ReturnFrame();
    Exit;
  B16921:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Cardinal(v1) shl (6 and 31));
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(17070); goto B17070 end else begin D.Step(16934); goto B16934 end;
  B16934:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(17070); goto B17070 end;
  B16938:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(17070); goto B17070 end else begin D.Step(16943); goto B16943 end;
  B16943:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(16952); goto B16952 end end else begin D.Step(16949); goto B16949 end;
  B16949:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(16952); goto B16952 end;
  B16952:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17070); goto B17070 end else begin D.Step(16954); goto B16954 end;
  B16954:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+32)];
    D.Words[D.Check(Int64(v3)+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 16976;
    D.Invoke(D.Target(7),3);
    Exit;
  B16976:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := v6 and (32);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 16993;
    D.Enter(40,D.Frame^);
    Exit;
  B16993:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(17002); goto B17002 end else begin D.Step(16997); goto B16997 end;
  B16997:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 17000;
    D.Enter(32,D.Frame^);
    Exit;
  B17000:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B17002:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (1);
    D.Words[D.Check(Int64(v2)+33)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+33)];
    v12 := v11 or (1);
    D.Words[D.Check(Int64(v8)+33)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v13)+13)] := 1;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v14)+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v16)+11)] := v17;
    v18 := D.Words[D.Check(D.Frame^+17)];
    v19 := LongInt(Cardinal(v18) shl (12 and 31));
    v20 := D.Words[D.Check(D.Frame^+16)];
    v21 := LongInt(Int64(v20) + (1));
    v22 := LongInt(Cardinal(v21) shl (6 and 31));
    v23 := LongInt(Int64(v19) + (v22));
    D.Words[D.Check(D.Frame^+15)] := v23;
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := D.Words[D.Check(Int64(v25)+8)];
    if v26=$7FFFFF80 then D.Trap('NIL');
    v27 := D.Words[D.Check(Int64(v26)+12)];
    D.Words[D.Check(Int64(v24)+12)] := v27;
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := D.Words[D.Check(Int64(v29)+12)];
    v31 := D.Words[D.Check(D.Frame^+15)];
    v32 := Ord(v30 < v31);
    D.Words[D.Check(Int64(v28)+9)] := v32;
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+9)];
    if v34=0 then begin D.Step(17070); goto B17070 end else begin D.Step(17065); goto B17065 end;
  B17065:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v2)+12)] := v3;
    begin D.Step(17070); goto B17070 end;
  B17070:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(17083); goto B17083 end else begin D.Step(17078); goto B17078 end;
  B17078:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(17089); goto B17089 end;
  B17083:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(17089); goto B17089 end;
  B17089:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(16578); goto B16578 end else begin D.Step(17096); goto B17096 end;
  B17096:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 17099;
    D.Enter(32,D.Frame^);
    Exit;
  B17099:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(16525); goto B16525 end;
  B17105:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(17111); goto B17111 end else begin D.Step(17109); goto B17109 end;
  B17109:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B17111:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 and (4095);
    if v4=0 then begin D.Step(17124); goto B17124 end else begin D.Step(17121); goto B17121 end;
  B17121:
    D.ResultWord(164);
    D.ReturnFrame();
    Exit;
  B17124:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := SarLongInt(v3,12 and 31);
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Check(D.Frame^+18);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 17141;
    D.Enter(77,D.Frame^);
    Exit;
  B17141:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(17147); goto B17147 end else begin D.Step(17145); goto B17145 end;
  B17145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B17147:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 17158;
    D.Enter(31,D.Frame^);
    Exit;
  B17158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 17167;
    D.Invoke(D.Target(6),3);
    Exit;
  B17167:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+32)];
    D.Words[D.Check(Int64(v5)+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(31);
    D.ResultWord(v10);
    D.ResultWord(31);
    PC := 17193;
    D.Invoke(D.Target(7),3);
    Exit;
  B17193:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+33)];
    v7 := v6 and (32);
    v8 := Ord(v7 <> 0);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4096);
    D.ResultWord(v8);
    PC := 17214;
    D.Enter(39,D.Frame^);
    Exit;
  B17214:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 17218;
    D.Enter(32,D.Frame^);
    Exit;
  B17218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(17223); goto B17223 end else begin D.Step(17221); goto B17221 end;
  B17221:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B17223:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    Inc(D.Words[D.Check(v3)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+9)] := 1;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+33)];
    v13 := v12 or (1);
    D.Words[D.Check(Int64(v9)+33)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+33)];
    v19 := v18 or (1);
    D.Words[D.Check(Int64(v15)+33)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v20);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B17263, B17283, B17290, B17292, B17295, B17303, B17306, B17311, B17318, B17320, B17323, B17334, B17337, B17346, B17353, B17355, B17358, B17368, B17374, B17384, B17387, B17395, B17402, B17405, B17412, B17417, B17424, B17430, B17433, B17436, B17442, B17449, B17454, B17461, B17471, B17477, B17484, B17487, B17489, B17496, B17501, B17506, B17509, B17515, B17518, B17523, B17531, B17540, B17543, B17545, B17550, B17558, B17561, B17563, B17566;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      17263: goto B17263;
      17283: goto B17283;
      17290: goto B17290;
      17292: goto B17292;
      17295: goto B17295;
      17303: goto B17303;
      17306: goto B17306;
      17311: goto B17311;
      17318: goto B17318;
      17320: goto B17320;
      17323: goto B17323;
      17334: goto B17334;
      17337: goto B17337;
      17346: goto B17346;
      17353: goto B17353;
      17355: goto B17355;
      17358: goto B17358;
      17368: goto B17368;
      17374: goto B17374;
      17384: goto B17384;
      17387: goto B17387;
      17395: goto B17395;
      17402: goto B17402;
      17405: goto B17405;
      17412: goto B17412;
      17417: goto B17417;
      17424: goto B17424;
      17430: goto B17430;
      17433: goto B17433;
      17436: goto B17436;
      17442: goto B17442;
      17449: goto B17449;
      17454: goto B17454;
      17461: goto B17461;
      17471: goto B17471;
      17477: goto B17477;
      17484: goto B17484;
      17487: goto B17487;
      17489: goto B17489;
      17496: goto B17496;
      17501: goto B17501;
      17506: goto B17506;
      17509: goto B17509;
      17515: goto B17515;
      17518: goto B17518;
      17523: goto B17523;
      17531: goto B17531;
      17540: goto B17540;
      17543: goto B17543;
      17545: goto B17545;
      17550: goto B17550;
      17558: goto B17558;
      17561: goto B17561;
      17563: goto B17563;
      17566: goto B17566;
    else D.Trap('invalid continuation') end;
  B17263:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(128);
    D.Release(128);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(17290); goto B17290 end end else begin D.Step(17283); goto B17283 end;
  B17283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17290); goto B17290 end;
  B17290:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17295); goto B17295 end else begin D.Step(17292); goto B17292 end;
  B17292:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B17295:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(17306); goto B17306 end else begin D.Step(17303); goto B17303 end;
  B17303:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B17306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(17318); goto B17318 end end else begin D.Step(17311); goto B17311 end;
  B17311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17318); goto B17318 end;
  B17318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17323); goto B17323 end else begin D.Step(17320); goto B17320 end;
  B17320:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B17323:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(17337); goto B17337 end else begin D.Step(17334); goto B17334 end;
  B17334:
    D.ResultWord(161);
    D.ReturnFrame();
    Exit;
  B17337:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Pool()+70;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(17353); goto B17353 end end else begin D.Step(17346); goto B17346 end;
  B17346:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Pool()+71;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(17353); goto B17353 end;
  B17353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17358); goto B17358 end else begin D.Step(17355); goto B17355 end;
  B17355:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B17358:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(17374); goto B17374 end else begin D.Step(17368); goto B17368 end;
  B17368:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B17374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    if v3=0 then begin D.Step(17387); goto B17387 end else begin D.Step(17384); goto B17384 end;
  B17384:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B17387:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 17395;
    D.Enter(80,D.Frame^);
    Exit;
  B17395:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(17405); goto B17405 end else begin D.Step(17402); goto B17402 end;
  B17402:
    D.ResultWord(131);
    D.ReturnFrame();
    Exit;
  B17405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(17417); goto B17417 end else begin D.Step(17412); goto B17412 end;
  B17412:
    D.Words[D.Check(D.Frame^+19)] := 4;
    begin D.Step(17433); goto B17433 end;
  B17417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (8);
    if v3=0 then begin D.Step(17430); goto B17430 end else begin D.Step(17424); goto B17424 end;
  B17424:
    D.Words[D.Check(D.Frame^+19)] := 16;
    begin D.Step(17433); goto B17433 end;
  B17430:
    D.Words[D.Check(D.Frame^+19)] := 2;
    begin D.Step(17433); goto B17433 end;
  B17433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(17442); goto B17442 end else begin D.Step(17436); goto B17436 end;
  B17436:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 or (8);
    D.Words[D.Check(D.Frame^+19)] := v2;
    begin D.Step(17442); goto B17442 end;
  B17442:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    PC := 17449;
    D.Invoke(D.Target(3),6);
    Exit;
  B17449:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 17454;
    D.Invoke(D.Target(3),15);
    Exit;
  B17454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 17461;
    D.Invoke(D.Target(3),15);
    Exit;
  B17461:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 17471;
    D.Enter(110,D.Frame^);
    Exit;
  B17471:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17484); goto B17484 end else begin D.Step(17477); goto B17477 end;
  B17477:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(17489); goto B17489 end;
  B17484:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(17489); goto B17489 end else begin D.Step(17487); goto B17487 end;
  B17487:
    PC := 17489;
    D.Enter(109,D.Frame^);
    Exit;
  B17489:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 17496;
    D.Invoke(D.Target(3),12);
    Exit;
  B17496:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 17501;
    D.Invoke(D.Target(3),12);
    Exit;
  B17501:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(17518); goto B17518 end else begin D.Step(17506); goto B17506 end;
  B17506:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 17509;
    D.Enter(90,D.Frame^);
    Exit;
  B17509:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(17518); goto B17518 end else begin D.Step(17515); goto B17515 end;
  B17515:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(17518); goto B17518 end;
  B17518:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17545); goto B17545 end else begin D.Step(17523); goto B17523 end;
  B17523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(17545); goto B17545 end else begin D.Step(17531); goto B17531 end;
  B17531:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=0 then begin D.Step(17545); goto B17545 end else begin D.Step(17540); goto B17540 end;
  B17540:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 17543;
    D.Enter(76,D.Frame^);
    Exit;
  B17543:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(17545); goto B17545 end;
  B17545:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17563); goto B17563 end else begin D.Step(17550); goto B17550 end;
  B17550:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(17563); goto B17563 end else begin D.Step(17558); goto B17558 end;
  B17558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 17561;
    D.Enter(76,D.Frame^);
    Exit;
  B17561:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(17563); goto B17563 end;
  B17563:
    PC := 17566;
    D.Invoke(D.Target(3),7);
    Exit;
  B17566:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B17569, B17586, B17593, B17595, B17598, B17609, B17612, B17631, B17635, B17642, B17645, B17648, B17655, B17661, B17664, B17671, B17678, B17686, B17692, B17695, B17706, B17713;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      17569: goto B17569;
      17586: goto B17586;
      17593: goto B17593;
      17595: goto B17595;
      17598: goto B17598;
      17609: goto B17609;
      17612: goto B17612;
      17631: goto B17631;
      17635: goto B17635;
      17642: goto B17642;
      17645: goto B17645;
      17648: goto B17648;
      17655: goto B17655;
      17661: goto B17661;
      17664: goto B17664;
      17671: goto B17671;
      17678: goto B17678;
      17686: goto B17686;
      17692: goto B17692;
      17695: goto B17695;
      17706: goto B17706;
      17713: goto B17713;
    else D.Trap('invalid continuation') end;
  B17569:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(128);
    D.Release(128);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(17593); goto B17593 end end else begin D.Step(17586); goto B17586 end;
  B17586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17593); goto B17593 end;
  B17593:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17598); goto B17598 end else begin D.Step(17595); goto B17595 end;
  B17595:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B17598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(17612); goto B17612 end else begin D.Step(17609); goto B17609 end;
  B17609:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B17612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 <> 8);
    if v9=0 then begin D.ResultWord(0); begin D.Step(17635); goto B17635 end end else begin D.Step(17631); goto B17631 end;
  B17631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 6);
    D.ResultWord(v3);
    begin D.Step(17635); goto B17635 end;
  B17635:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(17645); goto B17645 end else begin D.Step(17642); goto B17642 end;
  B17642:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 17645;
    D.Enter(33,D.Frame^);
    Exit;
  B17645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(17655); goto B17655 end else begin D.Step(17648); goto B17648 end;
  B17648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 17655;
    D.Invoke(D.Target(3),15);
    Exit;
  B17655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 17661;
    D.IndirectCall();
    Exit;
  B17661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(17671); goto B17671 end else begin D.Step(17664); goto B17664 end;
  B17664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    PC := 17671;
    D.Invoke(D.Target(3),12);
    Exit;
  B17671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 17678;
    D.Invoke(D.Target(3),15);
    Exit;
  B17678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 64);
    if v3=0 then begin D.Step(17706); goto B17706 end else begin D.Step(17686); goto B17686 end;
  B17686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(17706); goto B17706 end else begin D.Step(17692); goto B17692 end;
  B17692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 17695;
    D.Enter(19,D.Frame^);
    Exit;
  B17695:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Cardinal(v4) shl (v6 and 31));
    D.Words[D.Check(Int64(v2)+12)] := v7;
    begin D.Step(17706); goto B17706 end;
  B17706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 17713;
    D.Invoke(D.Target(3),12);
    Exit;
  B17713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B17716, B17763, B17769, B17775, B17781, B17784, B17793, B17803;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      17716: goto B17716;
      17763: goto B17763;
      17769: goto B17769;
      17775: goto B17775;
      17781: goto B17781;
      17784: goto B17784;
      17793: goto B17793;
      17803: goto B17803;
    else D.Trap('invalid continuation') end;
  B17716:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 6;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+21)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v9)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := -(1);
    v15 := D.Words[D.Check(D.Frame^+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+21)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 17763;
    D.Invoke(D.Target(3),16);
    Exit;
  B17763:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(17784); goto B17784 end else begin D.Step(17769); goto B17769 end;
  B17769:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(17781); goto B17781 end else begin D.Step(17775); goto B17775 end;
  B17775:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B17781:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B17784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 17793;
    D.IndirectCall();
    Exit;
  B17793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 17803;
    D.Invoke(D.Target(3),12);
    Exit;
  B17803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B17810, B17827, B17834, B17842, B17845, B17849, B17851, B17889, B17895, B17901, B17907, B17910, B17919, B17929;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      17810: goto B17810;
      17827: goto B17827;
      17834: goto B17834;
      17842: goto B17842;
      17845: goto B17845;
      17849: goto B17849;
      17851: goto B17851;
      17889: goto B17889;
      17895: goto B17895;
      17901: goto B17901;
      17907: goto B17907;
      17910: goto B17910;
      17919: goto B17919;
      17929: goto B17929;
    else D.Trap('invalid continuation') end;
  B17810:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 and (8);
    if v4=0 then begin D.Step(17851); goto B17851 end else begin D.Step(17827); goto B17827 end;
  B17827:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 17834;
    D.Enter(112,D.Frame^);
    Exit;
  B17834:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(17845); goto B17845 end else begin D.Step(17842); goto B17842 end;
  B17842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(17845); goto B17845 end;
  B17845:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17851); goto B17851 end else begin D.Step(17849); goto B17849 end;
  B17849:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B17851:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+21)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v15);
    D.SaveValues();
    v16 := -(1);
    v17 := D.Words[D.Check(D.Frame^+8)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+21)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+7)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v16);
    D.ResultWord(v19);
    PC := 17889;
    D.Invoke(D.Target(3),16);
    Exit;
  B17889:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(17910); goto B17910 end else begin D.Step(17895); goto B17895 end;
  B17895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(17907); goto B17907 end else begin D.Step(17901); goto B17901 end;
  B17901:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B17907:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B17910:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    PC := 17919;
    D.IndirectCall();
    Exit;
  B17919:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 17929;
    D.Invoke(D.Target(3),12);
    Exit;
  B17929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B17936, B17953, B17962, B17964, B17967, B17972, B17978, B17999, B18004, B18014, B18016, B18019, B18038, B18043, B18048, B18058, B18060, B18063, B18080, B18090, B18100, B18105, B18117, B18120, B18136, B18149, B18153, B18157, B18161, B18164, B18166, B18170, B18174, B18179, B18182, B18194, B18197, B18200, B18206, B18216, B18232, B18235, B18237, B18247, B18250, B18255, B18257;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      17936: goto B17936;
      17953: goto B17953;
      17962: goto B17962;
      17964: goto B17964;
      17967: goto B17967;
      17972: goto B17972;
      17978: goto B17978;
      17999: goto B17999;
      18004: goto B18004;
      18014: goto B18014;
      18016: goto B18016;
      18019: goto B18019;
      18038: goto B18038;
      18043: goto B18043;
      18048: goto B18048;
      18058: goto B18058;
      18060: goto B18060;
      18063: goto B18063;
      18080: goto B18080;
      18090: goto B18090;
      18100: goto B18100;
      18105: goto B18105;
      18117: goto B18117;
      18120: goto B18120;
      18136: goto B18136;
      18149: goto B18149;
      18153: goto B18153;
      18157: goto B18157;
      18161: goto B18161;
      18164: goto B18164;
      18166: goto B18166;
      18170: goto B18170;
      18174: goto B18174;
      18179: goto B18179;
      18182: goto B18182;
      18194: goto B18194;
      18197: goto B18197;
      18200: goto B18200;
      18206: goto B18206;
      18216: goto B18216;
      18232: goto B18232;
      18235: goto B18235;
      18237: goto B18237;
      18247: goto B18247;
      18250: goto B18250;
      18255: goto B18255;
      18257: goto B18257;
    else D.Trap('invalid continuation') end;
  B17936:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 >= 8192);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(17962); goto B17962 end end else begin D.Step(17953); goto B17953 end;
  B17953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 8192);
    D.ResultWord(v6);
    begin D.Step(17962); goto B17962 end;
  B17962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17967); goto B17967 end else begin D.Step(17964); goto B17964 end;
  B17964:
    D.ResultWord(165);
    D.ReturnFrame();
    Exit;
  B17967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(17978); goto B17978 end else begin D.Step(17972); goto B17972 end;
  B17972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B17978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := v9 and (4);
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(18090); goto B18090 end else begin D.Step(17999); goto B17999 end;
  B17999:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(18014); goto B18014 end end else begin D.Step(18004); goto B18004 end;
  B18004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <= 0);
    D.ResultWord(v5);
    begin D.Step(18014); goto B18014 end;
  B18014:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18019); goto B18019 end else begin D.Step(18016); goto B18016 end;
  B18016:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B18019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := 1;
    begin D.Step(18038); goto B18038 end;
  B18038:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(18257); goto B18257 end else begin D.Step(18043); goto B18043 end;
  B18043:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(18058); goto B18058 end end else begin D.Step(18048); goto B18048 end;
  B18048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <= 0);
    D.ResultWord(v5);
    begin D.Step(18058); goto B18058 end;
  B18058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18063); goto B18063 end else begin D.Step(18060); goto B18060 end;
  B18060:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B18063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := Ord(v4 <> v9);
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(18257); goto B18257 end else begin D.Step(18080); goto B18080 end;
  B18080:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(18038); goto B18038 end;
  B18090:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v3 and (1023);
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(18100); goto B18100 end;
  B18100:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(18257); goto B18257 end else begin D.Step(18105); goto B18105 end;
  B18105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(18120); goto B18120 end else begin D.Step(18117); goto B18117 end;
  B18117:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B18120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 18136;
    D.Enter(31,D.Frame^);
    Exit;
  B18136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 > 4096);
    if v5=0 then begin D.Step(18153); goto B18153 end else begin D.Step(18149); goto B18149 end;
  B18149:
    D.Words[D.Check(D.Frame^+12)] := 4096;
    begin D.Step(18153); goto B18153 end;
  B18153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 18157;
    D.Enter(38,D.Frame^);
    Exit;
  B18157:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(18166); goto B18166 end else begin D.Step(18161); goto B18161 end;
  B18161:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 18164;
    D.Enter(32,D.Frame^);
    Exit;
  B18164:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B18166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(18170); goto B18170 end;
  B18170:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(18179); goto B18179 end end else begin D.Step(18174); goto B18174 end;
  B18174:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1024);
    D.ResultWord(v2);
    begin D.Step(18179); goto B18179 end;
  B18179:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(18247); goto B18247 end else begin D.Step(18182); goto B18182 end;
  B18182:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(18200); goto B18200 end else begin D.Step(18194); goto B18194 end;
  B18194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 18197;
    D.Enter(32,D.Frame^);
    Exit;
  B18197:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B18200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(18216); goto B18216 end else begin D.Step(18206); goto B18206 end;
  B18206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(18216); goto B18216 end;
  B18216:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 <> v8);
    if v9=0 then begin D.Step(18237); goto B18237 end else begin D.Step(18232); goto B18232 end;
  B18232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 18235;
    D.Enter(32,D.Frame^);
    Exit;
  B18235:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B18237:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(18170); goto B18170 end;
  B18247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 18250;
    D.Enter(32,D.Frame^);
    Exit;
  B18250:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(18255); goto B18255 end;
  B18255:
    begin D.Step(18100); goto B18100 end;
  B18257:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B18259, B18275, B18282, B18284, B18287, B18292, B18295, B18297, B18300, B18305, B18307, B18313, B18316, B18330, B18340, B18347, B18348, B18355, B18366, B18378, B18380, B18390, B18396, B18403, B18409, B18419, B18425, B18428, B18430, B18446, B18465, B18472, B18474, B18479, B18485, B18497, B18500, B18510, B18513, B18516, B18520, B18526, B18538, B18541, B18546, B18570, B18574, B18577, B18579, B18586;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      18259: goto B18259;
      18275: goto B18275;
      18282: goto B18282;
      18284: goto B18284;
      18287: goto B18287;
      18292: goto B18292;
      18295: goto B18295;
      18297: goto B18297;
      18300: goto B18300;
      18305: goto B18305;
      18307: goto B18307;
      18313: goto B18313;
      18316: goto B18316;
      18330: goto B18330;
      18340: goto B18340;
      18347: goto B18347;
      18348: goto B18348;
      18355: goto B18355;
      18366: goto B18366;
      18378: goto B18378;
      18380: goto B18380;
      18390: goto B18390;
      18396: goto B18396;
      18403: goto B18403;
      18409: goto B18409;
      18419: goto B18419;
      18425: goto B18425;
      18428: goto B18428;
      18430: goto B18430;
      18446: goto B18446;
      18465: goto B18465;
      18472: goto B18472;
      18474: goto B18474;
      18479: goto B18479;
      18485: goto B18485;
      18497: goto B18497;
      18500: goto B18500;
      18510: goto B18510;
      18513: goto B18513;
      18516: goto B18516;
      18520: goto B18520;
      18526: goto B18526;
      18538: goto B18538;
      18541: goto B18541;
      18546: goto B18546;
      18570: goto B18570;
      18574: goto B18574;
      18577: goto B18577;
      18579: goto B18579;
      18586: goto B18586;
    else D.Trap('invalid continuation') end;
  B18259:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(18282); goto B18282 end end else begin D.Step(18275); goto B18275 end;
  B18275:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(18282); goto B18282 end;
  B18282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18287); goto B18287 end else begin D.Step(18284); goto B18284 end;
  B18284:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B18287:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(18295); goto B18295 end end else begin D.Step(18292); goto B18292 end;
  B18292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(18295); goto B18295 end;
  B18295:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18300); goto B18300 end else begin D.Step(18297); goto B18297 end;
  B18297:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B18300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(18307); goto B18307 end else begin D.Step(18305); goto B18305 end;
  B18305:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B18307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(18316); goto B18316 end else begin D.Step(18313); goto B18313 end;
  B18313:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B18316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+10)] := v4;
    if v4=0 then begin D.Step(18348); goto B18348 end else begin D.Step(18330); goto B18330 end;
  B18330:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (64);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(18348); goto B18348 end else begin D.Step(18340); goto B18340 end;
  B18340:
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
    PC := 18347;
    D.Enter(113,D.Frame^);
    Exit;
  B18347:
    D.ReturnFrame();
    Exit;
  B18348:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 18355;
    D.Invoke(D.Target(3),15);
    Exit;
  B18355:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=0 then begin D.Step(18378); goto B18378 end else begin D.Step(18366); goto B18366 end;
  B18366:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (16);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(18380); goto B18380 end;
  B18378:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(18380); goto B18380 end;
  B18380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(18396); goto B18396 end else begin D.Step(18390); goto B18390 end;
  B18390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    begin D.Step(18403); goto B18403 end;
  B18396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(18403); goto B18403 end;
  B18403:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(18430); goto B18430 end else begin D.Step(18409); goto B18409 end;
  B18409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 18419;
    D.Invoke(D.Target(3),12);
    Exit;
  B18419:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(18428); goto B18428 end else begin D.Step(18425); goto B18425 end;
  B18425:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B18428:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B18430:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,12 and 31);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v3 and (4095);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    begin D.Step(18446); goto B18446 end;
  B18446:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+20)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(18474); goto B18474 end else begin D.Step(18465); goto B18465 end;
  B18465:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+19);
    v3 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 18472;
    D.Enter(114,D.Frame^);
    Exit;
  B18472:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(18474); goto B18474 end;
  B18474:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(18570); goto B18570 end else begin D.Step(18479); goto B18479 end;
  B18479:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(18570); goto B18570 end else begin D.Step(18485); goto B18485 end;
  B18485:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(4096) - (v1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(18500); goto B18500 end else begin D.Step(18497); goto B18497 end;
  B18497:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(18500); goto B18500 end;
  B18500:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 18510;
    D.Enter(31,D.Frame^);
    Exit;
  B18510:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(18520); goto B18520 end else begin D.Step(18513); goto B18513 end;
  B18513:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 18516;
    D.Enter(30,D.Frame^);
    Exit;
  B18516:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(18520); goto B18520 end;
  B18520:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 18526;
    D.Enter(38,D.Frame^);
    Exit;
  B18526:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 18538;
    D.Invoke(D.Target(6),2);
    Exit;
  B18538:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 18541;
    D.Enter(32,D.Frame^);
    Exit;
  B18541:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(18474); goto B18474 end else begin D.Step(18546); goto B18546 end;
  B18546:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+14)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+17);
    v7 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+20);
    Dec(D.Words[D.Check(v9)],1);
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(18474); goto B18474 end;
  B18570:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(18577); goto B18577 end end else begin D.Step(18574); goto B18574 end;
  B18574:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(18577); goto B18577 end;
  B18577:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18446); goto B18446 end else begin D.Step(18579); goto B18579 end;
  B18579:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 18586;
    D.Invoke(D.Target(3),12);
    Exit;
  B18586:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B18589, B18601, B18608, B18610, B18613, B18621, B18624, B18633, B18645, B18656, B18662, B18665, B18668, B18681, B18685, B18695, B18697, B18703;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      18589: goto B18589;
      18601: goto B18601;
      18608: goto B18608;
      18610: goto B18610;
      18613: goto B18613;
      18621: goto B18621;
      18624: goto B18624;
      18633: goto B18633;
      18645: goto B18645;
      18656: goto B18656;
      18662: goto B18662;
      18665: goto B18665;
      18668: goto B18668;
      18681: goto B18681;
      18685: goto B18685;
      18695: goto B18695;
      18697: goto B18697;
      18703: goto B18703;
    else D.Trap('invalid continuation') end;
  B18589:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(18608); goto B18608 end end else begin D.Step(18601); goto B18601 end;
  B18601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(18608); goto B18608 end;
  B18608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18613); goto B18613 end else begin D.Step(18610); goto B18610 end;
  B18610:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B18613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(18624); goto B18624 end else begin D.Step(18621); goto B18621 end;
  B18621:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B18624:
    v1 := D.Reserve(200);
    D.Release(200);
    PC := 18633;
    D.Invoke(D.Target(3),6);
    Exit;
  B18633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := SarLongInt(v3,6 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    PC := 18645;
    D.Invoke(D.Target(3),33);
    Exit;
  B18645:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 18656;
    D.Invoke(D.Target(3),28);
    Exit;
  B18656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(18668); goto B18668 end else begin D.Step(18662); goto B18662 end;
  B18662:
    PC := 18665;
    D.Invoke(D.Target(3),7);
    Exit;
  B18665:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B18668:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Cardinal(v1) shl (6 and 31));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 18681;
    D.Enter(115,D.Frame^);
    Exit;
  B18681:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(18697); goto B18697 end else begin D.Step(18685); goto B18685 end;
  B18685:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 18695;
    D.Invoke(D.Target(3),29);
    Exit;
  B18695:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(18697); goto B18697 end;
  B18697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 18703;
    D.Invoke(D.Target(3),7);
    Exit;
  B18703:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B18705, B18750, B18756, B18762, B18768, B18771, B18780, B18790;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      18705: goto B18705;
      18750: goto B18750;
      18756: goto B18756;
      18762: goto B18762;
      18768: goto B18768;
      18771: goto B18771;
      18780: goto B18780;
      18790: goto B18790;
    else D.Trap('invalid continuation') end;
  B18705:
    D.SaveValues();
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+21)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v12)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v16);
    D.SaveValues();
    v17 := -(1);
    v18 := D.Words[D.Check(D.Frame^+8)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+21)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+7)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v17);
    D.ResultWord(v20);
    PC := 18750;
    D.Invoke(D.Target(3),16);
    Exit;
  B18750:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(18771); goto B18771 end else begin D.Step(18756); goto B18756 end;
  B18756:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(18768); goto B18768 end else begin D.Step(18762); goto B18762 end;
  B18762:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B18768:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B18771:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    PC := 18780;
    D.IndirectCall();
    Exit;
  B18780:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 18790;
    D.Invoke(D.Target(3),12);
    Exit;
  B18790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B18797, B18813, B18820, B18822, B18825, B18831, B18836, B18839, B18841, B18844, B18851, B18854, B18868, B18878, B18885, B18886, B18889, B18904, B18914, B18920, B18934, B18941, B18949, B18990, B18997, B19009, B19012, B19015, B19027, B19034, B19042, B19048, B19056, B19061, B19073, B19084, B19091, B19097, B19106, B19115, B19124, B19128, B19136, B19144, B19154, B19158, B19164, B19170, B19180, B19184, B19190, B19195, B19199, B19205, B19212, B19214, B19218, B19221, B19223, B19233, B19239, B19245, B19251, B19256, B19259, B19262, B19266, B19269, B19274, B19299, B19311, B19315, B19338;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      18797: goto B18797;
      18813: goto B18813;
      18820: goto B18820;
      18822: goto B18822;
      18825: goto B18825;
      18831: goto B18831;
      18836: goto B18836;
      18839: goto B18839;
      18841: goto B18841;
      18844: goto B18844;
      18851: goto B18851;
      18854: goto B18854;
      18868: goto B18868;
      18878: goto B18878;
      18885: goto B18885;
      18886: goto B18886;
      18889: goto B18889;
      18904: goto B18904;
      18914: goto B18914;
      18920: goto B18920;
      18934: goto B18934;
      18941: goto B18941;
      18949: goto B18949;
      18990: goto B18990;
      18997: goto B18997;
      19009: goto B19009;
      19012: goto B19012;
      19015: goto B19015;
      19027: goto B19027;
      19034: goto B19034;
      19042: goto B19042;
      19048: goto B19048;
      19056: goto B19056;
      19061: goto B19061;
      19073: goto B19073;
      19084: goto B19084;
      19091: goto B19091;
      19097: goto B19097;
      19106: goto B19106;
      19115: goto B19115;
      19124: goto B19124;
      19128: goto B19128;
      19136: goto B19136;
      19144: goto B19144;
      19154: goto B19154;
      19158: goto B19158;
      19164: goto B19164;
      19170: goto B19170;
      19180: goto B19180;
      19184: goto B19184;
      19190: goto B19190;
      19195: goto B19195;
      19199: goto B19199;
      19205: goto B19205;
      19212: goto B19212;
      19214: goto B19214;
      19218: goto B19218;
      19221: goto B19221;
      19223: goto B19223;
      19233: goto B19233;
      19239: goto B19239;
      19245: goto B19245;
      19251: goto B19251;
      19256: goto B19256;
      19259: goto B19259;
      19262: goto B19262;
      19266: goto B19266;
      19269: goto B19269;
      19274: goto B19274;
      19299: goto B19299;
      19311: goto B19311;
      19315: goto B19315;
      19338: goto B19338;
    else D.Trap('invalid continuation') end;
  B18797:
    D.SaveValues();
    D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(18820); goto B18820 end end else begin D.Step(18813); goto B18813 end;
  B18813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(18820); goto B18820 end;
  B18820:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18825); goto B18825 end else begin D.Step(18822); goto B18822 end;
  B18822:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B18825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(18839); goto B18839 end end else begin D.Step(18831); goto B18831 end;
  B18831:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(18839); goto B18839 end end else begin D.Step(18836); goto B18836 end;
  B18836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(18839); goto B18839 end;
  B18839:
    v1 := D.Argument();
    if v1=0 then begin D.Step(18844); goto B18844 end else begin D.Step(18841); goto B18841 end;
  B18841:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B18844:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(18854); goto B18854 end else begin D.Step(18851); goto B18851 end;
  B18851:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B18854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+10)] := v4;
    if v4=0 then begin D.Step(18886); goto B18886 end else begin D.Step(18868); goto B18868 end;
  B18868:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (64);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(18886); goto B18886 end else begin D.Step(18878); goto B18878 end;
  B18878:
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
    PC := 18885;
    D.Enter(117,D.Frame^);
    Exit;
  B18885:
    D.ReturnFrame();
    Exit;
  B18886:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(18904); goto B18904 end else begin D.Step(18889); goto B18889 end;
  B18889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Cardinal(v3) shl (v6 and 31));
    D.Words[D.Check(D.Frame^+20)] := v7;
    begin D.Step(18904); goto B18904 end;
  B18904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(18920); goto B18920 end else begin D.Step(18914); goto B18914 end;
  B18914:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B18920:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (16);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+17)] := v4;
    if v4<>0 then begin D.ResultWord(1); begin D.Step(18941); goto B18941 end end else begin D.Step(18934); goto B18934 end;
  B18934:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (32);
    D.ResultWord(v3);
    begin D.Step(18941); goto B18941 end;
  B18941:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 18949;
    D.Invoke(D.Target(3),15);
    Exit;
  B18949:
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+21)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := SarLongInt(v7,12 and 31);
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := v9 and (4095);
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+12)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := v14 and not (4095);
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+16)] := v16;
    begin D.Step(18990); goto B18990 end;
  B18990:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(19299); goto B19299 end else begin D.Step(18997); goto B18997 end;
  B18997:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(4096) - (v1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(19012); goto B19012 end else begin D.Step(19009); goto B19009 end;
  B19009:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(19012); goto B19012 end;
  B19012:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(19048); goto B19048 end else begin D.Step(19015); goto B19015 end;
  B19015:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(19034); goto B19034 end else begin D.Step(19027); goto B19027 end;
  B19027:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(19034); goto B19034 end;
  B19034:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(19097); goto B19097 end else begin D.Step(19042); goto B19042 end;
  B19042:
    D.Words[D.Check(D.Frame^+18)] := 163;
    begin D.Step(19299); goto B19299 end;
  B19048:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(19084); goto B19084 end else begin D.Step(19056); goto B19056 end;
  B19056:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(19084); goto B19084 end else begin D.Step(19061); goto B19061 end;
  B19061:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(19084); goto B19084 end else begin D.Step(19073); goto B19073 end;
  B19073:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(19097); goto B19097 end;
  B19084:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 19091;
    D.Enter(77,D.Frame^);
    Exit;
  B19091:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(19299); goto B19299 end else begin D.Step(19097); goto B19097 end;
  B19097:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 19106;
    D.Enter(31,D.Frame^);
    Exit;
  B19106:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(19223); goto B19223 end else begin D.Step(19115); goto B19115 end;
  B19115:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(19128); goto B19128 end else begin D.Step(19124); goto B19124 end;
  B19124:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+23)] := v1;
    begin D.Step(19128); goto B19128 end;
  B19128:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(19154); goto B19154 end else begin D.Step(19136); goto B19136 end;
  B19136:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := v3 and (v4);
    if v5=0 then begin D.Step(19154); goto B19154 end else begin D.Step(19144); goto B19144 end;
  B19144:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := v3 and not (v4);
    D.Words[D.Check(D.Frame^+22)] := v5;
    begin D.Step(19158); goto B19158 end;
  B19154:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    begin D.Step(19158); goto B19158 end;
  B19158:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(19184); goto B19184 end else begin D.Step(19164); goto B19164 end;
  B19164:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(19184); goto B19184 end else begin D.Step(19170); goto B19170 end;
  B19170:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 19180;
    D.Enter(38,D.Frame^);
    Exit;
  B19180:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(19214); goto B19214 end;
  B19184:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(19199); goto B19199 end else begin D.Step(19190); goto B19190 end;
  B19190:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 19195;
    D.Enter(38,D.Frame^);
    Exit;
  B19195:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(19214); goto B19214 end;
  B19199:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(19214); goto B19214 end else begin D.Step(19205); goto B19205 end;
  B19205:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 19212;
    D.Enter(41,D.Frame^);
    Exit;
  B19212:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(19214); goto B19214 end;
  B19214:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(19223); goto B19223 end else begin D.Step(19218); goto B19218 end;
  B19218:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 19221;
    D.Enter(32,D.Frame^);
    Exit;
  B19221:
    begin D.Step(19299); goto B19299 end;
  B19223:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 19233;
    D.Invoke(D.Target(6),2);
    Exit;
  B19233:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 19239;
    D.Enter(39,D.Frame^);
    Exit;
  B19239:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    if v2=0 then begin D.Step(19266); goto B19266 end else begin D.Step(19245); goto B19245 end;
  B19245:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(19256); goto B19256 end end else begin D.Step(19251); goto B19251 end;
  B19251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(19256); goto B19256 end;
  B19256:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(19262); goto B19262 end else begin D.Step(19259); goto B19259 end;
  B19259:
    D.Trap('TRAP 72');
    Exit;
  B19262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(19266); goto B19266 end;
  B19266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 19269;
    D.Enter(32,D.Frame^);
    Exit;
  B19269:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(19299); goto B19299 end else begin D.Step(19274); goto B19274 end;
  B19274:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+14)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    Inc(D.Words[D.Check(v3)],v4);
    D.Words[D.Check(D.Frame^+13)] := 0;
    v5 := D.Check(D.Frame^+19);
    v6 := D.Words[D.Check(D.Frame^+14)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+16);
    Dec(D.Words[D.Check(v8)],4096);
    begin D.Step(18990); goto B18990 end;
  B19299:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(19315); goto B19315 end else begin D.Step(19311); goto B19311 end;
  B19311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    begin D.Step(19315); goto B19315 end;
  B19315:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := v5 or (1);
    D.Words[D.Check(Int64(v3)+33)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Check(Int64(v7)+22);
    D.ResultWord(v8);
    PC := 19338;
    D.Invoke(D.Target(3),12);
    Exit;
  B19338:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B19341, B19357, B19364, B19366, B19369, B19377, B19380;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      19341: goto B19341;
      19357: goto B19357;
      19364: goto B19364;
      19366: goto B19366;
      19369: goto B19369;
      19377: goto B19377;
      19380: goto B19380;
    else D.Trap('invalid continuation') end;
  B19341:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(128);
    D.Release(128);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(19364); goto B19364 end end else begin D.Step(19357); goto B19357 end;
  B19357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(19364); goto B19364 end;
  B19364:
    v1 := D.Argument();
    if v1=0 then begin D.Step(19369); goto B19369 end else begin D.Step(19366); goto B19366 end;
  B19366:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B19369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(19380); goto B19380 end else begin D.Step(19377); goto B19377 end;
  B19377:
    D.ResultWord(162);
    D.ReturnFrame();
    Exit;
  B19380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+21)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+12)];
    v12 := LongInt(Cardinal(v8) shl (v11 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+21)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+16)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+21)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+12)];
    v20 := LongInt(Cardinal(v16) shl (v19 and 31));
    D.Words[D.Check(Int64(v13)+0)] := v20;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B19421, B19436, B19443, B19445, B19448, B19458, B19461, B19468, B19471, B19481, B19487, B19494, B19500, B19507;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      19421: goto B19421;
      19436: goto B19436;
      19443: goto B19443;
      19445: goto B19445;
      19448: goto B19448;
      19458: goto B19458;
      19461: goto B19461;
      19468: goto B19468;
      19471: goto B19471;
      19481: goto B19481;
      19487: goto B19487;
      19494: goto B19494;
      19500: goto B19500;
      19507: goto B19507;
    else D.Trap('invalid continuation') end;
  B19421:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(128);
    D.Release(128);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(19443); goto B19443 end end else begin D.Step(19436); goto B19436 end;
  B19436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(19443); goto B19443 end;
  B19443:
    v1 := D.Argument();
    if v1=0 then begin D.Step(19448); goto B19448 end else begin D.Step(19445); goto B19445 end;
  B19445:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B19448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    if v3=0 then begin D.Step(19461); goto B19461 end else begin D.Step(19458); goto B19458 end;
  B19458:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B19461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(19471); goto B19471 end else begin D.Step(19468); goto B19468 end;
  B19468:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B19471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(19487); goto B19487 end else begin D.Step(19481); goto B19481 end;
  B19481:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B19487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 19494;
    D.Invoke(D.Target(3),15);
    Exit;
  B19494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 19500;
    D.Enter(66,D.Frame^);
    Exit;
  B19500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 19507;
    D.Invoke(D.Target(3),12);
    Exit;
  B19507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B19509, B19524, B19531, B19533, B19536, B19546, B19549, B19556, B19559, B19569, B19575, B19580, B19582, B19589, B19595, B19602;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      19509: goto B19509;
      19524: goto B19524;
      19531: goto B19531;
      19533: goto B19533;
      19536: goto B19536;
      19546: goto B19546;
      19549: goto B19549;
      19556: goto B19556;
      19559: goto B19559;
      19569: goto B19569;
      19575: goto B19575;
      19580: goto B19580;
      19582: goto B19582;
      19589: goto B19589;
      19595: goto B19595;
      19602: goto B19602;
    else D.Trap('invalid continuation') end;
  B19509:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(128);
    D.Release(128);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(19531); goto B19531 end end else begin D.Step(19524); goto B19524 end;
  B19524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(19531); goto B19531 end;
  B19531:
    v1 := D.Argument();
    if v1=0 then begin D.Step(19536); goto B19536 end else begin D.Step(19533); goto B19533 end;
  B19533:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B19536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    if v3=0 then begin D.Step(19549); goto B19549 end else begin D.Step(19546); goto B19546 end;
  B19546:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B19549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(19559); goto B19559 end else begin D.Step(19556); goto B19556 end;
  B19556:
    D.ResultWord(160);
    D.ReturnFrame();
    Exit;
  B19559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(19575); goto B19575 end else begin D.Step(19569); goto B19569 end;
  B19569:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B19575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(19582); goto B19582 end else begin D.Step(19580); goto B19580 end;
  B19580:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B19582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 19589;
    D.Invoke(D.Target(3),15);
    Exit;
  B19589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 19595;
    D.Enter(61,D.Frame^);
    Exit;
  B19595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 19602;
    D.Invoke(D.Target(3),12);
    Exit;
  B19602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B19604, B19616, B19623, B19625, B19628, B19635, B19638, B19649, B19652, B19662, B19665, B19675, B19681, B19689, B19692, B19699, B19706, B19714;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      19604: goto B19604;
      19616: goto B19616;
      19623: goto B19623;
      19625: goto B19625;
      19628: goto B19628;
      19635: goto B19635;
      19638: goto B19638;
      19649: goto B19649;
      19652: goto B19652;
      19662: goto B19662;
      19665: goto B19665;
      19675: goto B19675;
      19681: goto B19681;
      19689: goto B19689;
      19692: goto B19692;
      19699: goto B19699;
      19706: goto B19706;
      19714: goto B19714;
    else D.Trap('invalid continuation') end;
  B19604:
    D.SaveValues();
    v1 := D.Reserve(128);
    D.Release(128);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(19623); goto B19623 end end else begin D.Step(19616); goto B19616 end;
  B19616:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(23)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(19623); goto B19623 end;
  B19623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(19628); goto B19628 end else begin D.Step(19625); goto B19625 end;
  B19625:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B19628:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(19638); goto B19638 end else begin D.Step(19635); goto B19635 end;
  B19635:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B19638:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (448);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(19652); goto B19652 end else begin D.Step(19649); goto B19649 end;
  B19649:
    D.ResultWord(142);
    D.ReturnFrame();
    Exit;
  B19652:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := v2 and (64);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(19665); goto B19665 end else begin D.Step(19662); goto B19662 end;
  B19662:
    D.ResultWord(166);
    D.ReturnFrame();
    Exit;
  B19665:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+21)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := v3 and (4);
    if v4=0 then begin D.Step(19681); goto B19681 end else begin D.Step(19675); goto B19675 end;
  B19675:
    D.ResultWord(-2147482623);
    D.ReturnFrame();
    Exit;
  B19681:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+31)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(19692); goto B19692 end else begin D.Step(19689); goto B19689 end;
  B19689:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B19692:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 19699;
    D.Invoke(D.Target(3),15);
    Exit;
  B19699:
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
    PC := 19706;
    D.Enter(72,D.Frame^);
    Exit;
  B19706:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 19714;
    D.Invoke(D.Target(3),12);
    Exit;
  B19714:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B19716, B19731, B19734, B19740, B19746, B19752, B19758, B19764, B19770, B19777, B19781;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      19716: goto B19716;
      19731: goto B19731;
      19734: goto B19734;
      19740: goto B19740;
      19746: goto B19746;
      19752: goto B19752;
      19758: goto B19758;
      19764: goto B19764;
      19770: goto B19770;
      19777: goto B19777;
      19781: goto B19781;
    else D.Trap('invalid continuation') end;
  B19716:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+72;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord((v5>=0) and (v5<=6));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(19777); goto B19777 end else begin D.Step(19731); goto B19731 end;
  B19731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B19734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+32)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B19777:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B19781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B19782, B19797, B19800, B19806, B19812, B19818, B19824, B19825, B19826, B19830;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      19782: goto B19782;
      19797: goto B19797;
      19800: goto B19800;
      19806: goto B19806;
      19812: goto B19812;
      19818: goto B19818;
      19824: goto B19824;
      19825: goto B19825;
      19826: goto B19826;
      19830: goto B19830;
    else D.Trap('invalid continuation') end;
  B19782:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+79;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord((v5>=0) and (v5<=5));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(19826); goto B19826 end else begin D.Step(19797); goto B19797 end;
  B19797:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B19800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    begin D.Step(19830); goto B19830 end;
  B19806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    begin D.Step(19830); goto B19830 end;
  B19812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    begin D.Step(19830); goto B19830 end;
  B19818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := v2;
    begin D.Step(19830); goto B19830 end;
  B19824:
    D.ReturnFrame();
    Exit;
  B19825:
    D.ReturnFrame();
    Exit;
  B19826:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B19830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    v4 := v3 or (1);
    D.Words[D.Check(Int64(v1)+33)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B19841;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      19841: goto B19841;
    else D.Trap('invalid continuation') end;
  B19841:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+85;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (2));
    D.Words[D.Check(D.Frame^+6)] := v7;
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+32)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+16)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := LongInt(Int64(v13) + (2));
    v15 := D.Words[D.Check(D.Frame^+5)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+21)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := LongInt(Int64(v16) + (3));
    D.ForwardWords(v14,v17,2);
    v18 := D.Words[D.Check(D.Frame^+6)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(D.Frame^+5)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+21)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+5)];
    D.Words[D.Check(Int64(v18)+4)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(D.Frame^+5)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+21)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+17)];
    D.Words[D.Check(Int64(v22)+5)] := v25;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine126;
  label B19904;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      19904: goto B19904;
    else D.Trap('invalid continuation') end;
  B19904:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := v3 and (2);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B19911;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      19911: goto B19911;
    else D.Trap('invalid continuation') end;
  B19911:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+33)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B19917, B19929, B19931, B19935, B19941;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      19917: goto B19917;
      19929: goto B19929;
      19931: goto B19931;
      19935: goto B19935;
      19941: goto B19941;
    else D.Trap('invalid continuation') end;
  B19917:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+26);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 19929;
    D.Invoke(D.Target(3),21);
    Exit;
  B19929:
    v1 := D.Argument();
    if v1=0 then begin D.Step(19935); goto B19935 end else begin D.Step(19931); goto B19931 end;
  B19931:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(19941); goto B19941 end;
  B19935:
    D.Words[D.Check(D.Frame^+6)] := -2147483135;
    begin D.Step(19941); goto B19941 end;
  B19941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B19943, B19951;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      19943: goto B19943;
      19951: goto B19951;
    else D.Trap('invalid continuation') end;
  B19943:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+26);
    D.ResultWord(v3);
    PC := 19951;
    D.Invoke(D.Target(3),20);
    Exit;
  B19951:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine130;
  label B19952, B20162, B20168, B20170, B20172, B20173;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67: LongInt;
  begin
    case PC of
      19952: goto B19952;
      20162: goto B20162;
      20168: goto B20168;
      20170: goto B20170;
      20172: goto B20172;
      20173: goto B20173;
    else D.Trap('invalid continuation') end;
  B19952:
    D.Reserve(1);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(26)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := D.Token(0,123);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(26)];
    v6 := D.Token(0,124);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Global(26)];
    v8 := D.Token(0,126);
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Global(26)];
    v10 := D.Token(0,127);
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Global(26)];
    v12 := D.Token(0,128);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    v13 := D.Words[D.Global(26)];
    v14 := D.Token(0,129);
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Global(26)];
    v16 := D.Token(0,94);
    D.Words[D.Check(Int64(v15)+6)] := v16;
    v17 := D.Words[D.Global(26)];
    v18 := D.Token(0,96);
    D.Words[D.Check(Int64(v17)+7)] := v18;
    v19 := D.Words[D.Global(26)];
    v20 := D.Token(0,90);
    D.Words[D.Check(Int64(v19)+8)] := v20;
    v21 := D.Words[D.Global(26)];
    v22 := D.Token(0,107);
    D.Words[D.Check(Int64(v21)+9)] := v22;
    v23 := D.Words[D.Global(26)];
    v24 := D.Token(0,106);
    D.Words[D.Check(Int64(v23)+10)] := v24;
    v25 := D.Words[D.Global(26)];
    v26 := D.Token(0,98);
    D.Words[D.Check(Int64(v25)+11)] := v26;
    v27 := D.Words[D.Global(26)];
    v28 := D.Token(0,101);
    D.Words[D.Check(Int64(v27)+12)] := v28;
    v29 := D.Words[D.Global(26)];
    v30 := D.Token(0,116);
    D.Words[D.Check(Int64(v29)+13)] := v30;
    v31 := D.Words[D.Global(26)];
    v32 := D.Token(0,115);
    D.Words[D.Check(Int64(v31)+14)] := v32;
    v33 := D.Words[D.Global(26)];
    v34 := D.Token(0,118);
    D.Words[D.Check(Int64(v33)+15)] := v34;
    v35 := D.Words[D.Global(26)];
    v36 := D.Token(0,111);
    D.Words[D.Check(Int64(v35)+16)] := v36;
    v37 := D.Words[D.Global(26)];
    v38 := D.Token(0,99);
    D.Words[D.Check(Int64(v37)+17)] := v38;
    v39 := D.Words[D.Global(26)];
    v40 := D.Token(0,100);
    D.Words[D.Check(Int64(v39)+18)] := v40;
    v41 := D.Words[D.Global(26)];
    v42 := D.Token(0,119);
    D.Words[D.Check(Int64(v41)+19)] := v42;
    v43 := D.Words[D.Global(26)];
    v44 := D.Token(0,120);
    D.Words[D.Check(Int64(v43)+20)] := v44;
    v45 := D.Words[D.Global(26)];
    v46 := D.Token(0,121);
    D.Words[D.Check(Int64(v45)+21)] := v46;
    v47 := D.Words[D.Global(26)];
    v48 := D.Token(0,97);
    D.Words[D.Check(Int64(v47)+22)] := v48;
    v49 := D.Words[D.Global(26)];
    v50 := D.Token(0,125);
    D.Words[D.Check(Int64(v49)+23)] := v50;
    v51 := D.Words[D.Global(26)];
    v52 := D.Token(0,103);
    D.Words[D.Check(Int64(v51)+24)] := v52;
    v53 := D.Words[D.Global(26)];
    v54 := D.Token(0,105);
    D.Words[D.Check(Int64(v53)+25)] := v54;
    v55 := D.Words[D.Global(26)];
    v56 := D.Token(0,104);
    D.Words[D.Check(Int64(v55)+26)] := v56;
    v57 := D.Words[D.Check(D.Frame^+4)];
    v58 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v57)+0)] := v58;
    v59 := D.Words[D.Check(D.Frame^+4)];
    v60 := D.Token(0,93);
    D.Words[D.Check(Int64(v59)+1)] := v60;
    v61 := D.Words[D.Check(D.Frame^+4)];
    v62 := D.Token(0,122);
    D.Words[D.Check(Int64(v61)+2)] := v62;
    v63 := D.Words[D.Check(D.Frame^+4)];
    v64 := D.Token(0,102);
    D.Words[D.Check(Int64(v63)+3)] := v64;
    v65 := D.Words[D.Check(D.Frame^+4)];
    v66 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v65)+4)] := v66;
    v67 := D.Words[D.Global(27)];
    D.ResultWord(v67);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 20162;
    D.Invoke(D.Target(3),11);
    Exit;
  B20162:
    v1 := D.Pool()+86;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 20168;
    D.Enter(1,D.Frame^);
    Exit;
  B20168:
    v1 := D.Argument();
    if v1=0 then begin D.Step(20173); goto B20173 end else begin D.Step(20170); goto B20170 end;
  B20170:
    D.ResultWord(1);
    D.Finished^ := True;
    Exit;
  B20172:
    v1 := D.Argument();
    begin D.Step(20173); goto B20173 end;
  B20173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B20174, B20205, B20246, B20252, B20259, B20269, B20275, B20277;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      20174: goto B20174;
      20205: goto B20205;
      20246: goto B20246;
      20252: goto B20252;
      20259: goto B20259;
      20269: goto B20269;
      20275: goto B20275;
      20277: goto B20277;
    else D.Trap('invalid continuation') end;
  B20174:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 20205;
    D.Invoke(D.Target(3),11);
    Exit;
  B20205:
    D.Words[D.Global(14)] := 1414680400;
    D.Words[D.Global(23)] := 1162627398;
    D.Words[D.Global(2)] := 1162590534;
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+87;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    v4 := D.Words[D.Global(13)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 20246;
    D.Invoke(D.Target(3),11);
    Exit;
  B20246:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 20252;
    D.Invoke(D.Target(3),11);
    Exit;
  B20252:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 20259;
    D.Invoke(D.Target(3),11);
    Exit;
  B20259:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(3)] := 0;
    PC := 20269;
    D.Enter(45,D.Frame^);
    Exit;
  B20269:
    v1 := D.Token(0,25);
    D.ResultWord(v1);
    PC := 20275;
    D.Invoke(D.Target(3),50);
    Exit;
  B20275:
    PC := 20277;
    D.Enter(130,D.Frame^);
    Exit;
  B20277:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    524..686: Routine1;
    688..760: Routine15;
    762..879: Routine16;
    880..933: Routine17;
    934..1018: Routine2;
    1020..1094: Routine14;
    1095..1133: Routine7;
    1135..1203: Routine3;
    1205..1322: Routine4;
    1324..1375: Routine5;
    1377..1377: Routine11;
    1379..1379: Routine18;
    1385..1526: Routine19;
    1528..1559: Routine21;
    1560..1976: Routine12;
    1978..2078: Routine22;
    2080..2243: Routine23;
    2244..2336: Routine13;
    2338..2417: Routine20;
    2419..2521: Routine24;
    2522..2535: Routine25;
    2538..2574: Routine26;
    2581..2601: Routine29;
    2604..2610: Routine30;
    2612..2919: Routine31;
    2920..2933: Routine32;
    2934..2997: Routine33;
    2998..3210: Routine34;
    3211..3307: Routine35;
    3309..3452: Routine36;
    3455..3506: Routine37;
    3509..3924: Routine27;
    3926..4177: Routine38;
    4180..4320: Routine39;
    4322..4480: Routine40;
    4482..4590: Routine41;
    4596..5064: Routine42;
    5066..5198: Routine43;
    5201..5289: Routine44;
    5290..5378: Routine45;
    5379..5441: Routine46;
    5444..5502: Routine47;
    5503..5511: Routine48;
    5517..5525: Routine49;
    5526..5537: Routine51;
    5538..6298: Routine50;
    6314..6749: Routine28;
    6751..6804: Routine52;
    6805..7198: Routine53;
    7199..7315: Routine54;
    7316..7536: Routine55;
    7537..7548: Routine56;
    7549..7620: Routine57;
    7621..7994: Routine58;
    7995..8111: Routine59;
    8137..8184: Routine60;
    8185..8292: Routine61;
    8293..8343: Routine62;
    8354..8691: Routine63;
    8692..8884: Routine64;
    8885..8932: Routine65;
    8933..9039: Routine66;
    9040..9112: Routine67;
    9176..9222: Routine68;
    9260..9285: Routine70;
    9304..9513: Routine69;
    9514..9637: Routine71;
    9648..9674: Routine73;
    9675..10361: Routine72;
    10363..10451: Routine74;
    10453..10572: Routine75;
    10574..10699: Routine76;
    10701..10814: Routine78;
    10816..10878: Routine79;
    10879..11288: Routine77;
    11290..11403: Routine80;
    11421..11444: Routine81;
    11446..11487: Routine82;
    11489..11669: Routine83;
    11672..11768: Routine84;
    11769..12019: Routine85;
    12021..12191: Routine86;
    12193..12307: Routine87;
    12308..12437: Routine88;
    12439..12481: Routine89;
    12483..12511: Routine8;
    12513..12589: Routine91;
    12607..12633: Routine92;
    12634..12673: Routine93;
    12675..12762: Routine95;
    12799..13113: Routine94;
    13115..13168: Routine6;
    13171..13376: Routine96;
    13378..13586: Routine97;
    13588..13796: Routine98;
    13798..14185: Routine101;
    14187..14373: Routine90;
    14375..14483: Routine9;
    14485..14608: Routine10;
    14610..14866: Routine102;
    14868..15189: Routine103;
    15191..15374: Routine104;
    15376..15745: Routine105;
    15747..15812: Routine106;
    15814..15832: Routine107;
    15839..16221: Routine108;
    16224..16420: Routine100;
    16422..16491: Routine109;
    16501..17223: Routine110;
    17263..17566: Routine99;
    17569..17713: Routine111;
    17716..17803: Routine112;
    17810..17929: Routine113;
    17936..18257: Routine114;
    18259..18586: Routine115;
    18589..18703: Routine116;
    18705..18790: Routine117;
    18797..19338: Routine118;
    19341..19380: Routine119;
    19421..19507: Routine120;
    19509..19602: Routine121;
    19604..19714: Routine122;
    19716..19781: Routine123;
    19782..19830: Routine124;
    19841..19841: Routine125;
    19904..19904: Routine126;
    19911..19911: Routine127;
    19917..19941: Routine128;
    19943..19951: Routine129;
    19952..20173: Routine130;
    20174..20277: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

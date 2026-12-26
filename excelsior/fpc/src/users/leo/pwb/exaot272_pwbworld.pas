unit ExAot272_pwbWorld;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pwb/pwbWorld.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init272(var Image: TCodeModule);
procedure Run272(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init272(var Image: TCodeModule);
  const DataBytes: array[0..467] of Byte = (
    112,119,98,87,111,114,108,100,0,0,0,0,0,0,0,0,0,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,
    114,0,0,0,114,119,0,0,119,0,0,0,34,31,0,0,64,31,0,0,102,31,0,0,136,31,0,0,87,30,0,0,
    121,30,0,0,163,30,0,0,201,30,0,0,67,60,0,0,1,2,0,0,45,3,0,0,230,4,0,0,13,3,0,0,
    114,5,0,0,252,5,0,0,57,6,0,0,98,6,0,0,137,6,0,0,173,41,0,0,177,44,0,0,129,44,0,0,
    20,15,0,0,53,18,0,0,250,23,0,0,115,26,0,0,134,27,0,0,115,28,0,0,210,28,0,0,0,29,0,0,
    74,29,0,0,229,31,0,0,202,18,0,0,231,19,0,0,247,22,0,0,114,23,0,0,16,22,0,0,67,23,0,0,
    138,23,0,0,212,23,0,0,186,21,0,0,208,21,0,0,230,21,0,0,251,21,0,0,26,32,0,0,208,32,0,0,
    152,33,0,0,20,34,0,0,143,34,0,0,202,34,0,0,9,35,0,0,68,35,0,0,131,35,0,0,190,35,0,0,
    253,35,0,0,56,36,0,0,5,48,0,0,54,48,0,0,140,48,0,0,213,48,0,0,182,44,0,0,154,59,0,0,
    226,59,0,0,20,60,0,0,255,44,0,0,44,45,0,0,119,36,0,0,161,37,0,0,72,49,0,0,137,49,0,0,
    235,49,0,0,95,50,0,0,83,45,0,0,28,47,0,0,182,52,0,0,37,54,0,0,1,51,0,0,136,1,0,0,
    161,3,0,0,59,7,0,0,211,6,0,0,7,7,0,0,195,8,0,0,115,8,0,0,155,8,0,0,72,10,0,0,
    250,9,0,0,33,10,0,0,115,12,0,0,90,12,0,0,21,11,0,0,95,12,0,0,105,12,0,0,91,15,0,0,
    239,15,0,0,170,16,0,0,5,17,0,0,40,39,0,0,25,26,0,0,121,37,0,0,50,38,0,0,60,40,0,0,
    25,41,0,0,243,43,0,0,173,49,0,0,79,57,0,0,119,56,0,0);

  begin with Image do begin
    Name := 'pwbWorld'; Path := Name+'.pas';
    Pool := 19; Procs := 98; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 36;
    Imports[2].Target := 34;
    Imports[3].Target := 56;
    Imports[4].Target := 55;
  end end;

procedure Run272(var PC: Integer; const D: TDirectContext);
  procedure Routine68;
  label B392, B408, B424, B434, B443, B454, B464, B474, B483, B494, B505, B512;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      392: goto B392;
      408: goto B408;
      424: goto B424;
      434: goto B434;
      443: goto B443;
      454: goto B454;
      464: goto B464;
      474: goto B474;
      483: goto B483;
      494: goto B494;
      505: goto B505;
      512: goto B512;
    else D.Trap('invalid continuation') end;
  B392:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(443); goto B443 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := LongInt(Int64(v6) + (9));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 424;
    D.Invoke(D.Target(5),6);
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    D.ResultWord(11);
    PC := 434;
    D.Invoke(D.Target(5),5);
    Exit;
  B434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(408); goto B408 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 454;
    D.Invoke(D.Target(5),6);
    Exit;
  B454:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(483); goto B483 end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    D.ResultWord(11);
    PC := 474;
    D.Invoke(D.Target(5),5);
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(464); goto B464 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 494;
    D.Invoke(D.Target(5),6);
    Exit;
  B494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 505;
    D.Invoke(D.Target(5),6);
    Exit;
  B505:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 512;
    D.Invoke(D.Target(5),5);
    Exit;
  B512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B513, B525, B535, B541, B547, B553, B560, B683, B689, B695, B698, B708, B712, B725, B731, B733, B734, B747, B753, B755, B756, B769, B775, B777, B778;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      513: goto B513;
      525: goto B525;
      535: goto B535;
      541: goto B541;
      547: goto B547;
      553: goto B553;
      560: goto B560;
      683: goto B683;
      689: goto B689;
      695: goto B695;
      698: goto B698;
      708: goto B708;
      712: goto B712;
      725: goto B725;
      731: goto B731;
      733: goto B733;
      734: goto B734;
      747: goto B747;
      753: goto B753;
      755: goto B755;
      756: goto B756;
      769: goto B769;
      775: goto B775;
      777: goto B777;
      778: goto B778;
    else D.Trap('invalid continuation') end;
  B513:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 525;
    D.Invoke(D.Target(3),1);
    Exit;
  B525:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 > 256);
    if v3=0 then begin D.Step(541); goto B541 end else begin D.Step(535); goto B535 end;
  B535:
    D.Words[D.Global(3)] := 131;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 547;
    D.Invoke(D.Target(5),4);
    Exit;
  B547:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(560); goto B560 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.Words[D.Check(Int64(v9)+0)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (6));
    v14 := LongInt(Int64(v13) + (1));
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v16) + (8));
    v18 := LongInt(Int64(v17) + (1));
    v19 := -(1);
    D.Words[D.Check(Int64(v18)+0)] := v19;
    D.Words[D.Check(Int64(v17)+0)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v20)+10)] := 0;
    v21 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v21)+11)] := 0;
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := -(2);
    D.Words[D.Check(Int64(v22)+12)] := v23;
    v24 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v24)+13)] := 2147483520;
    v25 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v25)+20)] := 2147483520;
    v26 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v26)+19)] := 2147483520;
    v27 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v27)+18)] := 0;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := LongInt(Int64(v28) + (14));
    v30 := LongInt(Int64(v29) + (1));
    v31 := -(1);
    D.Words[D.Check(Int64(v30)+0)] := v31;
    D.Words[D.Check(Int64(v29)+0)] := 2147483520;
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := D.Check(Int64(v32)+16);
    v34 := LongInt(Int64(v33) + (1));
    v35 := -(1);
    D.Words[D.Check(Int64(v34)+0)] := v35;
    D.Words[D.Check(Int64(v33)+0)] := 2147483520;
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := LongInt(Int64(v36) + (14));
    v38 := LongInt(Int64(v37) + (1));
    v39 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v37);
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(1);
    PC := 683;
    D.Invoke(D.Target(5),6);
    Exit;
  B683:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(698); goto B698 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    PC := 695;
    D.Enter(68,D.Frame^);
    Exit;
  B695:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v1)+15)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 708;
    D.Invoke(D.Target(3),3);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 712;
    D.Enter(59,D.Frame^);
    Exit;
  B712:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Pool()+3;
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 725;
    D.Enter(23,D.Frame^);
    Exit;
  B725:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(734); goto B734 end else begin D.Step(731); goto B731 end;
  B731:
    PC := 733;
    D.Enter(68,D.Frame^);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Pool()+4;
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 747;
    D.Enter(23,D.Frame^);
    Exit;
  B747:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(756); goto B756 end else begin D.Step(753); goto B753 end;
  B753:
    PC := 755;
    D.Enter(68,D.Frame^);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  B756:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Pool()+5;
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 769;
    D.Enter(23,D.Frame^);
    Exit;
  B769:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(778); goto B778 end else begin D.Step(775); goto B775 end;
  B775:
    PC := 777;
    D.Enter(68,D.Frame^);
    Exit;
  B777:
    D.ReturnFrame();
    Exit;
  B778:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B781, B787, B794, B800, B807;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      781: goto B781;
      787: goto B787;
      794: goto B794;
      800: goto B800;
      807: goto B807;
    else D.Trap('invalid continuation') end;
  B781:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(794); goto B794 end else begin D.Step(787); goto B787 end;
  B787:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(807); goto B807 end else begin D.Step(800); goto B800 end;
  B800:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := -(1);
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B813, B822, B825, B827, B833, B839, B845, B855, B869, B875, B884, B898, B904, B911;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      813: goto B813;
      822: goto B822;
      825: goto B825;
      827: goto B827;
      833: goto B833;
      839: goto B839;
      845: goto B845;
      855: goto B855;
      869: goto B869;
      875: goto B875;
      884: goto B884;
      898: goto B898;
      904: goto B904;
      911: goto B911;
    else D.Trap('invalid continuation') end;
  B813:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(825); goto B825 end end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Argument();
    if v1=0 then begin D.Step(833); goto B833 end else begin D.Step(827); goto B827 end;
  B827:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(845); goto B845 end else begin D.Step(839); goto B839 end;
  B839:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  B845:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(884); goto B884 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := D.Words[D.Check(Int64(v6)+14)];
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(875); goto B875 end else begin D.Step(869); goto B869 end;
  B869:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(855); goto B855 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 898;
    D.Invoke(D.Target(5),6);
    Exit;
  B898:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(911); goto B911 end else begin D.Step(904); goto B904 end;
  B904:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+(v6))] := v9;
    D.Words[D.Global(2)] := 1;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := -(2);
    D.Words[D.Check(Int64(v10)+12)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B929, B943, B960, B977, B994, B1005, B1014, B1026, B1037, B1054, B1071, B1083, B1092, B1104, B1115, B1125, B1134, B1146, B1157, B1174, B1191, B1202, B1211, B1223, B1235, B1247, B1253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      929: goto B929;
      943: goto B943;
      960: goto B960;
      977: goto B977;
      994: goto B994;
      1005: goto B1005;
      1014: goto B1014;
      1026: goto B1026;
      1037: goto B1037;
      1054: goto B1054;
      1071: goto B1071;
      1083: goto B1083;
      1092: goto B1092;
      1104: goto B1104;
      1115: goto B1115;
      1125: goto B1125;
      1134: goto B1134;
      1146: goto B1146;
      1157: goto B1157;
      1174: goto B1174;
      1191: goto B1191;
      1202: goto B1202;
      1211: goto B1211;
      1223: goto B1223;
      1235: goto B1235;
      1247: goto B1247;
      1253: goto B1253;
    else D.Trap('invalid continuation') end;
  B929:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1014); goto B1014 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 960;
    D.Invoke(D.Target(5),6);
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (5));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 977;
    D.Invoke(D.Target(5),6);
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (9));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 994;
    D.Invoke(D.Target(5),6);
    Exit;
  B994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 1005;
    D.Invoke(D.Target(5),5);
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(943); goto B943 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1026;
    D.Invoke(D.Target(5),6);
    Exit;
  B1026:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (14));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1054;
    D.Invoke(D.Target(5),6);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Check(Int64(v7)+16);
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1071;
    D.Invoke(D.Target(5),6);
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(29);
    PC := 1083;
    D.Invoke(D.Target(5),5);
    Exit;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1104;
    D.Invoke(D.Target(5),6);
    Exit;
  B1104:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1134); goto B1134 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 1125;
    D.Enter(69,v8);
    Exit;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1115); goto B1115 end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1146;
    D.Invoke(D.Target(5),6);
    Exit;
  B1146:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 1174;
    D.Invoke(D.Target(5),6);
    Exit;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (9));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1191;
    D.Invoke(D.Target(5),6);
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 1202;
    D.Invoke(D.Target(5),5);
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1223;
    D.Invoke(D.Target(5),6);
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1235;
    D.Invoke(D.Target(5),6);
    Exit;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+16);
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1247;
    D.Invoke(D.Target(5),6);
    Exit;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 1253;
    D.Invoke(D.Target(5),5);
    Exit;
  B1253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1254, B1263, B1269, B1276, B1282, B1291, B1293, B1306, B1318, B1332, B1338, B1347, B1382, B1386, B1390, B1393;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1254: goto B1254;
      1263: goto B1263;
      1269: goto B1269;
      1276: goto B1276;
      1282: goto B1282;
      1291: goto B1291;
      1293: goto B1293;
      1306: goto B1306;
      1318: goto B1318;
      1332: goto B1332;
      1338: goto B1338;
      1347: goto B1347;
      1382: goto B1382;
      1386: goto B1386;
      1390: goto B1390;
      1393: goto B1393;
    else D.Trap('invalid continuation') end;
  B1254:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1269); goto B1269 end else begin D.Step(1263); goto B1263 end;
  B1263:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1276); goto B1276 end;
  B1276:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1282:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1382); goto B1382 end else begin D.Step(1291); goto B1291 end;
  B1291:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 = v10);
    if v11=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1306); goto B1306 end;
  B1306:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v9 = v11);
    if v12=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1332); goto B1332 end;
  B1332:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (6));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Check(v11);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := D.Words[D.Check(Int64(v17)+(v15))];
    D.Words[D.Check(Int64(v7)+(v5))] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (6));
    v23 := LongInt(Int64(v22) + (1));
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Words[D.Check(Int64(v26)+7)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v27);
    D.ResultWord(4);
    PC := 1382;
    D.Invoke(D.Target(5),6);
    Exit;
  B1382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1386;
    D.Enter(12,D.Frame^);
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1390;
    D.Enter(12,D.Frame^);
    Exit;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1393;
    D.Enter(69,D.Frame^);
    Exit;
  B1393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1394, B1404, B1410, B1416, B1422, B1427, B1437, B1443, B1449, B1460, B1474, B1480, B1489, B1502, B1508, B1515, B1525;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1394: goto B1394;
      1404: goto B1404;
      1410: goto B1410;
      1416: goto B1416;
      1422: goto B1422;
      1427: goto B1427;
      1437: goto B1437;
      1443: goto B1443;
      1449: goto B1449;
      1460: goto B1460;
      1474: goto B1474;
      1480: goto B1480;
      1489: goto B1489;
      1502: goto B1502;
      1508: goto B1508;
      1515: goto B1515;
      1525: goto B1525;
    else D.Trap('invalid continuation') end;
  B1394:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1404); goto B1404 end;
  B1404:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1422); goto B1422 end else begin D.Step(1416); goto B1416 end;
  B1416:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1427;
    D.Invoke(D.Target(3),1);
    Exit;
  B1427:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 > 256);
    if v3=0 then begin D.Step(1443); goto B1443 end else begin D.Step(1437); goto B1437 end;
  B1437:
    D.Words[D.Global(3)] := 131;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1449); goto B1449 end;
  B1449:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+14)];
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(1480); goto B1480 end else begin D.Step(1474); goto B1474 end;
  B1474:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1502;
    D.Invoke(D.Target(5),6);
    Exit;
  B1502:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1508); goto B1508 end;
  B1508:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v1)+15)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1525;
    D.Invoke(D.Target(3),3);
    Exit;
  B1525:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+12)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1532, B1542, B1548, B1554, B1560, B1570, B1574, B1580, B1590;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1532: goto B1532;
      1542: goto B1542;
      1548: goto B1548;
      1554: goto B1554;
      1560: goto B1560;
      1570: goto B1570;
      1574: goto B1574;
      1580: goto B1580;
      1590: goto B1590;
    else D.Trap('invalid continuation') end;
  B1532:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1542); goto B1542 end;
  B1542:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1554); goto B1554 end;
  B1554:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1570;
    D.Invoke(D.Target(3),1);
    Exit;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(1580); goto B1580 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1590;
    D.Invoke(D.Target(3),3);
    Exit;
  B1590:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1593, B1603, B1609, B1615, B1621;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1593: goto B1593;
      1603: goto B1603;
      1609: goto B1609;
      1615: goto B1615;
      1621: goto B1621;
    else D.Trap('invalid continuation') end;
  B1593:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1603); goto B1603 end;
  B1603:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1615); goto B1615 end;
  B1615:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    D.Words[D.Global(2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(2);
    D.Words[D.Check(Int64(v5)+12)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1634, B1644, B1650, B1656, B1662;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1634: goto B1634;
      1644: goto B1644;
      1650: goto B1650;
      1656: goto B1656;
      1662: goto B1662;
    else D.Trap('invalid continuation') end;
  B1634:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1644); goto B1644 end;
  B1644:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1656); goto B1656 end;
  B1656:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1673, B1681, B1687, B1693, B1699, B1709, B1726, B1729, B1738;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1673: goto B1673;
      1681: goto B1681;
      1687: goto B1687;
      1693: goto B1693;
      1699: goto B1699;
      1709: goto B1709;
      1726: goto B1726;
      1729: goto B1729;
      1738: goto B1738;
    else D.Trap('invalid continuation') end;
  B1673:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1681); goto B1681 end;
  B1681:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1699); goto B1699 end else begin D.Step(1693); goto B1693 end;
  B1693:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B1699:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v9)+14)];
    D.CompareText(v10,v11,v12,v13);
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1726); goto B1726 end;
  B1726:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B1747, B1760, B1773, B1786, B1792;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1747: goto B1747;
      1760: goto B1760;
      1773: goto B1773;
      1786: goto B1786;
      1792: goto B1792;
    else D.Trap('invalid continuation') end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 1760;
    D.Invoke(D.Target(5),6);
    Exit;
  B1760:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1773;
    D.Invoke(D.Target(5),6);
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1786;
    D.Invoke(D.Target(5),6);
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 1792;
    D.Invoke(D.Target(5),5);
    Exit;
  B1792:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B1799, B1812, B1825, B1838, B1844;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1799: goto B1799;
      1812: goto B1812;
      1825: goto B1825;
      1838: goto B1838;
      1844: goto B1844;
    else D.Trap('invalid continuation') end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 1812;
    D.Invoke(D.Target(5),6);
    Exit;
  B1812:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1825;
    D.Invoke(D.Target(5),6);
    Exit;
  B1825:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1838;
    D.Invoke(D.Target(5),6);
    Exit;
  B1838:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 1844;
    D.Invoke(D.Target(5),5);
    Exit;
  B1844:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B1851, B1861, B1867, B1874, B1936, B1942, B1944, B1945, B1962, B1968, B1970, B1971, B1993, B1999, B2001, B2002, B2011, B2017, B2019, B2020, B2028, B2034, B2036, B2037, B2054, B2060, B2062, B2063, B2079, B2085, B2087, B2088, B2096, B2102, B2104, B2105, B2122, B2128, B2130, B2131, B2151, B2157, B2159, B2160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1851: goto B1851;
      1861: goto B1861;
      1867: goto B1867;
      1874: goto B1874;
      1936: goto B1936;
      1942: goto B1942;
      1944: goto B1944;
      1945: goto B1945;
      1962: goto B1962;
      1968: goto B1968;
      1970: goto B1970;
      1971: goto B1971;
      1993: goto B1993;
      1999: goto B1999;
      2001: goto B2001;
      2002: goto B2002;
      2011: goto B2011;
      2017: goto B2017;
      2019: goto B2019;
      2020: goto B2020;
      2028: goto B2028;
      2034: goto B2034;
      2036: goto B2036;
      2037: goto B2037;
      2054: goto B2054;
      2060: goto B2060;
      2062: goto B2062;
      2063: goto B2063;
      2079: goto B2079;
      2085: goto B2085;
      2087: goto B2087;
      2088: goto B2088;
      2096: goto B2096;
      2102: goto B2102;
      2104: goto B2104;
      2105: goto B2105;
      2122: goto B2122;
      2128: goto B2128;
      2130: goto B2130;
      2131: goto B2131;
      2151: goto B2151;
      2157: goto B2157;
      2159: goto B2159;
      2160: goto B2160;
    else D.Trap('invalid continuation') end;
  B1851:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 1861;
    D.Invoke(D.Target(5),4);
    Exit;
  B1861:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1874); goto B1874 end else begin D.Step(1867); goto B1867 end;
  B1867:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (5));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v14)+7)] := 0;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v15)+8)] := 0;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(Int64(v16) + (9));
    v18 := LongInt(Int64(v17) + (1));
    v19 := -(1);
    D.Words[D.Check(Int64(v18)+0)] := v19;
    D.Words[D.Check(Int64(v17)+0)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+7)];
    v22 := D.Check(D.Frame^+7);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(4);
    PC := 1936;
    D.Invoke(D.Target(4),30);
    Exit;
  B1936:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1945); goto B1945 end else begin D.Step(1942); goto B1942 end;
  B1942:
    PC := 1944;
    D.Enter(71,D.Frame^);
    Exit;
  B1944:
    D.ReturnFrame();
    Exit;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 1962;
    D.Invoke(D.Target(5),6);
    Exit;
  B1962:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1971); goto B1971 end else begin D.Step(1968); goto B1968 end;
  B1968:
    PC := 1970;
    D.Enter(72,D.Frame^);
    Exit;
  B1970:
    D.ReturnFrame();
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) * (3));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v11) * (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 1993;
    D.Invoke(D.Target(4),34);
    Exit;
  B1993:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1999); goto B1999 end;
  B1999:
    PC := 2001;
    D.Enter(71,D.Frame^);
    Exit;
  B2001:
    D.ReturnFrame();
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2011;
    D.Invoke(D.Target(4),30);
    Exit;
  B2011:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2017); goto B2017 end;
  B2017:
    PC := 2019;
    D.Enter(71,D.Frame^);
    Exit;
  B2019:
    D.ReturnFrame();
    Exit;
  B2020:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2028;
    D.Invoke(D.Target(4),30);
    Exit;
  B2028:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2034); goto B2034 end;
  B2034:
    PC := 2036;
    D.Enter(71,D.Frame^);
    Exit;
  B2036:
    D.ReturnFrame();
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 2054;
    D.Invoke(D.Target(5),6);
    Exit;
  B2054:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2060); goto B2060 end;
  B2060:
    PC := 2062;
    D.Enter(72,D.Frame^);
    Exit;
  B2062:
    D.ReturnFrame();
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v3)+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 2079;
    D.Invoke(D.Target(4),34);
    Exit;
  B2079:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2088); goto B2088 end else begin D.Step(2085); goto B2085 end;
  B2085:
    PC := 2087;
    D.Enter(71,D.Frame^);
    Exit;
  B2087:
    D.ReturnFrame();
    Exit;
  B2088:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2096;
    D.Invoke(D.Target(4),30);
    Exit;
  B2096:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2102); goto B2102 end;
  B2102:
    PC := 2104;
    D.Enter(71,D.Frame^);
    Exit;
  B2104:
    D.ReturnFrame();
    Exit;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 2122;
    D.Invoke(D.Target(5),6);
    Exit;
  B2122:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2128); goto B2128 end;
  B2128:
    PC := 2130;
    D.Enter(72,D.Frame^);
    Exit;
  B2130:
    D.ReturnFrame();
    Exit;
  B2131:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(Int64(v3)+10)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2151;
    D.Invoke(D.Target(4),34);
    Exit;
  B2151:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2157); goto B2157 end;
  B2157:
    PC := 2159;
    D.Enter(71,D.Frame^);
    Exit;
  B2159:
    D.ReturnFrame();
    Exit;
  B2160:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B2163, B2176, B2189, B2196;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2163: goto B2163;
      2176: goto B2176;
      2189: goto B2189;
      2196: goto B2196;
    else D.Trap('invalid continuation') end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (14));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2176;
    D.Invoke(D.Target(5),6);
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(Int64(v3)+16);
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2189;
    D.Invoke(D.Target(5),6);
    Exit;
  B2189:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 2196;
    D.Invoke(D.Target(5),5);
    Exit;
  B2196:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B2203, B2216, B2229, B2236;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2203: goto B2203;
      2216: goto B2216;
      2229: goto B2229;
      2236: goto B2236;
    else D.Trap('invalid continuation') end;
  B2203:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (14));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2216;
    D.Invoke(D.Target(5),6);
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(Int64(v3)+16);
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2229;
    D.Invoke(D.Target(5),6);
    Exit;
  B2229:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 2236;
    D.Invoke(D.Target(5),5);
    Exit;
  B2236:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B2243, B2253, B2259, B2266, B2368, B2386, B2395, B2404, B2412, B2418, B2420, B2421, B2438, B2444, B2446, B2447, B2467, B2473, B2475, B2476, B2484, B2490, B2492, B2493, B2510, B2516, B2518, B2519, B2542, B2548, B2550, B2551;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      2243: goto B2243;
      2253: goto B2253;
      2259: goto B2259;
      2266: goto B2266;
      2368: goto B2368;
      2386: goto B2386;
      2395: goto B2395;
      2404: goto B2404;
      2412: goto B2412;
      2418: goto B2418;
      2420: goto B2420;
      2421: goto B2421;
      2438: goto B2438;
      2444: goto B2444;
      2446: goto B2446;
      2447: goto B2447;
      2467: goto B2467;
      2473: goto B2473;
      2475: goto B2475;
      2476: goto B2476;
      2484: goto B2484;
      2490: goto B2490;
      2492: goto B2492;
      2493: goto B2493;
      2510: goto B2510;
      2516: goto B2516;
      2518: goto B2518;
      2519: goto B2519;
      2542: goto B2542;
      2548: goto B2548;
      2550: goto B2550;
      2551: goto B2551;
    else D.Trap('invalid continuation') end;
  B2243:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(29);
    PC := 2253;
    D.Invoke(D.Target(5),4);
    Exit;
  B2253:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2266); goto B2266 end else begin D.Step(2259); goto B2259 end;
  B2259:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.Words[D.Check(Int64(v9)+0)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (6));
    v14 := LongInt(Int64(v13) + (1));
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) + (8));
    v18 := LongInt(Int64(v17) + (1));
    v19 := -(1);
    D.Words[D.Check(Int64(v18)+0)] := v19;
    D.Words[D.Check(Int64(v17)+0)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v20)+13)] := 2147483520;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v21) + (14));
    v23 := LongInt(Int64(v22) + (1));
    v24 := -(1);
    D.Words[D.Check(Int64(v23)+0)] := v24;
    D.Words[D.Check(Int64(v22)+0)] := 2147483520;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Check(Int64(v25)+16);
    v27 := LongInt(Int64(v26) + (1));
    v28 := -(1);
    D.Words[D.Check(Int64(v27)+0)] := v28;
    D.Words[D.Check(Int64(v26)+0)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v29)+20)] := 2147483520;
    v30 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v30)+19)] := 2147483520;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+7)];
    v33 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(4);
    PC := 2368;
    D.Invoke(D.Target(4),30);
    Exit;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (10));
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(4);
    PC := 2386;
    D.Invoke(D.Target(4),30);
    Exit;
  B2386:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2395;
    D.Invoke(D.Target(4),30);
    Exit;
  B2395:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2404;
    D.Invoke(D.Target(4),30);
    Exit;
  B2404:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2412;
    D.Invoke(D.Target(4),30);
    Exit;
  B2412:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2418); goto B2418 end;
  B2418:
    PC := 2420;
    D.Enter(75,D.Frame^);
    Exit;
  B2420:
    D.ReturnFrame();
    Exit;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 2438;
    D.Invoke(D.Target(5),6);
    Exit;
  B2438:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2447); goto B2447 end else begin D.Step(2444); goto B2444 end;
  B2444:
    PC := 2446;
    D.Enter(74,D.Frame^);
    Exit;
  B2446:
    D.ReturnFrame();
    Exit;
  B2447:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v3)+15)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2467;
    D.Invoke(D.Target(4),34);
    Exit;
  B2467:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2473); goto B2473 end;
  B2473:
    PC := 2475;
    D.Enter(75,D.Frame^);
    Exit;
  B2475:
    D.ReturnFrame();
    Exit;
  B2476:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2484;
    D.Invoke(D.Target(4),30);
    Exit;
  B2484:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2493); goto B2493 end else begin D.Step(2490); goto B2490 end;
  B2490:
    PC := 2492;
    D.Enter(75,D.Frame^);
    Exit;
  B2492:
    D.ReturnFrame();
    Exit;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 2510;
    D.Invoke(D.Target(5),6);
    Exit;
  B2510:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2519); goto B2519 end else begin D.Step(2516); goto B2516 end;
  B2516:
    PC := 2518;
    D.Enter(74,D.Frame^);
    Exit;
  B2518:
    D.ReturnFrame();
    Exit;
  B2519:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := D.Words[D.Check(Int64(v3)+17)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+17)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2542;
    D.Invoke(D.Target(4),34);
    Exit;
  B2542:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2548); goto B2548 end;
  B2548:
    PC := 2550;
    D.Enter(75,D.Frame^);
    Exit;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B2554, B2567, B2580, B2586;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2554: goto B2554;
      2567: goto B2567;
      2580: goto B2580;
      2586: goto B2586;
    else D.Trap('invalid continuation') end;
  B2554:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2567;
    D.Invoke(D.Target(5),6);
    Exit;
  B2567:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2580;
    D.Invoke(D.Target(5),6);
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 2586;
    D.Invoke(D.Target(5),5);
    Exit;
  B2586:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B2593, B2606, B2619, B2625;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2593: goto B2593;
      2606: goto B2606;
      2619: goto B2619;
      2625: goto B2625;
    else D.Trap('invalid continuation') end;
  B2593:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2606;
    D.Invoke(D.Target(5),6);
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2619;
    D.Invoke(D.Target(5),6);
    Exit;
  B2619:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 2625;
    D.Invoke(D.Target(5),5);
    Exit;
  B2625:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B2632, B2642, B2648, B2655, B2696, B2702, B2704, B2705, B2722, B2728, B2730, B2731, B2753, B2759, B2761, B2762, B2770, B2776, B2778, B2779, B2796, B2802, B2804, B2805, B2825, B2831, B2833, B2834;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2632: goto B2632;
      2642: goto B2642;
      2648: goto B2648;
      2655: goto B2655;
      2696: goto B2696;
      2702: goto B2702;
      2704: goto B2704;
      2705: goto B2705;
      2722: goto B2722;
      2728: goto B2728;
      2730: goto B2730;
      2731: goto B2731;
      2753: goto B2753;
      2759: goto B2759;
      2761: goto B2761;
      2762: goto B2762;
      2770: goto B2770;
      2776: goto B2776;
      2778: goto B2778;
      2779: goto B2779;
      2796: goto B2796;
      2802: goto B2802;
      2804: goto B2804;
      2805: goto B2805;
      2825: goto B2825;
      2831: goto B2831;
      2833: goto B2833;
      2834: goto B2834;
    else D.Trap('invalid continuation') end;
  B2632:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 2642;
    D.Invoke(D.Target(5),4);
    Exit;
  B2642:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2655); goto B2655 end else begin D.Step(2648); goto B2648 end;
  B2648:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (5));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.Words[D.Check(Int64(v9)+0)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+7)] := 0;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+8)] := 0;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Check(D.Frame^+7);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(4);
    PC := 2696;
    D.Invoke(D.Target(4),30);
    Exit;
  B2696:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2705); goto B2705 end else begin D.Step(2702); goto B2702 end;
  B2702:
    PC := 2704;
    D.Enter(77,D.Frame^);
    Exit;
  B2704:
    D.ReturnFrame();
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 2722;
    D.Invoke(D.Target(5),6);
    Exit;
  B2722:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2731); goto B2731 end else begin D.Step(2728); goto B2728 end;
  B2728:
    PC := 2730;
    D.Enter(78,D.Frame^);
    Exit;
  B2730:
    D.ReturnFrame();
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) * (3));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v11) * (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 2753;
    D.Invoke(D.Target(4),34);
    Exit;
  B2753:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2762); goto B2762 end else begin D.Step(2759); goto B2759 end;
  B2759:
    PC := 2761;
    D.Enter(77,D.Frame^);
    Exit;
  B2761:
    D.ReturnFrame();
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2770;
    D.Invoke(D.Target(4),30);
    Exit;
  B2770:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2779); goto B2779 end else begin D.Step(2776); goto B2776 end;
  B2776:
    PC := 2778;
    D.Enter(77,D.Frame^);
    Exit;
  B2778:
    D.ReturnFrame();
    Exit;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 2796;
    D.Invoke(D.Target(5),6);
    Exit;
  B2796:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2805); goto B2805 end else begin D.Step(2802); goto B2802 end;
  B2802:
    PC := 2804;
    D.Enter(78,D.Frame^);
    Exit;
  B2804:
    D.ReturnFrame();
    Exit;
  B2805:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(Int64(v3)+10)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2825;
    D.Invoke(D.Target(4),34);
    Exit;
  B2825:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2834); goto B2834 end else begin D.Step(2831); goto B2831 end;
  B2831:
    PC := 2833;
    D.Enter(77,D.Frame^);
    Exit;
  B2833:
    D.ReturnFrame();
    Exit;
  B2834:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B2837, B2851, B2868, B2885, B2902, B2913, B2922, B2934, B2945, B2962, B2979, B2991, B3000, B3012, B3023, B3033, B3042, B3054, B3065, B3082, B3099, B3110, B3119, B3131, B3143, B3155, B3161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2837: goto B2837;
      2851: goto B2851;
      2868: goto B2868;
      2885: goto B2885;
      2902: goto B2902;
      2913: goto B2913;
      2922: goto B2922;
      2934: goto B2934;
      2945: goto B2945;
      2962: goto B2962;
      2979: goto B2979;
      2991: goto B2991;
      3000: goto B3000;
      3012: goto B3012;
      3023: goto B3023;
      3033: goto B3033;
      3042: goto B3042;
      3054: goto B3054;
      3065: goto B3065;
      3082: goto B3082;
      3099: goto B3099;
      3110: goto B3110;
      3119: goto B3119;
      3131: goto B3131;
      3143: goto B3143;
      3155: goto B3155;
      3161: goto B3161;
    else D.Trap('invalid continuation') end;
  B2837:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2922); goto B2922 end else begin D.Step(2851); goto B2851 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 2868;
    D.Invoke(D.Target(5),6);
    Exit;
  B2868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (5));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2885;
    D.Invoke(D.Target(5),6);
    Exit;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (9));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2902;
    D.Invoke(D.Target(5),6);
    Exit;
  B2902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 2913;
    D.Invoke(D.Target(5),5);
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2922); goto B2922 end;
  B2922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2934;
    D.Invoke(D.Target(5),6);
    Exit;
  B2934:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3000); goto B3000 end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (14));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2962;
    D.Invoke(D.Target(5),6);
    Exit;
  B2962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Check(Int64(v7)+16);
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2979;
    D.Invoke(D.Target(5),6);
    Exit;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(29);
    PC := 2991;
    D.Invoke(D.Target(5),5);
    Exit;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2945); goto B2945 end else begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3012;
    D.Invoke(D.Target(5),6);
    Exit;
  B3012:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3042); goto B3042 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 3033;
    D.Enter(81,v8);
    Exit;
  B3033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3023); goto B3023 end else begin D.Step(3042); goto B3042 end;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3054;
    D.Invoke(D.Target(5),6);
    Exit;
  B3054:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3119); goto B3119 end else begin D.Step(3065); goto B3065 end;
  B3065:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 3082;
    D.Invoke(D.Target(5),6);
    Exit;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (9));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3099;
    D.Invoke(D.Target(5),6);
    Exit;
  B3099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 3110;
    D.Invoke(D.Target(5),5);
    Exit;
  B3110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3065); goto B3065 end else begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3131;
    D.Invoke(D.Target(5),6);
    Exit;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3143;
    D.Invoke(D.Target(5),6);
    Exit;
  B3143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+16);
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3155;
    D.Invoke(D.Target(5),6);
    Exit;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 3161;
    D.Invoke(D.Target(5),5);
    Exit;
  B3161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B3162, B3166;
  var v1, v2: LongInt;
  begin
    case PC of
      3162: goto B3162;
      3166: goto B3166;
    else D.Trap('invalid continuation') end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3166;
    D.Enter(81,D.Frame^);
    Exit;
  B3166:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B3167, B3176;
  var v1, v2: LongInt;
  begin
    case PC of
      3167: goto B3167;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B3167:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 3176;
    D.Enter(80,v2);
    Exit;
  B3176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B3177, B3186;
  var v1, v2: LongInt;
  begin
    case PC of
      3177: goto B3177;
      3186: goto B3186;
    else D.Trap('invalid continuation') end;
  B3177:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 3186;
    D.Enter(80,v2);
    Exit;
  B3186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B3187, B3197, B3203, B3210, B3316, B3324, B3330, B3332, B3333, B3350, B3356, B3358, B3359, B3369, B3380, B3384, B3395, B3397, B3398, B3407, B3415, B3421, B3423, B3424, B3441, B3447, B3449, B3450, B3460, B3472, B3476, B3487, B3489, B3490, B3519, B3527, B3533, B3535, B3536, B3553, B3559, B3561, B3562, B3572, B3583, B3587, B3598, B3600, B3601, B3610, B3618, B3624, B3626, B3627, B3644, B3650, B3652, B3653, B3663, B3675, B3679, B3690, B3692, B3693, B3726, B3735, B3741, B3743, B3744, B3753, B3759, B3761, B3762, B3771, B3777, B3779, B3780, B3788, B3794, B3796, B3797, B3814, B3820, B3822, B3823, B3843, B3849, B3851, B3852;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      3187: goto B3187;
      3197: goto B3197;
      3203: goto B3203;
      3210: goto B3210;
      3316: goto B3316;
      3324: goto B3324;
      3330: goto B3330;
      3332: goto B3332;
      3333: goto B3333;
      3350: goto B3350;
      3356: goto B3356;
      3358: goto B3358;
      3359: goto B3359;
      3369: goto B3369;
      3380: goto B3380;
      3384: goto B3384;
      3395: goto B3395;
      3397: goto B3397;
      3398: goto B3398;
      3407: goto B3407;
      3415: goto B3415;
      3421: goto B3421;
      3423: goto B3423;
      3424: goto B3424;
      3441: goto B3441;
      3447: goto B3447;
      3449: goto B3449;
      3450: goto B3450;
      3460: goto B3460;
      3472: goto B3472;
      3476: goto B3476;
      3487: goto B3487;
      3489: goto B3489;
      3490: goto B3490;
      3519: goto B3519;
      3527: goto B3527;
      3533: goto B3533;
      3535: goto B3535;
      3536: goto B3536;
      3553: goto B3553;
      3559: goto B3559;
      3561: goto B3561;
      3562: goto B3562;
      3572: goto B3572;
      3583: goto B3583;
      3587: goto B3587;
      3598: goto B3598;
      3600: goto B3600;
      3601: goto B3601;
      3610: goto B3610;
      3618: goto B3618;
      3624: goto B3624;
      3626: goto B3626;
      3627: goto B3627;
      3644: goto B3644;
      3650: goto B3650;
      3652: goto B3652;
      3653: goto B3653;
      3663: goto B3663;
      3675: goto B3675;
      3679: goto B3679;
      3690: goto B3690;
      3692: goto B3692;
      3693: goto B3693;
      3726: goto B3726;
      3735: goto B3735;
      3741: goto B3741;
      3743: goto B3743;
      3744: goto B3744;
      3753: goto B3753;
      3759: goto B3759;
      3761: goto B3761;
      3762: goto B3762;
      3771: goto B3771;
      3777: goto B3777;
      3779: goto B3779;
      3780: goto B3780;
      3788: goto B3788;
      3794: goto B3794;
      3796: goto B3796;
      3797: goto B3797;
      3814: goto B3814;
      3820: goto B3820;
      3822: goto B3822;
      3823: goto B3823;
      3843: goto B3843;
      3849: goto B3849;
      3851: goto B3851;
      3852: goto B3852;
    else D.Trap('invalid continuation') end;
  B3187:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(29);
    PC := 3197;
    D.Invoke(D.Target(5),4);
    Exit;
  B3197:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3203); goto B3203 end;
  B3203:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B3210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) + (6));
    v15 := LongInt(Int64(v14) + (1));
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    D.Words[D.Check(Int64(v14)+0)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (8));
    v19 := LongInt(Int64(v18) + (1));
    v20 := -(1);
    D.Words[D.Check(Int64(v19)+0)] := v20;
    D.Words[D.Check(Int64(v18)+0)] := 2147483520;
    v21 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v21)+13)] := 2147483520;
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v22)+20)] := 2147483520;
    v23 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v23)+19)] := 2147483520;
    v24 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v24)+18)] := 0;
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := LongInt(Int64(v25) + (14));
    v27 := LongInt(Int64(v26) + (1));
    v28 := -(1);
    D.Words[D.Check(Int64(v27)+0)] := v28;
    D.Words[D.Check(Int64(v26)+0)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := D.Check(Int64(v29)+16);
    v31 := LongInt(Int64(v30) + (1));
    v32 := -(1);
    D.Words[D.Check(Int64(v31)+0)] := v32;
    D.Words[D.Check(Int64(v30)+0)] := 2147483520;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    D.ResultWord(v34);
    PC := 3316;
    D.Enter(59,D.Frame^);
    Exit;
  B3316:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3324;
    D.Invoke(D.Target(4),30);
    Exit;
  B3324:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3333); goto B3333 end else begin D.Step(3330); goto B3330 end;
  B3330:
    PC := 3332;
    D.Enter(82,D.Frame^);
    Exit;
  B3332:
    D.ReturnFrame();
    Exit;
  B3333:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3350;
    D.Invoke(D.Target(5),6);
    Exit;
  B3350:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3359); goto B3359 end else begin D.Step(3356); goto B3356 end;
  B3356:
    PC := 3358;
    D.Enter(83,D.Frame^);
    Exit;
  B3358:
    D.ReturnFrame();
    Exit;
  B3359:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3407); goto B3407 end else begin D.Step(3369); goto B3369 end;
  B3369:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3380;
    D.Enter(79,v9);
    Exit;
  B3380:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3398); goto B3398 end else begin D.Step(3384); goto B3384 end;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3395;
    D.Invoke(D.Target(5),6);
    Exit;
  B3395:
    PC := 3397;
    D.Enter(80,D.Frame^);
    Exit;
  B3397:
    D.ReturnFrame();
    Exit;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3369); goto B3369 end else begin D.Step(3407); goto B3407 end;
  B3407:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3415;
    D.Invoke(D.Target(4),30);
    Exit;
  B3415:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3424); goto B3424 end else begin D.Step(3421); goto B3421 end;
  B3421:
    PC := 3423;
    D.Enter(82,D.Frame^);
    Exit;
  B3423:
    D.ReturnFrame();
    Exit;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3441;
    D.Invoke(D.Target(5),6);
    Exit;
  B3441:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3447); goto B3447 end;
  B3447:
    PC := 3449;
    D.Enter(83,D.Frame^);
    Exit;
  B3449:
    D.ReturnFrame();
    Exit;
  B3450:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3519); goto B3519 end else begin D.Step(3460); goto B3460 end;
  B3460:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3472;
    D.Enter(70,v10);
    Exit;
  B3472:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3490); goto B3490 end else begin D.Step(3476); goto B3476 end;
  B3476:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3487;
    D.Invoke(D.Target(5),6);
    Exit;
  B3487:
    PC := 3489;
    D.Enter(80,D.Frame^);
    Exit;
  B3489:
    D.ReturnFrame();
    Exit;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := v13 and (1073741831);
    D.Words[D.Check(Int64(v6)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(3460); goto B3460 end else begin D.Step(3519); goto B3519 end;
  B3519:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3527;
    D.Invoke(D.Target(4),30);
    Exit;
  B3527:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3536); goto B3536 end else begin D.Step(3533); goto B3533 end;
  B3533:
    PC := 3535;
    D.Enter(82,D.Frame^);
    Exit;
  B3535:
    D.ReturnFrame();
    Exit;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3553;
    D.Invoke(D.Target(5),6);
    Exit;
  B3553:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3562); goto B3562 end else begin D.Step(3559); goto B3559 end;
  B3559:
    PC := 3561;
    D.Enter(83,D.Frame^);
    Exit;
  B3561:
    D.ReturnFrame();
    Exit;
  B3562:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3610); goto B3610 end else begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3583;
    D.Enter(73,v9);
    Exit;
  B3583:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3601); goto B3601 end else begin D.Step(3587); goto B3587 end;
  B3587:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3598;
    D.Invoke(D.Target(5),6);
    Exit;
  B3598:
    PC := 3600;
    D.Enter(80,D.Frame^);
    Exit;
  B3600:
    D.ReturnFrame();
    Exit;
  B3601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3572); goto B3572 end else begin D.Step(3610); goto B3610 end;
  B3610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3618;
    D.Invoke(D.Target(4),30);
    Exit;
  B3618:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3627); goto B3627 end else begin D.Step(3624); goto B3624 end;
  B3624:
    PC := 3626;
    D.Enter(82,D.Frame^);
    Exit;
  B3626:
    D.ReturnFrame();
    Exit;
  B3627:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3644;
    D.Invoke(D.Target(5),6);
    Exit;
  B3644:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3650); goto B3650 end;
  B3650:
    PC := 3652;
    D.Enter(83,D.Frame^);
    Exit;
  B3652:
    D.ReturnFrame();
    Exit;
  B3653:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3726); goto B3726 end else begin D.Step(3663); goto B3663 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3675;
    D.Enter(76,v10);
    Exit;
  B3675:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3693); goto B3693 end else begin D.Step(3679); goto B3679 end;
  B3679:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3690;
    D.Invoke(D.Target(5),6);
    Exit;
  B3690:
    PC := 3692;
    D.Enter(80,D.Frame^);
    Exit;
  B3692:
    D.ReturnFrame();
    Exit;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := v13 and (1073741831);
    v15 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v16 := v14 or (v15);
    D.Words[D.Check(Int64(v6)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3726); goto B3726 end;
  B3726:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3735;
    D.Invoke(D.Target(4),30);
    Exit;
  B3735:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3744); goto B3744 end else begin D.Step(3741); goto B3741 end;
  B3741:
    PC := 3743;
    D.Enter(82,D.Frame^);
    Exit;
  B3743:
    D.ReturnFrame();
    Exit;
  B3744:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3753;
    D.Invoke(D.Target(4),30);
    Exit;
  B3753:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3759); goto B3759 end;
  B3759:
    PC := 3761;
    D.Enter(82,D.Frame^);
    Exit;
  B3761:
    D.ReturnFrame();
    Exit;
  B3762:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3771;
    D.Invoke(D.Target(4),30);
    Exit;
  B3771:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3780); goto B3780 end else begin D.Step(3777); goto B3777 end;
  B3777:
    PC := 3779;
    D.Enter(82,D.Frame^);
    Exit;
  B3779:
    D.ReturnFrame();
    Exit;
  B3780:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3788;
    D.Invoke(D.Target(4),30);
    Exit;
  B3788:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3797); goto B3797 end else begin D.Step(3794); goto B3794 end;
  B3794:
    PC := 3796;
    D.Enter(82,D.Frame^);
    Exit;
  B3796:
    D.ReturnFrame();
    Exit;
  B3797:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 3814;
    D.Invoke(D.Target(5),6);
    Exit;
  B3814:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3823); goto B3823 end else begin D.Step(3820); goto B3820 end;
  B3820:
    PC := 3822;
    D.Enter(83,D.Frame^);
    Exit;
  B3822:
    D.ReturnFrame();
    Exit;
  B3823:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v3)+15)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3843;
    D.Invoke(D.Target(4),34);
    Exit;
  B3843:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3852); goto B3852 end else begin D.Step(3849); goto B3849 end;
  B3849:
    PC := 3851;
    D.Enter(82,D.Frame^);
    Exit;
  B3851:
    D.ReturnFrame();
    Exit;
  B3852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+12)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3860, B3878, B3884, B3891, B3899, B3903, B3908, B3912, B3913, B3919, B3921, B3928;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3860: goto B3860;
      3878: goto B3878;
      3884: goto B3884;
      3891: goto B3891;
      3899: goto B3899;
      3903: goto B3903;
      3908: goto B3908;
      3912: goto B3912;
      3913: goto B3913;
      3919: goto B3919;
      3921: goto B3921;
      3928: goto B3928;
    else D.Trap('invalid continuation') end;
  B3860:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+8;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 3878;
    D.Invoke(D.Target(4),1);
    Exit;
  B3878:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3891); goto B3891 end else begin D.Step(3884); goto B3884 end;
  B3884:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 3899;
    D.Invoke(D.Target(4),28);
    Exit;
  B3899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2147483520);
    PC := 3903;
    D.Enter(79,D.Frame^);
    Exit;
  B3903:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3908;
    D.Invoke(D.Target(4),3);
    Exit;
  B3908:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3913); goto B3913 end else begin D.Step(3912); goto B3912 end;
  B3912:
    D.ReturnFrame();
    Exit;
  B3913:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3928); goto B3928 end else begin D.Step(3919); goto B3919 end;
  B3919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3921;
    D.Enter(3,D.Frame^);
    Exit;
  B3921:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B3928:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B3931, B3947, B3953, B3954, B3976, B3982, B3983, B3992, B3998, B3999, B4010, B4016, B4017, B4033, B4039, B4040, B4051, B4057, B4058, B4078;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3931: goto B3931;
      3947: goto B3947;
      3953: goto B3953;
      3954: goto B3954;
      3976: goto B3976;
      3982: goto B3982;
      3983: goto B3983;
      3992: goto B3992;
      3998: goto B3998;
      3999: goto B3999;
      4010: goto B4010;
      4016: goto B4016;
      4017: goto B4017;
      4033: goto B4033;
      4039: goto B4039;
      4040: goto B4040;
      4051: goto B4051;
      4057: goto B4057;
      4058: goto B4058;
      4078: goto B4078;
    else D.Trap('invalid continuation') end;
  B3931:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 3947;
    D.Invoke(D.Target(4),31);
    Exit;
  B3947:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3954); goto B3954 end else begin D.Step(3953); goto B3953 end;
  B3953:
    D.ReturnFrame();
    Exit;
  B3954:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) * (3));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v11) * (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 3976;
    D.Invoke(D.Target(4),35);
    Exit;
  B3976:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3983); goto B3983 end else begin D.Step(3982); goto B3982 end;
  B3982:
    D.ReturnFrame();
    Exit;
  B3983:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3992;
    D.Invoke(D.Target(4),31);
    Exit;
  B3992:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3999); goto B3999 end else begin D.Step(3998); goto B3998 end;
  B3998:
    D.ReturnFrame();
    Exit;
  B3999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4010;
    D.Invoke(D.Target(4),31);
    Exit;
  B4010:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4017); goto B4017 end else begin D.Step(4016); goto B4016 end;
  B4016:
    D.ReturnFrame();
    Exit;
  B4017:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v3)+6)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 4033;
    D.Invoke(D.Target(4),35);
    Exit;
  B4033:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4040); goto B4040 end else begin D.Step(4039); goto B4039 end;
  B4039:
    D.ReturnFrame();
    Exit;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4051;
    D.Invoke(D.Target(4),31);
    Exit;
  B4051:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4058); goto B4058 end else begin D.Step(4057); goto B4057 end;
  B4057:
    D.ReturnFrame();
    Exit;
  B4058:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(Int64(v3)+10)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4078;
    D.Invoke(D.Target(4),35);
    Exit;
  B4078:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B4079, B4084, B4091, B4094, B4107, B4113, B4123, B4129, B4130, B4139, B4145, B4146, B4155, B4161, B4162, B4171, B4177, B4178, B4189, B4195, B4196, B4216, B4222, B4223, B4235, B4241, B4242, B4265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4079: goto B4079;
      4084: goto B4084;
      4091: goto B4091;
      4094: goto B4094;
      4107: goto B4107;
      4113: goto B4113;
      4123: goto B4123;
      4129: goto B4129;
      4130: goto B4130;
      4139: goto B4139;
      4145: goto B4145;
      4146: goto B4146;
      4155: goto B4155;
      4161: goto B4161;
      4162: goto B4162;
      4171: goto B4171;
      4177: goto B4177;
      4178: goto B4178;
      4189: goto B4189;
      4195: goto B4195;
      4196: goto B4196;
      4216: goto B4216;
      4222: goto B4222;
      4223: goto B4223;
      4235: goto B4235;
      4241: goto B4241;
      4242: goto B4242;
      4265: goto B4265;
    else D.Trap('invalid continuation') end;
  B4079:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(4084); goto B4084 end;
  B4084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(4094); goto B4094 end else begin D.Step(4091); goto B4091 end;
  B4091:
    D.Trap('TRAP 72');
    Exit;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    v10 := Ord(v2 = v9);
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(4113); goto B4113 end else begin D.Step(4107); goto B4107 end;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4084); goto B4084 end;
  B4113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4123;
    D.Invoke(D.Target(4),31);
    Exit;
  B4123:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4130); goto B4130 end else begin D.Step(4129); goto B4129 end;
  B4129:
    D.ReturnFrame();
    Exit;
  B4130:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4139;
    D.Invoke(D.Target(4),31);
    Exit;
  B4139:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4146); goto B4146 end else begin D.Step(4145); goto B4145 end;
  B4145:
    D.ReturnFrame();
    Exit;
  B4146:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4155;
    D.Invoke(D.Target(4),31);
    Exit;
  B4155:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4162); goto B4162 end else begin D.Step(4161); goto B4161 end;
  B4161:
    D.ReturnFrame();
    Exit;
  B4162:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4171;
    D.Invoke(D.Target(4),31);
    Exit;
  B4171:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4178); goto B4178 end else begin D.Step(4177); goto B4177 end;
  B4177:
    D.ReturnFrame();
    Exit;
  B4178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4189;
    D.Invoke(D.Target(4),31);
    Exit;
  B4189:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4196); goto B4196 end else begin D.Step(4195); goto B4195 end;
  B4195:
    D.ReturnFrame();
    Exit;
  B4196:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v3)+15)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4216;
    D.Invoke(D.Target(4),35);
    Exit;
  B4216:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4223); goto B4223 end else begin D.Step(4222); goto B4222 end;
  B4222:
    D.ReturnFrame();
    Exit;
  B4223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4235;
    D.Invoke(D.Target(4),31);
    Exit;
  B4235:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4242); goto B4242 end else begin D.Step(4241); goto B4241 end;
  B4241:
    D.ReturnFrame();
    Exit;
  B4242:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := D.Words[D.Check(Int64(v3)+17)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+17)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4265;
    D.Invoke(D.Target(4),35);
    Exit;
  B4265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B4266, B4282, B4288, B4289, B4311, B4317, B4318, B4329, B4335, B4336, B4356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4266: goto B4266;
      4282: goto B4282;
      4288: goto B4288;
      4289: goto B4289;
      4311: goto B4311;
      4317: goto B4317;
      4318: goto B4318;
      4329: goto B4329;
      4335: goto B4335;
      4336: goto B4336;
      4356: goto B4356;
    else D.Trap('invalid continuation') end;
  B4266:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 4282;
    D.Invoke(D.Target(4),31);
    Exit;
  B4282:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4289); goto B4289 end else begin D.Step(4288); goto B4288 end;
  B4288:
    D.ReturnFrame();
    Exit;
  B4289:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) * (3));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v11) * (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 4311;
    D.Invoke(D.Target(4),35);
    Exit;
  B4311:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4318); goto B4318 end else begin D.Step(4317); goto B4317 end;
  B4317:
    D.ReturnFrame();
    Exit;
  B4318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4329;
    D.Invoke(D.Target(4),31);
    Exit;
  B4329:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4336); goto B4336 end else begin D.Step(4335); goto B4335 end;
  B4335:
    D.ReturnFrame();
    Exit;
  B4336:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(Int64(v3)+10)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4356;
    D.Invoke(D.Target(4),35);
    Exit;
  B4356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B4357, B4373, B4379, B4380, B4390, B4399, B4405, B4406, B4415, B4426, B4432, B4433, B4443, B4452, B4458, B4459, B4468, B4479, B4485, B4486, B4496, B4505, B4511, B4512, B4521, B4532, B4538, B4539, B4549, B4558, B4564, B4565, B4574, B4583, B4589, B4590, B4599, B4605, B4606, B4615, B4621, B4622, B4633, B4639, B4640, B4660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4357: goto B4357;
      4373: goto B4373;
      4379: goto B4379;
      4380: goto B4380;
      4390: goto B4390;
      4399: goto B4399;
      4405: goto B4405;
      4406: goto B4406;
      4415: goto B4415;
      4426: goto B4426;
      4432: goto B4432;
      4433: goto B4433;
      4443: goto B4443;
      4452: goto B4452;
      4458: goto B4458;
      4459: goto B4459;
      4468: goto B4468;
      4479: goto B4479;
      4485: goto B4485;
      4486: goto B4486;
      4496: goto B4496;
      4505: goto B4505;
      4511: goto B4511;
      4512: goto B4512;
      4521: goto B4521;
      4532: goto B4532;
      4538: goto B4538;
      4539: goto B4539;
      4549: goto B4549;
      4558: goto B4558;
      4564: goto B4564;
      4565: goto B4565;
      4574: goto B4574;
      4583: goto B4583;
      4589: goto B4589;
      4590: goto B4590;
      4599: goto B4599;
      4605: goto B4605;
      4606: goto B4606;
      4615: goto B4615;
      4621: goto B4621;
      4622: goto B4622;
      4633: goto B4633;
      4639: goto B4639;
      4640: goto B4640;
      4660: goto B4660;
    else D.Trap('invalid continuation') end;
  B4357:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 4373;
    D.Invoke(D.Target(4),31);
    Exit;
  B4373:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4380); goto B4380 end else begin D.Step(4379); goto B4379 end;
  B4379:
    D.ReturnFrame();
    Exit;
  B4380:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4415); goto B4415 end else begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 4399;
    D.Enter(87,v7);
    Exit;
  B4399:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4406); goto B4406 end else begin D.Step(4405); goto B4405 end;
  B4405:
    D.ReturnFrame();
    Exit;
  B4406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4390); goto B4390 end else begin D.Step(4415); goto B4415 end;
  B4415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4426;
    D.Invoke(D.Target(4),31);
    Exit;
  B4426:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4433); goto B4433 end else begin D.Step(4432); goto B4432 end;
  B4432:
    D.ReturnFrame();
    Exit;
  B4433:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4468); goto B4468 end else begin D.Step(4443); goto B4443 end;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 4452;
    D.Enter(84,v7);
    Exit;
  B4452:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4459); goto B4459 end else begin D.Step(4458); goto B4458 end;
  B4458:
    D.ReturnFrame();
    Exit;
  B4459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4443); goto B4443 end else begin D.Step(4468); goto B4468 end;
  B4468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4479;
    D.Invoke(D.Target(4),31);
    Exit;
  B4479:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4486); goto B4486 end else begin D.Step(4485); goto B4485 end;
  B4485:
    D.ReturnFrame();
    Exit;
  B4486:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4521); goto B4521 end else begin D.Step(4496); goto B4496 end;
  B4496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 4505;
    D.Enter(85,v7);
    Exit;
  B4505:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4512); goto B4512 end else begin D.Step(4511); goto B4511 end;
  B4511:
    D.ReturnFrame();
    Exit;
  B4512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4496); goto B4496 end else begin D.Step(4521); goto B4521 end;
  B4521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4532;
    D.Invoke(D.Target(4),31);
    Exit;
  B4532:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4538); goto B4538 end;
  B4538:
    D.ReturnFrame();
    Exit;
  B4539:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4574); goto B4574 end else begin D.Step(4549); goto B4549 end;
  B4549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 4558;
    D.Enter(86,v7);
    Exit;
  B4558:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4565); goto B4565 end else begin D.Step(4564); goto B4564 end;
  B4564:
    D.ReturnFrame();
    Exit;
  B4565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4549); goto B4549 end else begin D.Step(4574); goto B4574 end;
  B4574:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4583;
    D.Invoke(D.Target(4),31);
    Exit;
  B4583:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4590); goto B4590 end else begin D.Step(4589); goto B4589 end;
  B4589:
    D.ReturnFrame();
    Exit;
  B4590:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4599;
    D.Invoke(D.Target(4),31);
    Exit;
  B4599:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4606); goto B4606 end else begin D.Step(4605); goto B4605 end;
  B4605:
    D.ReturnFrame();
    Exit;
  B4606:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4615;
    D.Invoke(D.Target(4),31);
    Exit;
  B4615:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4622); goto B4622 end else begin D.Step(4621); goto B4621 end;
  B4621:
    D.ReturnFrame();
    Exit;
  B4622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4633;
    D.Invoke(D.Target(4),31);
    Exit;
  B4633:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4640); goto B4640 end else begin D.Step(4639); goto B4639 end;
  B4639:
    D.ReturnFrame();
    Exit;
  B4640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v3)+15)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4660;
    D.Invoke(D.Target(4),35);
    Exit;
  B4660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B4661, B4673, B4679, B4685, B4691, B4702, B4708, B4721, B4723, B4729, B4736, B4744, B4747, B4752, B4758, B4762, B4768, B4779, B4780, B4785, B4791, B4802, B4803;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4661: goto B4661;
      4673: goto B4673;
      4679: goto B4679;
      4685: goto B4685;
      4691: goto B4691;
      4702: goto B4702;
      4708: goto B4708;
      4721: goto B4721;
      4723: goto B4723;
      4729: goto B4729;
      4736: goto B4736;
      4744: goto B4744;
      4747: goto B4747;
      4752: goto B4752;
      4758: goto B4758;
      4762: goto B4762;
      4768: goto B4768;
      4779: goto B4779;
      4780: goto B4780;
      4785: goto B4785;
      4791: goto B4791;
      4802: goto B4802;
      4803: goto B4803;
    else D.Trap('invalid continuation') end;
  B4661:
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
    if v5=0 then begin D.Step(4679); goto B4679 end else begin D.Step(4673); goto B4673 end;
  B4673:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4691); goto B4691 end else begin D.Step(4685); goto B4685 end;
  B4685:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B4691:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 4702;
    D.Invoke(D.Target(4),1);
    Exit;
  B4702:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4723); goto B4723 end else begin D.Step(4708); goto B4708 end;
  B4708:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+10;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4721;
    D.Invoke(D.Target(4),2);
    Exit;
  B4721:
    D.Release(1);
    begin D.Step(4723); goto B4723 end;
  B4723:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4736); goto B4736 end else begin D.Step(4729); goto B4729 end;
  B4729:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B4736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 4744;
    D.Invoke(D.Target(4),28);
    Exit;
  B4744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4747;
    D.Enter(87,D.Frame^);
    Exit;
  B4747:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(4762); goto B4762 end else begin D.Step(4752); goto B4752 end;
  B4752:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 4758;
    D.Invoke(D.Target(4),17);
    Exit;
  B4758:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4762;
    D.Invoke(D.Target(4),20);
    Exit;
  B4762:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4780); goto B4780 end else begin D.Step(4768); goto B4768 end;
  B4768:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 4779;
    D.Invoke(D.Target(4),4);
    Exit;
  B4779:
    D.ReturnFrame();
    Exit;
  B4780:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 4785;
    D.Invoke(D.Target(4),3);
    Exit;
  B4785:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4803); goto B4803 end else begin D.Step(4791); goto B4791 end;
  B4791:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 4802;
    D.Invoke(D.Target(4),4);
    Exit;
  B4802:
    D.ReturnFrame();
    Exit;
  B4803:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+12)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B4810, B4820, B4826, B4831, B4841, B4847, B4860, B4866, B4876, B4886, B4897, B4903, B4912, B4918, B4924, B4931, B4999, B5005, B5017, B5018, B5030, B5042, B5048, B5065, B5071, B5074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      4810: goto B4810;
      4820: goto B4820;
      4826: goto B4826;
      4831: goto B4831;
      4841: goto B4841;
      4847: goto B4847;
      4860: goto B4860;
      4866: goto B4866;
      4876: goto B4876;
      4886: goto B4886;
      4897: goto B4897;
      4903: goto B4903;
      4912: goto B4912;
      4918: goto B4918;
      4924: goto B4924;
      4931: goto B4931;
      4999: goto B4999;
      5005: goto B5005;
      5017: goto B5017;
      5018: goto B5018;
      5030: goto B5030;
      5042: goto B5042;
      5048: goto B5048;
      5065: goto B5065;
      5071: goto B5071;
      5074: goto B5074;
    else D.Trap('invalid continuation') end;
  B4810:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4826); goto B4826 end else begin D.Step(4820); goto B4820 end;
  B4820:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B4826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4831;
    D.Invoke(D.Target(3),1);
    Exit;
  B4831:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 > 256);
    if v3=0 then begin D.Step(4847); goto B4847 end else begin D.Step(4841); goto B4841 end;
  B4841:
    D.Words[D.Global(3)] := 131;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B4847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (7);
    v3 := v2 or (1073741824);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=0 then begin D.Step(4866); goto B4866 end else begin D.Step(4860); goto B4860 end;
  B4860:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4876); goto B4876 end;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 or (v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(4876); goto B4876 end;
  B4876:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4912); goto B4912 end else begin D.Step(4886); goto B4886 end;
  B4886:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v5)+9)];
    D.CompareText(v6,v7,v8,v9);
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(4903); goto B4903 end else begin D.Step(4897); goto B4897 end;
  B4897:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B4903:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 4918;
    D.Invoke(D.Target(5),4);
    Exit;
  B4918:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4931); goto B4931 end else begin D.Step(4924); goto B4924 end;
  B4924:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B4931:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := LongInt(Int64(v10) + (5));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v14)+7)] := 0;
    v15 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v15)+8)] := 0;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v16) + (9));
    v18 := LongInt(Int64(v17) + (1));
    v19 := -(1);
    D.Words[D.Check(Int64(v18)+0)] := v19;
    D.Words[D.Check(Int64(v17)+0)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^-1)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v21) + (9));
    v23 := LongInt(Int64(v22) + (1));
    v24 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(1);
    PC := 4999;
    D.Invoke(D.Target(5),6);
    Exit;
  B4999:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5018); goto B5018 end else begin D.Step(5005); goto B5005 end;
  B5005:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 5017;
    D.Invoke(D.Target(5),5);
    Exit;
  B5017:
    D.ReturnFrame();
    Exit;
  B5018:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v2)+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5030;
    D.Invoke(D.Target(3),3);
    Exit;
  B5030:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 5042;
    D.Invoke(D.Target(5),6);
    Exit;
  B5042:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5074); goto B5074 end else begin D.Step(5048); goto B5048 end;
  B5048:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5065;
    D.Invoke(D.Target(5),6);
    Exit;
  B5065:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 5071;
    D.Invoke(D.Target(5),5);
    Exit;
  B5071:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B5074:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+(v3))] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+4)] := v11;
    D.Words[D.Global(2)] := 1;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := -(2);
    D.Words[D.Check(Int64(v12)+12)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B5095, B5117, B5130, B5141, B5143, B5149, B5159, B5167, B5173, B5179, B5181, B5191, B5204, B5210, B5224, B5237, B5253, B5259, B5268, B5273, B5284, B5299, B5303, B5306, B5315, B5325, B5340, B5360, B5386, B5414, B5458, B5468, B5477, B5486, B5495, B5507, B5519, B5534, B5553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      5095: goto B5095;
      5117: goto B5117;
      5130: goto B5130;
      5141: goto B5141;
      5143: goto B5143;
      5149: goto B5149;
      5159: goto B5159;
      5167: goto B5167;
      5173: goto B5173;
      5179: goto B5179;
      5181: goto B5181;
      5191: goto B5191;
      5204: goto B5204;
      5210: goto B5210;
      5224: goto B5224;
      5237: goto B5237;
      5253: goto B5253;
      5259: goto B5259;
      5268: goto B5268;
      5273: goto B5273;
      5284: goto B5284;
      5299: goto B5299;
      5303: goto B5303;
      5306: goto B5306;
      5315: goto B5315;
      5325: goto B5325;
      5340: goto B5340;
      5360: goto B5360;
      5386: goto B5386;
      5414: goto B5414;
      5458: goto B5458;
      5468: goto B5468;
      5477: goto B5477;
      5486: goto B5486;
      5495: goto B5495;
      5507: goto B5507;
      5519: goto B5519;
      5534: goto B5534;
      5553: goto B5553;
    else D.Trap('invalid continuation') end;
  B5095:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(0))];
    v11 := Ord(v3 = v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(5141); goto B5141 end end else begin D.Step(5117); goto B5117 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Check(v6);
    if (1<0) or (1>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(1))];
    v10 := Ord(v2 = v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(5141); goto B5141 end end else begin D.Step(5130); goto B5130 end;
  B5130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(0))];
    v10 := Ord(v2 = v9);
    D.ResultWord(v10);
    begin D.Step(5141); goto B5141 end;
  B5141:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5149); goto B5149 end else begin D.Step(5143); goto B5143 end;
  B5143:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B5149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and (v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5167); goto B5167 end else begin D.Step(5159); goto B5159 end;
  B5159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(5173); goto B5173 end;
  B5167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(5173); goto B5173 end;
  B5173:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5181); goto B5181 end else begin D.Step(5179); goto B5179 end;
  B5179:
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    begin D.Step(5181); goto B5181 end;
  B5181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and (v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5210); goto B5210 end else begin D.Step(5191); goto B5191 end;
  B5191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(5268); goto B5268 end else begin D.Step(5204); goto B5204 end;
  B5204:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B5210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (8));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v8 <> 2147483520);
    if v9=0 then begin D.Step(5268); goto B5268 end else begin D.Step(5224); goto B5224 end;
  B5224:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(5268); goto B5268 end else begin D.Step(5237); goto B5237 end;
  B5237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v3 = v13);
    if v14=0 then begin D.Step(5259); goto B5259 end else begin D.Step(5253); goto B5253 end;
  B5253:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B5259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5237); goto B5237 end else begin D.Step(5268); goto B5268 end;
  B5268:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5495); goto B5495 end else begin D.Step(5273); goto B5273 end;
  B5273:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5315); goto B5315 end else begin D.Step(5284); goto B5284 end;
  B5284:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*3);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 5299;
    D.Enter(88,D.Frame^);
    Exit;
  B5299:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5303); goto B5303 end;
  B5303:
    D.Trap('TRAP 72');
    Exit;
  B5306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5284); goto B5284 end else begin D.Step(5315); goto B5315 end;
  B5315:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5495); goto B5495 end else begin D.Step(5325); goto B5325 end;
  B5325:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(5486); goto B5486 end else begin D.Step(5340); goto B5340 end;
  B5340:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+15)] := v12;
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(5477); goto B5477 end else begin D.Step(5360); goto B5360 end;
  B5360:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(D.Frame^+16)] := v17;
    v18 := Ord(v17 >= 0);
    if v18=0 then begin D.Step(5468); goto B5468 end else begin D.Step(5386); goto B5386 end;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(Int64(v19)+(v17))];
    v21 := D.Words[D.Global(6)];
    v22 := v20 and (v21);
    D.Words[D.Check(D.Frame^+9)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := Ord(v22 = v24);
    if v25=0 then begin D.Step(5458); goto B5458 end else begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Check(v20);
    if (v21<0) or (v21>D.Words[D.Check(v22+1)]) then D.Trap('dynamic array range');
    v23 := D.Words[v22];
    v24 := LongInt(Int64(v21) + (v21));
    v25 := LongInt(Int64(v23) + (v24));
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Check(v25);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := LongInt(Int64(v26) + (v26));
    v30 := LongInt(Int64(v28) + (v29));
    v31 := D.Words[D.Check(D.Frame^+7)];
    v32 := D.Check(v30);
    if (v31<0) or (v31>D.Words[D.Check(v32+1)]) then D.Trap('dynamic array range');
    v33 := D.Words[v32];
    v34 := LongInt(Int64(v31) + (v31));
    v35 := LongInt(Int64(v33) + (v34));
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := D.Check(v35);
    if (v36<0) or (v36>D.Words[D.Check(v37+1)]) then D.Trap('dynamic array range');
    v38 := D.Words[v37];
    v39 := D.Words[D.Check(Int64(v38)+(v36))];
    v40 := D.Words[D.Global(6)];
    v41 := v39 and not (v40);
    v42 := D.Words[D.Check(D.Frame^+4)];
    v43 := D.Words[D.Check(Int64(v42)+0)];
    v44 := D.Words[D.Check(Int64(v43)+4)];
    v45 := LongInt(Int64(v41) + (v44));
    D.Words[D.Check(Int64(v19)+(v17))] := v45;
    begin D.Step(5458); goto B5458 end;
  B5458:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5386); goto B5386 end else begin D.Step(5468); goto B5468 end;
  B5468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5360); goto B5360 end else begin D.Step(5477); goto B5477 end;
  B5477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5340); goto B5340 end else begin D.Step(5486); goto B5486 end;
  B5486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5325); goto B5325 end else begin D.Step(5495); goto B5495 end;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 5507;
    D.Invoke(D.Target(5),6);
    Exit;
  B5507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5519;
    D.Invoke(D.Target(5),6);
    Exit;
  B5519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := -(2);
    D.Words[D.Check(Int64(v3)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(11);
    PC := 5534;
    D.Invoke(D.Target(5),5);
    Exit;
  B5534:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v4)+(v2))] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(4);
    PC := 5553;
    D.Invoke(D.Target(5),6);
    Exit;
  B5553:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5562, B5571, B5577;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5562: goto B5562;
      5571: goto B5571;
      5577: goto B5577;
    else D.Trap('invalid continuation') end;
  B5562:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5577); goto B5577 end else begin D.Step(5571); goto B5571 end;
  B5571:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5584, B5593, B5599;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5584: goto B5584;
      5593: goto B5593;
      5599: goto B5599;
    else D.Trap('invalid continuation') end;
  B5584:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5599); goto B5599 end else begin D.Step(5593); goto B5593 end;
  B5593:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5606, B5615, B5621;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5606: goto B5606;
      5615: goto B5615;
      5621: goto B5621;
    else D.Trap('invalid continuation') end;
  B5606:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5621); goto B5621 end else begin D.Step(5615); goto B5615 end;
  B5615:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5627, B5636, B5642;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5627: goto B5627;
      5636: goto B5636;
      5642: goto B5642;
    else D.Trap('invalid continuation') end;
  B5627:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5642); goto B5642 end else begin D.Step(5636); goto B5636 end;
  B5636:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B5648, B5658, B5664, B5675, B5686, B5695, B5697, B5703, B5708, B5718, B5724, B5733, B5744, B5758, B5769, B5775, B5784, B5786, B5797, B5811, B5822, B5828, B5837, B5848, B5854, B5861, B5871;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5648: goto B5648;
      5658: goto B5658;
      5664: goto B5664;
      5675: goto B5675;
      5686: goto B5686;
      5695: goto B5695;
      5697: goto B5697;
      5703: goto B5703;
      5708: goto B5708;
      5718: goto B5718;
      5724: goto B5724;
      5733: goto B5733;
      5744: goto B5744;
      5758: goto B5758;
      5769: goto B5769;
      5775: goto B5775;
      5784: goto B5784;
      5786: goto B5786;
      5797: goto B5797;
      5811: goto B5811;
      5822: goto B5822;
      5828: goto B5828;
      5837: goto B5837;
      5848: goto B5848;
      5854: goto B5854;
      5861: goto B5861;
      5871: goto B5871;
    else D.Trap('invalid continuation') end;
  B5648:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5664); goto B5664 end else begin D.Step(5658); goto B5658 end;
  B5658:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    v7 := Ord(v1 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5695); goto B5695 end end else begin D.Step(5675); goto B5675 end;
  B5675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    if (1<0) or (1>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(1))];
    v7 := Ord(v1 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5695); goto B5695 end end else begin D.Step(5686); goto B5686 end;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    v7 := Ord(v1 = v6);
    D.ResultWord(v7);
    begin D.Step(5695); goto B5695 end;
  B5695:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5703); goto B5703 end else begin D.Step(5697); goto B5697 end;
  B5697:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B5703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5708;
    D.Invoke(D.Target(3),1);
    Exit;
  B5708:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 > 256);
    if v3=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5718); goto B5718 end;
  B5718:
    D.Words[D.Global(3)] := 131;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B5724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5786); goto B5786 end else begin D.Step(5733); goto B5733 end;
  B5733:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5837); goto B5837 end else begin D.Step(5744); goto B5744 end;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+9)];
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5758); goto B5758 end;
  B5758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5769); goto B5769 end;
  B5769:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B5775:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5744); goto B5744 end else begin D.Step(5784); goto B5784 end;
  B5784:
    begin D.Step(5837); goto B5837 end;
  B5786:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5837); goto B5837 end else begin D.Step(5797); goto B5797 end;
  B5797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+9)];
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(5828); goto B5828 end else begin D.Step(5811); goto B5811 end;
  B5811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(5828); goto B5828 end else begin D.Step(5822); goto B5822 end;
  B5822:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B5828:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5797); goto B5797 end else begin D.Step(5837); goto B5837 end;
  B5837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 5848;
    D.Invoke(D.Target(5),6);
    Exit;
  B5848:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5861); goto B5861 end else begin D.Step(5854); goto B5854 end;
  B5854:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B5861:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v1)+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5871;
    D.Invoke(D.Target(3),3);
    Exit;
  B5871:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(2);
    D.Words[D.Check(Int64(v2)+12)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B5879, B5888, B5894, B5905, B5916, B5925, B5927, B5933;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5879: goto B5879;
      5888: goto B5888;
      5894: goto B5894;
      5905: goto B5905;
      5916: goto B5916;
      5925: goto B5925;
      5927: goto B5927;
      5933: goto B5933;
    else D.Trap('invalid continuation') end;
  B5879:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(5894); goto B5894 end else begin D.Step(5888); goto B5888 end;
  B5888:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    v7 := Ord(v1 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5925); goto B5925 end end else begin D.Step(5905); goto B5905 end;
  B5905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    if (1<0) or (1>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(1))];
    v7 := Ord(v1 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5925); goto B5925 end end else begin D.Step(5916); goto B5916 end;
  B5916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    v7 := Ord(v1 = v6);
    D.ResultWord(v7);
    begin D.Step(5925); goto B5925 end;
  B5925:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5933); goto B5933 end else begin D.Step(5927); goto B5927 end;
  B5927:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B5933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (-1073741824);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (7);
    v6 := v3 or (v5);
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Global(2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := -(2);
    D.Words[D.Check(Int64(v8)+12)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B5955, B5965, B5971, B5979, B5983, B5989, B5999;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5955: goto B5955;
      5965: goto B5965;
      5971: goto B5971;
      5979: goto B5979;
      5983: goto B5983;
      5989: goto B5989;
      5999: goto B5999;
    else D.Trap('invalid continuation') end;
  B5955:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5971); goto B5971 end else begin D.Step(5965); goto B5965 end;
  B5965:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B5971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5979;
    D.Invoke(D.Target(3),1);
    Exit;
  B5979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(5989); goto B5989 end else begin D.Step(5983); goto B5983 end;
  B5983:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B5989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(Int64(v3)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5999;
    D.Invoke(D.Target(3),3);
    Exit;
  B5999:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B6002, B6011, B6017;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6002: goto B6002;
      6011: goto B6011;
      6017: goto B6017;
    else D.Trap('invalid continuation') end;
  B6002:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6017); goto B6017 end else begin D.Step(6011); goto B6011 end;
  B6011:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B6017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (7);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B6026, B6034, B6040, B6046, B6052, B6062, B6079, B6082, B6091;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      6026: goto B6026;
      6034: goto B6034;
      6040: goto B6040;
      6046: goto B6046;
      6052: goto B6052;
      6062: goto B6062;
      6079: goto B6079;
      6082: goto B6082;
      6091: goto B6091;
    else D.Trap('invalid continuation') end;
  B6026:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6040); goto B6040 end else begin D.Step(6034); goto B6034 end;
  B6034:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B6040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6052); goto B6052 end else begin D.Step(6046); goto B6046 end;
  B6046:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B6052:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(6091); goto B6091 end else begin D.Step(6062); goto B6062 end;
  B6062:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v9)+9)];
    D.CompareText(v10,v11,v12,v13);
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(6082); goto B6082 end else begin D.Step(6079); goto B6079 end;
  B6079:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B6082:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6062); goto B6062 end else begin D.Step(6091); goto B6091 end;
  B6091:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B6100, B6109, B6115, B6121, B6127;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6100: goto B6100;
      6109: goto B6109;
      6115: goto B6115;
      6121: goto B6121;
      6127: goto B6127;
    else D.Trap('invalid continuation') end;
  B6100:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6115); goto B6115 end else begin D.Step(6109); goto B6109 end;
  B6109:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B6115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6127); goto B6127 end else begin D.Step(6121); goto B6121 end;
  B6121:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B6127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B6138, B6146, B6150, B6152, B6158, B6165, B6171, B6176, B6184, B6194, B6199, B6201, B6207, B6217, B6230, B6236, B6245, B6252, B6258, B6265, B6386, B6392, B6403, B6406, B6416, B6427, B6433, B6448, B6455, B6458, B6470, B6484, B6490, B6505, B6516, B6523, B6526, B6576, B6582, B6598, B6609, B6620, B6627, B6630, B6643, B6674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      6138: goto B6138;
      6146: goto B6146;
      6150: goto B6150;
      6152: goto B6152;
      6158: goto B6158;
      6165: goto B6165;
      6171: goto B6171;
      6176: goto B6176;
      6184: goto B6184;
      6194: goto B6194;
      6199: goto B6199;
      6201: goto B6201;
      6207: goto B6207;
      6217: goto B6217;
      6230: goto B6230;
      6236: goto B6236;
      6245: goto B6245;
      6252: goto B6252;
      6258: goto B6258;
      6265: goto B6265;
      6386: goto B6386;
      6392: goto B6392;
      6403: goto B6403;
      6406: goto B6406;
      6416: goto B6416;
      6427: goto B6427;
      6433: goto B6433;
      6448: goto B6448;
      6455: goto B6455;
      6458: goto B6458;
      6470: goto B6470;
      6484: goto B6484;
      6490: goto B6490;
      6505: goto B6505;
      6516: goto B6516;
      6523: goto B6523;
      6526: goto B6526;
      6576: goto B6576;
      6582: goto B6582;
      6598: goto B6598;
      6609: goto B6609;
      6620: goto B6620;
      6627: goto B6627;
      6630: goto B6630;
      6643: goto B6643;
      6674: goto B6674;
    else D.Trap('invalid continuation') end;
  B6138:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6150); goto B6150 end end else begin D.Step(6146); goto B6146 end;
  B6146:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(6150); goto B6150 end;
  B6150:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6158); goto B6158 end else begin D.Step(6152); goto B6152 end;
  B6152:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B6158:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6171); goto B6171 end else begin D.Step(6165); goto B6165 end;
  B6165:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 139;
    D.ReturnFrame();
    Exit;
  B6171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6176;
    D.Invoke(D.Target(3),1);
    Exit;
  B6176:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6184;
    D.Invoke(D.Target(3),1);
    Exit;
  B6184:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 > 256);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6199); goto B6199 end end else begin D.Step(6194); goto B6194 end;
  B6194:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 256);
    D.ResultWord(v2);
    begin D.Step(6199); goto B6199 end;
  B6199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6207); goto B6207 end else begin D.Step(6201); goto B6201 end;
  B6201:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B6207:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6245); goto B6245 end else begin D.Step(6217); goto B6217 end;
  B6217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v6)+14)];
    D.CompareText(v7,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(6236); goto B6236 end else begin D.Step(6230); goto B6230 end;
  B6230:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B6236:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6217); goto B6217 end else begin D.Step(6245); goto B6245 end;
  B6245:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 6252;
    D.Invoke(D.Target(5),4);
    Exit;
  B6252:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6265); goto B6265 end else begin D.Step(6258); goto B6258 end;
  B6258:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B6265:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v14) + (6));
    v16 := LongInt(Int64(v15) + (1));
    v17 := -(1);
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := LongInt(Int64(v18) + (8));
    v20 := LongInt(Int64(v19) + (1));
    v21 := -(1);
    D.Words[D.Check(Int64(v20)+0)] := v21;
    D.Words[D.Check(Int64(v19)+0)] := 2147483520;
    v22 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v22)+10)] := 0;
    v23 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v23)+11)] := 0;
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := -(1);
    D.Words[D.Check(Int64(v24)+12)] := v25;
    v26 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v26)+18)] := 0;
    v27 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v27)+13)] := 2147483520;
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := LongInt(Int64(v28) + (14));
    v30 := LongInt(Int64(v29) + (1));
    v31 := -(1);
    D.Words[D.Check(Int64(v30)+0)] := v31;
    D.Words[D.Check(Int64(v29)+0)] := 2147483520;
    v32 := D.Words[D.Check(D.Frame^+13)];
    v33 := D.Check(Int64(v32)+16);
    v34 := LongInt(Int64(v33) + (1));
    v35 := -(1);
    D.Words[D.Check(Int64(v34)+0)] := v35;
    D.Words[D.Check(Int64(v33)+0)] := 2147483520;
    v36 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v36)+20)] := 2147483520;
    v37 := D.Words[D.Check(D.Frame^+13)];
    v38 := LongInt(Int64(v37) + (14));
    v39 := LongInt(Int64(v38) + (1));
    v40 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(v40);
    D.ResultWord(1);
    PC := 6386;
    D.Invoke(D.Target(5),6);
    Exit;
  B6386:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6406); goto B6406 end else begin D.Step(6392); goto B6392 end;
  B6392:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v2);
    D.ResultWord(29);
    PC := 6403;
    D.Invoke(D.Target(5),5);
    Exit;
  B6403:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B6406:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v1)+15)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6416;
    D.Invoke(D.Target(3),3);
    Exit;
  B6416:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 6427;
    D.Invoke(D.Target(5),6);
    Exit;
  B6427:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6458); goto B6458 end else begin D.Step(6433); goto B6433 end;
  B6433:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6448;
    D.Invoke(D.Target(5),6);
    Exit;
  B6448:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 6455;
    D.Invoke(D.Target(5),5);
    Exit;
  B6455:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B6458:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v1)+17)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6470;
    D.Invoke(D.Target(3),3);
    Exit;
  B6470:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 6484;
    D.Invoke(D.Target(5),6);
    Exit;
  B6484:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6526); goto B6526 end else begin D.Step(6490); goto B6490 end;
  B6490:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(Int64(v2)+16);
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6505;
    D.Invoke(D.Target(5),6);
    Exit;
  B6505:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6516;
    D.Invoke(D.Target(5),6);
    Exit;
  B6516:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 6523;
    D.Invoke(D.Target(5),5);
    Exit;
  B6523:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B6526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+(v4))] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.Check(v10);
    if (1<0) or (1>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Words[D.Check(Int64(v12)+(1))];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(Int64(v16) + (2));
    v18 := D.Check(v17);
    if (1<0) or (1>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(Int64(v19)+(1))];
    v21 := LongInt(Int64(v20) + (5));
    v22 := LongInt(Int64(v21) + (1));
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := LongInt(Int64(v23) + (2));
    v25 := D.Check(v24);
    if (1<0) or (1>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := D.Words[D.Check(Int64(v26)+(1))];
    v28 := D.Words[D.Check(Int64(v27)+6)];
    v29 := D.Words[D.Check(D.Frame^-2)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := D.Words[D.Check(Int64(v31)+9)];
    v33 := LongInt(Int64(v28) + (v32));
    v34 := LongInt(Int64(v33) + (1));
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v34);
    D.ResultWord(4);
    PC := 6576;
    D.Invoke(D.Target(5),6);
    Exit;
  B6576:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6630); goto B6630 end else begin D.Step(6582); goto B6582 end;
  B6582:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 6598;
    D.Invoke(D.Target(5),6);
    Exit;
  B6598:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6609;
    D.Invoke(D.Target(5),6);
    Exit;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6620;
    D.Invoke(D.Target(5),6);
    Exit;
  B6620:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 6627;
    D.Invoke(D.Target(5),5);
    Exit;
  B6627:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B6630:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(6674); goto B6674 end else begin D.Step(6643); goto B6643 end;
  B6643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    if (1<0) or (1>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(1))];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(RolDWord(Cardinal(v11),16 and 31));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(Int64(v9)+(v7))] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+9)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(6643); goto B6643 end else begin D.Step(6674); goto B6674 end;
  B6674:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+12)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B6681, B6690, B6703, B6713, B6723, B6748, B6752, B6761, B6770;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      6681: goto B6681;
      6690: goto B6690;
      6703: goto B6703;
      6713: goto B6713;
      6723: goto B6723;
      6748: goto B6748;
      6752: goto B6752;
      6761: goto B6761;
      6770: goto B6770;
    else D.Trap('invalid continuation') end;
  B6681:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(6690); goto B6690 end;
  B6690:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v6 <> v8);
    if v9=0 then begin D.Step(6761); goto B6761 end else begin D.Step(6703); goto B6703 end;
  B6703:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6761); goto B6761 end else begin D.Step(6713); goto B6713 end;
  B6713:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(6752); goto B6752 end else begin D.Step(6723); goto B6723 end;
  B6723:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Check(v7);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.Words[D.Check(Int64(v5)+(v3))] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v13) + (5));
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(4);
    PC := 6748;
    D.Invoke(D.Target(5),6);
    Exit;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6752:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6713); goto B6713 end else begin D.Step(6761); goto B6761 end;
  B6761:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6690); goto B6690 end else begin D.Step(6770); goto B6770 end;
  B6770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B6771, B6782, B6788, B6795, B6801, B6808, B6814, B6826, B6839, B6851, B6866, B6875, B6896, B6913, B6937, B6958, B6967, B6978, B6994, B7012, B7024, B7030, B7033, B7042, B7045;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      6771: goto B6771;
      6782: goto B6782;
      6788: goto B6788;
      6795: goto B6795;
      6801: goto B6801;
      6808: goto B6808;
      6814: goto B6814;
      6826: goto B6826;
      6839: goto B6839;
      6851: goto B6851;
      6866: goto B6866;
      6875: goto B6875;
      6896: goto B6896;
      6913: goto B6913;
      6937: goto B6937;
      6958: goto B6958;
      6967: goto B6967;
      6978: goto B6978;
      6994: goto B6994;
      7012: goto B7012;
      7024: goto B7024;
      7030: goto B7030;
      7033: goto B7033;
      7042: goto B7042;
      7045: goto B7045;
    else D.Trap('invalid continuation') end;
  B6771:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6788); goto B6788 end else begin D.Step(6782); goto B6782 end;
  B6782:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B6788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6801); goto B6801 end else begin D.Step(6795); goto B6795 end;
  B6795:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B6801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6814); goto B6814 end else begin D.Step(6808); goto B6808 end;
  B6808:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B6814:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(7042); goto B7042 end else begin D.Step(6826); goto B6826 end;
  B6826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 = v10);
    if v11=0 then begin D.Step(7033); goto B7033 end else begin D.Step(6839); goto B6839 end;
  B6839:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(6875); goto B6875 end else begin D.Step(6851); goto B6851 end;
  B6851:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(RolDWord(Cardinal(v4),16 and 31));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6866;
    D.Enter(89,D.Frame^);
    Exit;
  B6866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6851); goto B6851 end else begin D.Step(6875); goto B6875 end;
  B6875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Check(v11);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := D.Words[D.Check(Int64(v17)+(v15))];
    D.Words[D.Check(Int64(v7)+(v5))] := v18;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6896); goto B6896 end;
  B6896:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(6967); goto B6967 end else begin D.Step(6913); goto B6913 end;
  B6913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Words[D.Check(Int64(v12)+(v10))];
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Global(6)];
    v15 := v13 and not (v14);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := Ord(v15 = v19);
    if v20=0 then begin D.Step(6958); goto B6958 end else begin D.Step(6937); goto B6937 end;
  B6937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(6)];
    v15 := v13 and (v14);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(RolDWord(Cardinal(v16),16 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(Int64(v12)+(v10))] := v18;
    begin D.Step(6958); goto B6958 end;
  B6958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6913); goto B6913 end else begin D.Step(6967); goto B6967 end;
  B6967:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v2 > v6);
    if v7=0 then begin D.Step(6896); goto B6896 end else begin D.Step(6978); goto B6978 end;
  B6978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 6994;
    D.Invoke(D.Target(5),6);
    Exit;
  B6994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := -(2);
    D.Words[D.Check(Int64(v3)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(Int64(v6)+16);
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7012;
    D.Invoke(D.Target(5),6);
    Exit;
  B7012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7024;
    D.Invoke(D.Target(5),6);
    Exit;
  B7024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 7030;
    D.Invoke(D.Target(5),5);
    Exit;
  B7030:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B7033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6826); goto B6826 end else begin D.Step(7042); goto B7042 end;
  B7042:
    D.Trap('TRAP 72');
    Exit;
  B7045:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B7046, B7064, B7070, B7076, B7082, B7088, B7094, B7099, B7107, B7117, B7122, B7124, B7130, B7142, B7156, B7162, B7172, B7181, B7187, B7194, B7203, B7209, B7224, B7225, B7232, B7239, B7250, B7261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7046: goto B7046;
      7064: goto B7064;
      7070: goto B7070;
      7076: goto B7076;
      7082: goto B7082;
      7088: goto B7088;
      7094: goto B7094;
      7099: goto B7099;
      7107: goto B7107;
      7117: goto B7117;
      7122: goto B7122;
      7124: goto B7124;
      7130: goto B7130;
      7142: goto B7142;
      7156: goto B7156;
      7162: goto B7162;
      7172: goto B7172;
      7181: goto B7181;
      7187: goto B7187;
      7194: goto B7194;
      7203: goto B7203;
      7209: goto B7209;
      7224: goto B7224;
      7225: goto B7225;
      7232: goto B7232;
      7239: goto B7239;
      7250: goto B7250;
      7261: goto B7261;
    else D.Trap('invalid continuation') end;
  B7046:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7070); goto B7070 end else begin D.Step(7064); goto B7064 end;
  B7064:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B7070:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7082); goto B7082 end else begin D.Step(7076); goto B7076 end;
  B7076:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7094); goto B7094 end else begin D.Step(7088); goto B7088 end;
  B7088:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7099;
    D.Invoke(D.Target(3),1);
    Exit;
  B7099:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7107;
    D.Invoke(D.Target(3),1);
    Exit;
  B7107:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v3 > 256);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7122); goto B7122 end end else begin D.Step(7117); goto B7117 end;
  B7117:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 256);
    D.ResultWord(v2);
    begin D.Step(7122); goto B7122 end;
  B7122:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7130); goto B7130 end else begin D.Step(7124); goto B7124 end;
  B7124:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B7130:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(7172); goto B7172 end else begin D.Step(7142); goto B7142 end;
  B7142:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v7)+14)];
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(7162); goto B7162 end else begin D.Step(7156); goto B7156 end;
  B7156:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B7162:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7142); goto B7142 end else begin D.Step(7172); goto B7172 end;
  B7172:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 7181;
    D.Invoke(D.Target(5),6);
    Exit;
  B7181:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7194); goto B7194 end else begin D.Step(7187); goto B7187 end;
  B7187:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B7194:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 7203;
    D.Invoke(D.Target(5),6);
    Exit;
  B7203:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7225); goto B7225 end else begin D.Step(7209); goto B7209 end;
  B7209:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7224;
    D.Invoke(D.Target(5),6);
    Exit;
  B7224:
    D.ReturnFrame();
    Exit;
  B7225:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7232;
    D.Invoke(D.Target(3),3);
    Exit;
  B7232:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7239;
    D.Invoke(D.Target(3),3);
    Exit;
  B7239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7250;
    D.Invoke(D.Target(5),6);
    Exit;
  B7250:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7261;
    D.Invoke(D.Target(5),6);
    Exit;
  B7261:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Check(D.Frame^+9);
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Check(D.Frame^+11);
    D.ForwardWords(v5,v6,2);
    D.Words[D.Global(2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := -(2);
    D.Words[D.Check(Int64(v8)+12)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B7283, B7289, B7295, B7301, B7307, B7313, B7319, B7329, B7333, B7343, B7345, B7347, B7353, B7363, B7375;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7283: goto B7283;
      7289: goto B7289;
      7295: goto B7295;
      7301: goto B7301;
      7307: goto B7307;
      7313: goto B7313;
      7319: goto B7319;
      7329: goto B7329;
      7333: goto B7333;
      7343: goto B7343;
      7345: goto B7345;
      7347: goto B7347;
      7353: goto B7353;
      7363: goto B7363;
      7375: goto B7375;
    else D.Trap('invalid continuation') end;
  B7283:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7295); goto B7295 end else begin D.Step(7289); goto B7289 end;
  B7289:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B7295:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7307); goto B7307 end else begin D.Step(7301); goto B7301 end;
  B7301:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7307:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7319); goto B7319 end else begin D.Step(7313); goto B7313 end;
  B7313:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7319:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7329;
    D.Invoke(D.Target(3),1);
    Exit;
  B7329:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7345); goto B7345 end end else begin D.Step(7333); goto B7333 end;
  B7333:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(Int64(v1)+17)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7343;
    D.Invoke(D.Target(3),1);
    Exit;
  B7343:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    D.ResultWord(v3);
    begin D.Step(7345); goto B7345 end;
  B7345:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7353); goto B7353 end else begin D.Step(7347); goto B7347 end;
  B7347:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B7353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7363;
    D.Invoke(D.Target(3),3);
    Exit;
  B7363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := D.Words[D.Check(Int64(v3)+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7375;
    D.Invoke(D.Target(3),3);
    Exit;
  B7375:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B7378, B7387, B7393, B7399, B7405, B7411, B7417;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7378: goto B7378;
      7387: goto B7387;
      7393: goto B7393;
      7399: goto B7399;
      7405: goto B7405;
      7411: goto B7411;
      7417: goto B7417;
    else D.Trap('invalid continuation') end;
  B7378:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7393); goto B7393 end else begin D.Step(7387); goto B7387 end;
  B7387:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B7393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7405); goto B7405 end else begin D.Step(7399); goto B7399 end;
  B7399:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7417); goto B7417 end else begin D.Step(7411); goto B7411 end;
  B7411:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B7424, B7432, B7438, B7444, B7450, B7460, B7477, B7480, B7489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7424: goto B7424;
      7432: goto B7432;
      7438: goto B7438;
      7444: goto B7444;
      7450: goto B7450;
      7460: goto B7460;
      7477: goto B7477;
      7480: goto B7480;
      7489: goto B7489;
    else D.Trap('invalid continuation') end;
  B7424:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7438); goto B7438 end else begin D.Step(7432); goto B7432 end;
  B7432:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B7438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(7450); goto B7450 end else begin D.Step(7444); goto B7444 end;
  B7444:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7450:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7489); goto B7489 end else begin D.Step(7460); goto B7460 end;
  B7460:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v9)+14)];
    D.CompareText(v10,v11,v12,v13);
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(7480); goto B7480 end else begin D.Step(7477); goto B7477 end;
  B7477:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B7480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7460); goto B7460 end else begin D.Step(7489); goto B7489 end;
  B7489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B7498, B7521, B7527, B7533, B7539, B7545, B7551, B7559, B7566, B7568, B7574, B7578, B7589, B7599, B7601, B7609, B7617, B7637, B7649, B7656, B7659, B7678, B7690, B7700, B7705, B7710, B7713, B7731, B7737, B7753, B7763, B7767, B7801, B7843, B7881, B7923, B7927, B7931, B7935, B7936, B7941, B7957, B7966, B7970, B8000, B8038, B8072, B8110, B8114, B8121, B8125, B8126, B8137, B8148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      7498: goto B7498;
      7521: goto B7521;
      7527: goto B7527;
      7533: goto B7533;
      7539: goto B7539;
      7545: goto B7545;
      7551: goto B7551;
      7559: goto B7559;
      7566: goto B7566;
      7568: goto B7568;
      7574: goto B7574;
      7578: goto B7578;
      7589: goto B7589;
      7599: goto B7599;
      7601: goto B7601;
      7609: goto B7609;
      7617: goto B7617;
      7637: goto B7637;
      7649: goto B7649;
      7656: goto B7656;
      7659: goto B7659;
      7678: goto B7678;
      7690: goto B7690;
      7700: goto B7700;
      7705: goto B7705;
      7710: goto B7710;
      7713: goto B7713;
      7731: goto B7731;
      7737: goto B7737;
      7753: goto B7753;
      7763: goto B7763;
      7767: goto B7767;
      7801: goto B7801;
      7843: goto B7843;
      7881: goto B7881;
      7923: goto B7923;
      7927: goto B7927;
      7931: goto B7931;
      7935: goto B7935;
      7936: goto B7936;
      7941: goto B7941;
      7957: goto B7957;
      7966: goto B7966;
      7970: goto B7970;
      8000: goto B8000;
      8038: goto B8038;
      8072: goto B8072;
      8110: goto B8110;
      8114: goto B8114;
      8121: goto B8121;
      8125: goto B8125;
      8126: goto B8126;
      8137: goto B8137;
      8148: goto B8148;
    else D.Trap('invalid continuation') end;
  B7498:
    D.SaveValues();
    D.Reserve(14);
    v1 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+20)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(7527); goto B7527 end else begin D.Step(7521); goto B7521 end;
  B7521:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B7527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7539); goto B7539 end else begin D.Step(7533); goto B7533 end;
  B7533:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7551); goto B7551 end else begin D.Step(7545); goto B7545 end;
  B7545:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B7551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7566); goto B7566 end end else begin D.Step(7559); goto B7559 end;
  B7559:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 < 0);
    D.ResultWord(v5);
    begin D.Step(7566); goto B7566 end;
  B7566:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7574); goto B7574 end else begin D.Step(7568); goto B7568 end;
  B7568:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 145;
    D.ReturnFrame();
    Exit;
  B7574:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(7578); goto B7578 end;
  B7578:
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v2 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(7599); goto B7599 end end else begin D.Step(7589); goto B7589 end;
  B7589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 = v8);
    D.ResultWord(v9);
    begin D.Step(7599); goto B7599 end;
  B7599:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7578); goto B7578 end else begin D.Step(7601); goto B7601 end;
  B7601:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(7617); goto B7617 end else begin D.Step(7609); goto B7609 end;
  B7609:
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B7617:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(RolDWord(Cardinal(v1),16 and 31));
    D.Words[D.Check(D.Frame^+16)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(8148); goto B8148 end else begin D.Step(7637); goto B7637 end;
  B7637:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Global(6)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := v3 or (v4);
    D.Words[D.Check(D.Frame^+16)] := v5;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    begin D.Step(7649); goto B7649 end;
  B7649:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(7659); goto B7659 end else begin D.Step(7656); goto B7656 end;
  B7656:
    D.Trap('TRAP 72');
    Exit;
  B7659:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(D.Frame^+10)] := v7;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(7700); goto B7700 end else begin D.Step(7678); goto B7678 end;
  B7678:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := Ord(v6 = v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(7705); goto B7705 end else begin D.Step(7690); goto B7690 end;
  B7690:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7678); goto B7678 end else begin D.Step(7700); goto B7700 end;
  B7700:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7649); goto B7649 end;
  B7705:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7713); goto B7713 end else begin D.Step(7710); goto B7710 end;
  B7710:
    D.Trap('TRAP 72');
    Exit;
  B7713:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(D.Frame^+18)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(8137); goto B8137 end else begin D.Step(7731); goto B7731 end;
  B7731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7936); goto B7936 end else begin D.Step(7737); goto B7737 end;
  B7737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(v9)*3);
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7753;
    D.Enter(58,D.Frame^);
    Exit;
  B7753:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(7923); goto B7923 end else begin D.Step(7763); goto B7763 end;
  B7763:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7767:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(Int64(v11)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+19)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(Int64(v16)+3)] := v20;
    begin D.Step(7927); goto B7927 end;
  B7801:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v5)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v10)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := -(v16);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(Int64(v15)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+19)];
    v22 := D.Words[D.Check(D.Frame^+14)];
    v23 := -(v22);
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+11)];
    v26 := LongInt(Int64(v23) + (v25));
    D.Words[D.Check(Int64(v21)+3)] := v26;
    begin D.Step(7927); goto B7927 end;
  B7843:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := -(v8);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v7)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := -(v14);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+11)];
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(Int64(v13)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+19)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := -(v20);
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+11)];
    v24 := LongInt(Int64(v21) + (v23));
    D.Words[D.Check(Int64(v19)+3)] := v24;
    begin D.Step(7927); goto B7927 end;
  B7881:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := -(v6);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v5)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := -(v12);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+10)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(Int64(v11)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+11)];
    v21 := LongInt(Int64(v18) + (v20));
    D.Words[D.Check(Int64(v17)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+19)];
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+11)];
    v26 := LongInt(Int64(v23) + (v25));
    D.Words[D.Check(Int64(v22)+3)] := v26;
    begin D.Step(7927); goto B7927 end;
  B7923:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B7927:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7931;
    D.Enter(66,D.Frame^);
    Exit;
  B7931:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7936); goto B7936 end else begin D.Step(7935); goto B7935 end;
  B7935:
    D.ReturnFrame();
    Exit;
  B7936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(8126); goto B8126 end else begin D.Step(7941); goto B7941 end;
  B7941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(v9)*3);
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 7957;
    D.Enter(58,D.Frame^);
    Exit;
  B7957:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8110); goto B8110 end else begin D.Step(7966); goto B7966 end;
  B7966:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7970:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+21)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v9)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+21)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.Check(Int64(v13)+3)] := v16;
    begin D.Step(8114); goto B8114 end;
  B8000:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+21)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+21)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := -(v14);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(Int64(v13)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+21)];
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := -(v19);
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := LongInt(Int64(v20) + (v21));
    D.Words[D.Check(Int64(v18)+3)] := v22;
    begin D.Step(8114); goto B8114 end;
  B8038:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+21)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := -(v7);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v6)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+21)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := -(v12);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(Int64(v11)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+21)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := -(v17);
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v18) + (v19));
    D.Words[D.Check(Int64(v16)+3)] := v20;
    begin D.Step(8114); goto B8114 end;
  B8072:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := -(v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v5)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+21)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := -(v11);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(Int64(v10)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+21)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(Int64(v15)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+21)];
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := LongInt(Int64(v20) + (v21));
    D.Words[D.Check(Int64(v19)+3)] := v22;
    begin D.Step(8114); goto B8114 end;
  B8110:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B8114:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 8121;
    D.Enter(65,D.Frame^);
    Exit;
  B8121:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8126); goto B8126 end else begin D.Step(8125); goto B8125 end;
  B8125:
    D.ReturnFrame();
    Exit;
  B8126:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7731); goto B7731 end else begin D.Step(8137); goto B8137 end;
  B8137:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7637); goto B7637 end else begin D.Step(8148); goto B8148 end;
  B8148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+12)] := v6;
    D.Words[D.Global(2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := -(2);
    D.Words[D.Check(Int64(v8)+12)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B8165, B8171, B8177, B8183, B8189, B8195, B8201;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8165: goto B8165;
      8171: goto B8171;
      8177: goto B8177;
      8183: goto B8183;
      8189: goto B8189;
      8195: goto B8195;
      8201: goto B8201;
    else D.Trap('invalid continuation') end;
  B8165:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8177); goto B8177 end else begin D.Step(8171); goto B8171 end;
  B8171:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B8177:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8189); goto B8189 end else begin D.Step(8183); goto B8183 end;
  B8183:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B8189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8201); goto B8201 end else begin D.Step(8195); goto B8195 end;
  B8195:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B8201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B8218, B8228, B8231, B8233, B8239, B8245, B8251, B8257, B8263, B8270, B8276, B8278, B8285, B8291, B8305, B8310, B8313, B8327, B8341, B8347, B8354, B8378, B8383, B8392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      8218: goto B8218;
      8228: goto B8228;
      8231: goto B8231;
      8233: goto B8233;
      8239: goto B8239;
      8245: goto B8245;
      8251: goto B8251;
      8257: goto B8257;
      8263: goto B8263;
      8270: goto B8270;
      8276: goto B8276;
      8278: goto B8278;
      8285: goto B8285;
      8291: goto B8291;
      8305: goto B8305;
      8310: goto B8310;
      8313: goto B8313;
      8327: goto B8327;
      8341: goto B8341;
      8347: goto B8347;
      8354: goto B8354;
      8378: goto B8378;
      8383: goto B8383;
      8392: goto B8392;
    else D.Trap('invalid continuation') end;
  B8218:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8231); goto B8231 end end else begin D.Step(8228); goto B8228 end;
  B8228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(8231); goto B8231 end;
  B8231:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8239); goto B8239 end else begin D.Step(8233); goto B8233 end;
  B8233:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B8239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8251); goto B8251 end else begin D.Step(8245); goto B8245 end;
  B8245:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B8251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8263); goto B8263 end else begin D.Step(8257); goto B8257 end;
  B8257:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B8263:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(8276); goto B8276 end else begin D.Step(8270); goto B8270 end;
  B8270:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 139;
    D.ReturnFrame();
    Exit;
  B8276:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(8278); goto B8278 end;
  B8278:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(8291); goto B8291 end else begin D.Step(8285); goto B8285 end;
  B8285:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 131;
    D.ReturnFrame();
    Exit;
  B8291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.CompareText(v1,v9,v10,v11);
    v12 := Ord(v10 = v11);
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(8310); goto B8310 end else begin D.Step(8305); goto B8305 end;
  B8305:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8278); goto B8278 end;
  B8310:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(8313); goto B8313 end;
  B8313:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(8313); goto B8313 end else begin D.Step(8327); goto B8327 end;
  B8327:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 8341;
    D.Invoke(D.Target(5),6);
    Exit;
  B8341:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8354); goto B8354 end else begin D.Step(8347); goto B8347 end;
  B8347:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B8354:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(RolDWord(Cardinal(v1),16 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+(v8))] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Check(D.Frame^+10);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 8378;
    D.Enter(89,D.Frame^);
    Exit;
  B8378:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8392); goto B8392 end else begin D.Step(8383); goto B8383 end;
  B8383:
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8392;
    D.Enter(89,D.Frame^);
    Exit;
  B8392:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(2);
    D.Words[D.Check(Int64(v2)+12)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B8400, B8408, B8417, B8423, B8432, B8438, B8447, B8449, B8459, B8471, B8473, B8480, B8489, B8492, B8502, B8511, B8513, B8520, B8529, B8538, B8558, B8569, B8572, B8581, B8591;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8400: goto B8400;
      8408: goto B8408;
      8417: goto B8417;
      8423: goto B8423;
      8432: goto B8432;
      8438: goto B8438;
      8447: goto B8447;
      8449: goto B8449;
      8459: goto B8459;
      8471: goto B8471;
      8473: goto B8473;
      8480: goto B8480;
      8489: goto B8489;
      8492: goto B8492;
      8502: goto B8502;
      8511: goto B8511;
      8513: goto B8513;
      8520: goto B8520;
      8529: goto B8529;
      8538: goto B8538;
      8558: goto B8558;
      8569: goto B8569;
      8572: goto B8572;
      8581: goto B8581;
      8591: goto B8591;
    else D.Trap('invalid continuation') end;
  B8400:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8417); goto B8417 end else begin D.Step(8408); goto B8408 end;
  B8408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B8417:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8432); goto B8432 end else begin D.Step(8423); goto B8423 end;
  B8423:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B8432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8447); goto B8447 end else begin D.Step(8438); goto B8438 end;
  B8438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B8447:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(8449); goto B8449 end;
  B8449:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v2 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(8471); goto B8471 end end else begin D.Step(8459); goto B8459 end;
  B8459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+9)];
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    D.ResultWord(v12);
    begin D.Step(8471); goto B8471 end;
  B8471:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8449); goto B8449 end else begin D.Step(8473); goto B8473 end;
  B8473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(8489); goto B8489 end else begin D.Step(8480); goto B8480 end;
  B8480:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 131;
    D.ReturnFrame();
    Exit;
  B8489:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(8492); goto B8492 end;
  B8492:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v2 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(8511); goto B8511 end end else begin D.Step(8502); goto B8502 end;
  B8502:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 = v8);
    D.ResultWord(v9);
    begin D.Step(8511); goto B8511 end;
  B8511:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8492); goto B8492 end else begin D.Step(8513); goto B8513 end;
  B8513:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(8529); goto B8529 end else begin D.Step(8520); goto B8520 end;
  B8520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B8529:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(RolDWord(Cardinal(v1),16 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(8538); goto B8538 end;
  B8538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(8581); goto B8581 end else begin D.Step(8558); goto B8558 end;
  B8558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(8572); goto B8572 end else begin D.Step(8569); goto B8569 end;
  B8569:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B8572:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8558); goto B8558 end else begin D.Step(8581); goto B8581 end;
  B8581:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v2 > v5);
    if v6=0 then begin D.Step(8538); goto B8538 end else begin D.Step(8591); goto B8591 end;
  B8591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B8600, B8606, B8613, B8619, B8626, B8632, B8636, B8692, B8696, B8703, B8720;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      8600: goto B8600;
      8606: goto B8606;
      8613: goto B8613;
      8619: goto B8619;
      8626: goto B8626;
      8632: goto B8632;
      8636: goto B8636;
      8692: goto B8692;
      8696: goto B8696;
      8703: goto B8703;
      8720: goto B8720;
    else D.Trap('invalid continuation') end;
  B8600:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8613); goto B8613 end else begin D.Step(8606); goto B8606 end;
  B8606:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8626); goto B8626 end else begin D.Step(8619); goto B8619 end;
  B8619:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8636); goto B8636 end else begin D.Step(8632); goto B8632 end;
  B8632:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(0))];
    v10 := LongInt(RolDWord(Cardinal(v9),16 and 31));
    v11 := D.Words[D.Global(6)];
    v12 := v10 and (v11);
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (4));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Check(v17);
    if (v18<0) or (v18>D.Words[D.Check(v19+1)]) then D.Trap('dynamic array range');
    v20 := D.Words[v19];
    v21 := D.Words[D.Check(Int64(v20)+(v18))];
    D.Words[D.Check(Int64(v13)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := LongInt(Int64(v23) + (5));
    v25 := D.Check(v24);
    if (0<0) or (0>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := D.Words[D.Check(Int64(v26)+(0))];
    v28 := D.Words[D.Global(6)];
    v29 := v27 and (v28);
    D.Words[D.Check(D.Frame^+9)] := v29;
    v30 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v30);
    D.SaveValues();
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    v34 := LongInt(Int64(v33) + (8));
    v35 := D.Words[D.Check(D.Frame^+9)];
    v36 := D.Check(v34);
    if (v35<0) or (v35>D.Words[D.Check(v36+1)]) then D.Trap('dynamic array range');
    v37 := D.Words[v36];
    v38 := D.Words[D.Check(Int64(v37)+(v35))];
    v39 := D.Words[D.Check(Int64(v38)+9)];
    v40 := D.Words[D.Check(Int64(v38)+10)];
    D.ResultWord(v39);
    D.ResultWord(v40);
    PC := 8692;
    D.Invoke(D.Target(3),1);
    Exit;
  B8692:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(8703); goto B8703 end else begin D.Step(8696); goto B8696 end;
  B8696:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8703:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(Int64(v10)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 8720;
    D.Invoke(D.Target(3),3);
    Exit;
  B8720:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B8724, B8731, B8736, B8738, B8745, B8759, B8763, B8815, B8819, B8826, B8843;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      8724: goto B8724;
      8731: goto B8731;
      8736: goto B8736;
      8738: goto B8738;
      8745: goto B8745;
      8759: goto B8759;
      8763: goto B8763;
      8815: goto B8815;
      8819: goto B8819;
      8826: goto B8826;
      8843: goto B8843;
    else D.Trap('invalid continuation') end;
  B8724:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8736); goto B8736 end end else begin D.Step(8731); goto B8731 end;
  B8731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    D.ResultWord(v4);
    begin D.Step(8736); goto B8736 end;
  B8736:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8745); goto B8745 end else begin D.Step(8738); goto B8738 end;
  B8738:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(8763); goto B8763 end else begin D.Step(8759); goto B8759 end;
  B8759:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := LongInt(RolDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(6)];
    v11 := v9 and (v10);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (4));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(Int64(v19)+(v17))];
    D.Words[D.Check(Int64(v12)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v22) + (5));
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Check(v23);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    v28 := D.Words[D.Check(Int64(v27)+(v25))];
    v29 := D.Words[D.Global(6)];
    v30 := v28 and (v29);
    D.Words[D.Check(D.Frame^+8)] := v30;
    v31 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v31);
    D.SaveValues();
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := LongInt(Int64(v34) + (8));
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := D.Check(v35);
    if (v36<0) or (v36>D.Words[D.Check(v37+1)]) then D.Trap('dynamic array range');
    v38 := D.Words[v37];
    v39 := D.Words[D.Check(Int64(v38)+(v36))];
    v40 := D.Words[D.Check(Int64(v39)+9)];
    v41 := D.Words[D.Check(Int64(v39)+10)];
    D.ResultWord(v40);
    D.ResultWord(v41);
    PC := 8815;
    D.Invoke(D.Target(3),1);
    Exit;
  B8815:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(8826); goto B8826 end else begin D.Step(8819); goto B8819 end;
  B8819:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(Int64(v10)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 8843;
    D.Invoke(D.Target(3),3);
    Exit;
  B8843:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B8847, B8857, B8864, B8870, B8877, B8883, B8887;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8847: goto B8847;
      8857: goto B8857;
      8864: goto B8864;
      8870: goto B8870;
      8877: goto B8877;
      8883: goto B8883;
      8887: goto B8887;
    else D.Trap('invalid continuation') end;
  B8847:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8864); goto B8864 end else begin D.Step(8857); goto B8857 end;
  B8857:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8877); goto B8877 end else begin D.Step(8870); goto B8870 end;
  B8870:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8887); goto B8887 end else begin D.Step(8883); goto B8883 end;
  B8883:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (6));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(0))];
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B8906, B8916, B8923, B8930, B8937, B8951, B8955;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8906: goto B8906;
      8916: goto B8916;
      8923: goto B8923;
      8930: goto B8930;
      8937: goto B8937;
      8951: goto B8951;
      8955: goto B8955;
    else D.Trap('invalid continuation') end;
  B8906:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8923); goto B8923 end else begin D.Step(8916); goto B8916 end;
  B8916:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(8937); goto B8937 end else begin D.Step(8930); goto B8930 end;
  B8930:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(8955); goto B8955 end else begin D.Step(8951); goto B8951 end;
  B8951:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v9;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B8969, B8979, B8986, B8992, B8999, B9005, B9009;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8969: goto B8969;
      8979: goto B8979;
      8986: goto B8986;
      8992: goto B8992;
      8999: goto B8999;
      9005: goto B9005;
      9009: goto B9009;
    else D.Trap('invalid continuation') end;
  B8969:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8986); goto B8986 end else begin D.Step(8979); goto B8979 end;
  B8979:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8999); goto B8999 end else begin D.Step(8992); goto B8992 end;
  B8992:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(9009); goto B9009 end else begin D.Step(9005); goto B9005 end;
  B9005:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Check(v7);
    if (1<0) or (1>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(1))];
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B9028, B9038, B9045, B9052, B9059, B9073, B9077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9028: goto B9028;
      9038: goto B9038;
      9045: goto B9045;
      9052: goto B9052;
      9059: goto B9059;
      9073: goto B9073;
      9077: goto B9077;
    else D.Trap('invalid continuation') end;
  B9028:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(9045); goto B9045 end else begin D.Step(9038); goto B9038 end;
  B9038:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(9059); goto B9059 end else begin D.Step(9052); goto B9052 end;
  B9052:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(9077); goto B9077 end else begin D.Step(9073); goto B9073 end;
  B9073:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v9;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B9091, B9101, B9108, B9114, B9121, B9127, B9131;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9091: goto B9091;
      9101: goto B9101;
      9108: goto B9108;
      9114: goto B9114;
      9121: goto B9121;
      9127: goto B9127;
      9131: goto B9131;
    else D.Trap('invalid continuation') end;
  B9091:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(9108); goto B9108 end else begin D.Step(9101); goto B9101 end;
  B9101:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(9121); goto B9121 end else begin D.Step(9114); goto B9114 end;
  B9114:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(9131); goto B9131 end else begin D.Step(9127); goto B9127 end;
  B9127:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Check(v7);
    if (1<0) or (1>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(1))];
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B9150, B9160, B9167, B9174, B9181, B9195, B9199;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9150: goto B9150;
      9160: goto B9160;
      9167: goto B9167;
      9174: goto B9174;
      9181: goto B9181;
      9195: goto B9195;
      9199: goto B9199;
    else D.Trap('invalid continuation') end;
  B9150:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(9167); goto B9167 end else begin D.Step(9160); goto B9160 end;
  B9160:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(9181); goto B9181 end else begin D.Step(9174); goto B9174 end;
  B9174:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(9199); goto B9199 end else begin D.Step(9195); goto B9195 end;
  B9195:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v9;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B9213, B9223, B9230, B9236, B9243, B9249, B9253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9213: goto B9213;
      9223: goto B9223;
      9230: goto B9230;
      9236: goto B9236;
      9243: goto B9243;
      9249: goto B9249;
      9253: goto B9253;
    else D.Trap('invalid continuation') end;
  B9213:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(9230); goto B9230 end else begin D.Step(9223); goto B9223 end;
  B9223:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(9243); goto B9243 end else begin D.Step(9236); goto B9236 end;
  B9236:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9253); goto B9253 end else begin D.Step(9249); goto B9249 end;
  B9249:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(0))];
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B9272, B9282, B9289, B9296, B9303, B9317, B9321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9272: goto B9272;
      9282: goto B9282;
      9289: goto B9289;
      9296: goto B9296;
      9303: goto B9303;
      9317: goto B9317;
      9321: goto B9321;
    else D.Trap('invalid continuation') end;
  B9272:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(9289); goto B9289 end else begin D.Step(9282); goto B9282 end;
  B9282:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(9303); goto B9303 end else begin D.Step(9296); goto B9296 end;
  B9296:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(9321); goto B9321 end else begin D.Step(9317); goto B9317 end;
  B9317:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v9;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B9335, B9348, B9371, B9392, B9413, B9436, B9457, B9476, B9481, B9483, B9488, B9490, B9495, B9497, B9502, B9504, B9511, B9515, B9522, B9526, B9533, B9537, B9544, B9548, B9552, B9558;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      9335: goto B9335;
      9348: goto B9348;
      9371: goto B9371;
      9392: goto B9392;
      9413: goto B9413;
      9436: goto B9436;
      9457: goto B9457;
      9476: goto B9476;
      9481: goto B9481;
      9483: goto B9483;
      9488: goto B9488;
      9490: goto B9490;
      9495: goto B9495;
      9497: goto B9497;
      9502: goto B9502;
      9504: goto B9504;
      9511: goto B9511;
      9515: goto B9515;
      9522: goto B9522;
      9526: goto B9526;
      9533: goto B9533;
      9537: goto B9537;
      9544: goto B9544;
      9548: goto B9548;
      9552: goto B9552;
      9558: goto B9558;
    else D.Trap('invalid continuation') end;
  B9335:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(9413); goto B9413 end else begin D.Step(9348); goto B9348 end;
  B9348:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := Ord(v16 > v18);
    if v19=0 then begin D.Step(9392); goto B9392 end else begin D.Step(9371); goto B9371 end;
  B9371:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := 2;
    begin D.Step(9476); goto B9476 end;
  B9392:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := 0;
    begin D.Step(9476); goto B9476 end;
  B9413:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := Ord(v16 > v18);
    if v19=0 then begin D.Step(9457); goto B9457 end else begin D.Step(9436); goto B9436 end;
  B9436:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := 0;
    begin D.Step(9476); goto B9476 end;
  B9457:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := 2;
    begin D.Step(9476); goto B9476 end;
  B9476:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9483); goto B9483 end else begin D.Step(9481); goto B9481 end;
  B9481:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(9483); goto B9483 end;
  B9483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9490); goto B9490 end else begin D.Step(9488); goto B9488 end;
  B9488:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(9490); goto B9490 end;
  B9490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9497); goto B9497 end else begin D.Step(9495); goto B9495 end;
  B9495:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(9497); goto B9497 end;
  B9497:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9504); goto B9504 end else begin D.Step(9502); goto B9502 end;
  B9502:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(9504); goto B9504 end;
  B9504:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(9515); goto B9515 end else begin D.Step(9511); goto B9511 end;
  B9511:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(9515); goto B9515 end;
  B9515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(9526); goto B9526 end else begin D.Step(9522); goto B9522 end;
  B9522:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(9526); goto B9526 end;
  B9526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(9537); goto B9537 end else begin D.Step(9533); goto B9533 end;
  B9533:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(9537); goto B9537 end;
  B9537:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(9548); goto B9548 end else begin D.Step(9544); goto B9544 end;
  B9544:
    D.Words[D.Check(D.Frame^+9)] := 65535;
    begin D.Step(9548); goto B9548 end;
  B9548:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(9558); goto B9558 end else begin D.Step(9552); goto B9552 end;
  B9552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(9558); goto B9558 end;
  B9558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(RorDWord(Cardinal(v4),12 and 31));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(RolDWord(Cardinal(v7),12 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(RolDWord(Cardinal(v11),4 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    Inc(D.Words[D.Check(v2)],v13);
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(RorDWord(Cardinal(v16),16 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(Int64(v14)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Check(Int64(v19)+1)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B9593;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      9593: goto B9593;
    else D.Trap('invalid continuation') end;
  B9593:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(6)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RorDWord(Cardinal(v10),16 and 31));
    v12 := D.Words[D.Global(6)];
    v13 := v11 and (v12);
    v14 := D.Words[D.Global(9)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v8)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Global(6)];
    v20 := v18 and (v19);
    v21 := D.Words[D.Global(9)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(Int64(v16)+0)] := v22;
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := LongInt(RorDWord(Cardinal(v25),16 and 31));
    v27 := D.Words[D.Global(6)];
    v28 := v26 and (v27);
    v29 := D.Words[D.Global(9)];
    v30 := LongInt(Int64(v28) - (v29));
    D.Words[D.Check(Int64(v23)+0)] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B9633, B9653, B9705, B9755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      9633: goto B9633;
      9653: goto B9653;
      9705: goto B9705;
      9755: goto B9755;
    else D.Trap('invalid continuation') end;
  B9633:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(RolDWord(Cardinal(v5),12 and 31));
    v7 := D.Words[D.Global(8)];
    v8 := v6 and (v7);
    D.Words[D.Check(Int64(v3)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := v10 and (2);
    if v11=0 then begin D.Step(9705); goto B9705 end else begin D.Step(9653); goto B9653 end;
  B9653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(6)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Global(9)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(RorDWord(Cardinal(v13),16 and 31));
    v15 := D.Words[D.Global(6)];
    v16 := v14 and (v15);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Global(9)];
    v21 := LongInt(Int64(v19) - (v20));
    D.Words[D.Check(Int64(v11)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Global(6)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := D.Words[D.Check(Int64(v27)+4)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := D.Words[D.Global(9)];
    v31 := LongInt(Int64(v29) - (v30));
    D.Words[D.Check(Int64(v22)+2)] := v31;
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Check(Int64(v33)+1)];
    v35 := LongInt(RorDWord(Cardinal(v34),16 and 31));
    v36 := D.Words[D.Global(6)];
    v37 := v35 and (v36);
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+4)];
    v40 := LongInt(Int64(v37) - (v39));
    v41 := D.Words[D.Global(9)];
    v42 := LongInt(Int64(v40) - (v41));
    D.Words[D.Check(Int64(v32)+3)] := v42;
    begin D.Step(9755); goto B9755 end;
  B9705:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(6)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Global(9)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(RorDWord(Cardinal(v13),16 and 31));
    v15 := D.Words[D.Global(6)];
    v16 := v14 and (v15);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := D.Words[D.Global(9)];
    v21 := LongInt(Int64(v19) - (v20));
    D.Words[D.Check(Int64(v11)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := LongInt(RorDWord(Cardinal(v24),16 and 31));
    v26 := D.Words[D.Global(6)];
    v27 := v25 and (v26);
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Words[D.Check(Int64(v28)+4)];
    v30 := LongInt(Int64(v27) + (v29));
    v31 := D.Words[D.Global(9)];
    v32 := LongInt(Int64(v30) - (v31));
    D.Words[D.Check(Int64(v22)+3)] := v32;
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(Int64(v34)+1)];
    v36 := D.Words[D.Global(6)];
    v37 := v35 and (v36);
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+4)];
    v40 := LongInt(Int64(v37) - (v39));
    v41 := D.Words[D.Global(9)];
    v42 := LongInt(Int64(v40) - (v41));
    D.Words[D.Check(Int64(v33)+2)] := v42;
    begin D.Step(9755); goto B9755 end;
  B9755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RorDWord(Cardinal(v3),12 and 31));
    v5 := D.Words[D.Global(7)];
    v6 := v4 and (v5);
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(RorDWord(Cardinal(v9),4 and 31));
    v11 := D.Words[D.Global(7)];
    v12 := v10 and (v11);
    D.Words[D.Check(Int64(v7)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := v15 and (1);
    D.Words[D.Check(Int64(v13)+7)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B9778, B9792, B9821, B9832, B9837, B9853, B9858, B9869, B9874, B9888, B9890, B9896, B9903, B9906, B9908, B9932, B9937, B9981, B9987, B9994;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      9778: goto B9778;
      9792: goto B9792;
      9821: goto B9821;
      9832: goto B9832;
      9837: goto B9837;
      9853: goto B9853;
      9858: goto B9858;
      9869: goto B9869;
      9874: goto B9874;
      9888: goto B9888;
      9890: goto B9890;
      9896: goto B9896;
      9903: goto B9903;
      9906: goto B9906;
      9908: goto B9908;
      9932: goto B9932;
      9937: goto B9937;
      9981: goto B9981;
      9987: goto B9987;
      9994: goto B9994;
    else D.Trap('invalid continuation') end;
  B9778:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9792;
    D.Enter(90,D.Frame^);
    Exit;
  B9792:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,9 and 31);
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := SarLongInt(v4,9 and 31);
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := SarLongInt(v7,9 and 31);
    v9 := LongInt(Int64(v8) + (10));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := SarLongInt(v10,9 and 31);
    v12 := LongInt(Int64(v11) + (10));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := Ord(v13 < 0);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9821); goto B9821 end;
  B9821:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9832); goto B9832 end;
  B9832:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9837); goto B9837 end;
  B9837:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v1 > v11);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9853); goto B9853 end;
  B9853:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9858); goto B9858 end;
  B9858:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9869); goto B9869 end;
  B9869:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9874); goto B9874 end;
  B9874:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v1 > v11);
    D.ResultWord(v12);
    begin D.Step(9888); goto B9888 end;
  B9888:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9896); goto B9896 end else begin D.Step(9890); goto B9890 end;
  B9890:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B9896:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9906); goto B9906 end end else begin D.Step(9903); goto B9903 end;
  B9903:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(9906); goto B9906 end;
  B9906:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9937); goto B9937 end else begin D.Step(9908); goto B9908 end;
  B9908:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(9908); goto B9908 end else begin D.Step(9932); goto B9932 end;
  B9932:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9908); goto B9908 end else begin D.Step(9937); goto B9937 end;
  B9937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (2));
    D.Words[D.Check(D.Frame^+13)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := D.Check(v19);
    if (v20<0) or (v20>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := LongInt(Int64(v20) + (v20));
    v24 := LongInt(Int64(v22) + (v23));
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Check(v24);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    v28 := LongInt(Int64(v25) + (v25));
    v29 := LongInt(Int64(v27) + (v28));
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := D.Check(v29);
    if (v30<0) or (v30>D.Words[D.Check(v31+1)]) then D.Trap('dynamic array range');
    v32 := D.Words[v31];
    v33 := LongInt(Int64(v30) + (v30));
    v34 := LongInt(Int64(v32) + (v33));
    v35 := LongInt(Int64(v34) + (1));
    v36 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v36);
    D.ResultWord(4);
    PC := 9981;
    D.Invoke(D.Target(5),6);
    Exit;
  B9981:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9994); goto B9994 end else begin D.Step(9987); goto B9987 end;
  B9987:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B9994:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Check(v16);
    if (v18<0) or (v18>D.Words[D.Check(v19+1)]) then D.Trap('dynamic array range');
    v20 := D.Words[v19];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(RolDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := LongInt(Int64(v22) + (v23));
    D.Words[D.Check(Int64(v20)+(v18))] := v24;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B10024, B10038, B10067, B10078, B10083, B10099, B10104, B10115, B10120, B10134, B10136, B10139, B10146, B10149, B10151, B10175, B10180, B10207, B10230, B10235, B10297;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57: LongInt;
  begin
    case PC of
      10024: goto B10024;
      10038: goto B10038;
      10067: goto B10067;
      10078: goto B10078;
      10083: goto B10083;
      10099: goto B10099;
      10104: goto B10104;
      10115: goto B10115;
      10120: goto B10120;
      10134: goto B10134;
      10136: goto B10136;
      10139: goto B10139;
      10146: goto B10146;
      10149: goto B10149;
      10151: goto B10151;
      10175: goto B10175;
      10180: goto B10180;
      10207: goto B10207;
      10230: goto B10230;
      10235: goto B10235;
      10297: goto B10297;
    else D.Trap('invalid continuation') end;
  B10024:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10038;
    D.Enter(90,D.Frame^);
    Exit;
  B10038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,9 and 31);
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := SarLongInt(v4,9 and 31);
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := SarLongInt(v7,9 and 31);
    v9 := LongInt(Int64(v8) + (10));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := SarLongInt(v10,9 and 31);
    v12 := LongInt(Int64(v11) + (10));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := Ord(v13 < 0);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10067); goto B10067 end;
  B10067:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10078); goto B10078 end;
  B10078:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10083); goto B10083 end;
  B10083:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v1 > v11);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10099); goto B10099 end;
  B10099:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10104); goto B10104 end;
  B10104:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10115); goto B10115 end;
  B10115:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10134); goto B10134 end end else begin D.Step(10120); goto B10120 end;
  B10120:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v1 > v11);
    D.ResultWord(v12);
    begin D.Step(10134); goto B10134 end;
  B10134:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10139); goto B10139 end else begin D.Step(10136); goto B10136 end;
  B10136:
    D.Trap('TRAP 72');
    Exit;
  B10139:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10149); goto B10149 end end else begin D.Step(10146); goto B10146 end;
  B10146:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(10149); goto B10149 end;
  B10149:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10180); goto B10180 end else begin D.Step(10151); goto B10151 end;
  B10151:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(10151); goto B10151 end else begin D.Step(10175); goto B10175 end;
  B10175:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(10151); goto B10151 end else begin D.Step(10180); goto B10180 end;
  B10180:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(D.Frame^+13)] := v17;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(RolDWord(Cardinal(v18),16 and 31));
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+15)] := v21;
    begin D.Step(10207); goto B10207 end;
  B10207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(Int64(v19)+(v17))];
    v21 := D.Words[D.Check(D.Frame^+15)];
    v22 := Ord(v20 <> v21);
    if v22=0 then begin D.Step(10235); goto B10235 end else begin D.Step(10230); goto B10230 end;
  B10230:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10207); goto B10207 end;
  B10235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Check(v20);
    if (v21<0) or (v21>D.Words[D.Check(v22+1)]) then D.Trap('dynamic array range');
    v23 := D.Words[v22];
    v24 := LongInt(Int64(v21) + (v21));
    v25 := LongInt(Int64(v23) + (v24));
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Check(v25);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := LongInt(Int64(v26) + (v26));
    v30 := LongInt(Int64(v28) + (v29));
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := D.Check(v30);
    if (v31<0) or (v31>D.Words[D.Check(v32+1)]) then D.Trap('dynamic array range');
    v33 := D.Words[v32];
    v34 := LongInt(Int64(v31) + (v31));
    v35 := LongInt(Int64(v33) + (v34));
    v36 := D.Words[D.Check(D.Frame^+13)];
    v37 := D.Check(v35);
    if (v36<0) or (v36>D.Words[D.Check(v37+1)]) then D.Trap('dynamic array range');
    v38 := D.Words[v37];
    v39 := D.Words[D.Check(Int64(v38)+(v36))];
    D.Words[D.Check(Int64(v19)+(v17))] := v39;
    v40 := D.Words[D.Check(D.Frame^+7)];
    v41 := D.Words[D.Check(D.Frame^+12)];
    v42 := D.Check(v40);
    if (v41<0) or (v41>D.Words[D.Check(v42+1)]) then D.Trap('dynamic array range');
    v43 := D.Words[v42];
    v44 := LongInt(Int64(v41) + (v41));
    v45 := LongInt(Int64(v43) + (v44));
    v46 := D.Words[D.Check(D.Frame^+8)];
    v47 := D.Check(v45);
    if (v46<0) or (v46>D.Words[D.Check(v47+1)]) then D.Trap('dynamic array range');
    v48 := D.Words[v47];
    v49 := LongInt(Int64(v46) + (v46));
    v50 := LongInt(Int64(v48) + (v49));
    v51 := D.Words[D.Check(D.Frame^+9)];
    v52 := D.Check(v50);
    if (v51<0) or (v51>D.Words[D.Check(v52+1)]) then D.Trap('dynamic array range');
    v53 := D.Words[v52];
    v54 := LongInt(Int64(v51) + (v51));
    v55 := LongInt(Int64(v53) + (v54));
    v56 := LongInt(Int64(v55) + (1));
    v57 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v55);
    D.ResultWord(v56);
    D.ResultWord(v57);
    D.ResultWord(4);
    PC := 10297;
    D.Invoke(D.Target(5),6);
    Exit;
  B10297:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B10300, B10314, B10343, B10354, B10359, B10375, B10380, B10391, B10396, B10410, B10412, B10415, B10422, B10425, B10427, B10451, B10456, B10465, B10488, B10493;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      10300: goto B10300;
      10314: goto B10314;
      10343: goto B10343;
      10354: goto B10354;
      10359: goto B10359;
      10375: goto B10375;
      10380: goto B10380;
      10391: goto B10391;
      10396: goto B10396;
      10410: goto B10410;
      10412: goto B10412;
      10415: goto B10415;
      10422: goto B10422;
      10425: goto B10425;
      10427: goto B10427;
      10451: goto B10451;
      10456: goto B10456;
      10465: goto B10465;
      10488: goto B10488;
      10493: goto B10493;
    else D.Trap('invalid continuation') end;
  B10300:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10314;
    D.Enter(90,D.Frame^);
    Exit;
  B10314:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := SarLongInt(v1,9 and 31);
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := SarLongInt(v4,9 and 31);
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := SarLongInt(v7,9 and 31);
    v9 := LongInt(Int64(v8) + (10));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := SarLongInt(v10,9 and 31);
    v12 := LongInt(Int64(v11) + (10));
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v13 < 0);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10343); goto B10343 end;
  B10343:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10354); goto B10354 end;
  B10354:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10359); goto B10359 end;
  B10359:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v1 > v11);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10375); goto B10375 end;
  B10375:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10380); goto B10380 end;
  B10380:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10391); goto B10391 end;
  B10391:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10410); goto B10410 end end else begin D.Step(10396); goto B10396 end;
  B10396:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v1 > v11);
    D.ResultWord(v12);
    begin D.Step(10410); goto B10410 end;
  B10410:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10415); goto B10415 end else begin D.Step(10412); goto B10412 end;
  B10412:
    D.Trap('TRAP 72');
    Exit;
  B10415:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10425); goto B10425 end end else begin D.Step(10422); goto B10422 end;
  B10422:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(10425); goto B10425 end;
  B10425:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10456); goto B10456 end else begin D.Step(10427); goto B10427 end;
  B10427:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(10427); goto B10427 end else begin D.Step(10451); goto B10451 end;
  B10451:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(10427); goto B10427 end else begin D.Step(10456); goto B10456 end;
  B10456:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),16 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(10465); goto B10465 end;
  B10465:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(Int64(v19)+(v17))];
    v21 := D.Words[D.Check(D.Frame^+15)];
    v22 := Ord(v20 <> v21);
    if v22=0 then begin D.Step(10493); goto B10493 end else begin D.Step(10488); goto B10488 end;
  B10488:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10465); goto B10465 end;
  B10493:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(RolDWord(Cardinal(v20),16 and 31));
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := LongInt(Int64(v21) + (v22));
    D.Words[D.Check(Int64(v19)+(v17))] := v23;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B10521, B10534, B10550, B10571, B10596, B10605, B10625, B10634, B10649, B10658, B10668;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      10521: goto B10521;
      10534: goto B10534;
      10550: goto B10550;
      10571: goto B10571;
      10596: goto B10596;
      10605: goto B10605;
      10625: goto B10625;
      10634: goto B10634;
      10649: goto B10649;
      10658: goto B10658;
      10668: goto B10668;
    else D.Trap('invalid continuation') end;
  B10521:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(10658); goto B10658 end else begin D.Step(10534); goto B10534 end;
  B10534:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(10634); goto B10634 end else begin D.Step(10550); goto B10550 end;
  B10550:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Int64(v8) + (v8));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := Ord(v13 >= 0);
    if v14=0 then begin D.Step(10605); goto B10605 end else begin D.Step(10571); goto B10571 end;
  B10571:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Int64(v8) + (v8));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Int64(v13) + (v13));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := LongInt(Int64(v17) + (1));
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 10596;
    D.Invoke(D.Target(5),6);
    Exit;
  B10596:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10571); goto B10571 end else begin D.Step(10605); goto B10605 end;
  B10605:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Int64(v8) + (v8));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 10625;
    D.Invoke(D.Target(5),6);
    Exit;
  B10625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10550); goto B10550 end else begin D.Step(10634); goto B10634 end;
  B10634:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 10649;
    D.Invoke(D.Target(5),6);
    Exit;
  B10649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10534); goto B10534 end else begin D.Step(10658); goto B10658 end;
  B10658:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 10668;
    D.Invoke(D.Target(5),6);
    Exit;
  B10668:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B10669, B10684, B10687, B10694, B10699, B10703, B10710, B10715, B10722, B10729, B10735, B10742, B10755, B10762, B10769, B10775, B10786, B10789, B10802, B10807, B10813, B10817, B10824, B10856, B10879, B10885, B10891, B10894, B10924, B10930, B10936, B10939, B10950, B10980, B10991, B11010, B11016, B11022, B11025, B11045, B11080, B11089, B11098, B11103, B11106, B11116, B11131, B11150, B11154, B11156, B11157, B11166, B11175, B11177, B11187, B11202, B11221, B11225, B11227, B11228, B11237, B11246;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      10669: goto B10669;
      10684: goto B10684;
      10687: goto B10687;
      10694: goto B10694;
      10699: goto B10699;
      10703: goto B10703;
      10710: goto B10710;
      10715: goto B10715;
      10722: goto B10722;
      10729: goto B10729;
      10735: goto B10735;
      10742: goto B10742;
      10755: goto B10755;
      10762: goto B10762;
      10769: goto B10769;
      10775: goto B10775;
      10786: goto B10786;
      10789: goto B10789;
      10802: goto B10802;
      10807: goto B10807;
      10813: goto B10813;
      10817: goto B10817;
      10824: goto B10824;
      10856: goto B10856;
      10879: goto B10879;
      10885: goto B10885;
      10891: goto B10891;
      10894: goto B10894;
      10924: goto B10924;
      10930: goto B10930;
      10936: goto B10936;
      10939: goto B10939;
      10950: goto B10950;
      10980: goto B10980;
      10991: goto B10991;
      11010: goto B11010;
      11016: goto B11016;
      11022: goto B11022;
      11025: goto B11025;
      11045: goto B11045;
      11080: goto B11080;
      11089: goto B11089;
      11098: goto B11098;
      11103: goto B11103;
      11106: goto B11106;
      11116: goto B11116;
      11131: goto B11131;
      11150: goto B11150;
      11154: goto B11154;
      11156: goto B11156;
      11157: goto B11157;
      11166: goto B11166;
      11175: goto B11175;
      11177: goto B11177;
      11187: goto B11187;
      11202: goto B11202;
      11221: goto B11221;
      11225: goto B11225;
      11227: goto B11227;
      11228: goto B11228;
      11237: goto B11237;
      11246: goto B11246;
    else D.Trap('invalid continuation') end;
  B10669:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    if v4=0 then begin D.Step(10715); goto B10715 end else begin D.Step(10684); goto B10684 end;
  B10684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(10699); goto B10699 end else begin D.Step(10687); goto B10687 end;
  B10687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(10699); goto B10699 end else begin D.Step(10694); goto B10694 end;
  B10694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B10699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10715); goto B10715 end else begin D.Step(10703); goto B10703 end;
  B10703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(10715); goto B10715 end else begin D.Step(10710); goto B10710 end;
  B10710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B10715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10755); goto B10755 end else begin D.Step(10722); goto B10722 end;
  B10722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 10729;
    D.Invoke(D.Target(5),4);
    Exit;
  B10729:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10742); goto B10742 end else begin D.Step(10735); goto B10735 end;
  B10735:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B10742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(10755); goto B10755 end;
  B10755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10802); goto B10802 end else begin D.Step(10762); goto B10762 end;
  B10762:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 10769;
    D.Invoke(D.Target(5),4);
    Exit;
  B10769:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10789); goto B10789 end else begin D.Step(10775); goto B10775 end;
  B10775:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+20);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 10786;
    D.Invoke(D.Target(5),5);
    Exit;
  B10786:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B10789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(10802); goto B10802 end;
  B10802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(10813); goto B10813 end else begin D.Step(10807); goto B10807 end;
  B10807:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(10817); goto B10817 end;
  B10813:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(10817); goto B10817 end;
  B10817:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(11246); goto B11246 end else begin D.Step(10824); goto B10824 end;
  B10824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (512));
    v4 := LongInt(Int64(v3) - (1));
    v5 := SarLongInt(v4,9 and 31);
    v6 := D.Check(Int64(v5)+20);
    v7 := LongInt(Int64(v6) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    v10 := LongInt(Int64(v9) + (512));
    v11 := LongInt(Int64(v10) - (1));
    v12 := SarLongInt(v11,9 and 31);
    v13 := D.Check(Int64(v12)+20);
    v14 := LongInt(Int64(v13) + (v13));
    D.Words[D.Check(D.Frame^+8)] := v14;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(10856); goto B10856 end;
  B10856:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(8);
    PC := 10879;
    D.Invoke(D.Target(5),6);
    Exit;
  B10879:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10894); goto B10894 end else begin D.Step(10885); goto B10885 end;
  B10885:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    PC := 10891;
    D.Enter(93,D.Frame^);
    Exit;
  B10891:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B10894:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(8);
    PC := 10924;
    D.Invoke(D.Target(5),6);
    Exit;
  B10924:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10939); goto B10939 end else begin D.Step(10930); goto B10930 end;
  B10930:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    PC := 10936;
    D.Enter(93,D.Frame^);
    Exit;
  B10936:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B10939:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(10980); goto B10980 end else begin D.Step(10950); goto B10950 end;
  B10950:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(10950); goto B10950 end else begin D.Step(10980); goto B10980 end;
  B10980:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(11089); goto B11089 end else begin D.Step(10991); goto B10991 end;
  B10991:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(8);
    PC := 11010;
    D.Invoke(D.Target(5),6);
    Exit;
  B11010:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11025); goto B11025 end else begin D.Step(11016); goto B11016 end;
  B11016:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    PC := 11022;
    D.Enter(93,D.Frame^);
    Exit;
  B11022:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B11025:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+15)] := v12;
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(11080); goto B11080 end else begin D.Step(11045); goto B11045 end;
  B11045:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := LongInt(Int64(v16) + (1));
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+0)] := v18;
    D.Words[D.Check(Int64(v16)+0)] := 2147483520;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Check(D.Frame^+10)] := v20;
    v21 := D.Words[D.Check(D.Frame^+15)];
    v22 := Ord(v20 > v21);
    if v22=0 then begin D.Step(11045); goto B11045 end else begin D.Step(11080); goto B11080 end;
  B11080:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10991); goto B10991 end else begin D.Step(11089); goto B11089 end;
  B11089:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(10856); goto B10856 end else begin D.Step(11098); goto B11098 end;
  B11098:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(10856); goto B10856 end else begin D.Step(11103); goto B11103 end;
  B11103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(11177); goto B11177 end else begin D.Step(11106); goto B11106 end;
  B11106:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(11246); goto B11246 end else begin D.Step(11116); goto B11116 end;
  B11116:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(11166); goto B11166 end else begin D.Step(11131); goto B11131 end;
  B11131:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*3);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 11150;
    D.Enter(91,D.Frame^);
    Exit;
  B11150:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11157); goto B11157 end else begin D.Step(11154); goto B11154 end;
  B11154:
    PC := 11156;
    D.Enter(93,D.Frame^);
    Exit;
  B11156:
    D.ReturnFrame();
    Exit;
  B11157:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11131); goto B11131 end else begin D.Step(11166); goto B11166 end;
  B11166:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11116); goto B11116 end else begin D.Step(11175); goto B11175 end;
  B11175:
    begin D.Step(11246); goto B11246 end;
  B11177:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(11246); goto B11246 end else begin D.Step(11187); goto B11187 end;
  B11187:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(11237); goto B11237 end else begin D.Step(11202); goto B11202 end;
  B11202:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*3);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 11221;
    D.Enter(91,D.Frame^);
    Exit;
  B11221:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11228); goto B11228 end else begin D.Step(11225); goto B11225 end;
  B11225:
    PC := 11227;
    D.Enter(93,D.Frame^);
    Exit;
  B11227:
    D.ReturnFrame();
    Exit;
  B11228:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11202); goto B11202 end else begin D.Step(11237); goto B11237 end;
  B11237:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11187); goto B11187 end else begin D.Step(11246); goto B11246 end;
  B11246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B11251, B11264, B11279, B11299, B11323, B11332, B11351, B11360, B11374, B11383, B11392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      11251: goto B11251;
      11264: goto B11264;
      11279: goto B11279;
      11299: goto B11299;
      11323: goto B11323;
      11332: goto B11332;
      11351: goto B11351;
      11360: goto B11360;
      11374: goto B11374;
      11383: goto B11383;
      11392: goto B11392;
    else D.Trap('invalid continuation') end;
  B11251:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(11383); goto B11383 end else begin D.Step(11264); goto B11264 end;
  B11264:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(11360); goto B11360 end else begin D.Step(11279); goto B11279 end;
  B11279:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(11332); goto B11332 end else begin D.Step(11299); goto B11299 end;
  B11299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 11323;
    D.Invoke(D.Target(5),6);
    Exit;
  B11323:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11299); goto B11299 end else begin D.Step(11332); goto B11332 end;
  B11332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 11351;
    D.Invoke(D.Target(5),6);
    Exit;
  B11351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11279); goto B11279 end else begin D.Step(11360); goto B11360 end;
  B11360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 11374;
    D.Invoke(D.Target(5),6);
    Exit;
  B11374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11264); goto B11264 end else begin D.Step(11383); goto B11383 end;
  B11383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 11392;
    D.Invoke(D.Target(5),6);
    Exit;
  B11392:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B11393, B11410, B11411, B11414, B11424, B11432, B11437, B11440;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11393: goto B11393;
      11410: goto B11410;
      11411: goto B11411;
      11414: goto B11414;
      11424: goto B11424;
      11432: goto B11432;
      11437: goto B11437;
      11440: goto B11440;
    else D.Trap('invalid continuation') end;
  B11393:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+18);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    if v6=0 then begin D.Step(11411); goto B11411 end else begin D.Step(11410); goto B11410 end;
  B11410:
    D.ReturnFrame();
    Exit;
  B11411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(11424); goto B11424 end else begin D.Step(11414); goto B11414 end;
  B11414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+19)] := 2147483520;
    begin D.Step(11432); goto B11432 end;
  B11424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+20)] := 2147483520;
    begin D.Step(11432); goto B11432 end;
  B11432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11440); goto B11440 end else begin D.Step(11437); goto B11437 end;
  B11437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11440;
    D.Enter(94,D.Frame^);
    Exit;
  B11440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B11441;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      11441: goto B11441;
    else D.Trap('invalid continuation') end;
  B11441:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B11446, B11455, B11461, B11486, B11494, B11500, B11506, B11511, B11513, B11516;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      11446: goto B11446;
      11455: goto B11455;
      11461: goto B11461;
      11486: goto B11486;
      11494: goto B11494;
      11500: goto B11500;
      11506: goto B11506;
      11511: goto B11511;
      11513: goto B11513;
      11516: goto B11516;
    else D.Trap('invalid continuation') end;
  B11446:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(11461); goto B11461 end else begin D.Step(11455); goto B11455 end;
  B11455:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B11461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v12 := v10 and (v11);
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(11494); goto B11494 end else begin D.Step(11486); goto B11486 end;
  B11486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(11500); goto B11500 end;
  B11494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(11500); goto B11500 end;
  B11500:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11511); goto B11511 end end else begin D.Step(11506); goto B11506 end;
  B11506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 < 0);
    D.ResultWord(v4);
    begin D.Step(11511); goto B11511 end;
  B11511:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11516); goto B11516 end else begin D.Step(11513); goto B11513 end;
  B11513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    begin D.Step(11516); goto B11516 end;
  B11516:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B11519, B11528, B11535, B11537, B11554, B11556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      11519: goto B11519;
      11528: goto B11528;
      11535: goto B11535;
      11537: goto B11537;
      11554: goto B11554;
      11556: goto B11556;
    else D.Trap('invalid continuation') end;
  B11519:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    begin D.Step(11528); goto B11528 end;
  B11528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(11537); goto B11537 end else begin D.Step(11535); goto B11535 end;
  B11535:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*3);
    D.ForwardWords(v1,v9,3);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BoxesIntersect();
    v12 := D.Argument();
    if v12=0 then begin D.Step(11556); goto B11556 end else begin D.Step(11554); goto B11554 end;
  B11554:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B11556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(11528); goto B11528 end;
  end;
  procedure Routine56;
  label B11564, B11569, B11582, B11584, B11601;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      11564: goto B11564;
      11569: goto B11569;
      11582: goto B11582;
      11584: goto B11584;
      11601: goto B11601;
    else D.Trap('invalid continuation') end;
  B11564:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(11569); goto B11569 end;
  B11569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(11584); goto B11584 end else begin D.Step(11582); goto B11582 end;
  B11582:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*3);
    D.ForwardWords(v1,v9,3);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BoxesIntersect();
    v12 := D.Argument();
    if v12=0 then begin D.Step(11569); goto B11569 end else begin D.Step(11601); goto B11601 end;
  B11601:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B11603, B11615, B11622, B11627, B11639, B11649, B11655, B11660, B11662, B11669, B11684, B11729, B11747, B11753, B11757, B11759, B11763, B11769, B11772, B11778, B11781, B11794, B11804, B11822, B11837, B11840, B11848, B11852, B11859, B11870, B11901, B11926, B11951, B11981, B11994, B12005, B12011, B12041;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      11603: goto B11603;
      11615: goto B11615;
      11622: goto B11622;
      11627: goto B11627;
      11639: goto B11639;
      11649: goto B11649;
      11655: goto B11655;
      11660: goto B11660;
      11662: goto B11662;
      11669: goto B11669;
      11684: goto B11684;
      11729: goto B11729;
      11747: goto B11747;
      11753: goto B11753;
      11757: goto B11757;
      11759: goto B11759;
      11763: goto B11763;
      11769: goto B11769;
      11772: goto B11772;
      11778: goto B11778;
      11781: goto B11781;
      11794: goto B11794;
      11804: goto B11804;
      11822: goto B11822;
      11837: goto B11837;
      11840: goto B11840;
      11848: goto B11848;
      11852: goto B11852;
      11859: goto B11859;
      11870: goto B11870;
      11901: goto B11901;
      11926: goto B11926;
      11951: goto B11951;
      11981: goto B11981;
      11994: goto B11994;
      12005: goto B12005;
      12011: goto B12011;
      12041: goto B12041;
    else D.Trap('invalid continuation') end;
  B11603:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 2+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(11622); goto B11622 end else begin D.Step(11615); goto B11615 end;
  B11615:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(11639); goto B11639 end else begin D.Step(11627); goto B11627 end;
  B11627:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(Int64(v1)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+19)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(11649); goto B11649 end;
  B11639:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(Int64(v1)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(11649); goto B11649 end;
  B11649:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11660); goto B11660 end end else begin D.Step(11655); goto B11655 end;
  B11655:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 < 0);
    D.ResultWord(v4);
    begin D.Step(11660); goto B11660 end;
  B11660:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11669); goto B11669 end else begin D.Step(11662); goto B11662 end;
  B11662:
    D.Words[D.Global(3)] := 145;
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11669:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 11684;
    D.Enter(90,D.Frame^);
    Exit;
  B11684:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,9 and 31);
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := SarLongInt(v6,9 and 31);
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := SarLongInt(v10,9 and 31);
    v12 := LongInt(Int64(v11) + (10));
    D.Words[D.Check(Int64(v9)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := SarLongInt(v14,9 and 31);
    v16 := LongInt(Int64(v15) + (10));
    D.Words[D.Check(Int64(v13)+4)] := v16;
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Check(v20);
    if (0<0) or (0>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := LongInt(Int64(0) + (0));
    v24 := LongInt(Int64(v22) + (v23));
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := Ord(v18 > v25);
    if v26<>0 then begin D.ResultWord(1); begin D.Step(11757); goto B11757 end end else begin D.Step(11729); goto B11729 end;
  B11729:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(v4);
    if (0<0) or (0>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Check(v8);
    if (0<0) or (0>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Int64(0) + (0));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := Ord(v2 > v13);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(11757); goto B11757 end end else begin D.Step(11747); goto B11747 end;
  B11747:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11757); goto B11757 end end else begin D.Step(11753); goto B11753 end;
  B11753:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(11757); goto B11757 end;
  B11757:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11763); goto B11763 end else begin D.Step(11759); goto B11759 end;
  B11759:
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11763:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(11772); goto B11772 end else begin D.Step(11769); goto B11769 end;
  B11769:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(11772); goto B11772 end;
  B11772:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(11781); goto B11781 end else begin D.Step(11778); goto B11778 end;
  B11778:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(11781); goto B11781 end;
  B11781:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(v4);
    if (0<0) or (0>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v2 > v9);
    if v10=0 then begin D.Step(11804); goto B11804 end else begin D.Step(11794); goto B11794 end;
  B11794:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+3)] := v8;
    begin D.Step(11804); goto B11804 end;
  B11804:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(v4);
    if (0<0) or (0>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Check(v8);
    if (0<0) or (0>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Int64(0) + (0));
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := Ord(v2 > v13);
    if v14=0 then begin D.Step(11837); goto B11837 end else begin D.Step(11822); goto B11822 end;
  B11822:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(0) + (0));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v1)+4)] := v12;
    begin D.Step(11837); goto B11837 end;
  B11837:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(11840); goto B11840 end;
  B11840:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(12041); goto B12041 end else begin D.Step(11848); goto B11848 end;
  B11848:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(11852); goto B11852 end;
  B11852:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(12011); goto B12011 end else begin D.Step(11859); goto B11859 end;
  B11859:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(12005); goto B12005 end else begin D.Step(11870); goto B11870 end;
  B11870:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(v5) + (v5));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Check(v9);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := LongInt(Int64(v11) + (v11));
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := D.Check(v15);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := LongInt(Int64(v17) + (v17));
    v21 := LongInt(Int64(v19) + (v20));
    v22 := D.Words[D.Check(Int64(v21)+1)];
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+12)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v24 <= v25);
    if v26=0 then begin D.Step(11994); goto B11994 end else begin D.Step(11901); goto B11901 end;
  B11901:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Check(v8);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Check(v14);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Int64(v16) + (v16));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.Check(v20);
    if (v22<0) or (v22>D.Words[D.Check(v23+1)]) then D.Trap('dynamic array range');
    v24 := D.Words[v23];
    v25 := LongInt(Int64(v24) + (v22));
    D.Words[D.Check(D.Frame^+10)] := v25;
    begin D.Step(11926); goto B11926 end;
  B11926:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Global(6)];
    v8 := v6 and (v7);
    v9 := D.Check(v5);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := D.Words[D.Global(6)];
    v16 := v14 and (v15);
    v17 := D.Check(v12);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Check(Int64(v18)+Int64(v16)*3);
    D.ResultWord(v3);
    D.ResultWord(v19);
    D.BoxesIntersect();
    v20 := D.Argument();
    if v20=0 then begin D.Step(11981); goto B11981 end else begin D.Step(11951); goto B11951 end;
  B11951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Global(6)];
    v6 := v4 and (v5);
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := D.Words[D.Global(6)];
    v17 := v15 and (v16);
    v18 := D.Check(v13);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Check(Int64(v19)+Int64(v17)*3);
    D.ForwardWords(v10,v20,3);
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B11981:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(11926); goto B11926 end else begin D.Step(11994); goto B11994 end;
  B11994:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(11870); goto B11870 end else begin D.Step(12005); goto B12005 end;
  B12005:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(11852); goto B11852 end;
  B12011:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := SarLongInt(v7,1 and 31);
    D.Words[D.Check(Int64(v6)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.Check(Int64(v9)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := SarLongInt(v13,1 and 31);
    D.Words[D.Check(Int64(v12)+4)] := v14;
    begin D.Step(11840); goto B11840 end;
  B12041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B12060, B12073, B12081, B12088, B12095, B12123, B12148, B12173, B12202, B12215, B12229, B12239, B12277;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      12060: goto B12060;
      12073: goto B12073;
      12081: goto B12081;
      12088: goto B12088;
      12095: goto B12095;
      12123: goto B12123;
      12148: goto B12148;
      12173: goto B12173;
      12202: goto B12202;
      12215: goto B12215;
      12229: goto B12229;
      12239: goto B12239;
      12277: goto B12277;
    else D.Trap('invalid continuation') end;
  B12060:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 2+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := LongInt(Int64(v4) + (7));
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(12073); goto B12073 end;
  B12073:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(12277); goto B12277 end else begin D.Step(12081); goto B12081 end;
  B12081:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(12239); goto B12239 end else begin D.Step(12088); goto B12088 end;
  B12088:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(12229); goto B12229 end else begin D.Step(12095); goto B12095 end;
  B12095:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Check(v8);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Check(v14);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Int64(v16) + (v16));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    D.Words[D.Check(D.Frame^+10)] := v21;
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.Words[D.Check(Int64(v22)+7)];
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := Ord(v23 <= v24);
    if v25=0 then begin D.Step(12215); goto B12215 end else begin D.Step(12123); goto B12123 end;
  B12123:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Check(v8);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Check(v14);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Int64(v16) + (v16));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.Check(v20);
    if (v22<0) or (v22>D.Words[D.Check(v23+1)]) then D.Trap('dynamic array range');
    v24 := D.Words[v23];
    v25 := LongInt(Int64(v24) + (v22));
    D.Words[D.Check(D.Frame^+9)] := v25;
    begin D.Step(12148); goto B12148 end;
  B12148:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(6)];
    v8 := v6 and (v7);
    v9 := D.Check(v5);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := D.Words[D.Global(6)];
    v16 := v14 and (v15);
    v17 := D.Check(v12);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Check(Int64(v18)+Int64(v16)*3);
    D.ResultWord(v3);
    D.ResultWord(v19);
    D.BoxesIntersect();
    v20 := D.Argument();
    if v20=0 then begin D.Step(12202); goto B12202 end else begin D.Step(12173); goto B12173 end;
  B12173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(6)];
    v6 := v4 and (v5);
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := D.Words[D.Global(6)];
    v17 := v15 and (v16);
    v18 := D.Check(v13);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Check(Int64(v19)+Int64(v17)*3);
    D.ForwardWords(v10,v20,3);
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12202:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(12148); goto B12148 end else begin D.Step(12215); goto B12215 end;
  B12215:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (6));
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(12095); goto B12095 end else begin D.Step(12229); goto B12229 end;
  B12229:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (5));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(12081); goto B12081 end;
  B12239:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := SarLongInt(v11,1 and 31);
    D.Words[D.Check(Int64(v10)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    D.Words[D.Check(Int64(v15)+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := LongInt(Int64(v17) + (8));
    Inc(D.Words[D.Check(v18)],1);
    begin D.Step(12073); goto B12073 end;
  B12277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.Words[D.Global(2)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B12293, B12326, B12341;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      12293: goto B12293;
      12326: goto B12326;
      12341: goto B12341;
    else D.Trap('invalid continuation') end;
  B12293:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(Int64(v21) - (v23));
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := LongInt(Int64(v24) * (v25));
    v27 := Ord(v19 = v26);
    if v27=0 then begin D.ResultWord(0); begin D.Step(12341); goto B12341 end end else begin D.Step(12326); goto B12326 end;
  B12326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := Ord(v7 = v14);
    D.ResultWord(v15);
    begin D.Step(12341); goto B12341 end;
  B12341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B12342, B12358, B12362, B12368, B12373, B12375, B12377, B12411, B12416, B12418, B12423, B12426;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      12342: goto B12342;
      12358: goto B12358;
      12362: goto B12362;
      12368: goto B12368;
      12373: goto B12373;
      12375: goto B12375;
      12377: goto B12377;
      12411: goto B12411;
      12416: goto B12416;
      12418: goto B12418;
      12423: goto B12423;
      12426: goto B12426;
    else D.Trap('invalid continuation') end;
  B12342:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(12377); goto B12377 end else begin D.Step(12358); goto B12358 end;
  B12358:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12377); goto B12377 end else begin D.Step(12362); goto B12362 end;
  B12362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12375); goto B12375 end else begin D.Step(12368); goto B12368 end;
  B12368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12375); goto B12375 end else begin D.Step(12373); goto B12373 end;
  B12373:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12375:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 >= 0);
    if v26=0 then begin D.Step(12418); goto B12418 end else begin D.Step(12411); goto B12411 end;
  B12411:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(12418); goto B12418 end else begin D.Step(12416); goto B12416 end;
  B12416:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12418:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(12426); goto B12426 end else begin D.Step(12423); goto B12423 end;
  B12423:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B12426:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B12428, B12444, B12448, B12450, B12484, B12489, B12491, B12496, B12499;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      12428: goto B12428;
      12444: goto B12444;
      12448: goto B12448;
      12450: goto B12450;
      12484: goto B12484;
      12489: goto B12489;
      12491: goto B12491;
      12496: goto B12496;
      12499: goto B12499;
    else D.Trap('invalid continuation') end;
  B12428:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(12450); goto B12450 end else begin D.Step(12444); goto B12444 end;
  B12444:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12450); goto B12450 end else begin D.Step(12448); goto B12448 end;
  B12448:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 > 0);
    if v26=0 then begin D.Step(12491); goto B12491 end else begin D.Step(12484); goto B12484 end;
  B12484:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(12491); goto B12491 end else begin D.Step(12489); goto B12489 end;
  B12489:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12491:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(12499); goto B12499 end else begin D.Step(12496); goto B12496 end;
  B12496:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B12499:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B12501, B12519, B12532, B12542, B12550, B12563, B12568, B12580;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      12501: goto B12501;
      12519: goto B12519;
      12532: goto B12532;
      12542: goto B12542;
      12550: goto B12550;
      12563: goto B12563;
      12568: goto B12568;
      12580: goto B12580;
    else D.Trap('invalid continuation') end;
  B12501:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := v6 or (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(12532); goto B12532 end else begin D.Step(12519); goto B12519 end;
  B12519:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B12532:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12542;
    D.Enter(48,D.Frame^);
    Exit;
  B12542:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(12563); goto B12563 end else begin D.Step(12550); goto B12550 end;
  B12550:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B12563:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(12580); goto B12580 end else begin D.Step(12568); goto B12568 end;
  B12568:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B12580:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := RealBits(v17);
    v19 := RealBits(RealValue(v18) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v22) * (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := RealBits(v24);
    if RealValue(v25)=0 then D.Trap('real division by zero');
    v26 := RealBits(RealValue(v19) / RealValue(v25));
    v27 := Trunc(RealValue(v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B12616, B12624, B12630, B12636, B12642;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12616: goto B12616;
      12624: goto B12624;
      12630: goto B12630;
      12636: goto B12636;
      12642: goto B12642;
    else D.Trap('invalid continuation') end;
  B12616:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(12630); goto B12630 end else begin D.Step(12624); goto B12624 end;
  B12624:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B12630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(12642); goto B12642 end else begin D.Step(12636); goto B12636 end;
  B12636:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B12642:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+21)] := 32767;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+22)] := 32767;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(32768);
    D.Words[D.Check(Int64(v3)+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(32768);
    D.Words[D.Check(Int64(v5)+24)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+25)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+26)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B12681, B12690, B12696, B12702, B12708;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12681: goto B12681;
      12690: goto B12690;
      12696: goto B12696;
      12702: goto B12702;
      12708: goto B12708;
    else D.Trap('invalid continuation') end;
  B12681:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(12696); goto B12696 end else begin D.Step(12690); goto B12690 end;
  B12690:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B12696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(12708); goto B12708 end else begin D.Step(12702); goto B12702 end;
  B12702:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  B12708:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+21);
    D.ForwardWords(v1,v3,8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B12717, B12734, B12741, B12745, B12752, B12756, B12763, B12767, B12774, B12778;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12717: goto B12717;
      12734: goto B12734;
      12741: goto B12741;
      12745: goto B12745;
      12752: goto B12752;
      12756: goto B12756;
      12763: goto B12763;
      12767: goto B12767;
      12774: goto B12774;
      12778: goto B12778;
    else D.Trap('invalid continuation') end;
  B12717:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 12734;
    D.Enter(90,D.Frame^);
    Exit;
  B12734:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(12745); goto B12745 end else begin D.Step(12741); goto B12741 end;
  B12741:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(12745); goto B12745 end;
  B12745:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(12756); goto B12756 end else begin D.Step(12752); goto B12752 end;
  B12752:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    begin D.Step(12756); goto B12756 end;
  B12756:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(12767); goto B12767 end else begin D.Step(12763); goto B12763 end;
  B12763:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+23)] := v2;
    begin D.Step(12767); goto B12767 end;
  B12767:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(12778); goto B12778 end else begin D.Step(12774); goto B12774 end;
  B12774:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+24)] := v2;
    begin D.Step(12778); goto B12778 end;
  B12778:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B12779, B12809, B12815, B12822, B12841, B12852, B12856, B12870, B12876;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      12779: goto B12779;
      12809: goto B12809;
      12815: goto B12815;
      12822: goto B12822;
      12841: goto B12841;
      12852: goto B12852;
      12856: goto B12856;
      12870: goto B12870;
      12876: goto B12876;
    else D.Trap('invalid continuation') end;
  B12779:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (2));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(12);
    PC := 12809;
    D.Invoke(D.Target(5),6);
    Exit;
  B12809:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12822); goto B12822 end else begin D.Step(12815); goto B12815 end;
  B12815:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B12822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*3);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v9,v10,3);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := Ord(v12 <> 2147483520);
    if v13=0 then begin D.Step(12870); goto B12870 end else begin D.Step(12841); goto B12841 end;
  B12841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 12852;
    D.Enter(91,D.Frame^);
    Exit;
  B12852:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12870); goto B12870 end else begin D.Step(12856); goto B12856 end;
  B12856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(12);
    PC := 12870;
    D.Invoke(D.Target(5),6);
    Exit;
  B12870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12876;
    D.Enter(95,D.Frame^);
    Exit;
  B12876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := v5 and not (1073741824);
    D.Words[D.Check(Int64(v2)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := -(2);
    D.Words[D.Check(Int64(v9)+12)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B12895, B12909, B12914, B12917, B12920, B12938, B12944, B12962, B12966, B12969, B12975, B12981, B12999, B13018, B13038;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      12895: goto B12895;
      12909: goto B12909;
      12914: goto B12914;
      12917: goto B12917;
      12920: goto B12920;
      12938: goto B12938;
      12944: goto B12944;
      12962: goto B12962;
      12966: goto B12966;
      12969: goto B12969;
      12975: goto B12975;
      12981: goto B12981;
      12999: goto B12999;
      13018: goto B13018;
      13038: goto B13038;
    else D.Trap('invalid continuation') end;
  B12895:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(12914); goto B12914 end end else begin D.Step(12909); goto B12909 end;
  B12909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(12914); goto B12914 end;
  B12914:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12920); goto B12920 end else begin D.Step(12917); goto B12917 end;
  B12917:
    D.Trap('TRAP 72');
    Exit;
  B12920:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Check(v9);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Check(Int64(v13)+Int64(v11)*3);
    D.ResultWord(v6);
    D.ResultWord(v14);
    PC := 12938;
    D.Enter(95,D.Frame^);
    Exit;
  B12938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(12969); goto B12969 end else begin D.Step(12944); goto B12944 end;
  B12944:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*3);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 12962;
    D.Enter(88,D.Frame^);
    Exit;
  B12962:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12969); goto B12969 end else begin D.Step(12966); goto B12966 end;
  B12966:
    D.Trap('TRAP 72');
    Exit;
  B12969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(13018); goto B13018 end else begin D.Step(12975); goto B12975 end;
  B12975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(12999); goto B12999 end else begin D.Step(12981); goto B12981 end;
  B12981:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*3);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 12999;
    D.Enter(92,D.Frame^);
    Exit;
  B12999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*3);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*3);
    D.ForwardWords(v8,v15,3);
    begin D.Step(13018); goto B13018 end;
  B13018:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(12);
    PC := 13038;
    D.Invoke(D.Target(5),6);
    Exit;
  B13038:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := v5 and not (1073741824);
    D.Words[D.Check(Int64(v2)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := -(2);
    D.Words[D.Check(Int64(v9)+12)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B13057, B13087, B13094, B13101, B13113, B13123, B13130, B13142, B13152, B13212, B13231, B13235, B13241, B13247, B13255, B13263, B13333, B13372, B13374, B13391, B13397, B13414, B13420, B13439, B13445, B13464, B13468, B13470, B13477, B13486, B13489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50: LongInt;
  begin
    case PC of
      13057: goto B13057;
      13087: goto B13087;
      13094: goto B13094;
      13101: goto B13101;
      13113: goto B13113;
      13123: goto B13123;
      13130: goto B13130;
      13142: goto B13142;
      13152: goto B13152;
      13212: goto B13212;
      13231: goto B13231;
      13235: goto B13235;
      13241: goto B13241;
      13247: goto B13247;
      13255: goto B13255;
      13263: goto B13263;
      13333: goto B13333;
      13372: goto B13372;
      13374: goto B13374;
      13391: goto B13391;
      13397: goto B13397;
      13414: goto B13414;
      13420: goto B13420;
      13439: goto B13439;
      13445: goto B13445;
      13464: goto B13464;
      13468: goto B13468;
      13470: goto B13470;
      13477: goto B13477;
      13486: goto B13486;
      13489: goto B13489;
    else D.Trap('invalid continuation') end;
  B13057:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+21)] := v5;
    D.Words[D.Global(2)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(13094); goto B13094 end else begin D.Step(13087); goto B13087 end;
  B13087:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B13094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(13113); goto B13113 end else begin D.Step(13101); goto B13101 end;
  B13101:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(13123); goto B13123 end;
  B13113:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(13123); goto B13123 end;
  B13123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(13142); goto B13142 end else begin D.Step(13130); goto B13130 end;
  B13130:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(13152); goto B13152 end;
  B13142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(13152); goto B13152 end;
  B13152:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Check(D.Frame^+9);
    v9 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Check(D.Frame^+11);
    v11 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(Int64(v12)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := LongInt(RolDWord(Cardinal(v19),16 and 31));
    v21 := LongInt(Int64(v18) + (v20));
    D.Words[D.Check(Int64(v17)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := LongInt(Int64(v23) - (v25));
    D.Words[D.Check(D.Frame^+15)] := v26;
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(Int64(v27)+3)];
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := LongInt(Int64(v28) - (v30));
    D.Words[D.Check(D.Frame^+16)] := v31;
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Words[D.Check(Int64(v32)+3)];
    v34 := Ord((Cardinal(1)<32) and Odd(Cardinal(v33) shr (1 and 31)));
    v35 := Ord(v34=0);
    if v35=0 then begin D.Step(13489); goto B13489 end else begin D.Step(13212); goto B13212 end;
  B13212:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := v7 and (v9);
    v11 := Ord(v10=0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 13231;
    D.Enter(63,D.Frame^);
    Exit;
  B13231:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(13489); goto B13489 end else begin D.Step(13235); goto B13235 end;
  B13235:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13241;
    D.Enter(58,D.Frame^);
    Exit;
  B13241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(13477); goto B13477 end else begin D.Step(13247); goto B13247 end;
  B13247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(13477); goto B13477 end else begin D.Step(13255); goto B13255 end;
  B13255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(13477); goto B13477 end else begin D.Step(13263); goto B13263 end;
  B13263:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(8) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) * (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+14)] := v17;
    v18 := D.Words[D.Check(D.Frame^+15)];
    v19 := D.Words[D.Check(D.Frame^+19)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v20) - (v22));
    v24 := LongInt(Int64(v18) * (v23));
    v25 := D.Words[D.Check(D.Frame^+16)];
    v26 := D.Words[D.Check(D.Frame^+19)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := LongInt(Int64(v27) - (v29));
    v31 := LongInt(Int64(v25) * (v30));
    v32 := LongInt(Int64(v24) - (v31));
    v33 := Ord(v32 >= 0);
    v34 := D.Words[D.Check(D.Frame^+15)];
    v35 := D.Words[D.Check(D.Frame^+19)];
    v36 := D.Words[D.Check(Int64(v35)+3)];
    v37 := D.Words[D.Check(D.Frame^+7)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    v39 := LongInt(Int64(v36) - (v38));
    v40 := LongInt(Int64(v34) * (v39));
    v41 := D.Words[D.Check(D.Frame^+16)];
    v42 := D.Words[D.Check(D.Frame^+19)];
    v43 := D.Words[D.Check(Int64(v42)+2)];
    v44 := D.Words[D.Check(D.Frame^+7)];
    v45 := D.Words[D.Check(Int64(v44)+0)];
    v46 := LongInt(Int64(v43) - (v45));
    v47 := LongInt(Int64(v41) * (v46));
    v48 := LongInt(Int64(v40) - (v47));
    v49 := Ord(v48 >= 0);
    v50 := Ord(v33 <> v49);
    if v50=0 then begin D.ResultWord(0); begin D.Step(13372); goto B13372 end end else begin D.Step(13333); goto B13333 end;
  B13333:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v1) * (v6));
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := LongInt(Int64(v8) * (v13));
    v15 := LongInt(Int64(v7) - (v14));
    v16 := Ord(v15 >= 0);
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^+19)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := LongInt(Int64(v17) * (v22));
    v24 := D.Words[D.Check(D.Frame^+14)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(D.Frame^+19)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := LongInt(Int64(v24) * (v29));
    v31 := LongInt(Int64(v23) - (v30));
    v32 := Ord(v31 >= 0);
    v33 := Ord(v16 <> v32);
    D.ResultWord(v33);
    begin D.Step(13372); goto B13372 end;
  B13372:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(13468); goto B13468 end end else begin D.Step(13374); goto B13374 end;
  B13374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 13391;
    D.Enter(50,D.Frame^);
    Exit;
  B13391:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13468); goto B13468 end end else begin D.Step(13397); goto B13397 end;
  B13397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 13414;
    D.Enter(50,D.Frame^);
    Exit;
  B13414:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13468); goto B13468 end end else begin D.Step(13420); goto B13420 end;
  B13420:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 13439;
    D.Enter(50,D.Frame^);
    Exit;
  B13439:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13468); goto B13468 end end else begin D.Step(13445); goto B13445 end;
  B13445:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 13464;
    D.Enter(50,D.Frame^);
    Exit;
  B13464:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(13468); goto B13468 end;
  B13468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13477); goto B13477 end else begin D.Step(13470); goto B13470 end;
  B13470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ForwardWords(v1,v2,3);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B13477:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13486;
    D.Enter(64,D.Frame^);
    Exit;
  B13486:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13235); goto B13235 end else begin D.Step(13489); goto B13489 end;
  B13489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B13494, B13526, B13533, B13538, B13539, B13542, B13550, B13552, B13556, B13560, B13565, B13584, B13586, B13591, B13598, B13605, B13610, B13615, B13619, B13621, B13636, B13654, B13661, B13665, B13672, B13675, B13679, B13686, B13691, B13699, B13705, B13708, B13710, B13714, B13721, B13726, B13734, B13740, B13743, B13745, B13754, B13761, B13764, B13766, B13770, B13774, B13781, B13788, B13795, B13802, B13805, B13808, B13815, B13818, B13851, B13855, B13860;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      13494: goto B13494;
      13526: goto B13526;
      13533: goto B13533;
      13538: goto B13538;
      13539: goto B13539;
      13542: goto B13542;
      13550: goto B13550;
      13552: goto B13552;
      13556: goto B13556;
      13560: goto B13560;
      13565: goto B13565;
      13584: goto B13584;
      13586: goto B13586;
      13591: goto B13591;
      13598: goto B13598;
      13605: goto B13605;
      13610: goto B13610;
      13615: goto B13615;
      13619: goto B13619;
      13621: goto B13621;
      13636: goto B13636;
      13654: goto B13654;
      13661: goto B13661;
      13665: goto B13665;
      13672: goto B13672;
      13675: goto B13675;
      13679: goto B13679;
      13686: goto B13686;
      13691: goto B13691;
      13699: goto B13699;
      13705: goto B13705;
      13708: goto B13708;
      13710: goto B13710;
      13714: goto B13714;
      13721: goto B13721;
      13726: goto B13726;
      13734: goto B13734;
      13740: goto B13740;
      13743: goto B13743;
      13745: goto B13745;
      13754: goto B13754;
      13761: goto B13761;
      13764: goto B13764;
      13766: goto B13766;
      13770: goto B13770;
      13774: goto B13774;
      13781: goto B13781;
      13788: goto B13788;
      13795: goto B13795;
      13802: goto B13802;
      13805: goto B13805;
      13808: goto B13808;
      13815: goto B13815;
      13818: goto B13818;
      13851: goto B13851;
      13855: goto B13855;
      13860: goto B13860;
    else D.Trap('invalid continuation') end;
  B13494:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+18)] := v4;
    D.Words[D.Global(2)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(13539); goto B13539 end else begin D.Step(13526); goto B13526 end;
  B13526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13539); goto B13539 end else begin D.Step(13533); goto B13533 end;
  B13533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13539); goto B13539 end else begin D.Step(13538); goto B13538 end;
  B13538:
    D.ReturnFrame();
    Exit;
  B13539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(13556); goto B13556 end else begin D.Step(13542); goto B13542 end;
  B13542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13550;
    D.Enter(67,D.Frame^);
    Exit;
  B13550:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13556); goto B13556 end else begin D.Step(13552); goto B13552 end;
  B13552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B13556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13560;
    D.Enter(51,D.Frame^);
    Exit;
  B13560:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13565;
    D.Enter(57,D.Frame^);
    Exit;
  B13565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 13584;
    D.Enter(55,D.Frame^);
    Exit;
  B13584:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13818); goto B13818 end else begin D.Step(13586); goto B13586 end;
  B13586:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13591;
    D.Enter(58,D.Frame^);
    Exit;
  B13591:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13598); goto B13598 end;
  B13598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13605); goto B13605 end;
  B13605:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13766); goto B13766 end else begin D.Step(13610); goto B13610 end;
  B13610:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13766); goto B13766 end else begin D.Step(13615); goto B13615 end;
  B13615:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13619;
    D.Enter(47,D.Frame^);
    Exit;
  B13619:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13621); goto B13621 end;
  B13621:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 13636;
    D.Enter(48,D.Frame^);
    Exit;
  B13636:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 13654;
    D.Enter(48,D.Frame^);
    Exit;
  B13654:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13675); goto B13675 end else begin D.Step(13661); goto B13661 end;
  B13661:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13675); goto B13675 end else begin D.Step(13665); goto B13665 end;
  B13665:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13672); goto B13672 end;
  B13672:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B13675:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13710); goto B13710 end else begin D.Step(13679); goto B13679 end;
  B13679:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13686); goto B13686 end;
  B13686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(13699); goto B13699 end else begin D.Step(13691); goto B13691 end;
  B13691:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(13705); goto B13705 end;
  B13699:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(13705); goto B13705 end;
  B13705:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13708;
    D.Enter(62,D.Frame^);
    Exit;
  B13708:
    begin D.Step(13808); goto B13808 end;
  B13710:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13745); goto B13745 end else begin D.Step(13714); goto B13714 end;
  B13714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13721); goto B13721 end;
  B13721:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(13734); goto B13734 end else begin D.Step(13726); goto B13726 end;
  B13726:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(13740); goto B13740 end;
  B13734:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(13740); goto B13740 end;
  B13740:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13743;
    D.Enter(62,D.Frame^);
    Exit;
  B13743:
    begin D.Step(13808); goto B13808 end;
  B13745:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13754); goto B13754 end;
  B13754:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13761); goto B13761 end;
  B13761:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13764;
    D.Enter(62,D.Frame^);
    Exit;
  B13764:
    begin D.Step(13808); goto B13808 end;
  B13766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13770); goto B13770 end;
  B13770:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13774); goto B13774 end;
  B13774:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13781); goto B13781 end;
  B13781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13808); goto B13808 end else begin D.Step(13788); goto B13788 end;
  B13788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(13805); goto B13805 end else begin D.Step(13795); goto B13795 end;
  B13795:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(13805); goto B13805 end else begin D.Step(13802); goto B13802 end;
  B13802:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B13805:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13808;
    D.Enter(62,D.Frame^);
    Exit;
  B13808:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13815;
    D.Enter(56,D.Frame^);
    Exit;
  B13815:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13586); goto B13586 end else begin D.Step(13818); goto B13818 end;
  B13818:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v9)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.Words[D.Check(Int64(v12)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    D.Words[D.Check(Int64(v15)+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    D.Words[D.Check(Int64(v18)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+18)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 13851;
    D.Enter(57,D.Frame^);
    Exit;
  B13851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13855;
    D.Enter(51,D.Frame^);
    Exit;
  B13855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13860;
    D.Enter(61,D.Frame^);
    Exit;
  B13860:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B13861, B13894, B13899, B13910, B13913, B13919, B13928, B13934, B13941, B13946, B13949, B13968, B13990, B13997, B14001, B14062, B14077, B14093, B14099, B14123, B14129, B14132, B14147, B14163, B14169, B14193, B14199, B14201, B14205, B14210, B14217, B14233, B14239, B14241, B14248, B14264, B14270, B14272, B14276, B14281, B14288, B14304, B14310, B14312, B14319, B14335, B14341, B14343, B14352, B14361, B14368, B14371, B14378, B14380, B14384, B14389, B14398, B14407, B14415, B14423, B14430, B14434, B14442, B14443, B14446, B14452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49: LongInt;
  begin
    case PC of
      13861: goto B13861;
      13894: goto B13894;
      13899: goto B13899;
      13910: goto B13910;
      13913: goto B13913;
      13919: goto B13919;
      13928: goto B13928;
      13934: goto B13934;
      13941: goto B13941;
      13946: goto B13946;
      13949: goto B13949;
      13968: goto B13968;
      13990: goto B13990;
      13997: goto B13997;
      14001: goto B14001;
      14062: goto B14062;
      14077: goto B14077;
      14093: goto B14093;
      14099: goto B14099;
      14123: goto B14123;
      14129: goto B14129;
      14132: goto B14132;
      14147: goto B14147;
      14163: goto B14163;
      14169: goto B14169;
      14193: goto B14193;
      14199: goto B14199;
      14201: goto B14201;
      14205: goto B14205;
      14210: goto B14210;
      14217: goto B14217;
      14233: goto B14233;
      14239: goto B14239;
      14241: goto B14241;
      14248: goto B14248;
      14264: goto B14264;
      14270: goto B14270;
      14272: goto B14272;
      14276: goto B14276;
      14281: goto B14281;
      14288: goto B14288;
      14304: goto B14304;
      14310: goto B14310;
      14312: goto B14312;
      14319: goto B14319;
      14335: goto B14335;
      14341: goto B14341;
      14343: goto B14343;
      14352: goto B14352;
      14361: goto B14361;
      14368: goto B14368;
      14371: goto B14371;
      14378: goto B14378;
      14380: goto B14380;
      14384: goto B14384;
      14389: goto B14389;
      14398: goto B14398;
      14407: goto B14407;
      14415: goto B14415;
      14423: goto B14423;
      14430: goto B14430;
      14434: goto B14434;
      14442: goto B14442;
      14443: goto B14443;
      14446: goto B14446;
      14452: goto B14452;
    else D.Trap('invalid continuation') end;
  B13861:
    D.Reserve(18);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 7+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+18)] := v8;
    v9 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+19)] := v9;
    v10 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+20)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 13894;
    D.Enter(51,D.Frame^);
    Exit;
  B13894:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13899;
    D.Enter(57,D.Frame^);
    Exit;
  B13899:
    D.Words[D.Check(D.Frame^+21)] := 0;
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13910;
    D.Enter(55,D.Frame^);
    Exit;
  B13910:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14446); goto B14446 end else begin D.Step(13913); goto B13913 end;
  B13913:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13919;
    D.Enter(58,D.Frame^);
    Exit;
  B13919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(14430); goto B14430 end else begin D.Step(13928); goto B13928 end;
  B13928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14380); goto B14380 end else begin D.Step(13934); goto B13934 end;
  B13934:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14380); goto B14380 end else begin D.Step(13941); goto B13941 end;
  B13941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13946;
    D.Enter(47,D.Frame^);
    Exit;
  B13946:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14430); goto B14430 end else begin D.Step(13949); goto B13949 end;
  B13949:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 13968;
    D.Enter(49,D.Frame^);
    Exit;
  B13968:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 13990;
    D.Enter(49,D.Frame^);
    Exit;
  B13990:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14201); goto B14201 end else begin D.Step(13997); goto B13997 end;
  B13997:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14201); goto B14201 end else begin D.Step(14001); goto B14001 end;
  B14001:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v5) * (v10));
    v12 := D.Words[D.Check(D.Frame^+20)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+20)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v18) - (v20));
    v22 := LongInt(Int64(v16) * (v21));
    v23 := LongInt(Int64(v11) + (v22));
    D.Words[D.Check(D.Frame^+12)] := v23;
    v24 := D.Words[D.Check(D.Frame^+20)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(Int64(v26)+2)];
    v28 := LongInt(Int64(v25) - (v27));
    v29 := D.Words[D.Check(D.Frame^+20)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+2)];
    v33 := LongInt(Int64(v30) - (v32));
    v34 := LongInt(Int64(v28) * (v33));
    v35 := D.Words[D.Check(D.Frame^+20)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(Int64(v37)+3)];
    v39 := LongInt(Int64(v36) - (v38));
    v40 := D.Words[D.Check(D.Frame^+20)];
    v41 := D.Words[D.Check(Int64(v40)+1)];
    v42 := D.Words[D.Check(D.Frame^+4)];
    v43 := D.Words[D.Check(Int64(v42)+3)];
    v44 := LongInt(Int64(v41) - (v43));
    v45 := LongInt(Int64(v39) * (v44));
    v46 := LongInt(Int64(v34) + (v45));
    D.Words[D.Check(D.Frame^+13)] := v46;
    v47 := D.Words[D.Check(D.Frame^+12)];
    v48 := D.Words[D.Check(D.Frame^+13)];
    v49 := Ord(v47 < v48);
    if v49=0 then begin D.Step(14132); goto B14132 end else begin D.Step(14062); goto B14062 end;
  B14062:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+21)] := 1;
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v5);
    PC := 14077;
    D.Enter(62,D.Frame^);
    Exit;
  B14077:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 14093;
    D.Enter(57,D.Frame^);
    Exit;
  B14093:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14099;
    D.Enter(61,D.Frame^);
    Exit;
  B14099:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+20)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 14123;
    D.Enter(57,D.Frame^);
    Exit;
  B14123:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14129;
    D.Enter(61,D.Frame^);
    Exit;
  B14129:
    begin D.Step(14430); goto B14430 end;
  B14132:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+21)] := 1;
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v5);
    PC := 14147;
    D.Enter(62,D.Frame^);
    Exit;
  B14147:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 14163;
    D.Enter(57,D.Frame^);
    Exit;
  B14163:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14169;
    D.Enter(61,D.Frame^);
    Exit;
  B14169:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+20)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 14193;
    D.Enter(57,D.Frame^);
    Exit;
  B14193:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14199;
    D.Enter(61,D.Frame^);
    Exit;
  B14199:
    begin D.Step(14430); goto B14430 end;
  B14201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14272); goto B14272 end else begin D.Step(14205); goto B14205 end;
  B14205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(14241); goto B14241 end else begin D.Step(14210); goto B14210 end;
  B14210:
    D.Words[D.Check(D.Frame^+21)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 14217;
    D.Enter(62,D.Frame^);
    Exit;
  B14217:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 14233;
    D.Enter(57,D.Frame^);
    Exit;
  B14233:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14239;
    D.Enter(61,D.Frame^);
    Exit;
  B14239:
    begin D.Step(14430); goto B14430 end;
  B14241:
    D.Words[D.Check(D.Frame^+21)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 14248;
    D.Enter(62,D.Frame^);
    Exit;
  B14248:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 14264;
    D.Enter(57,D.Frame^);
    Exit;
  B14264:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14270;
    D.Enter(61,D.Frame^);
    Exit;
  B14270:
    begin D.Step(14430); goto B14430 end;
  B14272:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14343); goto B14343 end else begin D.Step(14276); goto B14276 end;
  B14276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(14312); goto B14312 end else begin D.Step(14281); goto B14281 end;
  B14281:
    D.Words[D.Check(D.Frame^+21)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 14288;
    D.Enter(62,D.Frame^);
    Exit;
  B14288:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 14304;
    D.Enter(57,D.Frame^);
    Exit;
  B14304:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14310;
    D.Enter(61,D.Frame^);
    Exit;
  B14310:
    begin D.Step(14430); goto B14430 end;
  B14312:
    D.Words[D.Check(D.Frame^+21)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 14319;
    D.Enter(62,D.Frame^);
    Exit;
  B14319:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 14335;
    D.Enter(57,D.Frame^);
    Exit;
  B14335:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14341;
    D.Enter(61,D.Frame^);
    Exit;
  B14341:
    begin D.Step(14430); goto B14430 end;
  B14343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14352); goto B14352 end;
  B14352:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(14368); goto B14368 end end else begin D.Step(14361); goto B14361 end;
  B14361:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(14368); goto B14368 end;
  B14368:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14371); goto B14371 end;
  B14371:
    D.Words[D.Check(D.Frame^+21)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 14378;
    D.Enter(62,D.Frame^);
    Exit;
  B14378:
    begin D.Step(14430); goto B14430 end;
  B14380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14384); goto B14384 end;
  B14384:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14389); goto B14389 end;
  B14389:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14398); goto B14398 end;
  B14398:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14407); goto B14407 end;
  B14407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14415); goto B14415 end;
  B14415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(14430); goto B14430 end else begin D.Step(14423); goto B14423 end;
  B14423:
    D.Words[D.Check(D.Frame^+21)] := 1;
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 14430;
    D.Enter(62,D.Frame^);
    Exit;
  B14430:
    v1 := D.Words[D.Check(D.Frame^+21)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(14443); goto B14443 end end else begin D.Step(14434); goto B14434 end;
  B14434:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14442;
    D.Enter(56,D.Frame^);
    Exit;
  B14442:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(14443); goto B14443 end;
  B14443:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13913); goto B13913 end else begin D.Step(14446); goto B14446 end;
  B14446:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13899); goto B13899 end else begin D.Step(14452); goto B14452 end;
  B14452:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B14455, B14467, B14472, B14483, B14546, B14581, B14583, B14598, B14604, B14619, B14625, B14640, B14646, B14661, B14665, B14667, B14669;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54: LongInt;
  begin
    case PC of
      14455: goto B14455;
      14467: goto B14467;
      14472: goto B14472;
      14483: goto B14483;
      14546: goto B14546;
      14581: goto B14581;
      14583: goto B14583;
      14598: goto B14598;
      14604: goto B14604;
      14619: goto B14619;
      14625: goto B14625;
      14640: goto B14640;
      14646: goto B14646;
      14661: goto B14661;
      14665: goto B14665;
      14667: goto B14667;
      14669: goto B14669;
    else D.Trap('invalid continuation') end;
  B14455:
    D.Reserve(5);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.BoxesIntersect();
    v6 := D.Argument();
    if v6=0 then begin D.Step(14669); goto B14669 end else begin D.Step(14467); goto B14467 end;
  B14467:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14472;
    D.Enter(58,D.Frame^);
    Exit;
  B14472:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := v3 and (v5);
    if v6=0 then begin D.Step(14669); goto B14669 end else begin D.Step(14483); goto B14483 end;
  B14483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(8) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) * (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+12)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(Int64(v21) - (v23));
    v25 := LongInt(Int64(v19) * (v24));
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+13)];
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    v32 := LongInt(Int64(v29) - (v31));
    v33 := LongInt(Int64(v27) * (v32));
    v34 := LongInt(Int64(v25) - (v33));
    v35 := Ord(v34 >= 0);
    v36 := D.Words[D.Check(D.Frame^)];
    v37 := D.Words[D.Check(Int64(v36)+12)];
    v38 := D.Words[D.Check(D.Frame^+7)];
    v39 := D.Words[D.Check(Int64(v38)+3)];
    v40 := D.Words[D.Check(D.Frame^+8)];
    v41 := D.Words[D.Check(Int64(v40)+1)];
    v42 := LongInt(Int64(v39) - (v41));
    v43 := LongInt(Int64(v37) * (v42));
    v44 := D.Words[D.Check(D.Frame^)];
    v45 := D.Words[D.Check(Int64(v44)+13)];
    v46 := D.Words[D.Check(D.Frame^+7)];
    v47 := D.Words[D.Check(Int64(v46)+2)];
    v48 := D.Words[D.Check(D.Frame^+8)];
    v49 := D.Words[D.Check(Int64(v48)+0)];
    v50 := LongInt(Int64(v47) - (v49));
    v51 := LongInt(Int64(v45) * (v50));
    v52 := LongInt(Int64(v43) - (v51));
    v53 := Ord(v52 >= 0);
    v54 := Ord(v35 <> v53);
    if v54=0 then begin D.ResultWord(0); begin D.Step(14581); goto B14581 end end else begin D.Step(14546); goto B14546 end;
  B14546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v1) * (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := LongInt(Int64(v8) * (v13));
    v15 := LongInt(Int64(v7) - (v14));
    v16 := Ord(v15 >= 0);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := LongInt(Int64(v17) * (v22));
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := LongInt(Int64(v24) * (v29));
    v31 := LongInt(Int64(v23) - (v30));
    v32 := Ord(v31 >= 0);
    v33 := Ord(v16 <> v32);
    D.ResultWord(v33);
    begin D.Step(14581); goto B14581 end;
  B14581:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(14665); goto B14665 end end else begin D.Step(14583); goto B14583 end;
  B14583:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 14598;
    D.Enter(50,D.Frame^);
    Exit;
  B14598:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14665); goto B14665 end end else begin D.Step(14604); goto B14604 end;
  B14604:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 14619;
    D.Enter(50,D.Frame^);
    Exit;
  B14619:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14665); goto B14665 end end else begin D.Step(14625); goto B14625 end;
  B14625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 14640;
    D.Enter(50,D.Frame^);
    Exit;
  B14640:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14665); goto B14665 end end else begin D.Step(14646); goto B14646 end;
  B14646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 14661;
    D.Enter(50,D.Frame^);
    Exit;
  B14661:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(14665); goto B14665 end;
  B14665:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14669); goto B14669 end else begin D.Step(14667); goto B14667 end;
  B14667:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B14669:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B14671, B14708, B14711, B14718, B14724, B14744, B14759, B14776, B14782, B14789, B14806, B14812, B14825, B14828, B14845, B14851, B14864, B14873, B14876, B14886, B14902, B14908, B14915, B14917, B14923, B14931, B14984, B14989, B14997, B15010, B15038, B15046, B15057, B15059, B15109, B15115, B15125, B15130, B15154, B15160, B15170, B15189, B15199, B15211, B15220, B15229;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      14671: goto B14671;
      14708: goto B14708;
      14711: goto B14711;
      14718: goto B14718;
      14724: goto B14724;
      14744: goto B14744;
      14759: goto B14759;
      14776: goto B14776;
      14782: goto B14782;
      14789: goto B14789;
      14806: goto B14806;
      14812: goto B14812;
      14825: goto B14825;
      14828: goto B14828;
      14845: goto B14845;
      14851: goto B14851;
      14864: goto B14864;
      14873: goto B14873;
      14876: goto B14876;
      14886: goto B14886;
      14902: goto B14902;
      14908: goto B14908;
      14915: goto B14915;
      14917: goto B14917;
      14923: goto B14923;
      14931: goto B14931;
      14984: goto B14984;
      14989: goto B14989;
      14997: goto B14997;
      15010: goto B15010;
      15038: goto B15038;
      15046: goto B15046;
      15057: goto B15057;
      15059: goto B15059;
      15109: goto B15109;
      15115: goto B15115;
      15125: goto B15125;
      15130: goto B15130;
      15154: goto B15154;
      15160: goto B15160;
      15170: goto B15170;
      15189: goto B15189;
      15199: goto B15199;
      15211: goto B15211;
      15220: goto B15220;
      15229: goto B15229;
    else D.Trap('invalid continuation') end;
  B14671:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := v8 and (1073741824);
    if v9=0 then begin D.Step(14711); goto B14711 end else begin D.Step(14708); goto B14708 end;
  B14708:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B14711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(14759); goto B14759 end else begin D.Step(14718); goto B14718 end;
  B14718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14744); goto B14744 end else begin D.Step(14724); goto B14724 end;
  B14724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(0)*3);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Check(v9);
    if (0<0) or (0>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(0)*3);
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := v13 or (8);
    D.Words[D.Check(Int64(v6)+2)] := v14;
    begin D.Step(14744); goto B14744 end;
  B14744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := v5 or (1073741824);
    D.Words[D.Check(Int64(v2)+3)] := v6;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B14759:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(12);
    PC := 14776;
    D.Invoke(D.Target(5),6);
    Exit;
  B14776:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14789); goto B14789 end else begin D.Step(14782); goto B14782 end;
  B14782:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B14789:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 14806;
    D.Invoke(D.Target(5),6);
    Exit;
  B14806:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14828); goto B14828 end else begin D.Step(14812); goto B14812 end;
  B14812:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 14825;
    D.Invoke(D.Target(5),6);
    Exit;
  B14825:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B14828:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 14845;
    D.Invoke(D.Target(5),6);
    Exit;
  B14845:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14876); goto B14876 end else begin D.Step(14851); goto B14851 end;
  B14851:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 14864;
    D.Invoke(D.Target(5),6);
    Exit;
  B14864:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 14873;
    D.Invoke(D.Target(5),6);
    Exit;
  B14873:
    D.Words[D.Global(2)] := 0;
    D.ReturnFrame();
    Exit;
  B14876:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(14902); goto B14902 end else begin D.Step(14886); goto B14886 end;
  B14886:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(14886); goto B14886 end else begin D.Step(14902); goto B14902 end;
  B14902:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(14908); goto B14908 end;
  B14908:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(15154); goto B15154 end else begin D.Step(14915); goto B14915 end;
  B14915:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(14917); goto B14917 end;
  B14917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14989); goto B14989 end else begin D.Step(14923); goto B14923 end;
  B14923:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(14984); goto B14984 end else begin D.Step(14931); goto B14931 end;
  B14931:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*3);
    D.ForwardWords(v8,v15,3);
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := D.Check(Int64(v16)+Int64(v17)*3);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+18)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := D.Check(Int64(v20)+Int64(v21)*3);
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := v24 and not (8);
    D.Words[D.Check(Int64(v19)+2)] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(D.Frame^+9)];
    if (v27<0) or (v27>v28) then D.Trap('range');
    D.Words[D.Check(Int64(v26)+(v27))] := 1;
    v29 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v29)],1);
    begin D.Step(14989); goto B14989 end;
  B14984:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(14917); goto B14917 end;
  B14989:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(15130); goto B15130 end else begin D.Step(14997); goto B14997 end;
  B14997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 15010;
    D.Enter(58,D.Frame^);
    Exit;
  B15010:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+13)] := v10;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(D.Frame^+19)] := v13;
    v14 := Ord(v13 >= 1);
    if v14=0 then begin D.Step(15125); goto B15125 end else begin D.Step(15038); goto B15038 end;
  B15038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(15115); goto B15115 end else begin D.Step(15046); goto B15046 end;
  B15046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+14)] := v7;
    PC := 15057;
    D.Enter(97,D.Frame^);
    Exit;
  B15057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15115); goto B15115 end else begin D.Step(15059); goto B15059 end;
  B15059:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v6))] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v8)+Int64(v9)*3);
    v12 := D.Words[D.Check(D.Frame^+14)];
    D.ForwardWords(v11,v12,3);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+18)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v14)*3);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+18)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>v19) then D.Trap('range');
    v20 := D.Check(Int64(v17)+Int64(v18)*3);
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := v21 and not (8);
    D.Words[D.Check(Int64(v16)+2)] := v22;
    v23 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+18)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := Ord(v24 > v25);
    if v26=0 then begin D.Step(15115); goto B15115 end else begin D.Step(15109); goto B15109 end;
  B15109:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(15130); goto B15130 end;
  B15115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15038); goto B15038 end else begin D.Step(15125); goto B15125 end;
  B15125:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(14989); goto B14989 end;
  B15130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v6)+Int64(v8)*3);
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := v11 or (8);
    D.Words[D.Check(Int64(v5)+2)] := v12;
    begin D.Step(14908); goto B14908 end;
  B15154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(15199); goto B15199 end else begin D.Step(15160); goto B15160 end;
  B15160:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(15199); goto B15199 end else begin D.Step(15170); goto B15170 end;
  B15170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v4)*3);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v10)+(v11))];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 15189;
    D.Enter(92,D.Frame^);
    Exit;
  B15189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15170); goto B15170 end else begin D.Step(15199); goto B15199 end;
  B15199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 15211;
    D.Invoke(D.Target(5),6);
    Exit;
  B15211:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15220;
    D.Invoke(D.Target(5),6);
    Exit;
  B15220:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15229;
    D.Invoke(D.Target(5),6);
    Exit;
  B15229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(D.Frame^+6);
    D.ForwardWords(v3,v4,2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := v9 or (1073741824);
    D.Words[D.Check(Int64(v6)+3)] := v10;
    D.Words[D.Global(2)] := 1;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := -(2);
    D.Words[D.Check(Int64(v13)+12)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B15258, B15269, B15277, B15281, B15284, B15288, B15291, B15303, B15315, B15319, B15328;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      15258: goto B15258;
      15269: goto B15269;
      15277: goto B15277;
      15281: goto B15281;
      15284: goto B15284;
      15288: goto B15288;
      15291: goto B15291;
      15303: goto B15303;
      15315: goto B15315;
      15319: goto B15319;
      15328: goto B15328;
    else D.Trap('invalid continuation') end;
  B15258:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(15277); goto B15277 end else begin D.Step(15269); goto B15269 end;
  B15269:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15281;
    D.Enter(51,D.Frame^);
    Exit;
  B15281:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 15284;
    D.Enter(96,D.Frame^);
    Exit;
  B15284:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15291); goto B15291 end else begin D.Step(15288); goto B15288 end;
  B15288:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B15291:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(15328); goto B15328 end else begin D.Step(15303); goto B15303 end;
  B15303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := 8 and (v7);
    if v8=0 then begin D.Step(15319); goto B15319 end else begin D.Step(15315); goto B15315 end;
  B15315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(15319); goto B15319 end;
  B15319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15303); goto B15303 end else begin D.Step(15328); goto B15328 end;
  B15328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B15330, B15336, B15340, B15342, B15347, B15354, B15356, B15369, B15374;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      15330: goto B15330;
      15336: goto B15336;
      15340: goto B15340;
      15342: goto B15342;
      15347: goto B15347;
      15354: goto B15354;
      15356: goto B15356;
      15369: goto B15369;
      15374: goto B15374;
    else D.Trap('invalid continuation') end;
  B15330:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 15336;
    D.Enter(96,D.Frame^);
    Exit;
  B15336:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15342); goto B15342 end else begin D.Step(15340); goto B15340 end;
  B15340:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B15342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(15347); goto B15347 end;
  B15347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(15356); goto B15356 end else begin D.Step(15354); goto B15354 end;
  B15354:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B15356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*3);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := 8 and (v8);
    if v9=0 then begin D.Step(15374); goto B15374 end else begin D.Step(15369); goto B15369 end;
  B15369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B15374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(15347); goto B15347 end;
  end;
  procedure Routine54;
  label B15380, B15394, B15401, B15403, B15416, B15421;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      15380: goto B15380;
      15394: goto B15394;
      15401: goto B15401;
      15403: goto B15403;
      15416: goto B15416;
      15421: goto B15421;
    else D.Trap('invalid continuation') end;
  B15380:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(15394); goto B15394 end;
  B15394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(15403); goto B15403 end else begin D.Step(15401); goto B15401 end;
  B15401:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B15403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*3);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := 8 and (v8);
    if v9=0 then begin D.Step(15421); goto B15421 end else begin D.Step(15416); goto B15416 end;
  B15416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B15421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(15394); goto B15394 end;
  end;
  procedure Routine0;
  label B15427;
  begin
    case PC of
      15427: goto B15427;
    else D.Trap('invalid continuation') end;
  B15427:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(9)] := 32768;
    D.Words[D.Global(6)] := 65535;
    D.Words[D.Global(8)] := 4095;
    D.Words[D.Global(7)] := 255;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    392..512: Routine68;
    513..778: Routine1;
    781..807: Routine4;
    813..911: Routine2;
    929..1253: Routine69;
    1254..1393: Routine3;
    1394..1525: Routine5;
    1532..1590: Routine6;
    1593..1621: Routine7;
    1634..1662: Routine8;
    1673..1738: Routine9;
    1747..1792: Routine71;
    1799..1844: Routine72;
    1851..2160: Routine70;
    2163..2196: Routine74;
    2203..2236: Routine75;
    2243..2551: Routine73;
    2554..2586: Routine77;
    2593..2625: Routine78;
    2632..2834: Routine76;
    2837..3161: Routine81;
    3162..3166: Routine80;
    3167..3176: Routine82;
    3177..3186: Routine83;
    3187..3852: Routine79;
    3860..3928: Routine13;
    3931..4078: Routine84;
    4079..4265: Routine85;
    4266..4356: Routine86;
    4357..4660: Routine87;
    4661..4803: Routine14;
    4810..5074: Routine23;
    5095..5553: Routine24;
    5562..5577: Routine31;
    5584..5599: Routine32;
    5606..5621: Routine33;
    5627..5642: Routine34;
    5648..5871: Routine27;
    5879..5933: Routine25;
    5955..5999: Routine28;
    6002..6017: Routine26;
    6026..6091: Routine29;
    6100..6127: Routine30;
    6138..6674: Routine15;
    6681..6770: Routine89;
    6771..7045: Routine16;
    7046..7261: Routine17;
    7283..7375: Routine18;
    7378..7417: Routine19;
    7424..7489: Routine20;
    7498..8148: Routine21;
    8165..8201: Routine22;
    8218..8392: Routine35;
    8400..8591: Routine36;
    8600..8720: Routine37;
    8724..8843: Routine38;
    8847..8887: Routine39;
    8906..8955: Routine40;
    8969..9009: Routine41;
    9028..9077: Routine42;
    9091..9131: Routine43;
    9150..9199: Routine44;
    9213..9253: Routine45;
    9272..9321: Routine46;
    9335..9558: Routine57;
    9593..9593: Routine90;
    9633..9755: Routine58;
    9778..9994: Routine91;
    10024..10297: Routine88;
    10300..10493: Routine92;
    10521..10668: Routine93;
    10669..11246: Routine10;
    11251..11392: Routine94;
    11393..11440: Routine12;
    11441..11441: Routine11;
    11446..11516: Routine51;
    11519..11556: Routine55;
    11564..11601: Routine56;
    11603..12041: Routine63;
    12060..12277: Routine64;
    12293..12341: Routine47;
    12342..12426: Routine48;
    12428..12499: Routine49;
    12501..12580: Routine50;
    12616..12642: Routine59;
    12681..12708: Routine60;
    12717..12778: Routine95;
    12779..12876: Routine61;
    12895..13038: Routine62;
    13057..13489: Routine67;
    13494..13860: Routine65;
    13861..14452: Routine66;
    14455..14669: Routine97;
    14671..15229: Routine96;
    15258..15328: Routine52;
    15330..15374: Routine53;
    15380..15421: Routine54;
    15427..15427: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

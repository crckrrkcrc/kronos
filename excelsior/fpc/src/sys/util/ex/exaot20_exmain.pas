unit ExAot20_exMain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/exMain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init20(var Image: TCodeModule);
procedure Run20(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init20(var Image: TCodeModule);
  const DataBytes: array[0..1027] of Byte = (
    101,120,77,97,105,110,0,0,37,124,49,49,46,49,49,115,0,0,0,0,32,37,50,100,58,37,36,50,100,32,112,46,
    109,46,32,0,32,37,50,100,58,37,36,50,100,32,97,46,109,46,32,0,74,97,110,70,101,98,77,97,114,65,112,114,
    77,97,121,74,117,110,74,117,108,65,117,103,83,101,112,79,99,116,78,111,118,68,101,99,0,0,0,0,37,36,48,50,
    100,45,37,51,46,51,46,42,115,45,37,48,50,100,0,0,81,85,73,84,32,87,73,84,72,79,85,84,32,87,82,73,
    84,73,78,71,63,32,0,0,71,32,79,32,76,32,68,0,66,32,82,32,79,32,78,32,90,32,69,0,32,235,238,239,
    240,235,225,32,228,236,241,32,237,225,235,242,239,243,225,32,45,62,32,0,78,79,32,66,69,71,73,78,47,69,78,68,
    32,77,65,82,75,69,82,0,65,82,69,65,83,32,79,86,69,82,76,65,80,44,32,73,78,83,69,82,84,73,79,78,
    32,73,77,80,79,83,83,73,66,76,69,0,69,88,67,85,83,69,44,32,78,79,84,32,73,77,80,76,69,77,69,78,
    84,69,68,0,70,79,82,77,65,84,73,78,71,0,0,0,70,79,82,77,65,84,73,78,71,0,0,0,76,69,70,84,
    32,61,32,37,100,0,0,0,82,73,71,72,84,32,61,32,37,100,0,0,68,69,76,84,65,32,61,32,37,100,0,0,
    80,97,116,116,101,114,110,32,110,111,116,32,102,111,117,110,100,32,0,0,250,225,237,229,238,233,244,248,32,40,89,47,
    78,41,32,32,124,32,32,240,242,229,235,242,225,244,233,244,248,32,40,81,41,32,32,124,32,32,247,243,229,32,239,243,
    244,225,236,248,238,249,229,32,40,65,41,32,63,32,0,0,80,97,116,116,101,114,110,32,110,111,116,32,102,111,117,110,
    100,0,0,0,0,0,0,0,37,124,42,46,42,115,0,0,37,124,42,46,42,115,32,46,46,46,0,0,37,115,0,0,
    37,115,0,0,76,30,0,0,68,30,0,0,81,30,0,0,0,0,0,0,100,32,0,0,2,30,0,0,31,20,0,0,
    66,20,0,0,88,30,0,0,228,30,0,0,221,20,0,0,77,21,0,0,168,21,0,0,243,21,0,0,43,22,0,0,
    99,22,0,0,35,23,0,0,63,23,0,0,80,23,0,0,6,25,0,0,119,25,0,0,165,25,0,0,185,25,0,0,
    209,25,0,0,226,25,0,0,230,25,0,0,191,26,0,0,220,27,0,0,120,28,0,0,159,28,0,0,197,28,0,0,
    214,28,0,0,227,28,0,0,124,29,0,0,187,29,0,0,191,29,0,0,199,29,0,0,215,29,0,0,219,29,0,0,
    195,29,0,0,203,29,0,0,207,29,0,0,211,29,0,0,50,30,0,0,188,31,0,0,193,31,0,0,214,31,0,0,
    23,32,0,0,54,4,0,0,85,4,0,0,147,4,0,0,159,31,0,0,169,31,0,0,217,15,0,0,44,19,0,0,
    173,5,0,0,182,5,0,0,191,5,0,0,41,5,0,0,56,5,0,0,71,5,0,0,83,5,0,0,176,4,0,0,
    244,4,0,0,236,6,0,0,145,8,0,0,116,9,0,0,180,11,0,0,100,12,0,0,78,13,0,0,236,14,0,0,
    151,14,0,0,46,15,0,0,104,15,0,0,162,15,0,0,40,2,0,0,66,3,0,0,217,2,0,0,69,32,0,0,
    49,30,0,0,45,24,0,0,187,23,0,0,212,5,0,0,33,4,0,0,72,3,0,0,49,32,0,0,16,2,0,0,
    31,2,0,0,88,2,0,0,76,3,0,0,168,3,0,0,223,3,0,0,18,4,0,0,41,4,0,0,1,5,0,0,
    14,5,0,0,27,5,0,0,40,5,0,0,95,5,0,0,135,5,0,0,216,5,0,0,38,6,0,0,99,6,0,0,
    240,30,0,0,102,6,0,0,36,7,0,0,12,9,0,0,194,9,0,0,170,13,0,0,211,13,0,0,48,14,0,0,
    0,25,0,0,98,20,0,0,80,16,0,0,223,17,0,0,97,16,0,0,122,16,0,0,83,17,0,0,176,19,0,0,
    107,20,0,0,35,21,0,0,41,21,0,0,52,21,0,0,135,22,0,0,145,22,0,0,181,22,0,0,88,24,0,0,
    131,24,0,0,174,24,0,0,234,25,0,0,0,26,0,0,118,26,0,0,71,27,0,0,173,27,0,0,223,29,0,0,
    54,32,0,0,20,0,0,0,65,0,0,0,16,0,0,0,16,0,0,0,9,0,0,0,65,0,0,0,8,0,0,0,
    65,0,0,0);

  begin with Image do begin
    Name := 'exMain'; Path := Name+'.pas';
    Pool := 117; Procs := 132; Code := Procs;
    Multi := 4; Extra := 211;
    Globals := 38; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 43;
    Imports[2].Target := 34;
    Imports[3].Target := 6;
    Imports[4].Target := 7;
    Imports[5].Target := 61;
    Imports[6].Target := 15;
    Imports[7].Target := 18;
    Imports[8].Target := 17;
    Imports[9].Target := 32;
    Imports[10].Target := 44;
    Imports[11].Target := 62;
    Imports[12].Target := 63;
  end end;

procedure Run20(var PC: Integer; const D: TDirectContext);
  procedure Routine82;
  label B528, B531, B534, B542;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      528: goto B528;
      531: goto B531;
      534: goto B534;
      542: goto B542;
    else D.Trap('invalid continuation') end;
  B528:
    PC := 531;
    D.Invoke(D.Target(8),4);
    Exit;
  B531:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(542); goto B542 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 542;
    D.Invoke(D.Target(5),63);
    Exit;
  B542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B543;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      543: goto B543;
    else D.Trap('invalid continuation') end;
  B543:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3 < 32);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B552, B587, B597, B599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      552: goto B552;
      587: goto B587;
      597: goto B597;
      599: goto B599;
    else D.Trap('invalid continuation') end;
  B552:
    D.Reserve(4);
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
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 15;
    v11 := D.Pool()+2;
    D.ResultWord(v11);
    D.ResultWord(8);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 587;
    D.Invoke(D.Target(11),4);
    Exit;
  B587:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 597;
    D.Invoke(D.Target(5),61);
    Exit;
  B597:
    PC := 599;
    D.Enter(82,D.Frame^);
    Exit;
  B599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B600, B608, B610, B611, B619, B626, B627, B630, B657, B661, B664, B691, B695, B722, B724, B728;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      600: goto B600;
      608: goto B608;
      610: goto B610;
      611: goto B611;
      619: goto B619;
      626: goto B626;
      627: goto B627;
      630: goto B630;
      657: goto B657;
      661: goto B661;
      664: goto B664;
      691: goto B691;
      695: goto B695;
      722: goto B722;
      724: goto B724;
      728: goto B728;
    else D.Trap('invalid continuation') end;
  B600:
    D.Reserve(5);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 608;
    D.Invoke(D.Target(8),3);
    Exit;
  B608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(611); goto B611 end else begin D.Step(610); goto B610 end;
  B610:
    D.ReturnFrame();
    Exit;
  B611:
    v1 := D.Words[D.Global(4)];
    v2 := KronosDivide(v1,60,kdDiv);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 619;
    D.Invoke(D.Target(12),1);
    Exit;
  B619:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := KronosDivide(v2,60,kdDiv);
    v4 := D.Argument();
    v5 := Ord(v4 = v3);
    if v5=0 then begin D.Step(627); goto B627 end else begin D.Step(626); goto B626 end;
  B626:
    D.ReturnFrame();
    Exit;
  B627:
    PC := 630;
    D.Invoke(D.Target(12),1);
    Exit;
  B630:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := KronosDivide(v1,3600,kdDiv);
    v3 := KronosDivide(v2,24,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 12);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := KronosDivide(v5,60,kdDiv);
    v7 := KronosDivide(v6,60,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 <> 12);
    if v9=0 then begin D.Step(661); goto B661 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,12,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(695); goto B695 end else begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 691;
    D.Invoke(D.Target(11),4);
    Exit;
  B691:
    D.Release(4);
    begin D.Step(724); goto B724 end;
  B695:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+9;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 722;
    D.Invoke(D.Target(11),4);
    Exit;
  B722:
    D.Release(4);
    begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 728;
    D.Enter(71,D.Frame^);
    Exit;
  B728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B729, B737, B759, B804, B808, B813, B820, B828, B833;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      729: goto B729;
      737: goto B737;
      759: goto B759;
      804: goto B804;
      808: goto B808;
      813: goto B813;
      820: goto B820;
      828: goto B828;
      833: goto B833;
    else D.Trap('invalid continuation') end;
  B729:
    D.Reserve(10);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 737;
    D.Invoke(D.Target(12),1);
    Exit;
  B737:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+11);
    v9 := D.Check(D.Frame^+12);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 759;
    D.Invoke(D.Target(12),9);
    Exit;
  B759:
    D.Release(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+23;
    D.ResultWord(v4);
    D.ResultWord(18);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := LongInt(Int64(v8) * (3));
    D.Words[D.Check(Int64(v5)+1)] := v9;
    v10 := D.Pool()+13;
    D.Words[D.Check(Int64(v5)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := KronosDivide(v11,100,kdMod);
    D.Words[D.Check(Int64(v5)+3)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 804;
    D.Invoke(D.Target(11),4);
    Exit;
  B804:
    D.Release(6);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(833); goto B833 end else begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(833); goto B833 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 828;
    D.Invoke(D.Target(5),21);
    Exit;
  B828:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(808); goto B808 end;
  B833:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B834, B839;
  var v1: LongInt;
  begin
    case PC of
      834: goto B834;
      839: goto B839;
    else D.Trap('invalid continuation') end;
  B834:
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    PC := 839;
    D.Enter(84,D.Frame^);
    Exit;
  B839:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B840;
  var v1, v2: LongInt;
  begin
    case PC of
      840: goto B840;
    else D.Trap('invalid continuation') end;
  B840:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B844, B850, B851, B856, B859, B860, B869, B877, B884, B889, B894, B900, B904, B906, B914, B918, B920, B924, B930, B932, B935;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      844: goto B844;
      850: goto B850;
      851: goto B851;
      856: goto B856;
      859: goto B859;
      860: goto B860;
      869: goto B869;
      877: goto B877;
      884: goto B884;
      889: goto B889;
      894: goto B894;
      900: goto B900;
      904: goto B904;
      906: goto B906;
      914: goto B914;
      918: goto B918;
      920: goto B920;
      924: goto B924;
      930: goto B930;
      932: goto B932;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B844:
    D.Reserve(2);
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(850); goto B850 end;
  B850:
    D.ReturnFrame();
    Exit;
  B851:
    v1 := D.ExternalWord(D.Target(3),20);
    D.Store(v1);
    PC := 856;
    D.IndirectCall();
    Exit;
  B856:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(860); goto B860 end else begin D.Step(859); goto B859 end;
  B859:
    D.ReturnFrame();
    Exit;
  B860:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    PC := 869;
    D.Invoke(D.Target(10),15);
    Exit;
  B869:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 877;
    D.Invoke(D.Target(7),3);
    Exit;
  B877:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 >= 192);
    if v2=0 then begin D.Step(889); goto B889 end else begin D.Step(884); goto B884 end;
  B884:
    D.Words[D.Check(D.Frame^+4)] := 78;
    begin D.Step(894); goto B894 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(904); goto B904 end end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Argument();
    if v1=0 then begin D.Step(869); goto B869 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(920); goto B920 end else begin D.Step(914); goto B914 end;
  B914:
    D.ResultWord(1);
    PC := 918;
    D.Invoke(D.Target(10),15);
    Exit;
  B918:
    begin D.Step(924); goto B924 end;
  B920:
    D.ResultWord(0);
    PC := 924;
    D.Invoke(D.Target(10),15);
    Exit;
  B924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 89);
    if v2=0 then begin D.Step(935); goto B935 end else begin D.Step(930); goto B930 end;
  B930:
    PC := 932;
    D.Enter(74,D.Frame^);
    Exit;
  B932:
    D.Finished^ := True;
    Exit;
  B935:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B936, B940, B942, B947, B951, B954, B963, B967, B970, B972, B977, B983, B985, B988;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      936: goto B936;
      940: goto B940;
      942: goto B942;
      947: goto B947;
      951: goto B951;
      954: goto B954;
      963: goto B963;
      967: goto B967;
      970: goto B970;
      972: goto B972;
      977: goto B977;
      983: goto B983;
      985: goto B985;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B936:
    v1 := D.Argument();
    D.Store(v1);
    PC := 940;
    D.Invoke(D.Target(8),4);
    Exit;
  B940:
    v1 := D.Argument();
    if v1=0 then begin D.Step(951); goto B951 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 947;
    D.Invoke(D.Target(8),7);
    Exit;
  B947:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(967); goto B967 end;
  B951:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(963); goto B963 end else begin D.Step(954); goto B954 end;
  B954:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Global(5)] := 0;
    begin D.Step(967); goto B967 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 967;
    D.Invoke(D.Target(10),1);
    Exit;
  B967:
    PC := 970;
    D.Invoke(D.Target(8),3);
    Exit;
  B970:
    v1 := D.Argument();
    if v1=0 then begin D.Step(977); goto B977 end else begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 977;
    D.Invoke(D.Target(8),2);
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(988); goto B988 end else begin D.Step(983); goto B983 end;
  B983:
    PC := 985;
    D.Enter(85,D.Frame^);
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(988); goto B988 end;
  B988:
    D.Words[D.Global(5)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B991, B994, B996, B999, B1001, B1004, B1007, B1011, B1014, B1018, B1022, B1027, B1032, B1036;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      991: goto B991;
      994: goto B994;
      996: goto B996;
      999: goto B999;
      1001: goto B1001;
      1004: goto B1004;
      1007: goto B1007;
      1011: goto B1011;
      1014: goto B1014;
      1018: goto B1018;
      1022: goto B1022;
      1027: goto B1027;
      1032: goto B1032;
      1036: goto B1036;
    else D.Trap('invalid continuation') end;
  B991:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(996); goto B996 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B996:
    PC := 999;
    D.Invoke(D.Target(8),4);
    Exit;
  B999:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1007); goto B1007 end else begin D.Step(1001); goto B1001 end;
  B1001:
    PC := 1004;
    D.Invoke(D.Target(8),8);
    Exit;
  B1004:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1007:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1011); goto B1011 end;
  B1011:
    PC := 1014;
    D.Invoke(D.Target(10),5);
    Exit;
  B1014:
    v1 := D.Argument();
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1018); goto B1018 end;
  B1018:
    D.Words[D.Global(5)] := 0;
    begin D.Step(1027); goto B1027 end;
  B1022:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 1027;
    D.Invoke(D.Target(10),1);
    Exit;
  B1027:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1032); goto B1032 end;
  B1032:
    D.Words[D.Global(5)] := 0;
    PC := 1036;
    D.Enter(85,D.Frame^);
    Exit;
  B1036:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 <> 0);
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B1042, B1046, B1048, B1049, B1051, B1054;
  var v1: LongInt;
  begin
    case PC of
      1042: goto B1042;
      1046: goto B1046;
      1048: goto B1048;
      1049: goto B1049;
      1051: goto B1051;
      1054: goto B1054;
    else D.Trap('invalid continuation') end;
  B1042:
    D.Words[D.Global(3)] := 1;
    PC := 1046;
    D.Enter(87,D.Frame^);
    Exit;
  B1046:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1048); goto B1048 end;
  B1048:
    D.ReturnFrame();
    Exit;
  B1049:
    PC := 1051;
    D.Enter(82,D.Frame^);
    Exit;
  B1051:
    PC := 1054;
    D.Invoke(D.Target(5),64);
    Exit;
  B1054:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B1057, B1059, B1062;
  begin
    case PC of
      1057: goto B1057;
      1059: goto B1059;
      1062: goto B1062;
    else D.Trap('invalid continuation') end;
  B1057:
    PC := 1059;
    D.Enter(82,D.Frame^);
    Exit;
  B1059:
    PC := 1062;
    D.Invoke(D.Target(5),64);
    Exit;
  B1062:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B1065, B1068, B1070, B1073, B1074, B1077;
  var v1: LongInt;
  begin
    case PC of
      1065: goto B1065;
      1068: goto B1068;
      1070: goto B1070;
      1073: goto B1073;
      1074: goto B1074;
      1077: goto B1077;
    else D.Trap('invalid continuation') end;
  B1065:
    PC := 1068;
    D.Invoke(D.Target(8),4);
    Exit;
  B1068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1074); goto B1074 end else begin D.Step(1070); goto B1070 end;
  B1070:
    PC := 1073;
    D.Invoke(D.Target(8),8);
    Exit;
  B1073:
    D.ReturnFrame();
    Exit;
  B1074:
    PC := 1077;
    D.Invoke(D.Target(10),5);
    Exit;
  B1077:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B1078, B1082, B1084, B1087, B1088, B1091, B1097, B1099, B1105, B1108;
  var v1: LongInt;
  begin
    case PC of
      1078: goto B1078;
      1082: goto B1082;
      1084: goto B1084;
      1087: goto B1087;
      1088: goto B1088;
      1091: goto B1091;
      1097: goto B1097;
      1099: goto B1099;
      1105: goto B1105;
      1108: goto B1108;
    else D.Trap('invalid continuation') end;
  B1078:
    v1 := D.Argument();
    D.Store(v1);
    PC := 1082;
    D.Invoke(D.Target(8),3);
    Exit;
  B1082:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1088); goto B1088 end else begin D.Step(1084); goto B1084 end;
  B1084:
    PC := 1087;
    D.Invoke(D.Target(5),3);
    Exit;
  B1087:
    D.ReturnFrame();
    Exit;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1097;
    D.Enter(71,D.Frame^);
    Exit;
  B1097:
    begin D.Step(1105); goto B1105 end;
  B1099:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1105;
    D.Enter(71,D.Frame^);
    Exit;
  B1105:
    PC := 1108;
    D.Invoke(D.Target(8),1);
    Exit;
  B1108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B1109, B1116, B1119, B1122, B1123, B1131, B1135, B1138, B1141, B1143, B1145, B1147, B1150, B1153, B1156, B1161, B1163, B1168, B1170;
  var v1, v2: LongInt;
  begin
    case PC of
      1109: goto B1109;
      1116: goto B1116;
      1119: goto B1119;
      1122: goto B1122;
      1123: goto B1123;
      1131: goto B1131;
      1135: goto B1135;
      1138: goto B1138;
      1141: goto B1141;
      1143: goto B1143;
      1145: goto B1145;
      1147: goto B1147;
      1150: goto B1150;
      1153: goto B1153;
      1156: goto B1156;
      1161: goto B1161;
      1163: goto B1163;
      1168: goto B1168;
      1170: goto B1170;
    else D.Trap('invalid continuation') end;
  B1109:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1116;
    D.Invoke(D.Target(8),3);
    Exit;
  B1116:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1119); goto B1119 end;
  B1119:
    PC := 1122;
    D.Invoke(D.Target(5),3);
    Exit;
  B1122:
    D.ReturnFrame();
    Exit;
  B1123:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 1131;
    D.Invoke(D.Target(7),3);
    Exit;
  B1131:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(v1);
    PC := 1135;
    D.Enter(83,D.Frame^);
    Exit;
  B1135:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1138); goto B1138 end;
  B1138:
    PC := 1141;
    D.Invoke(D.Target(5),9);
    Exit;
  B1141:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1143); goto B1143 end;
  B1143:
    PC := 1145;
    D.Enter(88,D.Frame^);
    Exit;
  B1145:
    begin D.Step(1153); goto B1153 end;
  B1147:
    PC := 1150;
    D.Invoke(D.Target(5),65);
    Exit;
  B1150:
    PC := 1153;
    D.Invoke(D.Target(5),29);
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1161;
    D.Invoke(D.Target(8),5);
    Exit;
  B1161:
    begin D.Step(1168); goto B1168 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1168;
    D.Invoke(D.Target(8),6);
    Exit;
  B1168:
    PC := 1170;
    D.Enter(72,D.Frame^);
    Exit;
  B1170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B1171, B1178, B1180, B1181, B1184, B1187, B1190, B1194, B1195, B1199;
  var v1, v2: LongInt;
  begin
    case PC of
      1171: goto B1171;
      1178: goto B1178;
      1180: goto B1180;
      1181: goto B1181;
      1184: goto B1184;
      1187: goto B1187;
      1190: goto B1190;
      1194: goto B1194;
      1195: goto B1195;
      1199: goto B1199;
    else D.Trap('invalid continuation') end;
  B1171:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1178;
    D.Invoke(D.Target(8),3);
    Exit;
  B1178:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1180); goto B1180 end;
  B1180:
    D.ReturnFrame();
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1184;
    D.Enter(83,D.Frame^);
    Exit;
  B1184:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1194;
    D.Invoke(D.Target(8),10);
    Exit;
  B1194:
    D.ReturnFrame();
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1199;
    D.Invoke(D.Target(8),9);
    Exit;
  B1199:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B1200, B1208, B1211, B1213, B1230, B1235, B1243, B1249, B1254, B1261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1200: goto B1200;
      1208: goto B1208;
      1211: goto B1211;
      1213: goto B1213;
      1230: goto B1230;
      1235: goto B1235;
      1243: goto B1243;
      1249: goto B1249;
      1254: goto B1254;
      1261: goto B1261;
    else D.Trap('invalid continuation') end;
  B1200:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1211); goto B1211 end end else begin D.Step(1208); goto B1208 end;
  B1208:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.ReturnFrame();
    Exit;
  B1230:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(1249); goto B1249 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B1268;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1268: goto B1268;
    else D.Trap('invalid continuation') end;
  B1268:
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    v2 := -(1);
    D.Words[D.Global(11)] := v2;
    v3 := -(1);
    D.Words[D.Global(12)] := v3;
    v4 := -(1);
    D.Words[D.Global(13)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B1281, B1293;
  var v1, v2: LongInt;
  begin
    case PC of
      1281: goto B1281;
      1293: goto B1293;
    else D.Trap('invalid continuation') end;
  B1281:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1293;
    D.Invoke(D.Target(7),2);
    Exit;
  B1293:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B1294, B1306;
  var v1, v2: LongInt;
  begin
    case PC of
      1294: goto B1294;
      1306: goto B1306;
    else D.Trap('invalid continuation') end;
  B1294:
    v1 := D.Pool()+50;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1306;
    D.Invoke(D.Target(7),2);
    Exit;
  B1306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B1307, B1319;
  var v1, v2: LongInt;
  begin
    case PC of
      1307: goto B1307;
      1319: goto B1319;
    else D.Trap('invalid continuation') end;
  B1307:
    v1 := D.Pool()+59;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1319;
    D.Invoke(D.Target(7),2);
    Exit;
  B1319:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B1320;
  begin
    case PC of
      1320: goto B1320;
    else D.Trap('invalid continuation') end;
  B1320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B1321, B1326, B1328, B1329, B1333;
  var v1, v2: LongInt;
  begin
    case PC of
      1321: goto B1321;
      1326: goto B1326;
      1328: goto B1328;
      1329: goto B1329;
      1333: goto B1333;
    else D.Trap('invalid continuation') end;
  B1321:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1329); goto B1329 end else begin D.Step(1326); goto B1326 end;
  B1326:
    PC := 1328;
    D.Enter(90,D.Frame^);
    Exit;
  B1328:
    D.ReturnFrame();
    Exit;
  B1329:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1333;
    D.Enter(47,D.Frame^);
    Exit;
  B1333:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B1336, B1341, B1343, B1344, B1348;
  var v1, v2: LongInt;
  begin
    case PC of
      1336: goto B1336;
      1341: goto B1341;
      1343: goto B1343;
      1344: goto B1344;
      1348: goto B1348;
    else D.Trap('invalid continuation') end;
  B1336:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1341); goto B1341 end;
  B1341:
    PC := 1343;
    D.Enter(90,D.Frame^);
    Exit;
  B1343:
    D.ReturnFrame();
    Exit;
  B1344:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1348;
    D.Enter(47,D.Frame^);
    Exit;
  B1348:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B1351, B1362;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1351: goto B1351;
      1362: goto B1362;
    else D.Trap('invalid continuation') end;
  B1351:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v5);
    PC := 1362;
    D.Enter(58,D.Frame^);
    Exit;
  B1362:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B1363, B1374;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1363: goto B1363;
      1374: goto B1374;
    else D.Trap('invalid continuation') end;
  B1363:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1374;
    D.Enter(58,D.Frame^);
    Exit;
  B1374:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B1375, B1389, B1394, B1397, B1399, B1400, B1412;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1375: goto B1375;
      1389: goto B1389;
      1394: goto B1394;
      1397: goto B1397;
      1399: goto B1399;
      1400: goto B1400;
      1412: goto B1412;
    else D.Trap('invalid continuation') end;
  B1375:
    D.Reserve(4);
    D.Words[D.Global(15)] := 0;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1389;
    D.Enter(58,D.Frame^);
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1397); goto B1397 end end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1399); goto B1399 end;
  B1399:
    D.ReturnFrame();
    Exit;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(2)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 1412;
    D.Invoke(D.Target(5),23);
    Exit;
  B1412:
    D.Words[D.Global(14)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B1415, B1429, B1434, B1437, B1439, B1440, B1452;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1415: goto B1415;
      1429: goto B1429;
      1434: goto B1434;
      1437: goto B1437;
      1439: goto B1439;
      1440: goto B1440;
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1415:
    D.Reserve(4);
    D.Words[D.Global(14)] := 0;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1429;
    D.Enter(58,D.Frame^);
    Exit;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1437); goto B1437 end end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1439); goto B1439 end;
  B1439:
    D.ReturnFrame();
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(2)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 1452;
    D.Invoke(D.Target(5),23);
    Exit;
  B1452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B1453, B1459;
  var v1, v2: LongInt;
  begin
    case PC of
      1453: goto B1453;
      1459: goto B1459;
    else D.Trap('invalid continuation') end;
  B1453:
    v1 := D.Global(10);
    v2 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1459;
    D.Enter(48,D.Frame^);
    Exit;
  B1459:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B1462, B1468;
  var v1, v2: LongInt;
  begin
    case PC of
      1462: goto B1462;
      1468: goto B1468;
    else D.Trap('invalid continuation') end;
  B1462:
    v1 := D.Global(12);
    v2 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1468;
    D.Enter(48,D.Frame^);
    Exit;
  B1468:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B1471, B1477, B1487, B1490;
  var v1, v2: LongInt;
  begin
    case PC of
      1471: goto B1471;
      1477: goto B1477;
      1487: goto B1487;
      1490: goto B1490;
    else D.Trap('invalid continuation') end;
  B1471:
    v1 := D.Global(10);
    v2 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1477;
    D.Enter(48,D.Frame^);
    Exit;
  B1477:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(15)] := 1;
    v1 := D.Global(12);
    v2 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1487;
    D.Enter(48,D.Frame^);
    Exit;
  B1487:
    PC := 1490;
    D.Invoke(D.Target(2),5);
    Exit;
  B1490:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B1492, B1495;
  begin
    case PC of
      1492: goto B1492;
      1495: goto B1495;
    else D.Trap('invalid continuation') end;
  B1492:
    PC := 1495;
    D.Invoke(D.Target(5),35);
    Exit;
  B1495:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B1496, B1508, B1513, B1520, B1527, B1532, B1539, B1544, B1549, B1552, B1560, B1565, B1568, B1570, B1572, B1573;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1496: goto B1496;
      1508: goto B1508;
      1513: goto B1513;
      1520: goto B1520;
      1527: goto B1527;
      1532: goto B1532;
      1539: goto B1539;
      1544: goto B1544;
      1549: goto B1549;
      1552: goto B1552;
      1560: goto B1560;
      1565: goto B1565;
      1568: goto B1568;
      1570: goto B1570;
      1572: goto B1572;
      1573: goto B1573;
    else D.Trap('invalid continuation') end;
  B1496:
    D.Reserve(4);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1508;
    D.Enter(58,D.Frame^);
    Exit;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1527); goto B1527 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1527); goto B1527 end else begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Global(10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(12);
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1549); goto B1549 end else begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Global(10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1552); goto B1552 end;
  B1549:
    v1 := D.Global(12);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1568); goto B1568 end end else begin D.Step(1560); goto B1560 end;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1572); goto B1572 end else begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(1568); goto B1568 end;
  B1568:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1572); goto B1572 end else begin D.Step(1570); goto B1570 end;
  B1570:
    PC := 1572;
    D.Enter(59,D.Frame^);
    Exit;
  B1572:
    D.ReturnFrame();
    Exit;
  B1573:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B1574, B1586, B1591, B1598, B1605, B1610, B1617, B1622, B1627, B1630, B1634;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1574: goto B1574;
      1586: goto B1586;
      1591: goto B1591;
      1598: goto B1598;
      1605: goto B1605;
      1610: goto B1610;
      1617: goto B1617;
      1622: goto B1622;
      1627: goto B1627;
      1630: goto B1630;
      1634: goto B1634;
    else D.Trap('invalid continuation') end;
  B1574:
    D.Reserve(4);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1586;
    D.Enter(58,D.Frame^);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(12);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1634); goto B1634 end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1634); goto B1634 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1627); goto B1627 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1630); goto B1630 end;
  B1627:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1634:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B1635, B1637;
  begin
    case PC of
      1635: goto B1635;
      1637: goto B1637;
    else D.Trap('invalid continuation') end;
  B1635:
    D.ResultWord(1);
    PC := 1637;
    D.Enter(5,D.Frame^);
    Exit;
  B1637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B1638, B1650, B1663, B1667, B1670, B1676, B1685, B1690, B1706, B1708, B1721, B1747, B1757, B1766, B1771;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1638: goto B1638;
      1650: goto B1650;
      1663: goto B1663;
      1667: goto B1667;
      1670: goto B1670;
      1676: goto B1676;
      1685: goto B1685;
      1690: goto B1690;
      1706: goto B1706;
      1708: goto B1708;
      1721: goto B1721;
      1747: goto B1747;
      1757: goto B1757;
      1766: goto B1766;
      1771: goto B1771;
    else D.Trap('invalid continuation') end;
  B1638:
    D.Reserve(12);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1650;
    D.Enter(58,D.Frame^);
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1667;
    D.Invoke(D.Target(2),4);
    Exit;
  B1667:
    PC := 1670;
    D.Invoke(D.Target(2),5);
    Exit;
  B1670:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 1685;
    D.Invoke(D.Target(2),8);
    Exit;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1690); goto B1690 end;
  B1690:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(256);
    D.ResultWord(v4);
    PC := 1706;
    D.Invoke(D.Target(2),6);
    Exit;
  B1706:
    begin D.Step(1757); goto B1757 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1747); goto B1747 end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v3);
    PC := 1757;
    D.Invoke(D.Target(2),6);
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1771;
    D.Enter(99,D.Frame^);
    Exit;
  B1771:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B1772, B1785, B1790, B1793, B1795, B1797, B1798, B1801, B1803, B1804, B1808, B1825, B1827;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1772: goto B1772;
      1785: goto B1785;
      1790: goto B1790;
      1793: goto B1793;
      1795: goto B1795;
      1797: goto B1797;
      1798: goto B1798;
      1801: goto B1801;
      1803: goto B1803;
      1804: goto B1804;
      1808: goto B1808;
      1825: goto B1825;
      1827: goto B1827;
    else D.Trap('invalid continuation') end;
  B1772:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1785;
    D.Enter(58,D.Frame^);
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1793); goto B1793 end end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1798); goto B1798 end else begin D.Step(1795); goto B1795 end;
  B1795:
    PC := 1797;
    D.Enter(90,D.Frame^);
    Exit;
  B1797:
    D.ReturnFrame();
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1804); goto B1804 end else begin D.Step(1801); goto B1801 end;
  B1801:
    PC := 1803;
    D.Enter(100,D.Frame^);
    Exit;
  B1803:
    D.ReturnFrame();
    Exit;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1808;
    D.Enter(47,D.Frame^);
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := D.Token(0,98);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1825;
    D.Invoke(D.Target(2),10);
    Exit;
  B1825:
    PC := 1827;
    D.Enter(59,D.Frame^);
    Exit;
  B1827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B1828, B1840, B1847, B1854, B1855, B1868, B1878, B1891, B1898, B1902, B1905, B1911, B1929, B1938, B1942, B1951, B1962, B1984, B1989, B2003, B2025, B2036, B2067, B2069, B2087, B2118, B2130, B2152, B2158, B2170, B2178, B2192;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1828: goto B1828;
      1840: goto B1840;
      1847: goto B1847;
      1854: goto B1854;
      1855: goto B1855;
      1868: goto B1868;
      1878: goto B1878;
      1891: goto B1891;
      1898: goto B1898;
      1902: goto B1902;
      1905: goto B1905;
      1911: goto B1911;
      1929: goto B1929;
      1938: goto B1938;
      1942: goto B1942;
      1951: goto B1951;
      1962: goto B1962;
      1984: goto B1984;
      1989: goto B1989;
      2003: goto B2003;
      2025: goto B2025;
      2036: goto B2036;
      2067: goto B2067;
      2069: goto B2069;
      2087: goto B2087;
      2118: goto B2118;
      2130: goto B2130;
      2152: goto B2152;
      2158: goto B2158;
      2170: goto B2170;
      2178: goto B2178;
      2192: goto B2192;
    else D.Trap('invalid continuation') end;
  B1828:
    D.Reserve(16);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1840;
    D.Enter(58,D.Frame^);
    Exit;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1854); goto B1854 end;
  B1854:
    D.ReturnFrame();
    Exit;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.ExternalWord(D.Target(2),2);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1868); goto B1868 end;
  B1868:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1891); goto B1891 end;
  B1878:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+13)] := v6;
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1898); goto B1898 end;
  B1898:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1905); goto B1905 end;
  B1902:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2192); goto B2192 end else begin D.Step(1911); goto B1911 end;
  B1911:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    PC := 1929;
    D.Invoke(D.Target(2),4);
    Exit;
  B1929:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 1938;
    D.Invoke(D.Target(2),8);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 1942;
    D.Invoke(D.Target(2),4);
    Exit;
  B1942:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 1951;
    D.Invoke(D.Target(2),8);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1984); goto B1984 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1962); goto B1962 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2069); goto B2069 end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2025); goto B2025 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2003); goto B2003 end else begin D.Step(2025); goto B2025 end;
  B2025:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2152); goto B2152 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+16)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2067); goto B2067 end;
  B2067:
    begin D.Step(2152); goto B2152 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+16)] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(2087); goto B2087 end else begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2152); goto B2152 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2130); goto B2130 end else begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2178;
    D.Invoke(D.Target(2),6);
    Exit;
  B2178:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+13);
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(1905); goto B1905 end;
  B2192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B2193, B2206, B2211, B2214, B2216, B2218, B2219, B2222, B2224, B2226, B2233, B2234, B2247, B2257, B2270, B2275, B2279, B2288, B2292, B2300, B2313, B2315;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2193: goto B2193;
      2206: goto B2206;
      2211: goto B2211;
      2214: goto B2214;
      2216: goto B2216;
      2218: goto B2218;
      2219: goto B2219;
      2222: goto B2222;
      2224: goto B2224;
      2226: goto B2226;
      2233: goto B2233;
      2234: goto B2234;
      2247: goto B2247;
      2257: goto B2257;
      2270: goto B2270;
      2275: goto B2275;
      2279: goto B2279;
      2288: goto B2288;
      2292: goto B2292;
      2300: goto B2300;
      2313: goto B2313;
      2315: goto B2315;
    else D.Trap('invalid continuation') end;
  B2193:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2206;
    D.Enter(58,D.Frame^);
    Exit;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2214); goto B2214 end end else begin D.Step(2211); goto B2211 end;
  B2211:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2214); goto B2214 end;
  B2214:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2219); goto B2219 end else begin D.Step(2216); goto B2216 end;
  B2216:
    PC := 2218;
    D.Enter(90,D.Frame^);
    Exit;
  B2218:
    D.ReturnFrame();
    Exit;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2222); goto B2222 end;
  B2222:
    PC := 2224;
    D.Enter(101,D.Frame^);
    Exit;
  B2224:
    begin D.Step(2313); goto B2313 end;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2233); goto B2233 end;
  B2233:
    D.ReturnFrame();
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.ExternalWord(D.Target(2),2);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2247); goto B2247 end;
  B2247:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(2270); goto B2270 end;
  B2257:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+14)] := v6;
    begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2313); goto B2313 end else begin D.Step(2275); goto B2275 end;
  B2275:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2279;
    D.Invoke(D.Target(2),4);
    Exit;
  B2279:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2288;
    D.Invoke(D.Target(2),8);
    Exit;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 2292;
    D.Invoke(D.Target(2),4);
    Exit;
  B2292:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2300;
    D.Invoke(D.Target(2),6);
    Exit;
  B2300:
    v1 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+14);
    v5 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(2270); goto B2270 end;
  B2313:
    D.ResultWord(1);
    PC := 2315;
    D.Enter(5,D.Frame^);
    Exit;
  B2315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B2316, B2328, B2336, B2341, B2345, B2354, B2359, B2368, B2386, B2388, B2393, B2403, B2411, B2419;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2316: goto B2316;
      2328: goto B2328;
      2336: goto B2336;
      2341: goto B2341;
      2345: goto B2345;
      2354: goto B2354;
      2359: goto B2359;
      2368: goto B2368;
      2386: goto B2386;
      2388: goto B2388;
      2393: goto B2393;
      2403: goto B2403;
      2411: goto B2411;
      2419: goto B2419;
    else D.Trap('invalid continuation') end;
  B2316:
    D.Reserve(10);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2328;
    D.Enter(58,D.Frame^);
    Exit;
  B2328:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(2336); goto B2336 end;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2341); goto B2341 end;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2345;
    D.Invoke(D.Target(2),4);
    Exit;
  B2345:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2354;
    D.Invoke(D.Target(2),8);
    Exit;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2388); goto B2388 end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2386); goto B2386 end;
  B2386:
    begin D.Step(2403); goto B2403 end;
  B2388:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(2403); goto B2403 end;
  B2403:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2411;
    D.Invoke(D.Target(2),6);
    Exit;
  B2411:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2336); goto B2336 end;
  B2419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B2420, B2433, B2438, B2441, B2443, B2445, B2446, B2449, B2451, B2453, B2461, B2466, B2470, B2479, B2487, B2495, B2497;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2420: goto B2420;
      2433: goto B2433;
      2438: goto B2438;
      2441: goto B2441;
      2443: goto B2443;
      2445: goto B2445;
      2446: goto B2446;
      2449: goto B2449;
      2451: goto B2451;
      2453: goto B2453;
      2461: goto B2461;
      2466: goto B2466;
      2470: goto B2470;
      2479: goto B2479;
      2487: goto B2487;
      2495: goto B2495;
      2497: goto B2497;
    else D.Trap('invalid continuation') end;
  B2420:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2433;
    D.Enter(58,D.Frame^);
    Exit;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2441); goto B2441 end end else begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2441); goto B2441 end;
  B2441:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2446); goto B2446 end else begin D.Step(2443); goto B2443 end;
  B2443:
    PC := 2445;
    D.Enter(90,D.Frame^);
    Exit;
  B2445:
    D.ReturnFrame();
    Exit;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2449); goto B2449 end;
  B2449:
    PC := 2451;
    D.Enter(102,D.Frame^);
    Exit;
  B2451:
    begin D.Step(2495); goto B2495 end;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(2461); goto B2461 end;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2495); goto B2495 end else begin D.Step(2466); goto B2466 end;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2470;
    D.Invoke(D.Target(2),4);
    Exit;
  B2470:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2479;
    D.Invoke(D.Target(2),8);
    Exit;
  B2479:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(0);
    PC := 2487;
    D.Invoke(D.Target(2),6);
    Exit;
  B2487:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2461); goto B2461 end;
  B2495:
    D.ResultWord(1);
    PC := 2497;
    D.Enter(5,D.Frame^);
    Exit;
  B2497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B2498, B2511, B2525, B2532, B2539, B2541, B2542, B2546, B2551, B2552, B2559, B2577, B2584, B2594, B2607, B2614, B2618, B2621, B2627, B2634, B2652, B2661, B2665, B2674, B2678, B2684, B2704, B2709, B2719, B2729, B2753, B2765, B2787, B2792, B2806, B2828, B2839, B2870, B2872, B2890, B2921, B2933, B2955, B2961, B2973, B2981, B2995;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2498: goto B2498;
      2511: goto B2511;
      2525: goto B2525;
      2532: goto B2532;
      2539: goto B2539;
      2541: goto B2541;
      2542: goto B2542;
      2546: goto B2546;
      2551: goto B2551;
      2552: goto B2552;
      2559: goto B2559;
      2577: goto B2577;
      2584: goto B2584;
      2594: goto B2594;
      2607: goto B2607;
      2614: goto B2614;
      2618: goto B2618;
      2621: goto B2621;
      2627: goto B2627;
      2634: goto B2634;
      2652: goto B2652;
      2661: goto B2661;
      2665: goto B2665;
      2674: goto B2674;
      2678: goto B2678;
      2684: goto B2684;
      2704: goto B2704;
      2709: goto B2709;
      2719: goto B2719;
      2729: goto B2729;
      2753: goto B2753;
      2765: goto B2765;
      2787: goto B2787;
      2792: goto B2792;
      2806: goto B2806;
      2828: goto B2828;
      2839: goto B2839;
      2870: goto B2870;
      2872: goto B2872;
      2890: goto B2890;
      2921: goto B2921;
      2933: goto B2933;
      2955: goto B2955;
      2961: goto B2961;
      2973: goto B2973;
      2981: goto B2981;
      2995: goto B2995;
    else D.Trap('invalid continuation') end;
  B2498:
    D.Reserve(19);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2511;
    D.Enter(58,D.Frame^);
    Exit;
  B2511:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2542); goto B2542 end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2542); goto B2542 end else begin D.Step(2539); goto B2539 end;
  B2539:
    PC := 2541;
    D.Enter(91,D.Frame^);
    Exit;
  B2541:
    D.ReturnFrame();
    Exit;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 2546;
    D.Invoke(D.Target(2),11);
    Exit;
  B2546:
    v1 := D.ExternalWord(D.Target(7),6);
    if v1=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2551); goto B2551 end;
  B2551:
    D.ReturnFrame();
    Exit;
  B2552:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(12);
    v4 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+8);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+11);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2577;
    D.Enter(58,D.Frame^);
    Exit;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2594); goto B2594 end else begin D.Step(2584); goto B2584 end;
  B2584:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(2607); goto B2607 end;
  B2594:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+14)] := v6;
    begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2618); goto B2618 end else begin D.Step(2614); goto B2614 end;
  B2614:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(2621); goto B2621 end;
  B2618:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2621); goto B2621 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2995); goto B2995 end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2995); goto B2995 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+21)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    PC := 2652;
    D.Invoke(D.Target(2),4);
    Exit;
  B2652:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2661;
    D.Invoke(D.Target(2),8);
    Exit;
  B2661:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 2665;
    D.Invoke(D.Target(2),4);
    Exit;
  B2665:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2674;
    D.Invoke(D.Target(2),8);
    Exit;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2753); goto B2753 end else begin D.Step(2678); goto B2678 end;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2753); goto B2753 end else begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := Ord(v7 > 256);
    if v8=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2704); goto B2704 end;
  B2704:
    D.Words[D.Check(D.Frame^+17)] := 256;
    begin D.Step(2709); goto B2709 end;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(2753); goto B2753 end else begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(2719); goto B2719 end;
  B2753:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+22)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2787); goto B2787 end else begin D.Step(2765); goto B2765 end;
  B2765:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2787); goto B2787 end;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2792); goto B2792 end;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+22)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2828); goto B2828 end else begin D.Step(2806); goto B2806 end;
  B2806:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2806); goto B2806 end else begin D.Step(2828); goto B2828 end;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+22)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2839); goto B2839 end;
  B2839:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+17)] := v8;
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2870); goto B2870 end;
  B2870:
    begin D.Step(2955); goto B2955 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Check(D.Frame^+21);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+22)] := v4;
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2890); goto B2890 end;
  B2890:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+21);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+17)] := v8;
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(2890); goto B2890 end else begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+22)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2933); goto B2933 end;
  B2933:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2955); goto B2955 end;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2973); goto B2973 end else begin D.Step(2961); goto B2961 end;
  B2961:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    begin D.Step(2973); goto B2973 end;
  B2973:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 2981;
    D.Invoke(D.Target(2),6);
    Exit;
  B2981:
    v1 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+14);
    v5 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(2621); goto B2621 end;
  B2995:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B2996, B3010, B3015, B3018, B3020, B3022, B3023, B3026, B3029, B3031, B3038, B3045, B3047, B3048, B3058, B3063, B3064, B3071, B3089, B3096, B3106, B3119, B3124, B3130, B3134, B3143, B3147, B3156, B3169, B3171;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2996: goto B2996;
      3010: goto B3010;
      3015: goto B3015;
      3018: goto B3018;
      3020: goto B3020;
      3022: goto B3022;
      3023: goto B3023;
      3026: goto B3026;
      3029: goto B3029;
      3031: goto B3031;
      3038: goto B3038;
      3045: goto B3045;
      3047: goto B3047;
      3048: goto B3048;
      3058: goto B3058;
      3063: goto B3063;
      3064: goto B3064;
      3071: goto B3071;
      3089: goto B3089;
      3096: goto B3096;
      3106: goto B3106;
      3119: goto B3119;
      3124: goto B3124;
      3130: goto B3130;
      3134: goto B3134;
      3143: goto B3143;
      3147: goto B3147;
      3156: goto B3156;
      3169: goto B3169;
      3171: goto B3171;
    else D.Trap('invalid continuation') end;
  B2996:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3010;
    D.Enter(58,D.Frame^);
    Exit;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3018); goto B3018 end end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(3018); goto B3018 end;
  B3018:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3023); goto B3023 end else begin D.Step(3020); goto B3020 end;
  B3020:
    PC := 3022;
    D.Enter(90,D.Frame^);
    Exit;
  B3022:
    D.ReturnFrame();
    Exit;
  B3023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3031); goto B3031 end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3029;
    D.Enter(103,D.Frame^);
    Exit;
  B3029:
    begin D.Step(3169); goto B3169 end;
  B3031:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3048); goto B3048 end else begin D.Step(3038); goto B3038 end;
  B3038:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3048); goto B3048 end else begin D.Step(3045); goto B3045 end;
  B3045:
    PC := 3047;
    D.Enter(91,D.Frame^);
    Exit;
  B3047:
    D.ReturnFrame();
    Exit;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    D.ResultWord(v4);
    PC := 3058;
    D.Invoke(D.Target(2),11);
    Exit;
  B3058:
    v1 := D.ExternalWord(D.Target(7),6);
    if v1=0 then begin D.Step(3064); goto B3064 end else begin D.Step(3063); goto B3063 end;
  B3063:
    D.ReturnFrame();
    Exit;
  B3064:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3089); goto B3089 end else begin D.Step(3071); goto B3071 end;
  B3071:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(12);
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3089;
    D.Enter(58,D.Frame^);
    Exit;
  B3089:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3106); goto B3106 end else begin D.Step(3096); goto B3096 end;
  B3096:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(3119); goto B3119 end;
  B3106:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+15)] := v6;
    begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3169); goto B3169 end else begin D.Step(3124); goto B3124 end;
  B3124:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3169); goto B3169 end else begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3134;
    D.Invoke(D.Target(2),4);
    Exit;
  B3134:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 3143;
    D.Invoke(D.Target(2),8);
    Exit;
  B3143:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3147;
    D.Invoke(D.Target(2),4);
    Exit;
  B3147:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 3156;
    D.Invoke(D.Target(2),6);
    Exit;
  B3156:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+15);
    v5 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(3119); goto B3119 end;
  B3169:
    D.ResultWord(1);
    PC := 3171;
    D.Enter(5,D.Frame^);
    Exit;
  B3171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B3172, B3186, B3191, B3194, B3196, B3198, B3199, B3202, B3203, B3205, B3207, B3208, B3215, B3222, B3224, B3225, B3235, B3240, B3241, B3248, B3266, B3278, B3288, B3301, B3306, B3312, B3316, B3325, B3329, B3338, B3351, B3361, B3370, B3376, B3380, B3385, B3395, B3403, B3405;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3172: goto B3172;
      3186: goto B3186;
      3191: goto B3191;
      3194: goto B3194;
      3196: goto B3196;
      3198: goto B3198;
      3199: goto B3199;
      3202: goto B3202;
      3203: goto B3203;
      3205: goto B3205;
      3207: goto B3207;
      3208: goto B3208;
      3215: goto B3215;
      3222: goto B3222;
      3224: goto B3224;
      3225: goto B3225;
      3235: goto B3235;
      3240: goto B3240;
      3241: goto B3241;
      3248: goto B3248;
      3266: goto B3266;
      3278: goto B3278;
      3288: goto B3288;
      3301: goto B3301;
      3306: goto B3306;
      3312: goto B3312;
      3316: goto B3316;
      3325: goto B3325;
      3329: goto B3329;
      3338: goto B3338;
      3351: goto B3351;
      3361: goto B3361;
      3370: goto B3370;
      3376: goto B3376;
      3380: goto B3380;
      3385: goto B3385;
      3395: goto B3395;
      3403: goto B3403;
      3405: goto B3405;
    else D.Trap('invalid continuation') end;
  B3172:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3186;
    D.Enter(58,D.Frame^);
    Exit;
  B3186:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3194); goto B3194 end end else begin D.Step(3191); goto B3191 end;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(3194); goto B3194 end;
  B3194:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3196); goto B3196 end;
  B3196:
    PC := 3198;
    D.Enter(90,D.Frame^);
    Exit;
  B3198:
    D.ReturnFrame();
    Exit;
  B3199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3203); goto B3203 end end else begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(3203); goto B3203 end;
  B3203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3208); goto B3208 end else begin D.Step(3205); goto B3205 end;
  B3205:
    PC := 3207;
    D.Enter(92,D.Frame^);
    Exit;
  B3207:
    D.ReturnFrame();
    Exit;
  B3208:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3225); goto B3225 end else begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3225); goto B3225 end else begin D.Step(3222); goto B3222 end;
  B3222:
    PC := 3224;
    D.Enter(91,D.Frame^);
    Exit;
  B3224:
    D.ReturnFrame();
    Exit;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    D.ResultWord(v4);
    PC := 3235;
    D.Invoke(D.Target(2),11);
    Exit;
  B3235:
    v1 := D.ExternalWord(D.Target(7),6);
    if v1=0 then begin D.Step(3241); goto B3241 end else begin D.Step(3240); goto B3240 end;
  B3240:
    D.ReturnFrame();
    Exit;
  B3241:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3266); goto B3266 end else begin D.Step(3248); goto B3248 end;
  B3248:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(12);
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3266;
    D.Enter(58,D.Frame^);
    Exit;
  B3266:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3288); goto B3288 end else begin D.Step(3278); goto B3278 end;
  B3278:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(3301); goto B3301 end;
  B3288:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+15)] := v6;
    begin D.Step(3301); goto B3301 end;
  B3301:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3351); goto B3351 end else begin D.Step(3306); goto B3306 end;
  B3306:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3351); goto B3351 end else begin D.Step(3312); goto B3312 end;
  B3312:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3316;
    D.Invoke(D.Target(2),4);
    Exit;
  B3316:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 3325;
    D.Invoke(D.Target(2),8);
    Exit;
  B3325:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3329;
    D.Invoke(D.Target(2),4);
    Exit;
  B3329:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 3338;
    D.Invoke(D.Target(2),6);
    Exit;
  B3338:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+15);
    v5 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(3301); goto B3301 end;
  B3351:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    PC := 3361;
    D.Invoke(D.Target(2),4);
    Exit;
  B3361:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := -(1);
    v3 := D.Token(0,93);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3370;
    D.Invoke(D.Target(2),10);
    Exit;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3380); goto B3380 end else begin D.Step(3376); goto B3376 end;
  B3376:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(3380); goto B3380 end;
  B3380:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3385); goto B3385 end;
  B3385:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Global(12)] := v4;
    begin D.Step(3403); goto B3403 end;
  B3395:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Global(12)] := v4;
    begin D.Step(3403); goto B3403 end;
  B3403:
    D.ResultWord(1);
    PC := 3405;
    D.Enter(5,D.Frame^);
    Exit;
  B3405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B3406, B3422, B3427, B3430, B3432, B3434, B3435, B3443, B3449, B3459, B3463, B3469, B3472, B3478, B3488, B3490, B3497;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3406: goto B3406;
      3422: goto B3422;
      3427: goto B3427;
      3430: goto B3430;
      3432: goto B3432;
      3434: goto B3434;
      3435: goto B3435;
      3443: goto B3443;
      3449: goto B3449;
      3459: goto B3459;
      3463: goto B3463;
      3469: goto B3469;
      3472: goto B3472;
      3478: goto B3478;
      3488: goto B3488;
      3490: goto B3490;
      3497: goto B3497;
    else D.Trap('invalid continuation') end;
  B3406:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3422;
    D.Enter(58,D.Frame^);
    Exit;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3430); goto B3430 end end else begin D.Step(3427); goto B3427 end;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(3430); goto B3430 end;
  B3430:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3435); goto B3435 end else begin D.Step(3432); goto B3432 end;
  B3432:
    PC := 3434;
    D.Enter(90,D.Frame^);
    Exit;
  B3434:
    D.ReturnFrame();
    Exit;
  B3435:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3449); goto B3449 end else begin D.Step(3443); goto B3443 end;
  B3443:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3449); goto B3449 end;
  B3449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(3463); goto B3463 end else begin D.Step(3459); goto B3459 end;
  B3459:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3472); goto B3472 end;
  B3463:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3472); goto B3472 end else begin D.Step(3469); goto B3469 end;
  B3469:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3472); goto B3472 end;
  B3472:
    v1 := D.Pool()+65;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 3478;
    D.Enter(71,D.Frame^);
    Exit;
  B3478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3488;
    D.Invoke(D.Target(1),1);
    Exit;
  B3488:
    PC := 3490;
    D.Enter(72,D.Frame^);
    Exit;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3497;
    D.Enter(99,D.Frame^);
    Exit;
  B3497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B3498, B3505, B3508, B3514, B3517, B3520, B3532, B3537;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3498: goto B3498;
      3505: goto B3505;
      3508: goto B3508;
      3514: goto B3514;
      3517: goto B3517;
      3520: goto B3520;
      3532: goto B3532;
      3537: goto B3537;
    else D.Trap('invalid continuation') end;
  B3498:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3505;
    D.Invoke(D.Target(2),5);
    Exit;
  B3505:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3514); goto B3514 end else begin D.Step(3508); goto B3508 end;
  B3508:
    D.ResultWord(999999);
    D.ReturnFrame();
    Exit;
  B3514:
    PC := 3517;
    D.Invoke(D.Target(2),9);
    Exit;
  B3517:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3520); goto B3520 end;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(3537); goto B3537 end else begin D.Step(3532); goto B3532 end;
  B3532:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3520); goto B3520 end;
  B3537:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B3539, B3547, B3555, B3558, B3561, B3568, B3570, B3575, B3576, B3579, B3587, B3590, B3593, B3594, B3597, B3601, B3602, B3607, B3608, B3615, B3618, B3621, B3622, B3627, B3631;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3539: goto B3539;
      3547: goto B3547;
      3555: goto B3555;
      3558: goto B3558;
      3561: goto B3561;
      3568: goto B3568;
      3570: goto B3570;
      3575: goto B3575;
      3576: goto B3576;
      3579: goto B3579;
      3587: goto B3587;
      3590: goto B3590;
      3593: goto B3593;
      3594: goto B3594;
      3597: goto B3597;
      3601: goto B3601;
      3602: goto B3602;
      3607: goto B3607;
      3608: goto B3608;
      3615: goto B3615;
      3618: goto B3618;
      3621: goto B3621;
      3622: goto B3622;
      3627: goto B3627;
      3631: goto B3631;
    else D.Trap('invalid continuation') end;
  B3539:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(3547); goto B3547 end;
  B3547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3570); goto B3570 end else begin D.Step(3555); goto B3555 end;
  B3555:
    PC := 3558;
    D.Invoke(D.Target(2),5);
    Exit;
  B3558:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3570); goto B3570 end else begin D.Step(3561); goto B3561 end;
  B3561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 3568;
    D.Invoke(D.Target(2),4);
    Exit;
  B3568:
    begin D.Step(3547); goto B3547 end;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3576); goto B3576 end else begin D.Step(3575); goto B3575 end;
  B3575:
    D.ReturnFrame();
    Exit;
  B3576:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3579;
    D.Enter(104,v1);
    Exit;
  B3579:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 3587;
    D.Invoke(D.Target(2),4);
    Exit;
  B3587:
    PC := 3590;
    D.Invoke(D.Target(2),5);
    Exit;
  B3590:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3594); goto B3594 end else begin D.Step(3593); goto B3593 end;
  B3593:
    D.ReturnFrame();
    Exit;
  B3594:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3597;
    D.Enter(104,v1);
    Exit;
  B3597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(3602); goto B3602 end else begin D.Step(3601); goto B3601 end;
  B3601:
    D.ReturnFrame();
    Exit;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3608); goto B3608 end else begin D.Step(3607); goto B3607 end;
  B3607:
    D.ReturnFrame();
    Exit;
  B3608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 3615;
    D.Invoke(D.Target(2),4);
    Exit;
  B3615:
    PC := 3618;
    D.Invoke(D.Target(2),5);
    Exit;
  B3618:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3622); goto B3622 end else begin D.Step(3621); goto B3621 end;
  B3621:
    D.ReturnFrame();
    Exit;
  B3622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 3627;
    D.Enter(104,v2);
    Exit;
  B3627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(3602); goto B3602 end else begin D.Step(3631); goto B3631 end;
  B3631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B3632, B3640, B3648, B3651, B3654, B3661, B3663, B3671, B3672, B3679, B3682, B3685, B3686, B3689, B3693, B3694, B3697, B3700, B3708, B3709, B3716, B3719, B3722, B3723, B3726, B3730, B3731;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3632: goto B3632;
      3640: goto B3640;
      3648: goto B3648;
      3651: goto B3651;
      3654: goto B3654;
      3661: goto B3661;
      3663: goto B3663;
      3671: goto B3671;
      3672: goto B3672;
      3679: goto B3679;
      3682: goto B3682;
      3685: goto B3685;
      3686: goto B3686;
      3689: goto B3689;
      3693: goto B3693;
      3694: goto B3694;
      3697: goto B3697;
      3700: goto B3700;
      3708: goto B3708;
      3709: goto B3709;
      3716: goto B3716;
      3719: goto B3719;
      3722: goto B3722;
      3723: goto B3723;
      3726: goto B3726;
      3730: goto B3730;
      3731: goto B3731;
    else D.Trap('invalid continuation') end;
  B3632:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3648); goto B3648 end;
  B3648:
    PC := 3651;
    D.Invoke(D.Target(2),5);
    Exit;
  B3651:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 3661;
    D.Invoke(D.Target(2),4);
    Exit;
  B3661:
    begin D.Step(3640); goto B3640 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3672); goto B3672 end else begin D.Step(3671); goto B3671 end;
  B3671:
    D.ReturnFrame();
    Exit;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 3679;
    D.Invoke(D.Target(2),4);
    Exit;
  B3679:
    PC := 3682;
    D.Invoke(D.Target(2),5);
    Exit;
  B3682:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3686); goto B3686 end else begin D.Step(3685); goto B3685 end;
  B3685:
    D.ReturnFrame();
    Exit;
  B3686:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3689;
    D.Enter(104,v1);
    Exit;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(3694); goto B3694 end else begin D.Step(3693); goto B3693 end;
  B3693:
    D.ReturnFrame();
    Exit;
  B3694:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3697;
    D.Enter(104,v1);
    Exit;
  B3697:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3700); goto B3700 end;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3709); goto B3709 end else begin D.Step(3708); goto B3708 end;
  B3708:
    D.ReturnFrame();
    Exit;
  B3709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 3716;
    D.Invoke(D.Target(2),4);
    Exit;
  B3716:
    PC := 3719;
    D.Invoke(D.Target(2),5);
    Exit;
  B3719:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3723); goto B3723 end else begin D.Step(3722); goto B3722 end;
  B3722:
    D.ReturnFrame();
    Exit;
  B3723:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3726;
    D.Enter(104,v1);
    Exit;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(3731); goto B3731 end else begin D.Step(3730); goto B3730 end;
  B3730:
    D.ReturnFrame();
    Exit;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3700); goto B3700 end;
  end;
  procedure Routine67;
  label B3735, B3749, B3753, B3757, B3761, B3781, B3785, B3791, B3794, B3800, B3810, B3812, B3819;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3735: goto B3735;
      3749: goto B3749;
      3753: goto B3753;
      3757: goto B3757;
      3761: goto B3761;
      3781: goto B3781;
      3785: goto B3785;
      3791: goto B3791;
      3794: goto B3794;
      3800: goto B3800;
      3810: goto B3810;
      3812: goto B3812;
      3819: goto B3819;
    else D.Trap('invalid continuation') end;
  B3735:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 3749;
    D.Enter(105,D.Frame^);
    Exit;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3753;
    D.Invoke(D.Target(2),4);
    Exit;
  B3753:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 3757;
    D.Enter(106,D.Frame^);
    Exit;
  B3757:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3761;
    D.Invoke(D.Target(2),4);
    Exit;
  B3761:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3781); goto B3781 end;
  B3781:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3794); goto B3794 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3794); goto B3794 end else begin D.Step(3791); goto B3791 end;
  B3791:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3794); goto B3794 end;
  B3794:
    v1 := D.Pool()+68;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 3800;
    D.Enter(71,D.Frame^);
    Exit;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3810;
    D.Invoke(D.Target(1),1);
    Exit;
  B3810:
    PC := 3812;
    D.Enter(72,D.Frame^);
    Exit;
  B3812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3819;
    D.Enter(99,D.Frame^);
    Exit;
  B3819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B3820, B3828, B3838, B3843, B3846, B3848, B3850, B3851, B3856, B3858, B3869, B3872, B3881, B3885;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3820: goto B3820;
      3828: goto B3828;
      3838: goto B3838;
      3843: goto B3843;
      3846: goto B3846;
      3848: goto B3848;
      3850: goto B3850;
      3851: goto B3851;
      3856: goto B3856;
      3858: goto B3858;
      3869: goto B3869;
      3872: goto B3872;
      3881: goto B3881;
      3885: goto B3885;
    else D.Trap('invalid continuation') end;
  B3820:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(3858); goto B3858 end else begin D.Step(3828); goto B3828 end;
  B3828:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3838;
    D.Enter(58,D.Frame^);
    Exit;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3846); goto B3846 end end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(3846); goto B3846 end;
  B3846:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3851); goto B3851 end else begin D.Step(3848); goto B3848 end;
  B3848:
    PC := 3850;
    D.Enter(90,D.Frame^);
    Exit;
  B3850:
    D.ReturnFrame();
    Exit;
  B3851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3856;
    D.Invoke(D.Target(1),2);
    Exit;
  B3856:
    begin D.Step(3869); goto B3869 end;
  B3858:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3869;
    D.Invoke(D.Target(1),2);
    Exit;
  B3869:
    PC := 3872;
    D.Invoke(D.Target(2),9);
    Exit;
  B3872:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    PC := 3881;
    D.Invoke(D.Target(2),5);
    Exit;
  B3881:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3885;
    D.Invoke(D.Target(5),22);
    Exit;
  B3885:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B3886, B3897, B3905, B3910, B3937, B3943;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3886: goto B3886;
      3897: goto B3897;
      3905: goto B3905;
      3910: goto B3910;
      3937: goto B3937;
      3943: goto B3943;
    else D.Trap('invalid continuation') end;
  B3886:
    D.Reserve(4);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3897;
    D.Enter(48,D.Frame^);
    Exit;
  B3897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3910); goto B3910 end else begin D.Step(3905); goto B3905 end;
  B3905:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+71;
    D.ResultWord(v4);
    D.ResultWord(9);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3937;
    D.Invoke(D.Target(11),4);
    Exit;
  B3937:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3943;
    D.Enter(71,D.Frame^);
    Exit;
  B3943:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B3944, B3955, B3963, B3968, B3995, B4001;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3944: goto B3944;
      3955: goto B3955;
      3963: goto B3963;
      3968: goto B3968;
      3995: goto B3995;
      4001: goto B4001;
    else D.Trap('invalid continuation') end;
  B3944:
    D.Reserve(4);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3955;
    D.Enter(48,D.Frame^);
    Exit;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3968); goto B3968 end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(3968); goto B3968 end;
  B3968:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+74;
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.ExternalWord(D.Target(6),2);
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3995;
    D.Invoke(D.Target(11),4);
    Exit;
  B3995:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4001;
    D.Enter(71,D.Frame^);
    Exit;
  B4001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B4002, B4013, B4050, B4056;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4002: goto B4002;
      4013: goto B4013;
      4050: goto B4050;
      4056: goto B4056;
    else D.Trap('invalid continuation') end;
  B4002:
    D.Reserve(4);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4013;
    D.Enter(48,D.Frame^);
    Exit;
  B4013:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+9)] := v5;
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.Words[D.Check(Int64(v7)+0)] := 15;
    v9 := D.Pool()+77;
    D.ResultWord(v9);
    D.ResultWord(10);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.ExternalWord(D.Target(6),2);
    v12 := D.Words[D.Check(Int64(v11)+9)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 4050;
    D.Invoke(D.Target(11),4);
    Exit;
  B4050:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4056;
    D.Enter(71,D.Frame^);
    Exit;
  B4056:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4057, B4066, B4075, B4085, B4090, B4093, B4095, B4097, B4098, B4106, B4111, B4114, B4116, B4122, B4135, B4138, B4142, B4152, B4154, B4158, B4159, B4171, B4175;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4057: goto B4057;
      4066: goto B4066;
      4075: goto B4075;
      4085: goto B4085;
      4090: goto B4090;
      4093: goto B4093;
      4095: goto B4095;
      4097: goto B4097;
      4098: goto B4098;
      4106: goto B4106;
      4111: goto B4111;
      4114: goto B4114;
      4116: goto B4116;
      4122: goto B4122;
      4135: goto B4135;
      4138: goto B4138;
      4142: goto B4142;
      4152: goto B4152;
      4154: goto B4154;
      4158: goto B4158;
      4159: goto B4159;
      4171: goto B4171;
      4175: goto B4175;
    else D.Trap('invalid continuation') end;
  B4057:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4066;
    D.Enter(48,D.Frame^);
    Exit;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4085;
    D.Enter(58,D.Frame^);
    Exit;
  B4085:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4093); goto B4093 end end else begin D.Step(4090); goto B4090 end;
  B4090:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4098); goto B4098 end else begin D.Step(4095); goto B4095 end;
  B4095:
    PC := 4097;
    D.Enter(90,D.Frame^);
    Exit;
  B4097:
    D.ReturnFrame();
    Exit;
  B4098:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4106;
    D.Invoke(D.Target(2),12);
    Exit;
  B4106:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4114); goto B4114 end end else begin D.Step(4111); goto B4111 end;
  B4111:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4135); goto B4135 end else begin D.Step(4116); goto B4116 end;
  B4116:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(4135); goto B4135 end;
  B4122:
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(999999);
    PC := 4135;
    D.Invoke(D.Target(2),12);
    Exit;
  B4135:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(4142); goto B4142 end else begin D.Step(4138); goto B4138 end;
  B4138:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(4142); goto B4142 end;
  B4142:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4152;
    D.Invoke(D.Target(2),13);
    Exit;
  B4152:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4159); goto B4159 end else begin D.Step(4154); goto B4154 end;
  B4154:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4158;
    D.Enter(47,D.Frame^);
    Exit;
  B4158:
    D.ReturnFrame();
    Exit;
  B4159:
    v1 := D.Pool()+80;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4171;
    D.Invoke(D.Target(7),2);
    Exit;
  B4171:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4175;
    D.Enter(47,D.Frame^);
    Exit;
  B4175:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B4176, B4188, B4192;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4176: goto B4176;
      4188: goto B4188;
      4192: goto B4192;
    else D.Trap('invalid continuation') end;
  B4176:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4188;
    D.Invoke(D.Target(5),2);
    Exit;
  B4188:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4192;
    D.Invoke(D.Target(5),22);
    Exit;
  B4192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B4193, B4199, B4204, B4211, B4216;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4193: goto B4193;
      4199: goto B4199;
      4204: goto B4204;
      4211: goto B4211;
      4216: goto B4216;
    else D.Trap('invalid continuation') end;
  B4193:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4199); goto B4199 end;
  B4199:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4216); goto B4216 end else begin D.Step(4204); goto B4204 end;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4216); goto B4216 end else begin D.Step(4211); goto B4211 end;
  B4211:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4199); goto B4199 end;
  B4216:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B4218, B4232, B4244, B4257, B4268, B4270, B4271, B4283, B4306, B4323, B4349, B4369, B4375, B4393, B4424;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4218: goto B4218;
      4232: goto B4232;
      4244: goto B4244;
      4257: goto B4257;
      4268: goto B4268;
      4270: goto B4270;
      4271: goto B4271;
      4283: goto B4283;
      4306: goto B4306;
      4323: goto B4323;
      4349: goto B4349;
      4369: goto B4369;
      4375: goto B4375;
      4393: goto B4393;
      4424: goto B4424;
    else D.Trap('invalid continuation') end;
  B4218:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 >= 256);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4268); goto B4268 end end else begin D.Step(4232); goto B4232 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 >= 256);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4268); goto B4268 end end else begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 >= 256);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4268); goto B4268 end end else begin D.Step(4257); goto B4257 end;
  B4257:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 >= 256);
    D.ResultWord(v6);
    begin D.Step(4268); goto B4268 end;
  B4268:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4271); goto B4271 end else begin D.Step(4270); goto B4270 end;
  B4270:
    D.ReturnFrame();
    Exit;
  B4271:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(4306); goto B4306 end else begin D.Step(4283); goto B4283 end;
  B4283:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(4283); goto B4283 end else begin D.Step(4306); goto B4306 end;
  B4306:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(4349); goto B4349 end else begin D.Step(4323); goto B4323 end;
  B4323:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if (v8<0) or (v8>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v4,v8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(4323); goto B4323 end else begin D.Step(4349); goto B4349 end;
  B4349:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := LongInt(Int64(v4) - (v6));
    Inc(D.Words[D.Check(v2)],v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+16)];
    v10 := Ord(v9 > 256);
    if v10=0 then begin D.Step(4375); goto B4375 end else begin D.Step(4369); goto B4369 end;
  B4369:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+16)] := 256;
    begin D.Step(4375); goto B4375 end;
  B4375:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := Ord(v5 <= v8);
    if v9=0 then begin D.Step(4424); goto B4424 end else begin D.Step(4393); goto B4393 end;
  B4393:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+17)];
    v10 := LongInt(Int64(v7) + (v9));
    if (v10<0) or (v10>256) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v3,v10)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(4393); goto B4393 end else begin D.Step(4424); goto B4424 end;
  B4424:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    if (v3<0) or (v3>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B4435, B4440, B4445, B4449, B4451, B4474, B4480, B4486, B4494, B4500, B4508, B4511, B4520, B4525, B4535, B4557, B4563, B4569, B4571, B4573;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4435: goto B4435;
      4440: goto B4440;
      4445: goto B4445;
      4449: goto B4449;
      4451: goto B4451;
      4474: goto B4474;
      4480: goto B4480;
      4486: goto B4486;
      4494: goto B4494;
      4500: goto B4500;
      4508: goto B4508;
      4511: goto B4511;
      4520: goto B4520;
      4525: goto B4525;
      4535: goto B4535;
      4557: goto B4557;
      4563: goto B4563;
      4569: goto B4569;
      4571: goto B4571;
      4573: goto B4573;
    else D.Trap('invalid continuation') end;
  B4435:
    D.Reserve(1);
    PC := 4440;
    D.Invoke(D.Target(5),33);
    Exit;
  B4440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(4451); goto B4451 end else begin D.Step(4445); goto B4445 end;
  B4445:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 4449;
    D.Enter(107,D.Frame^);
    Exit;
  B4449:
    begin D.Step(4474); goto B4474 end;
  B4451:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+17)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := Abs(v12);
    v14 := LongInt(Int64(v7) + (v13));
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v2) + (v15));
    D.ResultWord(v16);
    PC := 4474;
    D.Enter(107,D.Frame^);
    Exit;
  B4474:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4480;
    D.Invoke(D.Target(5),25);
    Exit;
  B4480:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 4486;
    D.Enter(109,D.Frame^);
    Exit;
  B4486:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4494;
    D.Invoke(D.Target(5),25);
    Exit;
  B4494:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 4500;
    D.Enter(109,D.Frame^);
    Exit;
  B4500:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4508;
    D.Invoke(D.Target(5),25);
    Exit;
  B4508:
    PC := 4511;
    D.Invoke(D.Target(5),38);
    Exit;
  B4511:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4520;
    D.Invoke(D.Target(5),25);
    Exit;
  B4520:
    D.ResultWord(94);
    PC := 4525;
    D.Invoke(D.Target(5),21);
    Exit;
  B4525:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+85;
    D.ResultWord(v2);
    D.ResultWord(58);
    PC := 4535;
    D.Invoke(D.Target(7),3);
    Exit;
  B4535:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+20)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := v5 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 = 65);
    D.Words[D.Check(Int64(v7)+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := Ord(v10 = 89);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(4571); goto B4571 end end else begin D.Step(4557); goto B4557 end;
  B4557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4571); goto B4571 end end else begin D.Step(4563); goto B4563 end;
  B4563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 81);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4571); goto B4571 end end else begin D.Step(4569); goto B4569 end;
  B4569:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    begin D.Step(4571); goto B4571 end;
  B4571:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4525); goto B4525 end else begin D.Step(4573); goto B4573 end;
  B4573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B4575, B4591, B4597, B4612, B4614, B4632, B4635, B4647, B4649, B4678, B4683, B4686, B4696, B4703, B4722, B4735, B4741, B4747, B4759, B4761, B4766, B4771, B4776, B4782, B4794, B4796, B4800, B4809, B4811, B4815, B4817, B4825, B4827, B4830, B4835, B4837, B4846, B4857, B4862, B4865, B4870, B4872, B4879, B4884, B4887, B4889, B4900, B4904, B4906;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4575: goto B4575;
      4591: goto B4591;
      4597: goto B4597;
      4612: goto B4612;
      4614: goto B4614;
      4632: goto B4632;
      4635: goto B4635;
      4647: goto B4647;
      4649: goto B4649;
      4678: goto B4678;
      4683: goto B4683;
      4686: goto B4686;
      4696: goto B4696;
      4703: goto B4703;
      4722: goto B4722;
      4735: goto B4735;
      4741: goto B4741;
      4747: goto B4747;
      4759: goto B4759;
      4761: goto B4761;
      4766: goto B4766;
      4771: goto B4771;
      4776: goto B4776;
      4782: goto B4782;
      4794: goto B4794;
      4796: goto B4796;
      4800: goto B4800;
      4809: goto B4809;
      4811: goto B4811;
      4815: goto B4815;
      4817: goto B4817;
      4825: goto B4825;
      4827: goto B4827;
      4830: goto B4830;
      4835: goto B4835;
      4837: goto B4837;
      4846: goto B4846;
      4857: goto B4857;
      4862: goto B4862;
      4865: goto B4865;
      4870: goto B4870;
      4872: goto B4872;
      4879: goto B4879;
      4884: goto B4884;
      4887: goto B4887;
      4889: goto B4889;
      4900: goto B4900;
      4904: goto B4904;
      4906: goto B4906;
    else D.Trap('invalid continuation') end;
  B4575:
    D.SaveValues();
    D.Reserve(14);
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4591;
    D.Enter(111,D.Frame^);
    Exit;
  B4591:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4597;
    D.Enter(111,D.Frame^);
    Exit;
  B4597:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+22)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4614); goto B4614 end else begin D.Step(4612); goto B4612 end;
  B4612:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4632;
    D.Invoke(D.Target(2),13);
    Exit;
  B4632:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4649); goto B4649 end else begin D.Step(4635); goto B4635 end;
  B4635:
    v1 := D.Pool()+100;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4647;
    D.Invoke(D.Target(7),2);
    Exit;
  B4647:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4649:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.ExternalWord(D.Target(6),2);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) - (2));
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.ExternalWord(D.Target(6),2);
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+23)] := v10;
    v11 := Ord(v8 <= v10);
    if v11=0 then begin D.Step(4696); goto B4696 end else begin D.Step(4678); goto B4678 end;
  B4678:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4683;
    D.Invoke(D.Target(5),25);
    Exit;
  B4683:
    PC := 4686;
    D.Invoke(D.Target(5),38);
    Exit;
  B4686:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4678); goto B4678 end else begin D.Step(4696); goto B4696 end;
  B4696:
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 256;
    begin D.Step(4703); goto B4703 end;
  B4703:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(45);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+23)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4703); goto B4703 end else begin D.Step(4722); goto B4722 end;
  B4722:
    v1 := D.Words[D.Global(8)];
    D.Bytes[D.ByteIndex(v1,256)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) - (3));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4735;
    D.Invoke(D.Target(5),25);
    Exit;
  B4735:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 4741;
    D.Enter(109,D.Frame^);
    Exit;
  B4741:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(4747); goto B4747 end;
  B4747:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4759;
    D.Invoke(D.Target(2),13);
    Exit;
  B4759:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4906); goto B4906 end else begin D.Step(4761); goto B4761 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4796); goto B4796 end else begin D.Step(4766); goto B4766 end;
  B4766:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4796); goto B4796 end else begin D.Step(4771); goto B4771 end;
  B4771:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4776;
    D.Invoke(D.Target(5),25);
    Exit;
  B4776:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 4782;
    D.Enter(109,D.Frame^);
    Exit;
  B4782:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Pool()+105;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4794;
    D.Invoke(D.Target(5),54);
    Exit;
  B4794:
    D.Words[D.Global(3)] := 1;
    begin D.Step(4796); goto B4796 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4800;
    D.Invoke(D.Target(2),4);
    Exit;
  B4800:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4809;
    D.Invoke(D.Target(2),8);
    Exit;
  B4809:
    PC := 4811;
    D.Enter(112,D.Frame^);
    Exit;
  B4811:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4827); goto B4827 end else begin D.Step(4815); goto B4815 end;
  B4815:
    PC := 4817;
    D.Enter(113,D.Frame^);
    Exit;
  B4817:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(4827); goto B4827 end else begin D.Step(4825); goto B4825 end;
  B4825:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4827:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4835); goto B4835 end end else begin D.Step(4830); goto B4830 end;
  B4830:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    begin D.Step(4835); goto B4835 end;
  B4835:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4857); goto B4857 end else begin D.Step(4837); goto B4837 end;
  B4837:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4846;
    D.Invoke(D.Target(2),6);
    Exit;
  B4846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4862); goto B4862 end;
  B4857:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ForwardWords(v1,v2,65);
    begin D.Step(4862); goto B4862 end;
  B4862:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4870); goto B4870 end end else begin D.Step(4865); goto B4865 end;
  B4865:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 <> 78);
    D.ResultWord(v2);
    begin D.Step(4870); goto B4870 end;
  B4870:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4879); goto B4879 end else begin D.Step(4872); goto B4872 end;
  B4872:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+18)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(4884); goto B4884 end;
  B4879:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(4884); goto B4884 end;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4747); goto B4747 end else begin D.Step(4887); goto B4887 end;
  B4887:
    PC := 4889;
    D.Enter(87,D.Frame^);
    Exit;
  B4889:
    v1 := D.Argument();
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := Ord(v2 = 81);
    if v3=0 then begin D.Step(4747); goto B4747 end else begin D.Step(4900); goto B4900 end;
  B4900:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 4904;
    D.Enter(86,D.Frame^);
    Exit;
  B4904:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4906:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4908, B4917, B4920, B4924, B4934, B4939, B4942, B4944, B4946, B4947, B4955, B4960, B4963, B4965, B4971, B4984, B4987, B4991, B4994, B4999, B5017, B5021, B5025, B5028, B5031, B5035, B5039;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4908: goto B4908;
      4917: goto B4917;
      4920: goto B4920;
      4924: goto B4924;
      4934: goto B4934;
      4939: goto B4939;
      4942: goto B4942;
      4944: goto B4944;
      4946: goto B4946;
      4947: goto B4947;
      4955: goto B4955;
      4960: goto B4960;
      4963: goto B4963;
      4965: goto B4965;
      4971: goto B4971;
      4984: goto B4984;
      4987: goto B4987;
      4991: goto B4991;
      4994: goto B4994;
      4999: goto B4999;
      5017: goto B5017;
      5021: goto B5021;
      5025: goto B5025;
      5028: goto B5028;
      5031: goto B5031;
      5035: goto B5035;
      5039: goto B5039;
    else D.Trap('invalid continuation') end;
  B4908:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4917;
    D.Enter(48,D.Frame^);
    Exit;
  B4917:
    PC := 4920;
    D.Invoke(D.Target(5),33);
    Exit;
  B4920:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(4971); goto B4971 end else begin D.Step(4924); goto B4924 end;
  B4924:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4934;
    D.Enter(58,D.Frame^);
    Exit;
  B4934:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4942); goto B4942 end end else begin D.Step(4939); goto B4939 end;
  B4939:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(4942); goto B4942 end;
  B4942:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4947); goto B4947 end else begin D.Step(4944); goto B4944 end;
  B4944:
    PC := 4946;
    D.Enter(90,D.Frame^);
    Exit;
  B4946:
    D.ReturnFrame();
    Exit;
  B4947:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4955;
    D.Invoke(D.Target(2),12);
    Exit;
  B4955:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4963); goto B4963 end end else begin D.Step(4960); goto B4960 end;
  B4960:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4963); goto B4963 end;
  B4963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4965); goto B4965 end;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4984); goto B4984 end;
  B4971:
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(999999);
    PC := 4984;
    D.Invoke(D.Target(2),12);
    Exit;
  B4984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(4991); goto B4991 end else begin D.Step(4987); goto B4987 end;
  B4987:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4991); goto B4991 end;
  B4991:
    PC := 4994;
    D.Invoke(D.Target(5),9);
    Exit;
  B4994:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.ResultWord(0);
    PC := 4999;
    D.Invoke(D.Target(5),8);
    Exit;
  B4999:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5017;
    D.Enter(110,D.Frame^);
    Exit;
  B5017:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5035); goto B5035 end else begin D.Step(5021); goto B5021 end;
  B5021:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5025;
    D.Invoke(D.Target(5),32);
    Exit;
  B5025:
    PC := 5028;
    D.Invoke(D.Target(2),3);
    Exit;
  B5028:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    PC := 5031;
    D.Enter(108,D.Frame^);
    Exit;
  B5031:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5035;
    D.Enter(47,D.Frame^);
    Exit;
  B5035:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 5039;
    D.Invoke(D.Target(5),8);
    Exit;
  B5039:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B5040, B5063, B5067, B5099, B5103, B5139, B5141, B5150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5040: goto B5040;
      5063: goto B5063;
      5067: goto B5067;
      5099: goto B5099;
      5103: goto B5103;
      5139: goto B5139;
      5141: goto B5141;
      5150: goto B5150;
    else D.Trap('invalid continuation') end;
  B5040:
    D.Reserve(3);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(16)];
    D.ResultWord(v6);
    D.ResultWord(63);
    PC := 5063;
    D.Invoke(D.Target(11),1);
    Exit;
  B5063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(5103); goto B5103 end else begin D.Step(5067); goto B5067 end;
  B5067:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+106;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 5099;
    D.Invoke(D.Target(11),4);
    Exit;
  B5099:
    D.Release(5);
    begin D.Step(5141); goto B5141 end;
  B5103:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+108;
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (4));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) - (4));
    D.Words[D.Check(Int64(v5)+1)] := v9;
    v10 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 5139;
    D.Invoke(D.Target(11),4);
    Exit;
  B5139:
    D.Release(5);
    begin D.Step(5141); goto B5141 end;
  B5141:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 5150;
    D.Invoke(D.Target(5),61);
    Exit;
  B5150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B5151, B5181, B5185;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5151: goto B5151;
      5181: goto B5181;
      5185: goto B5185;
    else D.Trap('invalid continuation') end;
  B5151:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 63;
    v6 := D.Pool()+111;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 5181;
    D.Invoke(D.Target(11),4);
    Exit;
  B5181:
    D.Release(3);
    PC := 5185;
    D.Enter(114,D.Frame^);
    Exit;
  B5185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B5186, B5215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5186: goto B5186;
      5215: goto B5215;
    else D.Trap('invalid continuation') end;
  B5186:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Pool()+112;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 5215;
    D.Invoke(D.Target(11),4);
    Exit;
  B5215:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B5218, B5226;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5218: goto B5218;
      5226: goto B5226;
    else D.Trap('invalid continuation') end;
  B5218:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 5226;
    D.Invoke(D.Target(2),4);
    Exit;
  B5226:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B5227, B5239, B5243, B5248, B5262, B5266, B5272, B5275, B5284, B5288, B5295, B5298, B5300, B5304, B5308, B5311, B5313, B5317, B5318, B5327, B5330, B5334, B5336, B5340;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5227: goto B5227;
      5239: goto B5239;
      5243: goto B5243;
      5248: goto B5248;
      5262: goto B5262;
      5266: goto B5266;
      5272: goto B5272;
      5275: goto B5275;
      5284: goto B5284;
      5288: goto B5288;
      5295: goto B5295;
      5298: goto B5298;
      5300: goto B5300;
      5304: goto B5304;
      5308: goto B5308;
      5311: goto B5311;
      5313: goto B5313;
      5317: goto B5317;
      5318: goto B5318;
      5327: goto B5327;
      5330: goto B5330;
      5334: goto B5334;
      5336: goto B5336;
      5340: goto B5340;
    else D.Trap('invalid continuation') end;
  B5227:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    PC := 5239;
    D.Invoke(D.Target(5),28);
    Exit;
  B5239:
    D.ResultWord(0);
    PC := 5243;
    D.Invoke(D.Target(9),27);
    Exit;
  B5243:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5248;
    D.Invoke(D.Target(5),25);
    Exit;
  B5248:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5327); goto B5327 end else begin D.Step(5262); goto B5262 end;
  B5262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5266;
    D.Invoke(D.Target(5),27);
    Exit;
  B5266:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 5272;
    D.Invoke(D.Target(2),4);
    Exit;
  B5272:
    PC := 5275;
    D.Invoke(D.Target(2),9);
    Exit;
  B5275:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    PC := 5284;
    D.Invoke(D.Target(2),5);
    Exit;
  B5284:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5288;
    D.Invoke(D.Target(5),22);
    Exit;
  B5288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := v2 and (1);
    if v3=0 then begin D.Step(5318); goto B5318 end else begin D.Step(5295); goto B5295 end;
  B5295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5318); goto B5318 end else begin D.Step(5298); goto B5298 end;
  B5298:
    PC := 5300;
    D.Enter(87,D.Frame^);
    Exit;
  B5300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(5318); goto B5318 end else begin D.Step(5304); goto B5304 end;
  B5304:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5308;
    D.Invoke(D.Target(2),4);
    Exit;
  B5308:
    PC := 5311;
    D.Invoke(D.Target(5),29);
    Exit;
  B5311:
    PC := 5313;
    D.Enter(108,D.Frame^);
    Exit;
  B5313:
    D.ResultWord(1);
    PC := 5317;
    D.Invoke(D.Target(9),27);
    Exit;
  B5317:
    D.ReturnFrame();
    Exit;
  B5318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5262); goto B5262 end else begin D.Step(5327); goto B5327 end;
  B5327:
    PC := 5330;
    D.Invoke(D.Target(5),29);
    Exit;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5334;
    D.Invoke(D.Target(2),4);
    Exit;
  B5334:
    PC := 5336;
    D.Enter(108,D.Frame^);
    Exit;
  B5336:
    D.ResultWord(1);
    PC := 5340;
    D.Invoke(D.Target(9),27);
    Exit;
  B5340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B5341, B5352, B5357, B5371, B5377, B5380, B5390, B5394, B5403, B5406, B5410;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5341: goto B5341;
      5352: goto B5352;
      5357: goto B5357;
      5371: goto B5371;
      5377: goto B5377;
      5380: goto B5380;
      5390: goto B5390;
      5394: goto B5394;
      5403: goto B5403;
      5406: goto B5406;
      5410: goto B5410;
    else D.Trap('invalid continuation') end;
  B5341:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 5352;
    D.Invoke(D.Target(5),28);
    Exit;
  B5352:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5357;
    D.Invoke(D.Target(5),25);
    Exit;
  B5357:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5403); goto B5403 end else begin D.Step(5371); goto B5371 end;
  B5371:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 5377;
    D.Invoke(D.Target(2),4);
    Exit;
  B5377:
    PC := 5380;
    D.Invoke(D.Target(2),9);
    Exit;
  B5380:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(256);
    D.SaveValues();
    PC := 5390;
    D.Invoke(D.Target(2),5);
    Exit;
  B5390:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5394;
    D.Invoke(D.Target(5),20);
    Exit;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5371); goto B5371 end else begin D.Step(5403); goto B5403 end;
  B5403:
    PC := 5406;
    D.Invoke(D.Target(5),29);
    Exit;
  B5406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5410;
    D.Invoke(D.Target(2),4);
    Exit;
  B5410:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B5411, B5413;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5411: goto B5411;
      5413: goto B5413;
    else D.Trap('invalid continuation') end;
  B5411:
    PC := 5413;
    D.Enter(87,D.Frame^);
    Exit;
  B5413:
    v1 := D.Words[D.Global(17)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B5417;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5417: goto B5417;
    else D.Trap('invalid continuation') end;
  B5417:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v2;
    v3 := D.Token(0,116);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B5428, B5435, B5437, B5439, B5443, B5445, B5449;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5428: goto B5428;
      5435: goto B5435;
      5437: goto B5437;
      5439: goto B5439;
      5443: goto B5443;
      5445: goto B5445;
      5449: goto B5449;
    else D.Trap('invalid continuation') end;
  B5428:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5437); goto B5437 end else begin D.Step(5435); goto B5435 end;
  B5435:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5437:
    PC := 5439;
    D.Enter(87,D.Frame^);
    Exit;
  B5439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(5445); goto B5445 end else begin D.Step(5443); goto B5443 end;
  B5443:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5445:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5449;
    D.Enter(86,D.Frame^);
    Exit;
  B5449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B5453, B5456, B5460, B5468, B5470, B5473, B5477, B5480, B5484, B5486, B5490, B5502, B5505, B5508, B5516, B5520, B5522, B5525, B5527, B5530, B5532, B5535, B5538, B5541, B5543;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5453: goto B5453;
      5456: goto B5456;
      5460: goto B5460;
      5468: goto B5468;
      5470: goto B5470;
      5473: goto B5473;
      5477: goto B5477;
      5480: goto B5480;
      5484: goto B5484;
      5486: goto B5486;
      5490: goto B5490;
      5502: goto B5502;
      5505: goto B5505;
      5508: goto B5508;
      5516: goto B5516;
      5520: goto B5520;
      5522: goto B5522;
      5525: goto B5525;
      5527: goto B5527;
      5530: goto B5530;
      5532: goto B5532;
      5535: goto B5535;
      5538: goto B5538;
      5541: goto B5541;
      5543: goto B5543;
    else D.Trap('invalid continuation') end;
  B5453:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(5456); goto B5456 end;
  B5456:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5460); goto B5460 end;
  B5460:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5486); goto B5486 end else begin D.Step(5468); goto B5468 end;
  B5468:
    D.ResultWord(0);
    PC := 5470;
    D.Enter(12,D.Frame^);
    Exit;
  B5470:
    PC := 5473;
    D.Invoke(D.Target(5),18);
    Exit;
  B5473:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 5477;
    D.Enter(117,D.Frame^);
    Exit;
  B5477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5480;
    D.Enter(107,D.Frame^);
    Exit;
  B5480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5484;
    D.Invoke(D.Target(5),26);
    Exit;
  B5484:
    begin D.Step(5522); goto B5522 end;
  B5486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5490;
    D.Invoke(D.Target(5),26);
    Exit;
  B5490:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5527); goto B5527 end else begin D.Step(5502); goto B5502 end;
  B5502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5505;
    D.Enter(117,D.Frame^);
    Exit;
  B5505:
    PC := 5508;
    D.Invoke(D.Target(5),33);
    Exit;
  B5508:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 5516;
    D.Invoke(D.Target(5),32);
    Exit;
  B5516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5520;
    D.Invoke(D.Target(5),26);
    Exit;
  B5520:
    PC := 5522;
    D.Enter(82,D.Frame^);
    Exit;
  B5522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5525;
    D.Enter(118,D.Frame^);
    Exit;
  B5525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5460); goto B5460 end else begin D.Step(5527); goto B5527 end;
  B5527:
    PC := 5530;
    D.Invoke(D.Target(5),36);
    Exit;
  B5530:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5538); goto B5538 end else begin D.Step(5532); goto B5532 end;
  B5532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5535;
    D.Enter(117,D.Frame^);
    Exit;
  B5535:
    PC := 5538;
    D.Invoke(D.Target(5),34);
    Exit;
  B5538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5541;
    D.Enter(118,D.Frame^);
    Exit;
  B5541:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5456); goto B5456 end else begin D.Step(5543); goto B5543 end;
  B5543:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B5544, B5547, B5551, B5558, B5570, B5571, B5577, B5580, B5583, B5591, B5595, B5597, B5600, B5602, B5605, B5607, B5610, B5613, B5616, B5618;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5544: goto B5544;
      5547: goto B5547;
      5551: goto B5551;
      5558: goto B5558;
      5570: goto B5570;
      5571: goto B5571;
      5577: goto B5577;
      5580: goto B5580;
      5583: goto B5583;
      5591: goto B5591;
      5595: goto B5595;
      5597: goto B5597;
      5600: goto B5600;
      5602: goto B5602;
      5605: goto B5605;
      5607: goto B5607;
      5610: goto B5610;
      5613: goto B5613;
      5616: goto B5616;
      5618: goto B5618;
    else D.Trap('invalid continuation') end;
  B5544:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(5547); goto B5547 end;
  B5547:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(5551); goto B5551 end;
  B5551:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 5558;
    D.Invoke(D.Target(5),26);
    Exit;
  B5558:
    v1 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v3 = 254);
    if v4=0 then begin D.Step(5571); goto B5571 end else begin D.Step(5570); goto B5570 end;
  B5570:
    D.ReturnFrame();
    Exit;
  B5571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5602); goto B5602 end else begin D.Step(5577); goto B5577 end;
  B5577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5580;
    D.Enter(117,D.Frame^);
    Exit;
  B5580:
    PC := 5583;
    D.Invoke(D.Target(5),33);
    Exit;
  B5583:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 5591;
    D.Invoke(D.Target(5),32);
    Exit;
  B5591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5595;
    D.Invoke(D.Target(5),26);
    Exit;
  B5595:
    PC := 5597;
    D.Enter(82,D.Frame^);
    Exit;
  B5597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5600;
    D.Enter(118,D.Frame^);
    Exit;
  B5600:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5551); goto B5551 end else begin D.Step(5602); goto B5602 end;
  B5602:
    PC := 5605;
    D.Invoke(D.Target(5),36);
    Exit;
  B5605:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5613); goto B5613 end else begin D.Step(5607); goto B5607 end;
  B5607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5610;
    D.Enter(117,D.Frame^);
    Exit;
  B5610:
    PC := 5613;
    D.Invoke(D.Target(5),34);
    Exit;
  B5613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5616;
    D.Enter(118,D.Frame^);
    Exit;
  B5616:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5547); goto B5547 end else begin D.Step(5618); goto B5618 end;
  B5618:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B5619, B5636, B5643, B5651, B5652, B5655, B5658, B5663, B5667, B5669, B5672, B5674;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5619: goto B5619;
      5636: goto B5636;
      5643: goto B5643;
      5651: goto B5651;
      5652: goto B5652;
      5655: goto B5655;
      5658: goto B5658;
      5663: goto B5663;
      5667: goto B5667;
      5669: goto B5669;
      5672: goto B5672;
      5674: goto B5674;
    else D.Trap('invalid continuation') end;
  B5619:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := SarLongInt(v2,3 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v4) + (8));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.ResultWord(v5);
    PC := 5636;
    D.Invoke(D.Target(5),26);
    Exit;
  B5636:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5674); goto B5674 end else begin D.Step(5643); goto B5643 end;
  B5643:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := Ord(v1 = 254);
    if v2=0 then begin D.Step(5652); goto B5652 end else begin D.Step(5651); goto B5651 end;
  B5651:
    D.ReturnFrame();
    Exit;
  B5652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5655;
    D.Enter(117,D.Frame^);
    Exit;
  B5655:
    PC := 5658;
    D.Invoke(D.Target(5),33);
    Exit;
  B5658:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 5663;
    D.Invoke(D.Target(5),32);
    Exit;
  B5663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5667;
    D.Invoke(D.Target(5),26);
    Exit;
  B5667:
    PC := 5669;
    D.Enter(82,D.Frame^);
    Exit;
  B5669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5672;
    D.Enter(118,D.Frame^);
    Exit;
  B5672:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5643); goto B5643 end else begin D.Step(5674); goto B5674 end;
  B5674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B5675, B5694, B5701, B5707, B5708, B5711, B5714, B5719, B5723, B5725, B5728, B5730;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5675: goto B5675;
      5694: goto B5694;
      5701: goto B5701;
      5707: goto B5707;
      5708: goto B5708;
      5711: goto B5711;
      5714: goto B5714;
      5719: goto B5719;
      5723: goto B5723;
      5725: goto B5725;
      5728: goto B5728;
      5730: goto B5730;
    else D.Trap('invalid continuation') end;
  B5675:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := LongInt(Int64(v2) + (7));
    v4 := SarLongInt(v3,3 and 31);
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v5) - (8));
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.ResultWord(v6);
    PC := 5694;
    D.Invoke(D.Target(5),26);
    Exit;
  B5694:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5730); goto B5730 end else begin D.Step(5701); goto B5701 end;
  B5701:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5708); goto B5708 end else begin D.Step(5707); goto B5707 end;
  B5707:
    D.ReturnFrame();
    Exit;
  B5708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5711;
    D.Enter(117,D.Frame^);
    Exit;
  B5711:
    PC := 5714;
    D.Invoke(D.Target(5),33);
    Exit;
  B5714:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (8));
    D.ResultWord(v2);
    PC := 5719;
    D.Invoke(D.Target(5),32);
    Exit;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5723;
    D.Invoke(D.Target(5),26);
    Exit;
  B5723:
    PC := 5725;
    D.Enter(82,D.Frame^);
    Exit;
  B5725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5728;
    D.Enter(118,D.Frame^);
    Exit;
  B5728:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5701); goto B5701 end else begin D.Step(5730); goto B5730 end;
  B5730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B5731, B5732, B5738, B5739, B5742, B5745, B5748, B5750, B5753, B5755, B5758, B5761, B5764, B5766;
  var v1, v2: LongInt;
  begin
    case PC of
      5731: goto B5731;
      5732: goto B5732;
      5738: goto B5738;
      5739: goto B5739;
      5742: goto B5742;
      5745: goto B5745;
      5748: goto B5748;
      5750: goto B5750;
      5753: goto B5753;
      5755: goto B5755;
      5758: goto B5758;
      5761: goto B5761;
      5764: goto B5764;
      5766: goto B5766;
    else D.Trap('invalid continuation') end;
  B5731:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(5732); goto B5732 end;
  B5732:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5739); goto B5739 end else begin D.Step(5738); goto B5738 end;
  B5738:
    D.ReturnFrame();
    Exit;
  B5739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5742;
    D.Enter(117,D.Frame^);
    Exit;
  B5742:
    PC := 5745;
    D.Invoke(D.Target(5),60);
    Exit;
  B5745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5748;
    D.Enter(118,D.Frame^);
    Exit;
  B5748:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5732); goto B5732 end else begin D.Step(5750); goto B5750 end;
  B5750:
    PC := 5753;
    D.Invoke(D.Target(5),36);
    Exit;
  B5753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5761); goto B5761 end else begin D.Step(5755); goto B5755 end;
  B5755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5758;
    D.Enter(117,D.Frame^);
    Exit;
  B5758:
    PC := 5761;
    D.Invoke(D.Target(5),34);
    Exit;
  B5761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5764;
    D.Enter(118,D.Frame^);
    Exit;
  B5764:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5732); goto B5732 end else begin D.Step(5766); goto B5766 end;
  B5766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B5767, B5771, B5775;
  var v1, v2: LongInt;
  begin
    case PC of
      5767: goto B5767;
      5771: goto B5771;
      5775: goto B5775;
    else D.Trap('invalid continuation') end;
  B5767:
    D.Reserve(1);
    PC := 5771;
    D.Enter(87,D.Frame^);
    Exit;
  B5771:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 5775;
    D.Enter(83,D.Frame^);
    Exit;
  B5775:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B5777, B5783, B5786, B5789, B5792, B5795, B5796, B5799, B5808, B5812;
  var v1, v2: LongInt;
  begin
    case PC of
      5777: goto B5777;
      5783: goto B5783;
      5786: goto B5786;
      5789: goto B5789;
      5792: goto B5792;
      5795: goto B5795;
      5796: goto B5796;
      5799: goto B5799;
      5808: goto B5808;
      5812: goto B5812;
    else D.Trap('invalid continuation') end;
  B5777:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 5783;
    D.Enter(108,D.Frame^);
    Exit;
  B5783:
    PC := 5786;
    D.Invoke(D.Target(5),18);
    Exit;
  B5786:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5796); goto B5796 end else begin D.Step(5789); goto B5789 end;
  B5789:
    PC := 5792;
    D.Invoke(D.Target(2),5);
    Exit;
  B5792:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5796); goto B5796 end else begin D.Step(5795); goto B5795 end;
  B5795:
    D.ReturnFrame();
    Exit;
  B5796:
    PC := 5799;
    D.Invoke(D.Target(5),19);
    Exit;
  B5799:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    PC := 5808;
    D.Invoke(D.Target(5),18);
    Exit;
  B5808:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5812;
    D.Invoke(D.Target(2),6);
    Exit;
  B5812:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B5813, B5836, B5842, B5856, B5859, B5868, B5872, B5876, B5881, B5889, B5895, B5902, B5905, B5914, B5918, B5922;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5813: goto B5813;
      5836: goto B5836;
      5842: goto B5842;
      5856: goto B5856;
      5859: goto B5859;
      5868: goto B5868;
      5872: goto B5872;
      5876: goto B5876;
      5881: goto B5881;
      5889: goto B5889;
      5895: goto B5895;
      5902: goto B5902;
      5905: goto B5905;
      5914: goto B5914;
      5918: goto B5918;
      5922: goto B5922;
    else D.Trap('invalid continuation') end;
  B5813:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(5876); goto B5876 end else begin D.Step(5836); goto B5836 end;
  B5836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 5842;
    D.Invoke(D.Target(5),27);
    Exit;
  B5842:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.ResultWord(v6);
    PC := 5856;
    D.Invoke(D.Target(2),4);
    Exit;
  B5856:
    PC := 5859;
    D.Invoke(D.Target(2),9);
    Exit;
  B5859:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    PC := 5868;
    D.Invoke(D.Target(2),5);
    Exit;
  B5868:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5872;
    D.Invoke(D.Target(5),54);
    Exit;
  B5872:
    D.Words[D.Global(3)] := 1;
    PC := 5876;
    D.Enter(108,D.Frame^);
    Exit;
  B5876:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5922); goto B5922 end else begin D.Step(5881); goto B5881 end;
  B5881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(5922); goto B5922 end else begin D.Step(5889); goto B5889 end;
  B5889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5895;
    D.Invoke(D.Target(5),27);
    Exit;
  B5895:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    PC := 5902;
    D.Invoke(D.Target(2),4);
    Exit;
  B5902:
    PC := 5905;
    D.Invoke(D.Target(2),9);
    Exit;
  B5905:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    PC := 5914;
    D.Invoke(D.Target(2),5);
    Exit;
  B5914:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5918;
    D.Invoke(D.Target(5),55);
    Exit;
  B5918:
    D.Words[D.Global(3)] := 1;
    PC := 5922;
    D.Enter(108,D.Frame^);
    Exit;
  B5922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B5923, B5924, B5930, B5934, B5935, B5943, B5945, B5948, B5950;
  var v1, v2: LongInt;
  begin
    case PC of
      5923: goto B5923;
      5924: goto B5924;
      5930: goto B5930;
      5934: goto B5934;
      5935: goto B5935;
      5943: goto B5943;
      5945: goto B5945;
      5948: goto B5948;
      5950: goto B5950;
    else D.Trap('invalid continuation') end;
  B5923:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5935); goto B5935 end else begin D.Step(5930); goto B5930 end;
  B5930:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5935); goto B5935 end else begin D.Step(5934); goto B5934 end;
  B5934:
    D.ReturnFrame();
    Exit;
  B5935:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 5943;
    D.Invoke(D.Target(5),27);
    Exit;
  B5943:
    PC := 5945;
    D.Enter(121,D.Frame^);
    Exit;
  B5945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5948;
    D.Enter(118,D.Frame^);
    Exit;
  B5948:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5924); goto B5924 end else begin D.Step(5950); goto B5950 end;
  B5950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B5951, B5952, B5960, B5962, B5965, B5967;
  var v1, v2: LongInt;
  begin
    case PC of
      5951: goto B5951;
      5952: goto B5952;
      5960: goto B5960;
      5962: goto B5962;
      5965: goto B5965;
      5967: goto B5967;
    else D.Trap('invalid continuation') end;
  B5951:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(5952); goto B5952 end;
  B5952:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5960;
    D.Invoke(D.Target(5),27);
    Exit;
  B5960:
    PC := 5962;
    D.Enter(121,D.Frame^);
    Exit;
  B5962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5965;
    D.Enter(118,D.Frame^);
    Exit;
  B5965:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5952); goto B5952 end else begin D.Step(5967); goto B5967 end;
  B5967:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B5968, B5983, B5984, B5987, B5990, B5998, B6001, B6004, B6007, B6010, B6021, B6024, B6033, B6037, B6039, B6041, B6047, B6056, B6058, B6067, B6070, B6072;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5968: goto B5968;
      5983: goto B5983;
      5984: goto B5984;
      5987: goto B5987;
      5990: goto B5990;
      5998: goto B5998;
      6001: goto B6001;
      6004: goto B6004;
      6007: goto B6007;
      6010: goto B6010;
      6021: goto B6021;
      6024: goto B6024;
      6033: goto B6033;
      6037: goto B6037;
      6039: goto B6039;
      6041: goto B6041;
      6047: goto B6047;
      6056: goto B6056;
      6058: goto B6058;
      6067: goto B6067;
      6070: goto B6070;
      6072: goto B6072;
    else D.Trap('invalid continuation') end;
  B5968:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.ExternalWord(D.Target(2),3);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(5984); goto B5984 end else begin D.Step(5983); goto B5983 end;
  B5983:
    D.ReturnFrame();
    Exit;
  B5984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6007); goto B6007 end else begin D.Step(5987); goto B5987 end;
  B5987:
    PC := 5990;
    D.Invoke(D.Target(5),28);
    Exit;
  B5990:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5998;
    D.Invoke(D.Target(5),27);
    Exit;
  B5998:
    PC := 6001;
    D.Invoke(D.Target(5),57);
    Exit;
  B6001:
    PC := 6004;
    D.Invoke(D.Target(5),56);
    Exit;
  B6004:
    PC := 6007;
    D.Invoke(D.Target(5),29);
    Exit;
  B6007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6010;
    D.Enter(117,D.Frame^);
    Exit;
  B6010:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 6021;
    D.Invoke(D.Target(2),4);
    Exit;
  B6021:
    PC := 6024;
    D.Invoke(D.Target(2),9);
    Exit;
  B6024:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    PC := 6033;
    D.Invoke(D.Target(2),5);
    Exit;
  B6033:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6037;
    D.Invoke(D.Target(5),41);
    Exit;
  B6037:
    PC := 6039;
    D.Enter(108,D.Frame^);
    Exit;
  B6039:
    PC := 6041;
    D.Enter(96,D.Frame^);
    Exit;
  B6041:
    v1 := D.Global(18);
    v2 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6047;
    D.Enter(48,D.Frame^);
    Exit;
  B6047:
    v1 := -(1);
    v2 := D.Token(0,93);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6056;
    D.Invoke(D.Target(2),10);
    Exit;
  B6056:
    PC := 6058;
    D.Enter(120,D.Frame^);
    Exit;
  B6058:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6070); goto B6070 end end else begin D.Step(6067); goto B6067 end;
  B6067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6070;
    D.Enter(118,D.Frame^);
    Exit;
  B6070:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5984); goto B5984 end else begin D.Step(6072); goto B6072 end;
  B6072:
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B6075, B6083, B6084, B6090, B6101, B6104, B6110, B6117, B6126, B6134, B6142, B6150, B6157, B6166, B6174, B6182, B6184;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6075: goto B6075;
      6083: goto B6083;
      6084: goto B6084;
      6090: goto B6090;
      6101: goto B6101;
      6104: goto B6104;
      6110: goto B6110;
      6117: goto B6117;
      6126: goto B6126;
      6134: goto B6134;
      6142: goto B6142;
      6150: goto B6150;
      6157: goto B6157;
      6166: goto B6166;
      6174: goto B6174;
      6182: goto B6182;
      6184: goto B6184;
    else D.Trap('invalid continuation') end;
  B6075:
    D.Reserve(2);
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6084); goto B6084 end else begin D.Step(6083); goto B6083 end;
  B6083:
    D.ReturnFrame();
    Exit;
  B6084:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6090;
    D.Enter(47,D.Frame^);
    Exit;
  B6090:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 6101;
    D.Invoke(D.Target(5),43);
    Exit;
  B6101:
    PC := 6104;
    D.Invoke(D.Target(5),42);
    Exit;
  B6104:
    D.Words[D.Global(3)] := 1;
    D.ResultWord(1);
    PC := 6110;
    D.Invoke(D.Target(2),11);
    Exit;
  B6110:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 6117;
    D.Invoke(D.Target(5),2);
    Exit;
  B6117:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(v3);
    PC := 6126;
    D.Invoke(D.Target(5),22);
    Exit;
  B6126:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 6134;
    D.Invoke(D.Target(2),6);
    Exit;
  B6134:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6142;
    D.Invoke(D.Target(2),4);
    Exit;
  B6142:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6150;
    D.Invoke(D.Target(5),27);
    Exit;
  B6150:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 6157;
    D.Invoke(D.Target(5),2);
    Exit;
  B6157:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(v3);
    PC := 6166;
    D.Invoke(D.Target(5),22);
    Exit;
  B6166:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 6174;
    D.Invoke(D.Target(2),6);
    Exit;
  B6174:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 6182;
    D.Invoke(D.Target(5),27);
    Exit;
  B6182:
    PC := 6184;
    D.Enter(108,D.Frame^);
    Exit;
  B6184:
    v1 := -(1);
    D.Words[D.Global(18)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B6189, B6193, B6201, B6215, B6227, B6231;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6189: goto B6189;
      6193: goto B6193;
      6201: goto B6201;
      6215: goto B6215;
      6227: goto B6227;
      6231: goto B6231;
    else D.Trap('invalid continuation') end;
  B6189:
    v1 := D.Words[D.Global(21)];
    if v1=0 then begin D.Step(6231); goto B6231 end else begin D.Step(6193); goto B6193 end;
  B6193:
    v1 := D.Words[D.Global(22)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6231); goto B6231 end else begin D.Step(6201); goto B6201 end;
  B6201:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(20)];
    D.ForwardWords(v1,v2,65);
    v3 := D.Words[D.Global(20)];
    D.ResultWord(v3);
    D.ResultWord(256);
    PC := 6215;
    D.Invoke(D.Target(5),17);
    Exit;
  B6215:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 6227;
    D.Invoke(D.Target(5),2);
    Exit;
  B6227:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6231;
    D.Invoke(D.Target(5),22);
    Exit;
  B6231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B6232, B6242, B6248, B6257, B6268, B6272, B6274;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6232: goto B6232;
      6242: goto B6242;
      6248: goto B6248;
      6257: goto B6257;
      6268: goto B6268;
      6272: goto B6272;
      6274: goto B6274;
    else D.Trap('invalid continuation') end;
  B6232:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 6242;
    D.Enter(108,D.Frame^);
    Exit;
  B6242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6248;
    D.Invoke(D.Target(5),15);
    Exit;
  B6248:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 6257;
    D.Invoke(D.Target(2),4);
    Exit;
  B6257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 6268;
    D.Invoke(D.Target(5),16);
    Exit;
  B6268:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6272;
    D.Invoke(D.Target(2),6);
    Exit;
  B6272:
    PC := 6274;
    D.Enter(108,D.Frame^);
    Exit;
  B6274:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B6275, B6285, B6291, B6300, B6311, B6315, B6317;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6275: goto B6275;
      6285: goto B6285;
      6291: goto B6291;
      6300: goto B6300;
      6311: goto B6311;
      6315: goto B6315;
      6317: goto B6317;
    else D.Trap('invalid continuation') end;
  B6275:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 6285;
    D.Enter(108,D.Frame^);
    Exit;
  B6285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 6291;
    D.Invoke(D.Target(5),15);
    Exit;
  B6291:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 6300;
    D.Invoke(D.Target(2),4);
    Exit;
  B6300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 6311;
    D.Invoke(D.Target(5),16);
    Exit;
  B6311:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6315;
    D.Invoke(D.Target(2),6);
    Exit;
  B6315:
    PC := 6317;
    D.Enter(108,D.Frame^);
    Exit;
  B6317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B6318, B6324, B6330, B6332, B6337, B6341, B6349, B6351, B6354, B6357, B6362, B6373, B6390, B6392, B6395, B6398;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6318: goto B6318;
      6324: goto B6324;
      6330: goto B6330;
      6332: goto B6332;
      6337: goto B6337;
      6341: goto B6341;
      6349: goto B6349;
      6351: goto B6351;
      6354: goto B6354;
      6357: goto B6357;
      6362: goto B6362;
      6373: goto B6373;
      6390: goto B6390;
      6392: goto B6392;
      6395: goto B6395;
      6398: goto B6398;
    else D.Trap('invalid continuation') end;
  B6318:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 6324;
    D.Invoke(D.Target(5),33);
    Exit;
  B6324:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(6332); goto B6332 end else begin D.Step(6330); goto B6330 end;
  B6330:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6332); goto B6332 end;
  B6332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6337;
    D.Invoke(D.Target(5),33);
    Exit;
  B6337:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(6357); goto B6357 end else begin D.Step(6341); goto B6341 end;
  B6341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,3 and 31);
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.ResultWord(v3);
    PC := 6349;
    D.Invoke(D.Target(5),32);
    Exit;
  B6349:
    PC := 6351;
    D.Enter(82,D.Frame^);
    Exit;
  B6351:
    PC := 6354;
    D.Invoke(D.Target(5),33);
    Exit;
  B6354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B6357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6362;
    D.Invoke(D.Target(5),33);
    Exit;
  B6362:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := LongInt(Int64(v5) - (8));
    v7 := D.Argument();
    v8 := Ord(v7 > v6);
    if v8=0 then begin D.Step(6398); goto B6398 end else begin D.Step(6373); goto B6373 end;
  B6373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (8));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := SarLongInt(v5,3 and 31);
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    D.ResultWord(v7);
    PC := 6390;
    D.Invoke(D.Target(5),32);
    Exit;
  B6390:
    PC := 6392;
    D.Enter(82,D.Frame^);
    Exit;
  B6392:
    PC := 6395;
    D.Invoke(D.Target(5),33);
    Exit;
  B6395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B6398:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B6400, B6404;
  var v1, v2: LongInt;
  begin
    case PC of
      6400: goto B6400;
      6404: goto B6404;
    else D.Trap('invalid continuation') end;
  B6400:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 6404;
    D.Enter(124,D.Frame^);
    Exit;
  B6404:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B6406, B6419, B6420, B6423, B6426, B6428, B6432, B6434, B6437, B6444, B6447, B6450, B6455, B6467, B6472, B6477, B6479, B6482, B6491, B6494, B6496, B6498, B6500, B6502, B6511, B6514, B6516;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6406: goto B6406;
      6419: goto B6419;
      6420: goto B6420;
      6423: goto B6423;
      6426: goto B6426;
      6428: goto B6428;
      6432: goto B6432;
      6434: goto B6434;
      6437: goto B6437;
      6444: goto B6444;
      6447: goto B6447;
      6450: goto B6450;
      6455: goto B6455;
      6467: goto B6467;
      6472: goto B6472;
      6477: goto B6477;
      6479: goto B6479;
      6482: goto B6482;
      6491: goto B6491;
      6494: goto B6494;
      6496: goto B6496;
      6498: goto B6498;
      6500: goto B6500;
      6502: goto B6502;
      6511: goto B6511;
      6514: goto B6514;
      6516: goto B6516;
    else D.Trap('invalid continuation') end;
  B6406:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := D.ExternalWord(D.Target(2),3);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(6420); goto B6420 end else begin D.Step(6419); goto B6419 end;
  B6419:
    D.ReturnFrame();
    Exit;
  B6420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6423;
    D.Enter(117,D.Frame^);
    Exit;
  B6423:
    PC := 6426;
    D.Invoke(D.Target(5),42);
    Exit;
  B6426:
    PC := 6428;
    D.Enter(97,D.Frame^);
    Exit;
  B6428:
    D.ResultWord(1);
    PC := 6432;
    D.Invoke(D.Target(2),11);
    Exit;
  B6432:
    PC := 6434;
    D.Enter(120,D.Frame^);
    Exit;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6500); goto B6500 end else begin D.Step(6437); goto B6437 end;
  B6437:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 6444;
    D.Invoke(D.Target(5),17);
    Exit;
  B6444:
    PC := 6447;
    D.Invoke(D.Target(5),18);
    Exit;
  B6447:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6450); goto B6450 end;
  B6450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6472); goto B6472 end else begin D.Step(6455); goto B6455 end;
  B6455:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(6472); goto B6472 end else begin D.Step(6467); goto B6467 end;
  B6467:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6450); goto B6450 end;
  B6472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6479); goto B6479 end else begin D.Step(6477); goto B6477 end;
  B6477:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6479); goto B6479 end;
  B6479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6482;
    D.Enter(107,D.Frame^);
    Exit;
  B6482:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6491;
    D.Invoke(D.Target(5),25);
    Exit;
  B6491:
    PC := 6494;
    D.Invoke(D.Target(5),56);
    Exit;
  B6494:
    PC := 6496;
    D.Enter(120,D.Frame^);
    Exit;
  B6496:
    PC := 6498;
    D.Enter(121,D.Frame^);
    Exit;
  B6498:
    begin D.Step(6502); goto B6502 end;
  B6500:
    PC := 6502;
    D.Enter(122,D.Frame^);
    Exit;
  B6502:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6514); goto B6514 end end else begin D.Step(6511); goto B6511 end;
  B6511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6514;
    D.Enter(118,D.Frame^);
    Exit;
  B6514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6420); goto B6420 end else begin D.Step(6516); goto B6516 end;
  B6516:
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B6519, B6529, B6530, B6533, B6536, B6538, B6540, B6544, B6546, B6548, B6557, B6560, B6562;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6519: goto B6519;
      6529: goto B6529;
      6530: goto B6530;
      6533: goto B6533;
      6536: goto B6536;
      6538: goto B6538;
      6540: goto B6540;
      6544: goto B6544;
      6546: goto B6546;
      6548: goto B6548;
      6557: goto B6557;
      6560: goto B6560;
      6562: goto B6562;
    else D.Trap('invalid continuation') end;
  B6519:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.ExternalWord(D.Target(2),3);
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6530); goto B6530 end else begin D.Step(6529); goto B6529 end;
  B6529:
    D.ReturnFrame();
    Exit;
  B6530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6533;
    D.Enter(117,D.Frame^);
    Exit;
  B6533:
    PC := 6536;
    D.Invoke(D.Target(5),58);
    Exit;
  B6536:
    PC := 6538;
    D.Enter(108,D.Frame^);
    Exit;
  B6538:
    PC := 6540;
    D.Enter(97,D.Frame^);
    Exit;
  B6540:
    D.ResultWord(1);
    PC := 6544;
    D.Invoke(D.Target(2),11);
    Exit;
  B6544:
    PC := 6546;
    D.Enter(120,D.Frame^);
    Exit;
  B6546:
    PC := 6548;
    D.Enter(121,D.Frame^);
    Exit;
  B6548:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6560); goto B6560 end end else begin D.Step(6557); goto B6557 end;
  B6557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6560;
    D.Enter(118,D.Frame^);
    Exit;
  B6560:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6530); goto B6530 end else begin D.Step(6562); goto B6562 end;
  B6562:
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B6565, B6574, B6575, B6578, B6580, B6582, B6584;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6565: goto B6565;
      6574: goto B6574;
      6575: goto B6575;
      6578: goto B6578;
      6580: goto B6580;
      6582: goto B6582;
      6584: goto B6584;
    else D.Trap('invalid continuation') end;
  B6565:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6575); goto B6575 end else begin D.Step(6574); goto B6574 end;
  B6574:
    D.ReturnFrame();
    Exit;
  B6575:
    PC := 6578;
    D.Invoke(D.Target(5),59);
    Exit;
  B6578:
    PC := 6580;
    D.Enter(108,D.Frame^);
    Exit;
  B6580:
    PC := 6582;
    D.Enter(120,D.Frame^);
    Exit;
  B6582:
    PC := 6584;
    D.Enter(121,D.Frame^);
    Exit;
  B6584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B6585, B6592, B6593, B6596, B6599, B6601, B6603, B6606, B6608;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6585: goto B6585;
      6592: goto B6592;
      6593: goto B6593;
      6596: goto B6596;
      6599: goto B6599;
      6601: goto B6601;
      6603: goto B6603;
      6606: goto B6606;
      6608: goto B6608;
    else D.Trap('invalid continuation') end;
  B6585:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6593); goto B6593 end else begin D.Step(6592); goto B6592 end;
  B6592:
    D.ReturnFrame();
    Exit;
  B6593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6596;
    D.Enter(117,D.Frame^);
    Exit;
  B6596:
    PC := 6599;
    D.Invoke(D.Target(5),52);
    Exit;
  B6599:
    PC := 6601;
    D.Enter(122,D.Frame^);
    Exit;
  B6601:
    PC := 6603;
    D.Enter(121,D.Frame^);
    Exit;
  B6603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6606;
    D.Enter(118,D.Frame^);
    Exit;
  B6606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6593); goto B6593 end else begin D.Step(6608); goto B6608 end;
  B6608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B6609, B6610, B6613, B6616, B6618, B6620, B6623, B6625;
  var v1: LongInt;
  begin
    case PC of
      6609: goto B6609;
      6610: goto B6610;
      6613: goto B6613;
      6616: goto B6616;
      6618: goto B6618;
      6620: goto B6620;
      6623: goto B6623;
      6625: goto B6625;
    else D.Trap('invalid continuation') end;
  B6609:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(6610); goto B6610 end;
  B6610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6613;
    D.Enter(117,D.Frame^);
    Exit;
  B6613:
    PC := 6616;
    D.Invoke(D.Target(5),53);
    Exit;
  B6616:
    PC := 6618;
    D.Enter(123,D.Frame^);
    Exit;
  B6618:
    PC := 6620;
    D.Enter(121,D.Frame^);
    Exit;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6623;
    D.Enter(118,D.Frame^);
    Exit;
  B6623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6610); goto B6610 end else begin D.Step(6625); goto B6625 end;
  B6625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B6626, B6629;
  begin
    case PC of
      6626: goto B6626;
      6629: goto B6629;
    else D.Trap('invalid continuation') end;
  B6626:
    PC := 6629;
    D.Invoke(D.Target(5),56);
    Exit;
  B6629:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B6630, B6633;
  begin
    case PC of
      6630: goto B6630;
      6633: goto B6633;
    else D.Trap('invalid continuation') end;
  B6630:
    PC := 6633;
    D.Invoke(D.Target(5),57);
    Exit;
  B6633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B6634;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6634: goto B6634;
    else D.Trap('invalid continuation') end;
  B6634:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := SarLongInt(v11,1 and 31);
    v13 := LongInt(Int64(v2) + (v12));
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine126;
  label B6656, B6664, B6666, B6669, B6674, B6676, B6688, B6693, B6700, B6705, B6716, B6720, B6730, B6736, B6739, B6741, B6743, B6748, B6751, B6753, B6754, B6757, B6759, B6771, B6773;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6656: goto B6656;
      6664: goto B6664;
      6666: goto B6666;
      6669: goto B6669;
      6674: goto B6674;
      6676: goto B6676;
      6688: goto B6688;
      6693: goto B6693;
      6700: goto B6700;
      6705: goto B6705;
      6716: goto B6716;
      6720: goto B6720;
      6730: goto B6730;
      6736: goto B6736;
      6739: goto B6739;
      6741: goto B6741;
      6743: goto B6743;
      6748: goto B6748;
      6751: goto B6751;
      6753: goto B6753;
      6754: goto B6754;
      6757: goto B6757;
      6759: goto B6759;
      6771: goto B6771;
      6773: goto B6773;
    else D.Trap('invalid continuation') end;
  B6656:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 6664;
    D.Invoke(D.Target(5),27);
    Exit;
  B6664:
    PC := 6666;
    D.Enter(108,D.Frame^);
    Exit;
  B6666:
    PC := 6669;
    D.Invoke(D.Target(5),28);
    Exit;
  B6669:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6674;
    D.Invoke(D.Target(5),25);
    Exit;
  B6674:
    PC := 6676;
    D.Enter(108,D.Frame^);
    Exit;
  B6676:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(6754); goto B6754 end else begin D.Step(6688); goto B6688 end;
  B6688:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6754); goto B6754 end else begin D.Step(6693); goto B6693 end;
  B6693:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    PC := 6700;
    D.Invoke(D.Target(2),4);
    Exit;
  B6700:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6705;
    D.Invoke(D.Target(2),9);
    Exit;
  B6705:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.ResultWord(v5);
    D.ResultWord(256);
    D.SaveValues();
    PC := 6716;
    D.Invoke(D.Target(2),5);
    Exit;
  B6716:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6720;
    D.Invoke(D.Target(5),55);
    Exit;
  B6720:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(6676); goto B6676 end else begin D.Step(6730); goto B6730 end;
  B6730:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6676); goto B6676 end else begin D.Step(6736); goto B6736 end;
  B6736:
    PC := 6739;
    D.Invoke(D.Target(10),5);
    Exit;
  B6739:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6676); goto B6676 end else begin D.Step(6741); goto B6741 end;
  B6741:
    PC := 6743;
    D.Enter(87,D.Frame^);
    Exit;
  B6743:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(6676); goto B6676 end else begin D.Step(6748); goto B6748 end;
  B6748:
    PC := 6751;
    D.Invoke(D.Target(5),29);
    Exit;
  B6751:
    PC := 6753;
    D.Enter(108,D.Frame^);
    Exit;
  B6753:
    D.ReturnFrame();
    Exit;
  B6754:
    PC := 6757;
    D.Invoke(D.Target(5),29);
    Exit;
  B6757:
    PC := 6759;
    D.Enter(108,D.Frame^);
    Exit;
  B6759:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) - (v4));
    D.ResultWord(v5);
    PC := 6771;
    D.Invoke(D.Target(5),27);
    Exit;
  B6771:
    PC := 6773;
    D.Enter(108,D.Frame^);
    Exit;
  B6773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B6774, B6782, B6784, B6794, B6799, B6803, B6806, B6808, B6810, B6813, B6816, B6818, B6820, B6825, B6827, B6828, B6832, B6844, B6846;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6774: goto B6774;
      6782: goto B6782;
      6784: goto B6784;
      6794: goto B6794;
      6799: goto B6799;
      6803: goto B6803;
      6806: goto B6806;
      6808: goto B6808;
      6810: goto B6810;
      6813: goto B6813;
      6816: goto B6816;
      6818: goto B6818;
      6820: goto B6820;
      6825: goto B6825;
      6827: goto B6827;
      6828: goto B6828;
      6832: goto B6832;
      6844: goto B6844;
      6846: goto B6846;
    else D.Trap('invalid continuation') end;
  B6774:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 6782;
    D.Invoke(D.Target(5),27);
    Exit;
  B6782:
    PC := 6784;
    D.Enter(108,D.Frame^);
    Exit;
  B6784:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Global(2)] := v5;
    PC := 6794;
    D.Enter(108,D.Frame^);
    Exit;
  B6794:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(6808); goto B6808 end else begin D.Step(6799); goto B6799 end;
  B6799:
    D.Words[D.Global(2)] := 0;
    PC := 6803;
    D.Enter(108,D.Frame^);
    Exit;
  B6803:
    D.ResultWord(0);
    PC := 6806;
    D.Enter(115,D.Frame^);
    Exit;
  B6806:
    begin D.Step(6832); goto B6832 end;
  B6808:
    PC := 6810;
    D.Enter(82,D.Frame^);
    Exit;
  B6810:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(6818); goto B6818 end else begin D.Step(6813); goto B6813 end;
  B6813:
    PC := 6816;
    D.Invoke(D.Target(5),64);
    Exit;
  B6816:
    D.Words[D.Global(3)] := 0;
    begin D.Step(6818); goto B6818 end;
  B6818:
    PC := 6820;
    D.Enter(87,D.Frame^);
    Exit;
  B6820:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(6828); goto B6828 end else begin D.Step(6825); goto B6825 end;
  B6825:
    PC := 6827;
    D.Enter(108,D.Frame^);
    Exit;
  B6827:
    D.ReturnFrame();
    Exit;
  B6828:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6832;
    D.Enter(115,D.Frame^);
    Exit;
  B6832:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) - (v4));
    D.ResultWord(v5);
    PC := 6844;
    D.Invoke(D.Target(5),27);
    Exit;
  B6844:
    PC := 6846;
    D.Enter(108,D.Frame^);
    Exit;
  B6846:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B6847, B6862, B6863, B6879, B6886, B6895, B6896, B6909, B6911, B6913, B6922, B6924, B6927, B6929, B6930, B6944, B6946, B6949, B6952, B6954, B6955, B6967, B6969, B6973, B6974, B6977, B6980, B6982;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6847: goto B6847;
      6862: goto B6862;
      6863: goto B6863;
      6879: goto B6879;
      6886: goto B6886;
      6895: goto B6895;
      6896: goto B6896;
      6909: goto B6909;
      6911: goto B6911;
      6913: goto B6913;
      6922: goto B6922;
      6924: goto B6924;
      6927: goto B6927;
      6929: goto B6929;
      6930: goto B6930;
      6944: goto B6944;
      6946: goto B6946;
      6949: goto B6949;
      6952: goto B6952;
      6954: goto B6954;
      6955: goto B6955;
      6967: goto B6967;
      6969: goto B6969;
      6973: goto B6973;
      6974: goto B6974;
      6977: goto B6977;
      6980: goto B6980;
      6982: goto B6982;
    else D.Trap('invalid continuation') end;
  B6847:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6863); goto B6863 end else begin D.Step(6862); goto B6862 end;
  B6862:
    D.ReturnFrame();
    Exit;
  B6863:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(6896); goto B6896 end else begin D.Step(6879); goto B6879 end;
  B6879:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6886;
    D.Invoke(D.Target(5),27);
    Exit;
  B6886:
    v1 := D.Global(2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Dec(D.Words[D.Check(v1)],v3);
    PC := 6895;
    D.Enter(108,D.Frame^);
    Exit;
  B6895:
    D.ReturnFrame();
    Exit;
  B6896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v4 >= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(6911); goto B6911 end end else begin D.Step(6909); goto B6909 end;
  B6909:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(6911); goto B6911 end;
  B6911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6930); goto B6930 end else begin D.Step(6913); goto B6913 end;
  B6913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 6922;
    D.Invoke(D.Target(5),27);
    Exit;
  B6922:
    PC := 6924;
    D.Enter(108,D.Frame^);
    Exit;
  B6924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6927;
    D.Enter(118,D.Frame^);
    Exit;
  B6927:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6930); goto B6930 end else begin D.Step(6929); goto B6929 end;
  B6929:
    D.ReturnFrame();
    Exit;
  B6930:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(6946); goto B6946 end else begin D.Step(6944); goto B6944 end;
  B6944:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6946); goto B6946 end;
  B6946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6949;
    D.Enter(126,D.Frame^);
    Exit;
  B6949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6952;
    D.Enter(118,D.Frame^);
    Exit;
  B6952:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6955); goto B6955 end else begin D.Step(6954); goto B6954 end;
  B6954:
    D.ReturnFrame();
    Exit;
  B6955:
    v1 := D.Check(D.Frame^+6);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(6969); goto B6969 end else begin D.Step(6967); goto B6967 end;
  B6967:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6969); goto B6969 end;
  B6969:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6974); goto B6974 end else begin D.Step(6973); goto B6973 end;
  B6973:
    D.ReturnFrame();
    Exit;
  B6974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6977;
    D.Enter(127,D.Frame^);
    Exit;
  B6977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6980;
    D.Enter(118,D.Frame^);
    Exit;
  B6980:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6955); goto B6955 end else begin D.Step(6982); goto B6982 end;
  B6982:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B6983, B6989, B6992, B7000, B7002, B7014, B7028, B7033, B7044, B7048, B7056, B7061, B7064, B7066, B7068, B7073, B7076, B7078, B7079, B7082, B7084;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6983: goto B6983;
      6989: goto B6989;
      6992: goto B6992;
      7000: goto B7000;
      7002: goto B7002;
      7014: goto B7014;
      7028: goto B7028;
      7033: goto B7033;
      7044: goto B7044;
      7048: goto B7048;
      7056: goto B7056;
      7061: goto B7061;
      7064: goto B7064;
      7066: goto B7066;
      7068: goto B7068;
      7073: goto B7073;
      7076: goto B7076;
      7078: goto B7078;
      7079: goto B7079;
      7082: goto B7082;
      7084: goto B7084;
    else D.Trap('invalid continuation') end;
  B6983:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    PC := 6989;
    D.Invoke(D.Target(5),27);
    Exit;
  B6989:
    PC := 6992;
    D.Invoke(D.Target(5),28);
    Exit;
  B6992:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7000;
    D.Invoke(D.Target(5),25);
    Exit;
  B7000:
    PC := 7002;
    D.Enter(108,D.Frame^);
    Exit;
  B7002:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(7079); goto B7079 end else begin D.Step(7014); goto B7014 end;
  B7014:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.ResultWord(v6);
    PC := 7028;
    D.Invoke(D.Target(2),4);
    Exit;
  B7028:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7033;
    D.Invoke(D.Target(2),9);
    Exit;
  B7033:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v5);
    D.ResultWord(256);
    D.SaveValues();
    PC := 7044;
    D.Invoke(D.Target(2),5);
    Exit;
  B7044:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 7048;
    D.Invoke(D.Target(5),54);
    Exit;
  B7048:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(7002); goto B7002 end else begin D.Step(7056); goto B7056 end;
  B7056:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(7002); goto B7002 end else begin D.Step(7061); goto B7061 end;
  B7061:
    PC := 7064;
    D.Invoke(D.Target(10),5);
    Exit;
  B7064:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7002); goto B7002 end else begin D.Step(7066); goto B7066 end;
  B7066:
    PC := 7068;
    D.Enter(87,D.Frame^);
    Exit;
  B7068:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(7002); goto B7002 end else begin D.Step(7073); goto B7073 end;
  B7073:
    PC := 7076;
    D.Invoke(D.Target(5),29);
    Exit;
  B7076:
    PC := 7078;
    D.Enter(108,D.Frame^);
    Exit;
  B7078:
    D.ReturnFrame();
    Exit;
  B7079:
    PC := 7082;
    D.Invoke(D.Target(5),29);
    Exit;
  B7082:
    PC := 7084;
    D.Enter(108,D.Frame^);
    Exit;
  B7084:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B7085, B7096, B7103, B7106, B7107, B7109, B7112, B7115, B7117, B7119, B7124, B7126, B7127, B7131;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7085: goto B7085;
      7096: goto B7096;
      7103: goto B7103;
      7106: goto B7106;
      7107: goto B7107;
      7109: goto B7109;
      7112: goto B7112;
      7115: goto B7115;
      7117: goto B7117;
      7119: goto B7119;
      7124: goto B7124;
      7126: goto B7126;
      7127: goto B7127;
      7131: goto B7131;
    else D.Trap('invalid continuation') end;
  B7085:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(2),2);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Global(2)] := v6;
    PC := 7096;
    D.Enter(108,D.Frame^);
    Exit;
  B7096:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(7107); goto B7107 end else begin D.Step(7103); goto B7103 end;
  B7103:
    D.ResultWord(0);
    PC := 7106;
    D.Enter(115,D.Frame^);
    Exit;
  B7106:
    D.ReturnFrame();
    Exit;
  B7107:
    PC := 7109;
    D.Enter(82,D.Frame^);
    Exit;
  B7109:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(7117); goto B7117 end else begin D.Step(7112); goto B7112 end;
  B7112:
    PC := 7115;
    D.Invoke(D.Target(5),64);
    Exit;
  B7115:
    D.Words[D.Global(3)] := 0;
    begin D.Step(7117); goto B7117 end;
  B7117:
    PC := 7119;
    D.Enter(87,D.Frame^);
    Exit;
  B7119:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(7127); goto B7127 end else begin D.Step(7124); goto B7124 end;
  B7124:
    PC := 7126;
    D.Enter(108,D.Frame^);
    Exit;
  B7126:
    D.ReturnFrame();
    Exit;
  B7127:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7131;
    D.Enter(115,D.Frame^);
    Exit;
  B7131:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B7132, B7140, B7155, B7156, B7188, B7197, B7198, B7208, B7217, B7219, B7222, B7224, B7225, B7239, B7241, B7244, B7247, B7249, B7250, B7257, B7262, B7264, B7265, B7277, B7279, B7282, B7285, B7287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7132: goto B7132;
      7140: goto B7140;
      7155: goto B7155;
      7156: goto B7156;
      7188: goto B7188;
      7197: goto B7197;
      7198: goto B7198;
      7208: goto B7208;
      7217: goto B7217;
      7219: goto B7219;
      7222: goto B7222;
      7224: goto B7224;
      7225: goto B7225;
      7239: goto B7239;
      7241: goto B7241;
      7244: goto B7244;
      7247: goto B7247;
      7249: goto B7249;
      7250: goto B7250;
      7257: goto B7257;
      7262: goto B7262;
      7264: goto B7264;
      7265: goto B7265;
      7277: goto B7277;
      7279: goto B7279;
      7282: goto B7282;
      7285: goto B7285;
      7287: goto B7287;
    else D.Trap('invalid continuation') end;
  B7132:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    PC := 7140;
    D.Invoke(D.Target(2),3);
    Exit;
  B7140:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(2) * (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.ExternalWord(D.Target(2),2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 >= v7);
    if v8=0 then begin D.Step(7156); goto B7156 end else begin D.Step(7155); goto B7155 end;
  B7155:
    D.ReturnFrame();
    Exit;
  B7156:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.ExternalWord(D.Target(2),2);
    v9 := D.ExternalWord(D.Target(2),3);
    v10 := D.ExternalWord(D.Target(6),2);
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := Ord(v8 > v13);
    if v14=0 then begin D.Step(7198); goto B7198 end else begin D.Step(7188); goto B7188 end;
  B7188:
    v1 := D.Global(2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    PC := 7197;
    D.Enter(108,D.Frame^);
    Exit;
  B7197:
    D.ReturnFrame();
    Exit;
  B7198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(7225); goto B7225 end else begin D.Step(7208); goto B7208 end;
  B7208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 7217;
    D.Invoke(D.Target(5),27);
    Exit;
  B7217:
    PC := 7219;
    D.Enter(108,D.Frame^);
    Exit;
  B7219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7222;
    D.Enter(118,D.Frame^);
    Exit;
  B7222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7225); goto B7225 end else begin D.Step(7224); goto B7224 end;
  B7224:
    D.ReturnFrame();
    Exit;
  B7225:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(7241); goto B7241 end else begin D.Step(7239); goto B7239 end;
  B7239:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7241); goto B7241 end;
  B7241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7244;
    D.Enter(128,D.Frame^);
    Exit;
  B7244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7247;
    D.Enter(118,D.Frame^);
    Exit;
  B7247:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7250); goto B7250 end else begin D.Step(7249); goto B7249 end;
  B7249:
    D.ReturnFrame();
    Exit;
  B7250:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7262); goto B7262 end end else begin D.Step(7257); goto B7257 end;
  B7257:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(2),3);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(7262); goto B7262 end;
  B7262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7265); goto B7265 end else begin D.Step(7264); goto B7264 end;
  B7264:
    D.ReturnFrame();
    Exit;
  B7265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(7279); goto B7279 end else begin D.Step(7277); goto B7277 end;
  B7277:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(7279); goto B7279 end;
  B7279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7282;
    D.Enter(129,D.Frame^);
    Exit;
  B7282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7285;
    D.Enter(118,D.Frame^);
    Exit;
  B7285:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7250); goto B7250 end else begin D.Step(7287); goto B7287 end;
  B7287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B7288, B7289, B7292, B7294, B7297, B7299, B7301, B7308, B7312, B7316, B7320, B7321, B7324, B7326;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7288: goto B7288;
      7289: goto B7289;
      7292: goto B7292;
      7294: goto B7294;
      7297: goto B7297;
      7299: goto B7299;
      7301: goto B7301;
      7308: goto B7308;
      7312: goto B7312;
      7316: goto B7316;
      7320: goto B7320;
      7321: goto B7321;
      7324: goto B7324;
      7326: goto B7326;
    else D.Trap('invalid continuation') end;
  B7288:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(7289); goto B7289 end;
  B7289:
    PC := 7292;
    D.Invoke(D.Target(5),7);
    Exit;
  B7292:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7301); goto B7301 end else begin D.Step(7294); goto B7294 end;
  B7294:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7297;
    D.Enter(15,D.Frame^);
    Exit;
  B7297:
    PC := 7299;
    D.Enter(82,D.Frame^);
    Exit;
  B7299:
    begin D.Step(7321); goto B7321 end;
  B7301:
    v1 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7308;
    D.Invoke(D.Target(5),33);
    Exit;
  B7308:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(7316); goto B7316 end else begin D.Step(7312); goto B7312 end;
  B7312:
    D.ResultWord(0);
    PC := 7316;
    D.Invoke(D.Target(5),32);
    Exit;
  B7316:
    D.ResultWord(0);
    PC := 7320;
    D.Invoke(D.Target(5),26);
    Exit;
  B7320:
    D.ReturnFrame();
    Exit;
  B7321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7324;
    D.Enter(118,D.Frame^);
    Exit;
  B7324:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7289); goto B7289 end else begin D.Step(7326); goto B7326 end;
  B7326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B7327, B7330, B7333, B7339, B7342, B7344, B7348, B7357, B7359, B7362, B7364;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7327: goto B7327;
      7330: goto B7330;
      7333: goto B7333;
      7339: goto B7339;
      7342: goto B7342;
      7344: goto B7344;
      7348: goto B7348;
      7357: goto B7357;
      7359: goto B7359;
      7362: goto B7362;
      7364: goto B7364;
    else D.Trap('invalid continuation') end;
  B7327:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7330); goto B7330 end;
  B7330:
    PC := 7333;
    D.Invoke(D.Target(5),18);
    Exit;
  B7333:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7339); goto B7339 end;
  B7339:
    PC := 7342;
    D.Invoke(D.Target(5),38);
    Exit;
  B7342:
    PC := 7344;
    D.Enter(120,D.Frame^);
    Exit;
  B7344:
    D.ResultWord(0);
    PC := 7348;
    D.Invoke(D.Target(5),32);
    Exit;
  B7348:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7357;
    D.Invoke(D.Target(5),25);
    Exit;
  B7357:
    PC := 7359;
    D.Enter(121,D.Frame^);
    Exit;
  B7359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7362;
    D.Enter(118,D.Frame^);
    Exit;
  B7362:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7330); goto B7330 end else begin D.Step(7364); goto B7364 end;
  B7364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B7365, B7366, B7370, B7374, B7376, B7379, B7381;
  var v1: LongInt;
  begin
    case PC of
      7365: goto B7365;
      7366: goto B7366;
      7370: goto B7370;
      7374: goto B7374;
      7376: goto B7376;
      7379: goto B7379;
      7381: goto B7381;
    else D.Trap('invalid continuation') end;
  B7365:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(7366); goto B7366 end;
  B7366:
    D.ResultWord(0);
    PC := 7370;
    D.Invoke(D.Target(5),32);
    Exit;
  B7370:
    D.ResultWord(0);
    PC := 7374;
    D.Invoke(D.Target(5),26);
    Exit;
  B7374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7376;
    D.Enter(13,D.Frame^);
    Exit;
  B7376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7379;
    D.Enter(118,D.Frame^);
    Exit;
  B7379:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7366); goto B7366 end else begin D.Step(7381); goto B7381 end;
  B7381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B7382, B7385, B7391, B7394;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7382: goto B7382;
      7385: goto B7385;
      7391: goto B7391;
      7394: goto B7394;
    else D.Trap('invalid continuation') end;
  B7382:
    PC := 7385;
    D.Invoke(D.Target(5),18);
    Exit;
  B7385:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(7394); goto B7394 end else begin D.Step(7391); goto B7391 end;
  B7391:
    PC := 7394;
    D.Invoke(D.Target(5),38);
    Exit;
  B7394:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B7395, B7401, B7403, B7408, B7411, B7415, B7416, B7419, B7421, B7424, B7429, B7432, B7435, B7438, B7443, B7447, B7449, B7452, B7454, B7458, B7461, B7463, B7465, B7468, B7473, B7478, B7482, B7484, B7490, B7492, B7496, B7500, B7502, B7504, B7506, B7510, B7513, B7517, B7519, B7522, B7524, B7533, B7535, B7539, B7541, B7542, B7546;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7395: goto B7395;
      7401: goto B7401;
      7403: goto B7403;
      7408: goto B7408;
      7411: goto B7411;
      7415: goto B7415;
      7416: goto B7416;
      7419: goto B7419;
      7421: goto B7421;
      7424: goto B7424;
      7429: goto B7429;
      7432: goto B7432;
      7435: goto B7435;
      7438: goto B7438;
      7443: goto B7443;
      7447: goto B7447;
      7449: goto B7449;
      7452: goto B7452;
      7454: goto B7454;
      7458: goto B7458;
      7461: goto B7461;
      7463: goto B7463;
      7465: goto B7465;
      7468: goto B7468;
      7473: goto B7473;
      7478: goto B7478;
      7482: goto B7482;
      7484: goto B7484;
      7490: goto B7490;
      7492: goto B7492;
      7496: goto B7496;
      7500: goto B7500;
      7502: goto B7502;
      7504: goto B7504;
      7506: goto B7506;
      7510: goto B7510;
      7513: goto B7513;
      7517: goto B7517;
      7519: goto B7519;
      7522: goto B7522;
      7524: goto B7524;
      7533: goto B7533;
      7535: goto B7535;
      7539: goto B7539;
      7541: goto B7541;
      7542: goto B7542;
      7546: goto B7546;
    else D.Trap('invalid continuation') end;
  B7395:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 7401;
    D.Enter(83,D.Frame^);
    Exit;
  B7401:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7416); goto B7416 end else begin D.Step(7403); goto B7403 end;
  B7403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7408); goto B7408 end;
  B7408:
    PC := 7411;
    D.Invoke(D.Target(5),5);
    Exit;
  B7411:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 7415;
    D.Invoke(D.Target(5),4);
    Exit;
  B7415:
    D.ReturnFrame();
    Exit;
  B7416:
    PC := 7419;
    D.Invoke(D.Target(5),7);
    Exit;
  B7419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7465); goto B7465 end else begin D.Step(7421); goto B7421 end;
  B7421:
    PC := 7424;
    D.Invoke(D.Target(5),18);
    Exit;
  B7424:
    v1 := D.Argument();
    v2 := Ord(v1 = 255);
    if v2=0 then begin D.Step(7465); goto B7465 end else begin D.Step(7429); goto B7429 end;
  B7429:
    PC := 7432;
    D.Invoke(D.Target(5),28);
    Exit;
  B7432:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 7435;
    D.Enter(15,D.Frame^);
    Exit;
  B7435:
    PC := 7438;
    D.Invoke(D.Target(5),33);
    Exit;
  B7438:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(0);
    PC := 7443;
    D.Invoke(D.Target(5),32);
    Exit;
  B7443:
    D.ResultWord(0);
    PC := 7447;
    D.Invoke(D.Target(5),26);
    Exit;
  B7447:
    D.ResultWord(0);
    PC := 7449;
    D.Enter(13,D.Frame^);
    Exit;
  B7449:
    PC := 7452;
    D.Invoke(D.Target(5),56);
    Exit;
  B7452:
    PC := 7454;
    D.Enter(120,D.Frame^);
    Exit;
  B7454:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7458;
    D.Invoke(D.Target(5),32);
    Exit;
  B7458:
    PC := 7461;
    D.Invoke(D.Target(5),29);
    Exit;
  B7461:
    PC := 7463;
    D.Enter(108,D.Frame^);
    Exit;
  B7463:
    PC := 7465;
    D.Enter(82,D.Frame^);
    Exit;
  B7465:
    PC := 7468;
    D.Invoke(D.Target(5),33);
    Exit;
  B7468:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 7473;
    D.Invoke(D.Target(5),21);
    Exit;
  B7473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7478;
    D.Invoke(D.Target(5),33);
    Exit;
  B7478:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(7484); goto B7484 end else begin D.Step(7482); goto B7482 end;
  B7482:
    PC := 7484;
    D.Enter(82,D.Frame^);
    Exit;
  B7484:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 254);
    if v2=0 then begin D.Step(7504); goto B7504 end else begin D.Step(7490); goto B7490 end;
  B7490:
    D.ResultWord(0);
    PC := 7492;
    D.Enter(13,D.Frame^);
    Exit;
  B7492:
    D.ResultWord(0);
    PC := 7496;
    D.Invoke(D.Target(5),32);
    Exit;
  B7496:
    D.ResultWord(0);
    PC := 7500;
    D.Invoke(D.Target(5),26);
    Exit;
  B7500:
    PC := 7502;
    D.Enter(108,D.Frame^);
    Exit;
  B7502:
    PC := 7504;
    D.Enter(82,D.Frame^);
    Exit;
  B7504:
    PC := 7506;
    D.Enter(87,D.Frame^);
    Exit;
  B7506:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 7510;
    D.Enter(83,D.Frame^);
    Exit;
  B7510:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7519); goto B7519 end else begin D.Step(7513); goto B7513 end;
  B7513:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7517;
    D.Enter(86,D.Frame^);
    Exit;
  B7517:
    begin D.Step(7416); goto B7416 end;
  B7519:
    PC := 7522;
    D.Invoke(D.Target(5),36);
    Exit;
  B7522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7533); goto B7533 end else begin D.Step(7524); goto B7524 end;
  B7524:
    v1 := D.Token(0,119);
    D.Words[D.ExternalAddress(D.Target(5),4)] := v1;
    PC := 7533;
    D.Invoke(D.Target(5),34);
    Exit;
  B7533:
    PC := 7535;
    D.Enter(87,D.Frame^);
    Exit;
  B7535:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 7539;
    D.Enter(83,D.Frame^);
    Exit;
  B7539:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7542); goto B7542 end else begin D.Step(7541); goto B7541 end;
  B7541:
    D.ReturnFrame();
    Exit;
  B7542:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7546;
    D.Enter(86,D.Frame^);
    Exit;
  B7546:
    begin D.Step(7416); goto B7416 end;
  end;
  procedure Routine29;
  label B7548, B7554, B7559, B7562, B7563, B7565, B7569, B7570, B7573, B7576, B7579, B7584, B7588, B7590, B7593, B7595, B7599, B7602, B7604, B7606, B7610;
  var v1, v2: LongInt;
  begin
    case PC of
      7548: goto B7548;
      7554: goto B7554;
      7559: goto B7559;
      7562: goto B7562;
      7563: goto B7563;
      7565: goto B7565;
      7569: goto B7569;
      7570: goto B7570;
      7573: goto B7573;
      7576: goto B7576;
      7579: goto B7579;
      7584: goto B7584;
      7588: goto B7588;
      7590: goto B7590;
      7593: goto B7593;
      7595: goto B7595;
      7599: goto B7599;
      7602: goto B7602;
      7604: goto B7604;
      7606: goto B7606;
      7610: goto B7610;
    else D.Trap('invalid continuation') end;
  B7548:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 7554;
    D.Invoke(D.Target(5),18);
    Exit;
  B7554:
    v1 := D.Argument();
    v2 := Ord(v1 < 255);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7563); goto B7563 end end else begin D.Step(7559); goto B7559 end;
  B7559:
    PC := 7562;
    D.Invoke(D.Target(5),7);
    Exit;
  B7562:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7563); goto B7563 end;
  B7563:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7570); goto B7570 end else begin D.Step(7565); goto B7565 end;
  B7565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7569;
    D.Invoke(D.Target(5),39);
    Exit;
  B7569:
    D.ReturnFrame();
    Exit;
  B7570:
    PC := 7573;
    D.Invoke(D.Target(5),28);
    Exit;
  B7573:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 7576;
    D.Enter(15,D.Frame^);
    Exit;
  B7576:
    PC := 7579;
    D.Invoke(D.Target(5),33);
    Exit;
  B7579:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(0);
    PC := 7584;
    D.Invoke(D.Target(5),32);
    Exit;
  B7584:
    D.ResultWord(0);
    PC := 7588;
    D.Invoke(D.Target(5),26);
    Exit;
  B7588:
    D.ResultWord(0);
    PC := 7590;
    D.Enter(13,D.Frame^);
    Exit;
  B7590:
    PC := 7593;
    D.Invoke(D.Target(5),56);
    Exit;
  B7593:
    PC := 7595;
    D.Enter(120,D.Frame^);
    Exit;
  B7595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7599;
    D.Invoke(D.Target(5),32);
    Exit;
  B7599:
    PC := 7602;
    D.Invoke(D.Target(5),29);
    Exit;
  B7602:
    PC := 7604;
    D.Enter(108,D.Frame^);
    Exit;
  B7604:
    PC := 7606;
    D.Enter(82,D.Frame^);
    Exit;
  B7606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7610;
    D.Invoke(D.Target(5),39);
    Exit;
  B7610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B7611, B7614;
  begin
    case PC of
      7611: goto B7611;
      7614: goto B7614;
    else D.Trap('invalid continuation') end;
  B7611:
    PC := 7614;
    D.Invoke(D.Target(5),40);
    Exit;
  B7614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B7615, B7618;
  begin
    case PC of
      7615: goto B7615;
      7618: goto B7618;
    else D.Trap('invalid continuation') end;
  B7615:
    PC := 7618;
    D.Invoke(D.Target(5),44);
    Exit;
  B7618:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B7619, B7622;
  begin
    case PC of
      7619: goto B7619;
      7622: goto B7622;
    else D.Trap('invalid continuation') end;
  B7619:
    PC := 7622;
    D.Invoke(D.Target(5),45);
    Exit;
  B7622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B7623, B7626;
  begin
    case PC of
      7623: goto B7623;
      7626: goto B7626;
    else D.Trap('invalid continuation') end;
  B7623:
    PC := 7626;
    D.Invoke(D.Target(5),46);
    Exit;
  B7626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B7627, B7630;
  begin
    case PC of
      7627: goto B7627;
      7630: goto B7630;
    else D.Trap('invalid continuation') end;
  B7627:
    PC := 7630;
    D.Invoke(D.Target(5),47);
    Exit;
  B7630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B7631, B7634;
  begin
    case PC of
      7631: goto B7631;
      7634: goto B7634;
    else D.Trap('invalid continuation') end;
  B7631:
    PC := 7634;
    D.Invoke(D.Target(5),49);
    Exit;
  B7634:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B7635, B7638;
  begin
    case PC of
      7635: goto B7635;
      7638: goto B7638;
    else D.Trap('invalid continuation') end;
  B7635:
    PC := 7638;
    D.Invoke(D.Target(5),51);
    Exit;
  B7638:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B7639, B7642;
  begin
    case PC of
      7639: goto B7639;
      7642: goto B7642;
    else D.Trap('invalid continuation') end;
  B7639:
    PC := 7642;
    D.Invoke(D.Target(5),48);
    Exit;
  B7642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B7643, B7646;
  begin
    case PC of
      7643: goto B7643;
      7646: goto B7646;
    else D.Trap('invalid continuation') end;
  B7643:
    PC := 7646;
    D.Invoke(D.Target(5),50);
    Exit;
  B7646:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine130;
  label B7647, B7658, B7665, B7672, B7679, B7681;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7647: goto B7647;
      7658: goto B7658;
      7665: goto B7665;
      7672: goto B7672;
      7679: goto B7679;
      7681: goto B7681;
    else D.Trap('invalid continuation') end;
  B7647:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7658;
    D.Invoke(D.Target(5),1);
    Exit;
  B7658:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 7665;
    D.Invoke(D.Target(5),8);
    Exit;
  B7665:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 7672;
    D.Invoke(D.Target(5),6);
    Exit;
  B7672:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7679;
    D.Invoke(D.Target(5),4);
    Exit;
  B7679:
    PC := 7681;
    D.Enter(114,D.Frame^);
    Exit;
  B7681:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B7682, B7684, B7691, B7700, B7709, B7714, B7717, B7719, B7722, B7724, B7726;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7682: goto B7682;
      7684: goto B7684;
      7691: goto B7691;
      7700: goto B7700;
      7709: goto B7709;
      7714: goto B7714;
      7717: goto B7717;
      7719: goto B7719;
      7722: goto B7722;
      7724: goto B7724;
      7726: goto B7726;
    else D.Trap('invalid continuation') end;
  B7682:
    PC := 7684;
    D.Enter(120,D.Frame^);
    Exit;
  B7684:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7691;
    D.Invoke(D.Target(5),9);
    Exit;
  B7691:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 7700;
    D.Invoke(D.Target(5),7);
    Exit;
  B7700:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 7709;
    D.Invoke(D.Target(5),5);
    Exit;
  B7709:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    PC := 7714;
    D.Invoke(D.Target(5),65);
    Exit;
  B7714:
    PC := 7717;
    D.Invoke(D.Target(6),1);
    Exit;
  B7717:
    PC := 7719;
    D.Enter(130,D.Frame^);
    Exit;
  B7719:
    PC := 7722;
    D.Invoke(D.Target(5),29);
    Exit;
  B7722:
    D.ResultWord(1);
    PC := 7724;
    D.Enter(5,D.Frame^);
    Exit;
  B7724:
    PC := 7726;
    D.Enter(72,D.Frame^);
    Exit;
  B7726:
    D.Words[D.Global(3)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B7729;
  begin
    case PC of
      7729: goto B7729;
    else D.Trap('invalid continuation') end;
  B7729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B7730, B7745, B7748, B7751, B7755, B7756, B7760, B7761, B7765, B7766;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7730: goto B7730;
      7745: goto B7745;
      7748: goto B7748;
      7751: goto B7751;
      7755: goto B7755;
      7756: goto B7756;
      7760: goto B7760;
      7761: goto B7761;
      7765: goto B7765;
      7766: goto B7766;
    else D.Trap('invalid continuation') end;
  B7730:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+113;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(7766); goto B7766 end else begin D.Step(7745); goto B7745 end;
  B7745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7748:
    PC := 7751;
    D.Invoke(D.Target(5),7);
    Exit;
  B7751:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 7755;
    D.Invoke(D.Target(5),6);
    Exit;
  B7755:
    D.ReturnFrame();
    Exit;
  B7756:
    D.ResultWord(0);
    PC := 7760;
    D.Invoke(D.Target(5),6);
    Exit;
  B7760:
    D.ReturnFrame();
    Exit;
  B7761:
    D.ResultWord(1);
    PC := 7765;
    D.Invoke(D.Target(5),6);
    Exit;
  B7765:
    D.ReturnFrame();
    Exit;
  B7766:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B7768, B7772, B7774, B7782, B7785, B7790, B7801, B7806, B7812, B7814, B7816, B7817, B7820, B7824, B7827, B7829, B7832, B7835, B7837, B7844, B7853, B7856, B7859, B7862, B7865, B7871, B7875, B7878, B7881, B7883, B7885, B7889, B7892, B7895, B7897, B7901, B7904, B7906;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7768: goto B7768;
      7772: goto B7772;
      7774: goto B7774;
      7782: goto B7782;
      7785: goto B7785;
      7790: goto B7790;
      7801: goto B7801;
      7806: goto B7806;
      7812: goto B7812;
      7814: goto B7814;
      7816: goto B7816;
      7817: goto B7817;
      7820: goto B7820;
      7824: goto B7824;
      7827: goto B7827;
      7829: goto B7829;
      7832: goto B7832;
      7835: goto B7835;
      7837: goto B7837;
      7844: goto B7844;
      7853: goto B7853;
      7856: goto B7856;
      7859: goto B7859;
      7862: goto B7862;
      7865: goto B7865;
      7871: goto B7871;
      7875: goto B7875;
      7878: goto B7878;
      7881: goto B7881;
      7883: goto B7883;
      7885: goto B7885;
      7889: goto B7889;
      7892: goto B7892;
      7895: goto B7895;
      7897: goto B7897;
      7901: goto B7901;
      7904: goto B7904;
      7906: goto B7906;
    else D.Trap('invalid continuation') end;
  B7768:
    D.Reserve(2);
    PC := 7772;
    D.Enter(108,D.Frame^);
    Exit;
  B7772:
    PC := 7774;
    D.Enter(84,D.Frame^);
    Exit;
  B7774:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7785); goto B7785 end else begin D.Step(7782); goto B7782 end;
  B7782:
    D.Words[D.Global(21)] := 0;
    begin D.Step(7785); goto B7785 end;
  B7785:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7806); goto B7806 end else begin D.Step(7790); goto B7790 end;
  B7790:
    D.Words[D.Global(21)] := 1;
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 7801;
    D.Invoke(D.Target(5),17);
    Exit;
  B7801:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(22)] := v1;
    begin D.Step(7806); goto B7806 end;
  B7806:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7816); goto B7816 end else begin D.Step(7812); goto B7812 end;
  B7812:
    PC := 7814;
    D.Enter(120,D.Frame^);
    Exit;
  B7814:
    begin D.Step(7824); goto B7824 end;
  B7816:
    PC := 7817;
    D.Enter(6,D.Frame^);
    Exit;
  B7817:
    PC := 7820;
    D.Invoke(D.Target(5),34);
    Exit;
  B7820:
    D.Words[D.ExternalAddress(D.Target(7),6)] := 0;
    begin D.Step(7824); goto B7824 end;
  B7824:
    PC := 7827;
    D.Invoke(D.Target(5),36);
    Exit;
  B7827:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7832); goto B7832 end else begin D.Step(7829); goto B7829 end;
  B7829:
    PC := 7832;
    D.Invoke(D.Target(5),34);
    Exit;
  B7832:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(7837); goto B7837 end else begin D.Step(7835); goto B7835 end;
  B7835:
    PC := 7837;
    D.Enter(94,D.Frame^);
    Exit;
  B7837:
    v1 := D.ExternalWord(D.Target(2),2);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7844;
    D.Invoke(D.Target(2),3);
    Exit;
  B7844:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    v7 := Ord(v6 >= v5);
    if v7=0 then begin D.Step(7856); goto B7856 end else begin D.Step(7853); goto B7853 end;
  B7853:
    D.ResultWord(0);
    PC := 7856;
    D.Enter(22,D.Frame^);
    Exit;
  B7856:
    PC := 7859;
    D.Invoke(D.Target(8),4);
    Exit;
  B7859:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7885); goto B7885 end else begin D.Step(7862); goto B7862 end;
  B7862:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(7885); goto B7885 end else begin D.Step(7865); goto B7865 end;
  B7865:
    D.ResultWord(750);
    PC := 7871;
    D.Invoke(D.Target(10),6);
    Exit;
  B7871:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7897); goto B7897 end else begin D.Step(7875); goto B7875 end;
  B7875:
    PC := 7878;
    D.Invoke(D.Target(10),5);
    Exit;
  B7878:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7897); goto B7897 end else begin D.Step(7881); goto B7881 end;
  B7881:
    PC := 7883;
    D.Enter(88,D.Frame^);
    Exit;
  B7883:
    begin D.Step(7897); goto B7897 end;
  B7885:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7897); goto B7897 end else begin D.Step(7889); goto B7889 end;
  B7889:
    PC := 7892;
    D.Invoke(D.Target(10),5);
    Exit;
  B7892:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7897); goto B7897 end else begin D.Step(7895); goto B7895 end;
  B7895:
    PC := 7897;
    D.Enter(82,D.Frame^);
    Exit;
  B7897:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7901;
    D.Enter(86,D.Frame^);
    Exit;
  B7901:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(7906); goto B7906 end else begin D.Step(7904); goto B7904 end;
  B7904:
    PC := 7906;
    D.Enter(95,D.Frame^);
    Exit;
  B7906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B7908, B7912, B7915, B7916, B7919;
  var v1, v2: LongInt;
  begin
    case PC of
      7908: goto B7908;
      7912: goto B7912;
      7915: goto B7915;
      7916: goto B7916;
      7919: goto B7919;
    else D.Trap('invalid continuation') end;
  B7908:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(7916); goto B7916 end else begin D.Step(7912); goto B7912 end;
  B7912:
    D.ResultWord(0);
    PC := 7915;
    D.Enter(115,D.Frame^);
    Exit;
  B7915:
    D.ReturnFrame();
    Exit;
  B7916:
    PC := 7919;
    D.Invoke(D.Target(5),34);
    Exit;
  B7919:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B7920, B7940, B7945, B7948, B7950, B7951, B7956, B7958, B7963, B7974, B7977, B7985, B7998, B8000, B8005, B8018, B8021, B8022, B8025, B8028, B8031, B8034, B8053, B8055, B8056, B8060, B8064, B8068, B8072, B8075, B8076, B8079, B8082, B8085, B8092, B8094;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7920: goto B7920;
      7940: goto B7940;
      7945: goto B7945;
      7948: goto B7948;
      7950: goto B7950;
      7951: goto B7951;
      7956: goto B7956;
      7958: goto B7958;
      7963: goto B7963;
      7974: goto B7974;
      7977: goto B7977;
      7985: goto B7985;
      7998: goto B7998;
      8000: goto B8000;
      8005: goto B8005;
      8018: goto B8018;
      8021: goto B8021;
      8022: goto B8022;
      8025: goto B8025;
      8028: goto B8028;
      8031: goto B8031;
      8034: goto B8034;
      8053: goto B8053;
      8055: goto B8055;
      8056: goto B8056;
      8060: goto B8060;
      8064: goto B8064;
      8068: goto B8068;
      8072: goto B8072;
      8075: goto B8075;
      8076: goto B8076;
      8079: goto B8079;
      8082: goto B8082;
      8085: goto B8085;
      8092: goto B8092;
      8094: goto B8094;
    else D.Trap('invalid continuation') end;
  B7920:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.ExternalWord(D.Target(2),2);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(7951); goto B7951 end else begin D.Step(7940); goto B7940 end;
  B7940:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7951); goto B7951 end else begin D.Step(7945); goto B7945 end;
  B7945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7950); goto B7950 end else begin D.Step(7948); goto B7948 end;
  B7948:
    D.ResultWord(1);
    PC := 7950;
    D.Enter(5,D.Frame^);
    Exit;
  B7950:
    D.ReturnFrame();
    Exit;
  B7951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7958); goto B7958 end else begin D.Step(7956); goto B7956 end;
  B7956:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7958); goto B7958 end;
  B7958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7963;
    D.Invoke(D.Target(2),3);
    Exit;
  B7963:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(2) * (v3));
    v5 := D.Argument();
    v6 := LongInt(Int64(v5) - (v4));
    v7 := D.Argument();
    v8 := Ord(v7 > v6);
    if v8=0 then begin D.Step(7985); goto B7985 end else begin D.Step(7974); goto B7974 end;
  B7974:
    PC := 7977;
    D.Invoke(D.Target(2),3);
    Exit;
  B7977:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(2) * (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(7985); goto B7985 end;
  B7985:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(8000); goto B8000 end else begin D.Step(7998); goto B7998 end;
  B7998:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(8000); goto B8000 end;
  B8000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8005); goto B8005 end;
  B8005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := Ord(v1 <= v9);
    if v10=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8018); goto B8018 end;
  B8018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8022); goto B8022 end else begin D.Step(8021); goto B8021 end;
  B8021:
    PC := 8022;
    D.Enter(6,D.Frame^);
    Exit;
  B8022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8025;
    D.Enter(124,D.Frame^);
    Exit;
  B8025:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8034); goto B8034 end else begin D.Step(8028); goto B8028 end;
  B8028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8034); goto B8034 end else begin D.Step(8031); goto B8031 end;
  B8031:
    PC := 8034;
    D.Invoke(D.Target(5),34);
    Exit;
  B8034:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(2),2);
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 8053;
    D.Invoke(D.Target(5),25);
    Exit;
  B8053:
    PC := 8055;
    D.Enter(108,D.Frame^);
    Exit;
  B8055:
    D.ReturnFrame();
    Exit;
  B8056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 8060;
    D.Enter(125,D.Frame^);
    Exit;
  B8060:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(8068); goto B8068 end else begin D.Step(8064); goto B8064 end;
  B8064:
    D.Words[D.Global(2)] := 0;
    begin D.Step(8075); goto B8075 end;
  B8068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 8072;
    D.Enter(125,D.Frame^);
    Exit;
  B8072:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Global(2)] := v4;
    begin D.Step(8075); goto B8075 end;
  B8075:
    PC := 8076;
    D.Enter(6,D.Frame^);
    Exit;
  B8076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8079;
    D.Enter(124,D.Frame^);
    Exit;
  B8079:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8085); goto B8085 end else begin D.Step(8082); goto B8082 end;
  B8082:
    PC := 8085;
    D.Invoke(D.Target(5),34);
    Exit;
  B8085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8092;
    D.Invoke(D.Target(5),25);
    Exit;
  B8092:
    PC := 8094;
    D.Enter(108,D.Frame^);
    Exit;
  B8094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B8095, B8104;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8095: goto B8095;
      8104: goto B8104;
    else D.Trap('invalid continuation') end;
  B8095:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 8104;
    D.Enter(99,D.Frame^);
    Exit;
  B8104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B8105, B8111;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8105: goto B8105;
      8111: goto B8111;
    else D.Trap('invalid continuation') end;
  B8105:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 8111;
    D.Enter(108,D.Frame^);
    Exit;
  B8111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := D.ExternalWord(D.Target(5),7);
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B8124, B8128;
  begin
    case PC of
      8124: goto B8124;
      8128: goto B8128;
    else D.Trap('invalid continuation') end;
  B8124:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8128;
    D.Enter(47,D.Frame^);
    Exit;
  B8128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B8129, B8137, B8140, B8143, B8149;
  var v1, v2: LongInt;
  begin
    case PC of
      8129: goto B8129;
      8137: goto B8137;
      8140: goto B8140;
      8143: goto B8143;
      8149: goto B8149;
    else D.Trap('invalid continuation') end;
  B8129:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    PC := 8137;
    D.Invoke(D.Target(2),4);
    Exit;
  B8137:
    PC := 8140;
    D.Invoke(D.Target(2),5);
    Exit;
  B8140:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 8143;
    D.Enter(108,D.Frame^);
    Exit;
  B8143:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8149;
    D.Enter(47,D.Frame^);
    Exit;
  B8149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B8150, B8155, B8163, B8170, B8175, B8187, B8192, B8197, B8199, B8206, B8207, B8210, B8214;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8150: goto B8150;
      8155: goto B8155;
      8163: goto B8163;
      8170: goto B8170;
      8175: goto B8175;
      8187: goto B8187;
      8192: goto B8192;
      8197: goto B8197;
      8199: goto B8199;
      8206: goto B8206;
      8207: goto B8207;
      8210: goto B8210;
      8214: goto B8214;
    else D.Trap('invalid continuation') end;
  B8150:
    D.Reserve(2);
    PC := 8155;
    D.Invoke(D.Target(5),18);
    Exit;
  B8155:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8199); goto B8199 end else begin D.Step(8163); goto B8163 end;
  B8163:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 8170;
    D.Invoke(D.Target(5),17);
    Exit;
  B8170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(8192); goto B8192 end else begin D.Step(8175); goto B8175 end;
  B8175:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(8192); goto B8192 end else begin D.Step(8187); goto B8187 end;
  B8187:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8170); goto B8170 end;
  B8192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8199); goto B8199 end else begin D.Step(8197); goto B8197 end;
  B8197:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(8199); goto B8199 end;
  B8199:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8207); goto B8207 end else begin D.Step(8206); goto B8206 end;
  B8206:
    D.ReturnFrame();
    Exit;
  B8207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8210;
    D.Enter(107,D.Frame^);
    Exit;
  B8210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8214;
    D.Invoke(D.Target(5),26);
    Exit;
  B8214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B8215, B8224, B8228, B8229, B8232, B8236, B8240;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8215: goto B8215;
      8224: goto B8224;
      8228: goto B8228;
      8229: goto B8229;
      8232: goto B8232;
      8236: goto B8236;
      8240: goto B8240;
    else D.Trap('invalid continuation') end;
  B8215:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 8224;
    D.Invoke(D.Target(5),18);
    Exit;
  B8224:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(8229); goto B8229 end else begin D.Step(8228); goto B8228 end;
  B8228:
    D.ReturnFrame();
    Exit;
  B8229:
    PC := 8232;
    D.Invoke(D.Target(5),18);
    Exit;
  B8232:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 8236;
    D.Enter(107,D.Frame^);
    Exit;
  B8236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8240;
    D.Invoke(D.Target(5),26);
    Exit;
  B8240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B8241;
  var v1, v2: LongInt;
  begin
    case PC of
      8241: goto B8241;
    else D.Trap('invalid continuation') end;
  B8241:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(23)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine131;
  label B8246, B8255, B8257, B8258, B8260;
  var v1, v2: LongInt;
  begin
    case PC of
      8246: goto B8246;
      8255: goto B8255;
      8257: goto B8257;
      8258: goto B8258;
      8260: goto B8260;
    else D.Trap('invalid continuation') end;
  B8246:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8258); goto B8258 end else begin D.Step(8255); goto B8255 end;
  B8255:
    PC := 8257;
    D.Enter(74,D.Frame^);
    Exit;
  B8257:
    D.ReturnFrame();
    Exit;
  B8258:
    PC := 8260;
    D.Enter(74,D.Frame^);
    Exit;
  B8260:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B8261, B8268, B8271, B8275, B8279, B8283, B8287, B8291;
  begin
    case PC of
      8261: goto B8261;
      8268: goto B8268;
      8271: goto B8271;
      8275: goto B8275;
      8279: goto B8279;
      8283: goto B8283;
      8287: goto B8287;
      8291: goto B8291;
    else D.Trap('invalid continuation') end;
  B8261:
    D.Words[D.Global(23)] := 0;
    D.ResultWord(0);
    PC := 8268;
    D.Invoke(D.Target(5),8);
    Exit;
  B8268:
    PC := 8271;
    D.Invoke(D.Target(5),65);
    Exit;
  B8271:
    D.ResultWord(1);
    PC := 8275;
    D.Invoke(D.Target(9),27);
    Exit;
  B8275:
    D.ResultWord(0);
    PC := 8279;
    D.Invoke(D.Target(9),37);
    Exit;
  B8279:
    D.ResultWord(0);
    PC := 8283;
    D.Invoke(D.Target(9),28);
    Exit;
  B8283:
    D.ResultWord(2);
    PC := 8287;
    D.Invoke(D.Target(9),19);
    Exit;
  B8287:
    D.ResultWord(0);
    PC := 8291;
    D.Invoke(D.Target(9),12);
    Exit;
  B8291:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B8292, B8297, B8300, B8304, B8309, B8311, B8313, B8317, B8322, B8324, B8358;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8292: goto B8292;
      8297: goto B8297;
      8300: goto B8300;
      8304: goto B8304;
      8309: goto B8309;
      8311: goto B8311;
      8313: goto B8313;
      8317: goto B8317;
      8322: goto B8322;
      8324: goto B8324;
      8358: goto B8358;
    else D.Trap('invalid continuation') end;
  B8292:
    D.Words[D.Global(7)] := 0;
    D.ResultWord(0);
    PC := 8297;
    D.Enter(80,D.Frame^);
    Exit;
  B8297:
    D.ResultWord(0);
    PC := 8300;
    D.Enter(81,D.Frame^);
    Exit;
  B8300:
    D.ResultWord(0);
    PC := 8304;
    D.Invoke(D.Target(5),8);
    Exit;
  B8304:
    v1 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8309;
    D.Enter(2,D.Frame^);
    Exit;
  B8309:
    PC := 8311;
    D.Enter(72,D.Frame^);
    Exit;
  B8311:
    PC := 8313;
    D.Enter(59,D.Frame^);
    Exit;
  B8313:
    D.ResultWord(0);
    PC := 8317;
    D.Invoke(D.Target(10),11);
    Exit;
  B8317:
    D.Words[D.Global(2)] := 0;
    PC := 8322;
    D.Invoke(D.Target(5),37);
    Exit;
  B8322:
    PC := 8324;
    D.Enter(130,D.Frame^);
    Exit;
  B8324:
    D.Words[D.Global(3)] := 0;
    v1 := -(1);
    D.Words[D.Global(18)] := v1;
    v2 := -(1);
    D.Words[D.Global(19)] := v2;
    v3 := -(1);
    D.Words[D.Global(22)] := v3;
    D.Words[D.Global(21)] := 0;
    v4 := D.Words[D.Global(20)];
    D.Bytes[D.ByteIndex(v4,0)] := Byte(0);
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 0;
    v5 := D.Token(0,131);
    D.ResultWord(v5);
    PC := 8358;
    D.Invoke(D.Target(13),6);
    Exit;
  B8358:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    528..542: Routine82;
    543..543: Routine83;
    552..599: Routine71;
    600..728: Routine84;
    729..833: Routine73;
    834..839: Routine72;
    840..840: Routine80;
    844..935: Routine85;
    936..988: Routine86;
    991..1036: Routine87;
    1042..1054: Routine88;
    1057..1062: Routine79;
    1065..1077: Routine89;
    1078..1108: Routine44;
    1109..1170: Routine45;
    1171..1199: Routine46;
    1200..1261: Routine58;
    1268..1268: Routine59;
    1281..1293: Routine90;
    1294..1306: Routine91;
    1307..1319: Routine92;
    1320..1320: Routine93;
    1321..1333: Routine54;
    1336..1348: Routine55;
    1351..1362: Routine56;
    1363..1374: Routine57;
    1375..1412: Routine94;
    1415..1452: Routine95;
    1453..1459: Routine51;
    1462..1468: Routine52;
    1471..1490: Routine53;
    1492..1495: Routine78;
    1496..1573: Routine96;
    1574..1634: Routine97;
    1635..1637: Routine98;
    1638..1771: Routine100;
    1772..1827: Routine60;
    1828..2192: Routine101;
    2193..2315: Routine61;
    2316..2419: Routine102;
    2420..2497: Routine62;
    2498..2995: Routine103;
    2996..3171: Routine63;
    3172..3405: Routine64;
    3406..3497: Routine65;
    3498..3537: Routine104;
    3539..3631: Routine105;
    3632..3731: Routine106;
    3735..3819: Routine67;
    3820..3885: Routine66;
    3886..3943: Routine68;
    3944..4001: Routine69;
    4002..4056: Routine70;
    4057..4175: Routine49;
    4176..4192: Routine109;
    4193..4216: Routine111;
    4218..4424: Routine112;
    4435..4573: Routine113;
    4575..4906: Routine110;
    4908..5039: Routine50;
    5040..5150: Routine114;
    5151..5185: Routine2;
    5186..5215: Routine3;
    5218..5226: Routine108;
    5227..5340: Routine115;
    5341..5410: Routine6;
    5411..5413: Routine116;
    5417..5417: Routine117;
    5428..5449: Routine118;
    5453..5543: Routine7;
    5544..5618: Routine8;
    5619..5674: Routine9;
    5675..5730: Routine10;
    5731..5766: Routine11;
    5767..5775: Routine119;
    5777..5812: Routine120;
    5813..5922: Routine121;
    5923..5950: Routine12;
    5951..5967: Routine13;
    5968..6072: Routine14;
    6075..6184: Routine77;
    6189..6231: Routine76;
    6232..6274: Routine122;
    6275..6317: Routine123;
    6318..6398: Routine124;
    6400..6404: Routine107;
    6406..6516: Routine15;
    6519..6562: Routine16;
    6565..6584: Routine17;
    6585..6608: Routine18;
    6609..6625: Routine19;
    6626..6629: Routine20;
    6630..6633: Routine21;
    6634..6634: Routine125;
    6656..6773: Routine126;
    6774..6846: Routine127;
    6847..6982: Routine22;
    6983..7084: Routine128;
    7085..7131: Routine129;
    7132..7287: Routine23;
    7288..7326: Routine24;
    7327..7364: Routine25;
    7365..7381: Routine26;
    7382..7394: Routine27;
    7395..7546: Routine28;
    7548..7610: Routine29;
    7611..7614: Routine30;
    7615..7618: Routine31;
    7619..7622: Routine35;
    7623..7626: Routine32;
    7627..7630: Routine36;
    7631..7634: Routine37;
    7635..7638: Routine38;
    7639..7642: Routine33;
    7643..7646: Routine34;
    7647..7681: Routine130;
    7682..7726: Routine1;
    7729..7729: Routine75;
    7730..7766: Routine39;
    7768..7906: Routine4;
    7908..7919: Routine5;
    7920..8094: Routine99;
    8095..8104: Routine47;
    8105..8111: Routine48;
    8124..8128: Routine40;
    8129..8149: Routine41;
    8150..8214: Routine42;
    8215..8240: Routine43;
    8241..8241: Routine81;
    8246..8260: Routine131;
    8261..8291: Routine74;
    8292..8358: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

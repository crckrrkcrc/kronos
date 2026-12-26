unit ExAot287_pmPUP;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/pmPUP.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init287(var Image: TCodeModule);
procedure Run287(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init287(var Image: TCodeModule);
  const DataBytes: array[0..2243] of Byte = (
    112,109,80,85,80,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,115,0,0,37,99,0,0,
    37,99,0,0,0,0,0,0,37,99,0,0,0,0,0,0,37,115,0,0,37,115,0,0,37,115,0,0,37,115,0,0,
    37,115,0,0,37,115,0,0,240,36,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    242,36,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,
    148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,148,37,0,0,248,36,0,0,23,37,0,0,56,37,0,0,
    70,37,0,0,84,37,0,0,90,37,0,0,97,37,0,0,116,37,0,0,46,46,0,0,103,101,116,95,97,116,116,114,
    32,37,37,115,0,0,0,0,0,0,0,0,100,105,114,95,119,97,108,107,32,37,37,115,0,0,0,0,103,101,116,95,
    101,110,116,114,121,32,37,37,115,0,0,0,101,110,100,95,119,97,108,107,32,37,37,115,0,0,0,0,100,105,114,95,
    119,97,108,107,32,37,37,115,0,0,0,0,46,0,0,0,103,101,116,95,101,110,116,114,121,32,37,37,115,0,0,0,
    101,110,100,95,119,97,108,107,32,37,37,115,0,0,0,0,32,32,0,0,0,0,0,0,0,0,0,0,114,120,0,0,
    34,37,115,34,32,37,37,115,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,115,0,0,37,115,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,114,120,0,0,102,110,97,109,101,32,37,37,115,0,0,0,47,0,0,0,
    47,37,115,0,37,115,0,0,102,110,97,109,101,32,37,37,115,0,0,0,47,0,0,0,47,37,115,0,37,115,0,0,
    111,112,101,110,40,34,37,115,34,44,34,37,115,34,41,32,37,37,115,0,111,112,101,110,40,34,37,115,34,44,34,37,
    115,34,41,32,37,37,115,0,0,0,0,0,15,0,0,0,240,0,0,0,255,0,0,0,0,15,0,0,15,15,0,0,
    240,15,0,0,255,15,0,0,0,240,0,0,15,240,0,0,240,240,0,0,255,240,0,0,0,255,0,0,15,255,0,0,
    240,255,0,0,255,255,0,0,14,0,0,0,24,0,0,0,30,0,0,0,36,0,0,0,40,0,0,0,44,0,0,0,
    48,0,0,0,50,0,0,0,54,0,0,0,56,0,0,0,58,0,0,0,60,0,0,0,64,0,0,0,66,0,0,0,
    68,0,0,0,68,0,0,0,70,0,0,0,72,0,0,0,74,0,0,0,76,0,0,0,76,0,0,0,78,0,0,0,
    80,0,0,0,80,0,0,0,82,0,0,0,82,0,0,0,84,0,0,0,84,0,0,0,86,0,0,0,86,0,0,0,
    86,0,0,0,88,0,0,0,88,0,0,0,88,0,0,0,90,0,0,0,90,0,0,0,90,0,0,0,90,0,0,0,
    90,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,
    92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,92,0,0,0,
    90,0,0,0,90,0,0,0,90,0,0,0,90,0,0,0,90,0,0,0,88,0,0,0,88,0,0,0,88,0,0,0,
    86,0,0,0,86,0,0,0,86,0,0,0,84,0,0,0,84,0,0,0,82,0,0,0,82,0,0,0,80,0,0,0,
    80,0,0,0,78,0,0,0,76,0,0,0,76,0,0,0,74,0,0,0,72,0,0,0,70,0,0,0,68,0,0,0,
    68,0,0,0,66,0,0,0,64,0,0,0,60,0,0,0,58,0,0,0,56,0,0,0,54,0,0,0,50,0,0,0,
    48,0,0,0,44,0,0,0,40,0,0,0,36,0,0,0,30,0,0,0,24,0,0,0,14,0,0,0,40,0,0,0,
    35,0,0,0,32,0,0,0,29,0,0,0,27,0,0,0,25,0,0,0,23,0,0,0,22,0,0,0,20,0,0,0,
    19,0,0,0,18,0,0,0,17,0,0,0,15,0,0,0,14,0,0,0,13,0,0,0,13,0,0,0,12,0,0,0,
    11,0,0,0,10,0,0,0,9,0,0,0,9,0,0,0,8,0,0,0,7,0,0,0,7,0,0,0,6,0,0,0,
    6,0,0,0,5,0,0,0,5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,3,0,0,0,
    3,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,2,0,0,0,2,0,0,0,2,0,0,0,
    2,0,0,0,2,0,0,0,3,0,0,0,3,0,0,0,3,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,
    5,0,0,0,5,0,0,0,6,0,0,0,6,0,0,0,7,0,0,0,7,0,0,0,8,0,0,0,9,0,0,0,
    9,0,0,0,10,0,0,0,11,0,0,0,12,0,0,0,13,0,0,0,13,0,0,0,14,0,0,0,15,0,0,0,
    17,0,0,0,18,0,0,0,19,0,0,0,20,0,0,0,22,0,0,0,23,0,0,0,25,0,0,0,27,0,0,0,
    29,0,0,0,32,0,0,0,35,0,0,0,40,0,0,0,222,53,0,0,230,53,0,0,243,53,0,0,5,54,0,0,
    37,45,52,100,0,0,0,0,37,52,100,0,60,56,0,0,68,56,0,0,48,56,0,0,54,56,0,0,80,77,46,102,
    110,116,0,0,102,110,116,46,100,111,110,101,61,37,100,92,110,0,0,0,156,56,0,0,164,6,0,0,224,6,0,0,
    160,4,0,0,193,4,0,0,227,12,0,0,224,13,0,0,116,13,0,0,149,13,0,0,254,7,0,0,36,8,0,0,
    69,9,0,0,154,9,0,0,1,19,0,0,133,19,0,0,189,9,0,0,90,10,0,0,151,10,0,0,31,11,0,0,
    166,11,0,0,186,11,0,0,73,23,0,0,118,23,0,0,103,16,0,0,51,17,0,0,96,17,0,0,153,17,0,0,
    189,17,0,0,149,23,0,0,198,24,0,0,223,29,0,0,10,29,0,0,198,30,0,0,228,30,0,0,18,31,0,0,
    184,37,0,0,36,39,0,0,128,30,0,0,58,39,0,0,80,39,0,0,181,39,0,0,206,40,0,0,73,41,0,0,
    107,41,0,0,164,41,0,0,238,41,0,0,5,42,0,0,28,42,0,0,51,42,0,0,73,42,0,0,100,42,0,0,
    125,42,0,0,191,45,0,0,206,46,0,0,85,47,0,0,116,47,0,0,139,47,0,0,219,47,0,0,116,49,0,0,
    138,49,0,0,216,49,0,0,229,50,0,0,134,51,0,0,162,51,0,0,33,55,0,0,8,2,0,0,14,2,0,0,
    20,2,0,0,27,2,0,0,33,2,0,0,53,2,0,0,72,2,0,0,163,2,0,0,186,2,0,0,229,2,0,0,
    0,3,0,0,27,3,0,0,54,3,0,0,81,3,0,0,108,3,0,0,129,3,0,0,166,3,0,0,207,3,0,0,
    248,3,0,0,29,4,0,0,49,4,0,0,66,4,0,0,80,4,0,0,116,4,0,0,207,4,0,0,217,4,0,0,
    47,5,0,0,241,4,0,0,6,5,0,0,114,7,0,0,183,7,0,0,102,8,0,0,229,8,0,0,216,11,0,0,
    139,12,0,0,242,12,0,0,189,13,0,0,30,14,0,0,115,14,0,0,79,15,0,0,32,18,0,0,66,21,0,0,
    22,20,0,0,134,20,0,0,244,24,0,0,109,25,0,0,185,25,0,0,199,26,0,0,218,26,0,0,90,27,0,0,
    54,31,0,0,65,31,0,0,68,32,0,0,231,34,0,0,126,32,0,0,61,33,0,0,172,36,0,0,158,35,0,0,
    201,42,0,0,89,43,0,0,249,42,0,0,206,51,0,0,189,53,0,0,142,54,0,0,18,55,0,0,22,0,0,0,
    10,0,0,0);

  begin with Image do begin
    Name := 'pmPUP'; Path := Name+'.pas';
    Pool := 429; Procs := 130; Code := Procs;
    Multi := 1; Extra := 10;
    Globals := 59; SetLength(Imports,19);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 41;
    Imports[1].Target := 38;
    Imports[2].Target := 131;
    Imports[3].Target := 34;
    Imports[4].Target := 66;
    Imports[5].Target := 285;
    Imports[6].Target := 6;
    Imports[7].Target := 286;
    Imports[8].Target := 64;
    Imports[9].Target := 130;
    Imports[10].Target := 37;
    Imports[11].Target := 56;
    Imports[12].Target := 43;
    Imports[13].Target := 55;
    Imports[14].Target := 72;
    Imports[15].Target := 32;
    Imports[16].Target := 36;
    Imports[17].Target := 67;
    Imports[18].Target := 68;
  end end;

procedure Run287(var PC: Integer; const D: TDirectContext);
  procedure Routine65;
  label B520;
  begin
    case PC of
      520: goto B520;
    else D.Trap('invalid continuation') end;
  B520:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B526;
  begin
    case PC of
      526: goto B526;
    else D.Trap('invalid continuation') end;
  B526:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B532;
  var v1: LongInt;
  begin
    case PC of
      532: goto B532;
    else D.Trap('invalid continuation') end;
  B532:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B539;
  begin
    case PC of
      539: goto B539;
    else D.Trap('invalid continuation') end;
  B539:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 144;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B545, B554, B562, B564;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      545: goto B545;
      554: goto B554;
      562: goto B562;
      564: goto B564;
    else D.Trap('invalid continuation') end;
  B545:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 554;
    D.Invoke(D.Target(9),4);
    Exit;
  B554:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(562); goto B562 end;
  B562:
    PC := 564;
    D.Enter(67,D.Frame^);
    Exit;
  B564:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B565, B573, B581, B583;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      565: goto B565;
      573: goto B573;
      581: goto B581;
      583: goto B583;
    else D.Trap('invalid continuation') end;
  B565:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 573;
    D.Invoke(D.Target(9),6);
    Exit;
  B573:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(583); goto B583 end else begin D.Step(581); goto B581 end;
  B581:
    PC := 583;
    D.Enter(67,D.Frame^);
    Exit;
  B583:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B584, B603, B609, B611, B612, B625, B629, B630, B649, B661, B669, B672, B674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      584: goto B584;
      603: goto B603;
      609: goto B609;
      611: goto B611;
      612: goto B612;
      625: goto B625;
      629: goto B629;
      630: goto B630;
      649: goto B649;
      661: goto B661;
      669: goto B669;
      672: goto B672;
      674: goto B674;
    else D.Trap('invalid continuation') end;
  B584:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(609); goto B609 end end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(612); goto B612 end else begin D.Step(611); goto B611 end;
  B611:
    D.ReturnFrame();
    Exit;
  B612:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Check(Int64(v5)+32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 625;
    D.Enter(70,D.Frame^);
    Exit;
  B625:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(630); goto B630 end else begin D.Step(629); goto B629 end;
  B629:
    D.ReturnFrame();
    Exit;
  B630:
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
    PC := 649;
    D.Invoke(D.Target(16),4);
    Exit;
  B649:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v3 >= 256);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(672); goto B672 end end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 669;
    D.Invoke(D.Target(16),1);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    D.ResultWord(v4);
    begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Argument();
    if v1=0 then begin D.Step(612); goto B612 end else begin D.Step(674); goto B674 end;
  B674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      675: goto B675;
    else D.Trap('invalid continuation') end;
  B675:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(0))] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v9) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (0));
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v7,v10,v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B698, B705, B707, B716, B725, B730, B739;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      698: goto B698;
      705: goto B705;
      707: goto B707;
      716: goto B716;
      725: goto B725;
      730: goto B730;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B698:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(707); goto B707 end else begin D.Step(705); goto B705 end;
  B705:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B707:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(739); goto B739 end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(730); goto B730 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B730:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(716); goto B716 end else begin D.Step(739); goto B739 end;
  B739:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B741, B765;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      741: goto B741;
      765: goto B765;
    else D.Trap('invalid continuation') end;
  B741:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) + (v16));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 765;
    D.Invoke(D.Target(14),8);
    Exit;
  B765:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B768, B792;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      768: goto B768;
      792: goto B792;
    else D.Trap('invalid continuation') end;
  B768:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) + (v16));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 792;
    D.Invoke(D.Target(14),8);
    Exit;
  B792:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B795, B819;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      795: goto B795;
      819: goto B819;
    else D.Trap('invalid continuation') end;
  B795:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) + (v16));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 819;
    D.Invoke(D.Target(14),8);
    Exit;
  B819:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B822, B846;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      822: goto B822;
      846: goto B846;
    else D.Trap('invalid continuation') end;
  B822:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) + (v16));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 846;
    D.Invoke(D.Target(14),10);
    Exit;
  B846:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B849, B873;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      849: goto B849;
      873: goto B873;
    else D.Trap('invalid continuation') end;
  B849:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) + (v16));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 873;
    D.Invoke(D.Target(14),11);
    Exit;
  B873:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B876, B894;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      876: goto B876;
      894: goto B894;
    else D.Trap('invalid continuation') end;
  B876:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 894;
    D.Invoke(D.Target(14),31);
    Exit;
  B894:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B897, B931;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      897: goto B897;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B897:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^-3)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v1)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 931;
    D.Invoke(D.Target(14),27);
    Exit;
  B931:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B934, B968;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      934: goto B934;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B934:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^-3)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v1)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 968;
    D.Invoke(D.Target(14),28);
    Exit;
  B968:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B975, B1009;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      975: goto B975;
      1009: goto B1009;
    else D.Trap('invalid continuation') end;
  B975:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^-3)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v1)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1009;
    D.Invoke(D.Target(14),30);
    Exit;
  B1009:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B1016, B1050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1016: goto B1016;
      1050: goto B1050;
    else D.Trap('invalid continuation') end;
  B1016:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^-3)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v1)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1050;
    D.Invoke(D.Target(14),29);
    Exit;
  B1050:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B1053, B1072;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1053: goto B1053;
      1072: goto B1072;
    else D.Trap('invalid continuation') end;
  B1053:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1072;
    D.Invoke(D.Target(14),7);
    Exit;
  B1072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B1073, B1089;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1073: goto B1073;
      1089: goto B1089;
    else D.Trap('invalid continuation') end;
  B1073:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1089;
    D.Invoke(D.Target(14),14);
    Exit;
  B1089:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B1090, B1103;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1090: goto B1090;
      1103: goto B1103;
    else D.Trap('invalid continuation') end;
  B1090:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1103;
    D.Invoke(D.Target(14),22);
    Exit;
  B1103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B1104, B1116, B1120, B1121;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1104: goto B1104;
      1116: goto B1116;
      1120: goto B1120;
      1121: goto B1121;
    else D.Trap('invalid continuation') end;
  B1104:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 1116;
    D.Enter(69,D.Frame^);
    Exit;
  B1116:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1120); goto B1120 end;
  B1120:
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B1140, B1153, B1155, B1156, B1181;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1140: goto B1140;
      1153: goto B1153;
      1155: goto B1155;
      1156: goto B1156;
      1181: goto B1181;
    else D.Trap('invalid continuation') end;
  B1140:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1153); goto B1153 end;
  B1153:
    PC := 1155;
    D.Enter(65,D.Frame^);
    Exit;
  B1155:
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Check(D.Frame^+7);
    D.ResultWord(v12);
    D.ResultWord(3);
    PC := 1181;
    D.Invoke(D.Target(9),5);
    Exit;
  B1181:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1184, B1192, B1196, B1197, B1202, B1210, B1213;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1184: goto B1184;
      1192: goto B1192;
      1196: goto B1196;
      1197: goto B1197;
      1202: goto B1202;
      1210: goto B1210;
      1213: goto B1213;
    else D.Trap('invalid continuation') end;
  B1184:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(26);
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1192;
    D.Enter(87,D.Frame^);
    Exit;
  B1192:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1196); goto B1196 end;
  B1196:
    D.ReturnFrame();
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1210); goto B1210 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(17)] := v2;
    begin D.Step(1213); goto B1213 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v1;
    begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Global(14)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1217, B1227;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1217: goto B1217;
      1227: goto B1227;
    else D.Trap('invalid continuation') end;
  B1217:
    D.Reserve(1);
    v1 := D.Global(26);
    v2 := D.Global(17);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1227;
    D.Enter(88,D.Frame^);
    Exit;
  B1227:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Global(14)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B1231, B1235;
  var v1, v2: LongInt;
  begin
    case PC of
      1231: goto B1231;
      1235: goto B1235;
    else D.Trap('invalid continuation') end;
  B1231:
    D.ResultWord(2);
    PC := 1235;
    D.Invoke(D.Target(7),5);
    Exit;
  B1235:
    v1 := D.Argument();
    D.Words[D.Global(34)] := v1;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Global(14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B1241, B1248, B1259, B1261;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1241: goto B1241;
      1248: goto B1248;
      1259: goto B1259;
      1261: goto B1261;
    else D.Trap('invalid continuation') end;
  B1241:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(2);
    PC := 1248;
    D.Invoke(D.Target(7),5);
    Exit;
  B1248:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    v6 := LongInt(Int64(v5) - (v4));
    D.Words[D.Global(14)] := v6;
    v7 := Ord(v6 <= 0);
    if v7=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1259); goto B1259 end;
  B1259:
    D.Words[D.Global(14)] := 0;
    begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B1265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1265: goto B1265;
    else D.Trap('invalid continuation') end;
  B1265:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    D.ForwardWords(v10,v11,v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B1286, B1296, B1306, B1316, B1326;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1286: goto B1286;
      1296: goto B1296;
      1306: goto B1306;
      1316: goto B1316;
      1326: goto B1326;
    else D.Trap('invalid continuation') end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1296;
    D.Enter(70,D.Frame^);
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1306;
    D.Enter(70,D.Frame^);
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (14));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1316;
    D.Enter(70,D.Frame^);
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1326;
    D.Enter(70,D.Frame^);
    Exit;
  B1326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B1327, B1366, B1370, B1429, B1441, B1445, B1446, B1457, B1461, B1462, B1473, B1477, B1478, B1484, B1486, B1487, B1499, B1509, B1515, B1519, B1547, B1551, B1555, B1560, B1573, B1586, B1666, B1676, B1681, B1686, B1691, B1697, B1699;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      1327: goto B1327;
      1366: goto B1366;
      1370: goto B1370;
      1429: goto B1429;
      1441: goto B1441;
      1445: goto B1445;
      1446: goto B1446;
      1457: goto B1457;
      1461: goto B1461;
      1462: goto B1462;
      1473: goto B1473;
      1477: goto B1477;
      1478: goto B1478;
      1484: goto B1484;
      1486: goto B1486;
      1487: goto B1487;
      1499: goto B1499;
      1509: goto B1509;
      1515: goto B1515;
      1519: goto B1519;
      1547: goto B1547;
      1551: goto B1551;
      1555: goto B1555;
      1560: goto B1560;
      1573: goto B1573;
      1586: goto B1586;
      1666: goto B1666;
      1676: goto B1676;
      1681: goto B1681;
      1686: goto B1686;
      1691: goto B1691;
      1697: goto B1697;
      1699: goto B1699;
    else D.Trap('invalid continuation') end;
  B1327:
    D.Reserve(21);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Global(18)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+18)] := v6;
    D.Words[D.Global(19)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := Ord(v7 > 31);
    if v8=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1366); goto B1366 end;
  B1366:
    D.Words[D.Check(D.Frame^+18)] := 31;
    begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Check(D.Frame^+13);
    v11 := D.Check(D.Frame^+14);
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Check(D.Frame^+15);
    v14 := D.Check(D.Frame^+16);
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    v16 := D.Check(D.Frame^+9);
    v17 := D.Check(D.Frame^+10);
    v18 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(4);
    PC := 1429;
    D.Enter(70,D.Frame^);
    Exit;
  B1429:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1441;
    D.Enter(70,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1446); goto B1446 end end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+13);
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1457;
    D.Enter(70,D.Frame^);
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1462); goto B1462 end end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1473;
    D.Enter(70,D.Frame^);
    Exit;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1478); goto B1478 end end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1484); goto B1484 end;
  B1484:
    PC := 1486;
    D.Enter(93,D.Frame^);
    Exit;
  B1486:
    D.ReturnFrame();
    Exit;
  B1487:
    v1 := D.Global(19);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 1499;
    D.Invoke(D.Target(12),1);
    Exit;
  B1499:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(12),3);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.ExternalWord(D.Target(12),4);
    D.Words[D.Global(3)] := v1;
    PC := 1515;
    D.Enter(93,D.Frame^);
    Exit;
  B1515:
    D.Words[D.Global(19)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := KronosDivide(v7,3,kdDiv);
    D.Words[D.Check(D.Frame^+21)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1547;
    D.Enter(72,D.Frame^);
    Exit;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1551;
    D.Enter(72,D.Frame^);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1555;
    D.Enter(72,D.Frame^);
    Exit;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1560;
    D.Enter(72,D.Frame^);
    Exit;
  B1560:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+23)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := v7 and (1);
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+20)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := LongInt(Int64(v13) + (v14));
    v17 := D.Words[D.Check(D.Frame^+7)];
    if (v17<0) or (v17>31) then D.Trap('range');
    v18 := D.Check(v16);
    if Cardinal(v17)>31 then D.Trap('set element');
    D.Words[v18] := D.Words[v18] or (1 shl v17);
    v19 := D.Words[D.Check(D.Frame^+11)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+12)];
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := LongInt(Int64(v19) + (v20));
    v23 := D.Words[D.Check(D.Frame^+6)];
    if (v23<0) or (v23>31) then D.Trap('range');
    v24 := D.Check(v22);
    if Cardinal(v23)>31 then D.Trap('set element');
    D.Words[v24] := D.Words[v24] or (1 shl v23);
    v25 := D.Words[D.Check(D.Frame^+13)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+19)];
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    if (v28<0) or (v28>v29) then D.Trap('range');
    v30 := LongInt(Int64(v25) + (v28));
    v31 := D.Words[D.Check(D.Frame^+7)];
    if (v31<0) or (v31>31) then D.Trap('range');
    v32 := D.Check(v30);
    if Cardinal(v31)>31 then D.Trap('set element');
    D.Words[v32] := D.Words[v32] or (1 shl v31);
    v33 := D.Words[D.Check(D.Frame^+15)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(D.Frame^+7)];
    v35 := D.Words[D.Check(D.Frame^+16)];
    if (v34<0) or (v34>v35) then D.Trap('range');
    v36 := LongInt(Int64(v33) + (v34));
    v37 := D.Words[D.Check(D.Frame^+19)];
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := LongInt(Int64(v37) - (v38));
    if (v39<0) or (v39>31) then D.Trap('range');
    v40 := D.Check(v36);
    if Cardinal(v39)>31 then D.Trap('set element');
    D.Words[v40] := D.Words[v40] or (1 shl v39);
    v41 := D.Words[D.Check(D.Frame^+5)];
    v42 := LongInt(Int64(v41) + (1));
    D.Words[D.Check(D.Frame^+5)] := v42;
    v43 := D.Words[D.Check(D.Frame^+24)];
    v44 := Ord(v42 > v43);
    if v44=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1666); goto B1666 end;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1681;
    D.Enter(92,D.Frame^);
    Exit;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1686;
    D.Enter(92,D.Frame^);
    Exit;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1691;
    D.Enter(92,D.Frame^);
    Exit;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1697;
    D.Enter(92,D.Frame^);
    Exit;
  B1697:
    PC := 1699;
    D.Enter(93,D.Frame^);
    Exit;
  B1699:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1700, B1718, B1720, B1721, B1733, B1735, B1736;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1700: goto B1700;
      1718: goto B1718;
      1720: goto B1720;
      1721: goto B1721;
      1733: goto B1733;
      1735: goto B1735;
      1736: goto B1736;
    else D.Trap('invalid continuation') end;
  B1700:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v4 or (v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v6 or (v7);
    v9 := D.Words[D.Global(22)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := v8 and not (v10);
    v12 := Ord(v11=0);
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1718); goto B1718 end;
  B1718:
    PC := 1720;
    D.Enter(65,D.Frame^);
    Exit;
  B1720:
    D.ReturnFrame();
    Exit;
  B1721:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v3 or (v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v5 or (v6);
    v8 := v2 xor (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1736); goto B1736 end else begin D.Step(1733); goto B1733 end;
  B1733:
    PC := 1735;
    D.Enter(65,D.Frame^);
    Exit;
  B1735:
    D.ReturnFrame();
    Exit;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := v3 or (v4);
    v6 := D.Words[D.Global(10)];
    v7 := v5 or (v6);
    D.Words[D.Global(25)] := v7;
    v8 := D.Words[D.Global(22)];
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Global(22)];
    v11 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1760, B1775, B1777, B1778, B1893, B1901, B1905;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55: LongInt;
  begin
    case PC of
      1760: goto B1760;
      1775: goto B1775;
      1777: goto B1777;
      1778: goto B1778;
      1893: goto B1893;
      1901: goto B1901;
      1905: goto B1905;
    else D.Trap('invalid continuation') end;
  B1760:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(10),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1775); goto B1775 end;
  B1775:
    PC := 1777;
    D.Enter(65,D.Frame^);
    Exit;
  B1777:
    D.ReturnFrame();
    Exit;
  B1778:
    v1 := D.ExternalWord(D.Target(10),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Global(9)];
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
    v12 := D.ExternalWord(D.Target(10),4);
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := LongInt(Int64(v12) + (12));
    v14 := D.Words[D.Global(10)];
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
    v23 := D.ExternalWord(D.Target(10),4);
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := LongInt(Int64(v23) + (12));
    v25 := D.Words[D.Global(11)];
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
    v37 := D.ExternalWord(D.Target(10),4);
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := LongInt(Int64(v37) + (12));
    v39 := D.Words[D.Global(12)];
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
    v51 := D.ExternalWord(D.Target(10),4);
    if v51=$7FFFFF80 then D.Trap('NIL');
    v52 := LongInt(Int64(v51) + (12));
    v53 := D.ExternalWord(D.Target(10),4);
    if v53=$7FFFFF80 then D.Trap('NIL');
    v54 := D.Words[D.Check(Int64(v53)+13)];
    v55 := LongInt(Int64(v54) + (1));
    D.ResultWord(v52);
    D.ResultWord(0);
    D.ResultWord(v55);
    PC := 1893;
    D.Invoke(D.Target(10),4);
    Exit;
  B1893:
    v1 := D.ExternalWord(D.Target(10),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.ExternalWord(D.Target(10),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1905); goto B1905 end;
  B1905:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B1906, B1918, B1924, B1934, B1943, B1950, B1955, B1965, B1974;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1906: goto B1906;
      1918: goto B1918;
      1924: goto B1924;
      1934: goto B1934;
      1943: goto B1943;
      1950: goto B1950;
      1955: goto B1955;
      1965: goto B1965;
      1974: goto B1974;
    else D.Trap('invalid continuation') end;
  B1906:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1943); goto B1943 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1955); goto B1955 end else begin D.Step(1950); goto B1950 end;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1965); goto B1965 end;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1974); goto B1974 end;
  B1974:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B1975, B1982, B1987, B1998, B2006, B2012, B2017, B2028, B2036, B2045;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1975: goto B1975;
      1982: goto B1982;
      1987: goto B1987;
      1998: goto B1998;
      2006: goto B2006;
      2012: goto B2012;
      2017: goto B2017;
      2028: goto B2028;
      2036: goto B2036;
      2045: goto B2045;
    else D.Trap('invalid continuation') end;
  B1975:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2006); goto B2006 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(2006); goto B2006 end else begin D.Step(1998); goto B1998 end;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2017); goto B2017 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(2036); goto B2036 end;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2045;
    D.Invoke(D.Target(14),1);
    Exit;
  B2045:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2046, B2057, B2068, B2074, B2083;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2046: goto B2046;
      2057: goto B2057;
      2068: goto B2068;
      2074: goto B2074;
      2083: goto B2083;
    else D.Trap('invalid continuation') end;
  B2046:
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
    if v7=0 then begin D.ResultWord(0); begin D.Step(2083); goto B2083 end end else begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.ResultWord(0); begin D.Step(2083); goto B2083 end end else begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2083); goto B2083 end end else begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    D.ResultWord(v8);
    begin D.Step(2083); goto B2083 end;
  B2083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2084, B2096, B2108, B2119, B2125, B2136, B2138, B2147;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2084: goto B2084;
      2096: goto B2096;
      2108: goto B2108;
      2119: goto B2119;
      2125: goto B2125;
      2136: goto B2136;
      2138: goto B2138;
      2147: goto B2147;
    else D.Trap('invalid continuation') end;
  B2084:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2096); goto B2096 end;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2108); goto B2108 end;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2136); goto B2136 end;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2096); goto B2096 end else begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B2150, B2160, B2163, B2166, B2170, B2173, B2177, B2192, B2199, B2200, B2207, B2211, B2223, B2239, B2246, B2248, B2259, B2264, B2267, B2271, B2276;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2150: goto B2150;
      2160: goto B2160;
      2163: goto B2163;
      2166: goto B2166;
      2170: goto B2170;
      2173: goto B2173;
      2177: goto B2177;
      2192: goto B2192;
      2199: goto B2199;
      2200: goto B2200;
      2207: goto B2207;
      2211: goto B2211;
      2223: goto B2223;
      2239: goto B2239;
      2246: goto B2246;
      2248: goto B2248;
      2259: goto B2259;
      2264: goto B2264;
      2267: goto B2267;
      2271: goto B2271;
      2276: goto B2276;
    else D.Trap('invalid continuation') end;
  B2150:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2160); goto B2160 end;
  B2160:
    PC := 2163;
    D.Invoke(D.Target(13),5);
    Exit;
  B2163:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2170;
    D.Invoke(D.Target(5),3);
    Exit;
  B2170:
    PC := 2173;
    D.Invoke(D.Target(5),2);
    Exit;
  B2173:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2248); goto B2248 end else begin D.Step(2177); goto B2177 end;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2192;
    D.Invoke(D.Target(5),1);
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2199); goto B2199 end;
  B2199:
    D.ReturnFrame();
    Exit;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Abs(v3);
    v5 := LongInt(Int64(v2) + (v4));
    if v5=0 then begin D.Step(2264); goto B2264 end else begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2211); goto B2211 end;
  B2211:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(15)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(16)] := v6;
    begin D.Step(2264); goto B2264 end;
  B2223:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(15)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(16)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Global(16)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2239;
    D.Invoke(D.Target(17),4);
    Exit;
  B2239:
    D.Words[D.Global(33)] := 1;
    D.ResultWord(1);
    PC := 2246;
    D.Invoke(D.Target(17),5);
    Exit;
  B2246:
    begin D.Step(2264); goto B2264 end;
  B2248:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 <> -2147483135);
    if v2=0 then begin D.Step(2264); goto B2264 end else begin D.Step(2259); goto B2259 end;
  B2259:
    D.ResultWord(20);
    PC := 2264;
    D.Invoke(D.Target(13),6);
    Exit;
  B2264:
    PC := 2267;
    D.Invoke(D.Target(13),5);
    Exit;
  B2267:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2271); goto B2271 end;
  B2271:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2276;
    D.Invoke(D.Target(13),1);
    Exit;
  B2276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B2277, B2285, B2291, B2298, B2302, B2311, B2318, B2325, B2331, B2336, B2342, B2347, B2350, B2352, B2353, B2355, B2359, B2365, B2372;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2277: goto B2277;
      2285: goto B2285;
      2291: goto B2291;
      2298: goto B2298;
      2302: goto B2302;
      2311: goto B2311;
      2318: goto B2318;
      2325: goto B2325;
      2331: goto B2331;
      2336: goto B2336;
      2342: goto B2342;
      2347: goto B2347;
      2350: goto B2350;
      2352: goto B2352;
      2353: goto B2353;
      2355: goto B2355;
      2359: goto B2359;
      2365: goto B2365;
      2372: goto B2372;
    else D.Trap('invalid continuation') end;
  B2277:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(33)];
    if v3=0 then begin D.Step(2298); goto B2298 end else begin D.Step(2285); goto B2285 end;
  B2285:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2291;
    D.Invoke(D.Target(17),4);
    Exit;
  B2291:
    v1 := D.ExternalWord(D.Target(17),4);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 2298;
    D.Invoke(D.Target(17),5);
    Exit;
  B2298:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2302); goto B2302 end;
  B2302:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2311;
    D.Enter(96,D.Frame^);
    Exit;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2318); goto B2318 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2336); goto B2336 end;
  B2336:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2342;
    D.Enter(10,D.Frame^);
    Exit;
  B2342:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2347); goto B2347 end;
  B2347:
    v1 := D.Words[D.Global(13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2353); goto B2353 end end else begin D.Step(2350); goto B2350 end;
  B2350:
    PC := 2352;
    D.Enter(90,D.Frame^);
    Exit;
  B2352:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2353); goto B2353 end;
  B2353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2355); goto B2355 end;
  B2355:
    v1 := D.Words[D.Global(33)];
    if v1=0 then begin D.Step(2372); goto B2372 end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2365;
    D.Invoke(D.Target(17),4);
    Exit;
  B2365:
    v1 := D.ExternalWord(D.Target(17),4);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 2372;
    D.Invoke(D.Target(17),5);
    Exit;
  B2372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2373, B2380, B2388, B2397, B2400, B2405, B2409, B2411, B2416, B2417, B2421, B2429, B2430, B2437, B2439, B2440, B2446, B2451, B2452, B2454, B2457;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2373: goto B2373;
      2380: goto B2380;
      2388: goto B2388;
      2397: goto B2397;
      2400: goto B2400;
      2405: goto B2405;
      2409: goto B2409;
      2411: goto B2411;
      2416: goto B2416;
      2417: goto B2417;
      2421: goto B2421;
      2429: goto B2429;
      2430: goto B2430;
      2437: goto B2437;
      2439: goto B2439;
      2440: goto B2440;
      2446: goto B2446;
      2451: goto B2451;
      2452: goto B2452;
      2454: goto B2454;
      2457: goto B2457;
    else D.Trap('invalid continuation') end;
  B2373:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 2380;
    D.Enter(89,D.Frame^);
    Exit;
  B2380:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(2388); goto B2388 end;
  B2388:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2397;
    D.Enter(96,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2409); goto B2409 end end else begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2417); goto B2417 end else begin D.Step(2411); goto B2411 end;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2417); goto B2417 end else begin D.Step(2416); goto B2416 end;
  B2416:
    D.ReturnFrame();
    Exit;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2429); goto B2429 end;
  B2429:
    D.ReturnFrame();
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2437;
    D.Enter(73,D.Frame^);
    Exit;
  B2437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2439); goto B2439 end;
  B2439:
    D.ReturnFrame();
    Exit;
  B2440:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2451); goto B2451 end;
  B2451:
    D.ReturnFrame();
    Exit;
  B2452:
    PC := 2454;
    D.Enter(90,D.Frame^);
    Exit;
  B2454:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2388); goto B2388 end else begin D.Step(2457); goto B2457 end;
  B2457:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2458, B2492;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2458: goto B2458;
      2492: goto B2492;
    else D.Trap('invalid continuation') end;
  B2458:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),4);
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
    PC := 2492;
    D.Enter(11,D.Frame^);
    Exit;
  B2492:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2493, B2498, B2502, B2503, B2553, B2565, B2569, B2571, B2573, B2578, B2579, B2628, B2632, B2637, B2638;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      2493: goto B2493;
      2498: goto B2498;
      2502: goto B2502;
      2503: goto B2503;
      2553: goto B2553;
      2565: goto B2565;
      2569: goto B2569;
      2571: goto B2571;
      2573: goto B2573;
      2578: goto B2578;
      2579: goto B2579;
      2628: goto B2628;
      2632: goto B2632;
      2637: goto B2637;
      2638: goto B2638;
    else D.Trap('invalid continuation') end;
  B2493:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2498;
    D.Enter(69,D.Frame^);
    Exit;
  B2498:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2502); goto B2502 end;
  B2502:
    D.ReturnFrame();
    Exit;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := LongInt(Int64(v17) + (1));
    v19 := D.Words[D.Global(22)];
    v20 := LongInt(Int64(v19) + (4));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := LongInt(Int64(v22) + (1));
    D.ResultWord(v18);
    D.ResultWord(v20);
    D.ResultWord(v23);
    PC := 2553;
    D.Invoke(D.Target(14),1);
    Exit;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <= 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2569); goto B2569 end end else begin D.Step(2565); goto B2565 end;
  B2565:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2579); goto B2579 end else begin D.Step(2571); goto B2571 end;
  B2571:
    PC := 2573;
    D.Enter(65,D.Frame^);
    Exit;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2578;
    D.Invoke(D.Target(9),5);
    Exit;
  B2578:
    D.ReturnFrame();
    Exit;
  B2579:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := SarLongInt(v4,5 and 31);
    D.Words[D.Check(Int64(v2)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := v11 and (31);
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Check(Int64(v13)+31);
    v15 := SarLongInt(v14,5 and 31);
    D.Words[D.Check(Int64(v7)+6)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := LongInt(Int64(v17) + (8));
    v19 := LongInt(Int64(v18) + (1));
    v20 := -(1);
    D.Words[D.Check(Int64(v19)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+6)];
    v26 := LongInt(Int64(v22) * (v25));
    v27 := D.Words[D.Global(27)];
    v28 := LongInt(Int64(v26) * (v27));
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v28);
    D.ResultWord(4);
    PC := 2628;
    D.Enter(70,D.Frame^);
    Exit;
  B2628:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2632); goto B2632 end;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2637;
    D.Invoke(D.Target(9),5);
    Exit;
  B2637:
    D.ReturnFrame();
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+7)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2650, B2659, B2666, B2668, B2669, B2680, B2684, B2696, B2706;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2650: goto B2650;
      2659: goto B2659;
      2666: goto B2666;
      2668: goto B2668;
      2669: goto B2669;
      2680: goto B2680;
      2684: goto B2684;
      2696: goto B2696;
      2706: goto B2706;
    else D.Trap('invalid continuation') end;
  B2650:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2666); goto B2666 end end else begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(28)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(2666); goto B2666 end;
  B2666:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2669); goto B2669 end else begin D.Step(2668); goto B2668 end;
  B2668:
    D.ReturnFrame();
    Exit;
  B2669:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2680); goto B2680 end;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2684;
    D.Enter(18,D.Frame^);
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2696;
    D.Enter(70,D.Frame^);
    Exit;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 2706;
    D.Invoke(D.Target(9),5);
    Exit;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2711, B2719, B2725, B2727, B2729, B2730, B2736, B2742, B2770, B2773, B2786, B2807, B2829, B2840;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2711: goto B2711;
      2719: goto B2719;
      2725: goto B2725;
      2727: goto B2727;
      2729: goto B2729;
      2730: goto B2730;
      2736: goto B2736;
      2742: goto B2742;
      2770: goto B2770;
      2773: goto B2773;
      2786: goto B2786;
      2807: goto B2807;
      2829: goto B2829;
      2840: goto B2840;
    else D.Trap('invalid continuation') end;
  B2711:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2725); goto B2725 end end else begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2727); goto B2727 end;
  B2727:
    PC := 2729;
    D.Enter(66,D.Frame^);
    Exit;
  B2729:
    D.ReturnFrame();
    Exit;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2742); goto B2742 end else begin D.Step(2736); goto B2736 end;
  B2736:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(20)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Global(21)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Global(22)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(D.Frame^+10)] := v15;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2770); goto B2770 end;
  B2770:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2840); goto B2840 end else begin D.Step(2773); goto B2773 end;
  B2773:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2829); goto B2829 end else begin D.Step(2786); goto B2786 end;
  B2786:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Global(21)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v6) - (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    begin D.Step(2807); goto B2807 end;
  B2807:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ForwardWords(v1,v2,v4);
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+6)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2829); goto B2829 end;
  B2829:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(2770); goto B2770 end;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2847, B2855, B2861, B2863, B2865, B2866, B2871, B2877, B2905, B2908, B2921, B2942, B2964, B2975;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2847: goto B2847;
      2855: goto B2855;
      2861: goto B2861;
      2863: goto B2863;
      2865: goto B2865;
      2866: goto B2866;
      2871: goto B2871;
      2877: goto B2877;
      2905: goto B2905;
      2908: goto B2908;
      2921: goto B2921;
      2942: goto B2942;
      2964: goto B2964;
      2975: goto B2975;
    else D.Trap('invalid continuation') end;
  B2847:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2861); goto B2861 end end else begin D.Step(2855); goto B2855 end;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2866); goto B2866 end else begin D.Step(2863); goto B2863 end;
  B2863:
    PC := 2865;
    D.Enter(66,D.Frame^);
    Exit;
  B2865:
    D.ReturnFrame();
    Exit;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2871); goto B2871 end;
  B2871:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(20)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Global(21)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Global(22)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(D.Frame^+10)] := v15;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2905); goto B2905 end;
  B2905:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2975); goto B2975 end else begin D.Step(2908); goto B2908 end;
  B2908:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Global(21)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v6) - (v10));
    D.Words[D.Check(D.Frame^+8)] := v11;
    begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ForwardWords(v1,v2,v4);
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+6)];
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := v2 and not (1);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(2905); goto B2905 end;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+7)] := 1;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2982, B2988, B2994, B2996, B2998;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2982: goto B2982;
      2988: goto B2988;
      2994: goto B2994;
      2996: goto B2996;
      2998: goto B2998;
    else D.Trap('invalid continuation') end;
  B2982:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2994); goto B2994 end end else begin D.Step(2988); goto B2988 end;
  B2988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2998); goto B2998 end else begin D.Step(2996); goto B2996 end;
  B2996:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3002, B3011, B3017, B3019, B3021, B3022;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3002: goto B3002;
      3011: goto B3011;
      3017: goto B3017;
      3019: goto B3019;
      3021: goto B3021;
      3022: goto B3022;
    else D.Trap('invalid continuation') end;
  B3002:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3017); goto B3017 end end else begin D.Step(3011); goto B3011 end;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3017); goto B3017 end;
  B3017:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3022); goto B3022 end else begin D.Step(3019); goto B3019 end;
  B3019:
    PC := 3021;
    D.Enter(66,D.Frame^);
    Exit;
  B3021:
    D.ReturnFrame();
    Exit;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.ForwardWords(v1,v3,4);
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B3032, B3071, B3090, B3110, B3117, B3122, B3125, B3135, B3151, B3154, B3159, B3162, B3172, B3188;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3032: goto B3032;
      3071: goto B3071;
      3090: goto B3090;
      3110: goto B3110;
      3117: goto B3117;
      3122: goto B3122;
      3125: goto B3125;
      3135: goto B3135;
      3151: goto B3151;
      3154: goto B3154;
      3159: goto B3159;
      3162: goto B3162;
      3172: goto B3172;
      3188: goto B3188;
    else D.Trap('invalid continuation') end;
  B3032:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(22)];
    D.ForwardWords(v4,v5,10);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v7,v8,4);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (4));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v11)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v19);
    PC := 3071;
    D.Enter(78,D.Frame^);
    Exit;
  B3071:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],2);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=0 then begin D.Step(3110); goto B3110 end else begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3110;
    D.Enter(77,D.Frame^);
    Exit;
  B3110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(3122); goto B3122 end else begin D.Step(3117); goto B3117 end;
  B3117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(3125); goto B3125 end;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(3125); goto B3125 end;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 3135;
    D.Enter(76,D.Frame^);
    Exit;
  B3135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 3151;
    D.Enter(76,D.Frame^);
    Exit;
  B3151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3159); goto B3159 end else begin D.Step(3154); goto B3154 end;
  B3154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(3162); goto B3162 end;
  B3159:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(3162); goto B3162 end;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3172;
    D.Enter(76,D.Frame^);
    Exit;
  B3172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 3188;
    D.Enter(76,D.Frame^);
    Exit;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],2);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (4));
    D.ForwardWords(v8,v10,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B3211, B3272, B3285, B3298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      3211: goto B3211;
      3272: goto B3272;
      3285: goto B3285;
      3298: goto B3298;
    else D.Trap('invalid continuation') end;
  B3211:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(22)];
    D.ForwardWords(v5,v6,10);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v10,v11,4);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (4));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v17) + (1));
    Dec(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) + (2));
    Inc(D.Words[D.Check(v20)],2);
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(Int64(v21) + (3));
    Inc(D.Words[D.Check(v22)],2);
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := LongInt(Int64(v25) - (1));
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := D.Words[D.Check(Int64(v27)+3)];
    v29 := LongInt(Int64(v28) - (1));
    D.ResultWord(v23);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v26);
    D.ResultWord(v29);
    PC := 3272;
    D.Enter(78,D.Frame^);
    Exit;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) - (2));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 3285;
    D.Enter(78,D.Frame^);
    Exit;
  B3285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) - (3));
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 3298;
    D.Enter(78,D.Frame^);
    Exit;
  B3298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3299, B3313;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3299: goto B3299;
      3313: goto B3313;
    else D.Trap('invalid continuation') end;
  B3299:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3313;
    D.Enter(98,D.Frame^);
    Exit;
  B3313:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B3314, B3334, B3340, B3344, B3346, B3348, B3349, B3435, B3441;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      3314: goto B3314;
      3334: goto B3334;
      3340: goto B3340;
      3344: goto B3344;
      3346: goto B3346;
      3348: goto B3348;
      3349: goto B3349;
      3435: goto B3435;
      3441: goto B3441;
    else D.Trap('invalid continuation') end;
  B3314:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(22)];
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v7);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 3334;
    D.Invoke(D.Target(14),1);
    Exit;
  B3334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3344); goto B3344 end end else begin D.Step(3340); goto B3340 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    D.ResultWord(v3);
    begin D.Step(3344); goto B3344 end;
  B3344:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3349); goto B3349 end else begin D.Step(3346); goto B3346 end;
  B3346:
    PC := 3348;
    D.Enter(65,D.Frame^);
    Exit;
  B3348:
    D.ReturnFrame();
    Exit;
  B3349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := KronosDivide(v3,3,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := KronosDivide(v7,3,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(Int64(v9)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(Int64(v14)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := LongInt(Int64(v19) + (2));
    D.Words[D.Check(Int64(v18)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v21)+3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Global(22)];
    D.ForwardWords(v23,v24,10);
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := LongInt(Int64(v25) + (4));
    v27 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v26,v27,4);
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v28)+1)] := v29;
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := LongInt(Int64(v30) + (4));
    D.Words[D.Check(D.Frame^+9)] := v31;
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := LongInt(Int64(v32) + (1));
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+9)];
    v35 := LongInt(Int64(v34) + (2));
    Inc(D.Words[D.Check(v35)],2);
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := LongInt(Int64(v36) + (3));
    Inc(D.Words[D.Check(v37)],2);
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(D.Frame^+9)];
    v40 := D.Words[D.Check(Int64(v39)+2)];
    v41 := LongInt(Int64(v40) - (1));
    v42 := D.Words[D.Check(D.Frame^+9)];
    v43 := D.Words[D.Check(Int64(v42)+3)];
    v44 := LongInt(Int64(v43) - (1));
    D.ResultWord(v38);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v41);
    D.ResultWord(v44);
    PC := 3435;
    D.Enter(77,D.Frame^);
    Exit;
  B3435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3441;
    D.Enter(98,D.Frame^);
    Exit;
  B3441:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3444, B3476;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3444: goto B3444;
      3476: goto B3476;
    else D.Trap('invalid continuation') end;
  B3444:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    Inc(D.Words[D.Check(v6)],2);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    Inc(D.Words[D.Check(v8)],2);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (2));
    Dec(D.Words[D.Check(v10)],4);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (3));
    Dec(D.Words[D.Check(v12)],4);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3476;
    D.Enter(100,D.Frame^);
    Exit;
  B3476:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3477, B3494, B3500, B3504, B3506, B3508, B3509, B3514;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3477: goto B3477;
      3494: goto B3494;
      3500: goto B3500;
      3504: goto B3504;
      3506: goto B3506;
      3508: goto B3508;
      3509: goto B3509;
      3514: goto B3514;
    else D.Trap('invalid continuation') end;
  B3477:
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
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(22)];
    v8 := LongInt(Int64(v7) + (4));
    D.ResultWord(v6);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3494;
    D.Invoke(D.Target(14),1);
    Exit;
  B3494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3504); goto B3504 end end else begin D.Step(3500); goto B3500 end;
  B3500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 4);
    D.ResultWord(v3);
    begin D.Step(3504); goto B3504 end;
  B3504:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3509); goto B3509 end else begin D.Step(3506); goto B3506 end;
  B3506:
    PC := 3508;
    D.Enter(65,D.Frame^);
    Exit;
  B3508:
    D.ReturnFrame();
    Exit;
  B3509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 3514;
    D.Enter(98,D.Frame^);
    Exit;
  B3514:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B3517, B3531, B3537, B3541, B3543, B3545, B3546, B3549;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3517: goto B3517;
      3531: goto B3531;
      3537: goto B3537;
      3541: goto B3541;
      3543: goto B3543;
      3545: goto B3545;
      3546: goto B3546;
      3549: goto B3549;
    else D.Trap('invalid continuation') end;
  B3517:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v5);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3531;
    D.Invoke(D.Target(14),1);
    Exit;
  B3531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3541); goto B3541 end end else begin D.Step(3537); goto B3537 end;
  B3537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 4);
    D.ResultWord(v3);
    begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3546); goto B3546 end else begin D.Step(3543); goto B3543 end;
  B3543:
    PC := 3545;
    D.Enter(65,D.Frame^);
    Exit;
  B3545:
    D.ReturnFrame();
    Exit;
  B3546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3549;
    D.Enter(99,D.Frame^);
    Exit;
  B3549:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3552, B3566, B3572, B3576, B3578, B3580, B3581, B3586, B3611;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3552: goto B3552;
      3566: goto B3566;
      3572: goto B3572;
      3576: goto B3576;
      3578: goto B3578;
      3580: goto B3580;
      3581: goto B3581;
      3586: goto B3586;
      3611: goto B3611;
    else D.Trap('invalid continuation') end;
  B3552:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3566;
    D.Invoke(D.Target(14),1);
    Exit;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3576); goto B3576 end end else begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    D.ResultWord(v3);
    begin D.Step(3576); goto B3576 end;
  B3576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3581); goto B3581 end else begin D.Step(3578); goto B3578 end;
  B3578:
    PC := 3580;
    D.Enter(65,D.Frame^);
    Exit;
  B3580:
    D.ReturnFrame();
    Exit;
  B3581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3586;
    D.Enter(98,D.Frame^);
    Exit;
  B3586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v5)],4);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3611;
    D.Enter(98,D.Frame^);
    Exit;
  B3611:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B3614, B3630, B3636, B3640, B3642, B3644, B3645, B3650, B3689, B3694, B3698;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      3614: goto B3614;
      3630: goto B3630;
      3636: goto B3636;
      3640: goto B3640;
      3642: goto B3642;
      3644: goto B3644;
      3645: goto B3645;
      3650: goto B3650;
      3689: goto B3689;
      3694: goto B3694;
      3698: goto B3698;
    else D.Trap('invalid continuation') end;
  B3614:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3630;
    D.Invoke(D.Target(14),1);
    Exit;
  B3630:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3640); goto B3640 end end else begin D.Step(3636); goto B3636 end;
  B3636:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    D.ResultWord(v3);
    begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3645); goto B3645 end else begin D.Step(3642); goto B3642 end;
  B3642:
    PC := 3644;
    D.Enter(65,D.Frame^);
    Exit;
  B3644:
    D.ReturnFrame();
    Exit;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3650;
    D.Enter(98,D.Frame^);
    Exit;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) + (2));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Check(Int64(v9)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v17)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v19)+3)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    if v21=0 then begin D.Step(3698); goto B3698 end else begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3694;
    D.Enter(98,D.Frame^);
    Exit;
  B3694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3698;
    D.Enter(100,D.Frame^);
    Exit;
  B3698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B3699, B3726, B3733, B3745, B3747, B3749, B3750, B3759, B3802, B3817, B3823, B3825, B3826, B3840, B3855, B3884, B3916;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      3699: goto B3699;
      3726: goto B3726;
      3733: goto B3733;
      3745: goto B3745;
      3747: goto B3747;
      3749: goto B3749;
      3750: goto B3750;
      3759: goto B3759;
      3802: goto B3802;
      3817: goto B3817;
      3823: goto B3823;
      3825: goto B3825;
      3826: goto B3826;
      3840: goto B3840;
      3855: goto B3855;
      3884: goto B3884;
      3916: goto B3916;
    else D.Trap('invalid continuation') end;
  B3699:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^-3)] := v2;
    D.ForwardWords(v2,v1,4);
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3726;
    D.Invoke(D.Target(14),1);
    Exit;
  B3726:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3745); goto B3745 end end else begin D.Step(3733); goto B3733 end;
  B3733:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(4) + (v4));
    v6 := LongInt(Int64(v5) + (4));
    v7 := Ord(v2 <= v6);
    D.ResultWord(v7);
    begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3750); goto B3750 end else begin D.Step(3747); goto B3747 end;
  B3747:
    PC := 3749;
    D.Enter(65,D.Frame^);
    Exit;
  B3749:
    D.ReturnFrame();
    Exit;
  B3750:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3759;
    D.Enter(102,D.Frame^);
    Exit;
  B3759:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(Int64(v9)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := LongInt(Int64(v16) + (1));
    Dec(D.Words[D.Check(v17)],2);
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(Int64(v18) + (3));
    Inc(D.Words[D.Check(v19)],4);
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v20);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3802;
    D.Enter(98,D.Frame^);
    Exit;
  B3802:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (3));
    Dec(D.Words[D.Check(v2)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 < 0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3823); goto B3823 end end else begin D.Step(3817); goto B3817 end;
  B3817:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+3;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(3823); goto B3823 end;
  B3823:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3826); goto B3826 end else begin D.Step(3825); goto B3825 end;
  B3825:
    D.ReturnFrame();
    Exit;
  B3826:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    begin D.Step(3840); goto B3840 end;
  B3840:
    v1 := D.Argument();
    v2 := D.Argument();
    D.ForwardWords(v2,v1,4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (4));
    D.Words[D.Check(D.Frame^+10)] := v7;
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    begin D.Step(3855); goto B3855 end;
  B3855:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (3));
    Inc(D.Words[D.Check(v6)],2);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v16);
    PC := 3884;
    D.Enter(76,D.Frame^);
    Exit;
  B3884:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(11)];
    v7 := D.Words[D.Global(9)];
    v8 := v6 xor (v7);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Reserve(3);
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v9)+1)] := 0;
    D.Words[D.Check(Int64(v9)+2)] := 0;
    v11 := D.Words[D.Global(18)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 3916;
    D.Enter(83,D.Frame^);
    Exit;
  B3916:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B3919, B3946, B3960, B3972, B3974, B3976, B3977, B4001, B4043, B4080, B4088, B4095, B4120, B4145, B4151, B4153, B4154, B4196;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3919: goto B3919;
      3946: goto B3946;
      3960: goto B3960;
      3972: goto B3972;
      3974: goto B3974;
      3976: goto B3976;
      3977: goto B3977;
      4001: goto B4001;
      4043: goto B4043;
      4080: goto B4080;
      4088: goto B4088;
      4095: goto B4095;
      4120: goto B4120;
      4145: goto B4145;
      4151: goto B4151;
      4153: goto B4153;
      4154: goto B4154;
      4196: goto B4196;
    else D.Trap('invalid continuation') end;
  B3919:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^-6)] := v2;
    D.ForwardWords(v2,v1,4);
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^-5)];
    v5 := D.Words[D.Check(D.Frame^-6)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3946;
    D.Invoke(D.Target(14),1);
    Exit;
  B3946:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(4) + (v4));
    v6 := LongInt(Int64(v5) + (4));
    v7 := Ord(v2 <= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3972); goto B3972 end end else begin D.Step(3960); goto B3960 end;
  B3960:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(4) + (v4));
    v6 := LongInt(Int64(v5) + (4));
    v7 := Ord(v2 <= v6);
    D.ResultWord(v7);
    begin D.Step(3972); goto B3972 end;
  B3972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3977); goto B3977 end else begin D.Step(3974); goto B3974 end;
  B3974:
    PC := 3976;
    D.Enter(65,D.Frame^);
    Exit;
  B3976:
    D.ReturnFrame();
    Exit;
  B3977:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Pool()+4;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 4001;
    D.Enter(103,D.Frame^);
    Exit;
  B4001:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (1));
    Dec(D.Words[D.Check(v10)],2);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v11) + (3));
    Inc(D.Words[D.Check(v12)],4);
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v13) + (2));
    Inc(D.Words[D.Check(v14)],4);
    v15 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4043;
    D.Enter(98,D.Frame^);
    Exit;
  B4043:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^-5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v3)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v10)],2);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v11) + (2));
    Inc(D.Words[D.Check(v12)],4);
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^-5)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Check(D.Frame^-2)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v15) - (v17));
    D.ResultWord(v13);
    D.ResultWord(v18);
    D.ResultWord(1);
    begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+3)] := v3;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4088;
    D.Enter(98,D.Frame^);
    Exit;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v3);
    begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+1)] := v4;
    v6 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v6)],2);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (3));
    Inc(D.Words[D.Check(v8)],4);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (2));
    Inc(D.Words[D.Check(v10)],4);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4120;
    D.Enter(98,D.Frame^);
    Exit;
  B4120:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (3));
    Dec(D.Words[D.Check(v2)],v5);
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v9) + (3));
    Dec(D.Words[D.Check(v7)],v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 < 0);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(4151); goto B4151 end end else begin D.Step(4145); goto B4145 end;
  B4145:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+5;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(4151); goto B4151 end;
  B4151:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4154); goto B4154 end else begin D.Step(4153); goto B4153 end;
  B4153:
    D.ReturnFrame();
    Exit;
  B4154:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := 2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^-3)];
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Global(11)];
    v11 := D.Words[D.Global(9)];
    v12 := v10 xor (v11);
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Reserve(3);
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    D.Words[D.Check(Int64(v13)+1)] := 0;
    D.Words[D.Check(Int64(v13)+2)] := 0;
    v15 := D.Words[D.Global(18)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 4196;
    D.Enter(83,D.Frame^);
    Exit;
  B4196:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B4199, B4206, B4210, B4211, B4249, B4272, B4276, B4279, B4280, B4302, B4307, B4372, B4381, B4383, B4385, B4388, B4389;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      4199: goto B4199;
      4206: goto B4206;
      4210: goto B4210;
      4211: goto B4211;
      4249: goto B4249;
      4272: goto B4272;
      4276: goto B4276;
      4279: goto B4279;
      4280: goto B4280;
      4302: goto B4302;
      4307: goto B4307;
      4372: goto B4372;
      4381: goto B4381;
      4383: goto B4383;
      4385: goto B4385;
      4388: goto B4388;
      4389: goto B4389;
    else D.Trap('invalid continuation') end;
  B4199:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 4206;
    D.Enter(69,D.Frame^);
    Exit;
  B4206:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4211); goto B4211 end else begin D.Step(4210); goto B4210 end;
  B4210:
    D.ReturnFrame();
    Exit;
  B4211:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(22)];
    D.ForwardWords(v3,v4,10);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (6));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := LongInt(Int64(v17) + (6));
    D.ResultWord(v18);
    PC := 4249;
    D.Enter(95,D.Frame^);
    Exit;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(32)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 4272;
    D.Enter(15,D.Frame^);
    Exit;
  B4272:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4280); goto B4280 end else begin D.Step(4276); goto B4276 end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4279;
    D.Enter(24,D.Frame^);
    Exit;
  B4279:
    D.ReturnFrame();
    Exit;
  B4280:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (1));
    D.ForwardWords(v2,v5,4);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v7,v10,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(4307); goto B4307 end else begin D.Step(4302); goto B4302 end;
  B4302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(4307); goto B4307 end;
  B4307:
    v1 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],4);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (2));
    Dec(D.Words[D.Check(v3)],8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    Inc(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := SarLongInt(v10,1 and 31);
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v12) + (3));
    v14 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v13)],v14);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+13)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := SarLongInt(v18,2 and 31);
    Inc(D.Words[D.Check(v15)],v19);
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := LongInt(Int64(v20) + (2));
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(Int64(v22)+13)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := SarLongInt(v24,1 and 31);
    Dec(D.Words[D.Check(v21)],v25);
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(D.Frame^+11)];
    v29 := D.Words[D.Check(Int64(v28)+3)];
    D.Words[D.Check(Int64(v27)+12)] := v29;
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(Int64(v31)+12)];
    v33 := D.Words[D.Check(D.Frame^+10)];
    v34 := D.Words[D.Check(Int64(v33)+13)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(Int64(v34)+1)];
    v36 := Ord(v32 < v35);
    if v36<>0 then begin D.ResultWord(1); begin D.Step(4381); goto B4381 end end else begin D.Step(4372); goto B4372 end;
  B4372:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v2,v5,kdDiv);
    v7 := Ord(v6 < 2);
    D.ResultWord(v7);
    begin D.Step(4381); goto B4381 end;
  B4381:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4389); goto B4389 end else begin D.Step(4383); goto B4383 end;
  B4383:
    PC := 4385;
    D.Enter(65,D.Frame^);
    Exit;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4388;
    D.Enter(24,D.Frame^);
    Exit;
  B4388:
    D.ReturnFrame();
    Exit;
  B4389:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+0)] := 3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B4403, B4412, B4419, B4421, B4422, B4433, B4443;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4403: goto B4403;
      4412: goto B4412;
      4419: goto B4419;
      4421: goto B4421;
      4422: goto B4422;
      4433: goto B4433;
      4443: goto B4443;
    else D.Trap('invalid continuation') end;
  B4403:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4419); goto B4419 end end else begin D.Step(4412); goto B4412 end;
  B4412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(32)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(4419); goto B4419 end;
  B4419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4422); goto B4422 end else begin D.Step(4421); goto B4421 end;
  B4421:
    D.ReturnFrame();
    Exit;
  B4422:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 4433;
    D.Enter(16,D.Frame^);
    Exit;
  B4433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(14);
    PC := 4443;
    D.Invoke(D.Target(9),5);
    Exit;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B4448, B4459, B4465, B4467, B4469, B4470, B4478, B4484, B4489, B4493, B4494, B4504;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4448: goto B4448;
      4459: goto B4459;
      4465: goto B4465;
      4467: goto B4467;
      4469: goto B4469;
      4470: goto B4470;
      4478: goto B4478;
      4484: goto B4484;
      4489: goto B4489;
      4493: goto B4493;
      4494: goto B4494;
      4504: goto B4504;
    else D.Trap('invalid continuation') end;
  B4448:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4465); goto B4465 end end else begin D.Step(4459); goto B4459 end;
  B4459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4465); goto B4465 end;
  B4465:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4470); goto B4470 end else begin D.Step(4467); goto B4467 end;
  B4467:
    PC := 4469;
    D.Enter(66,D.Frame^);
    Exit;
  B4469:
    D.ReturnFrame();
    Exit;
  B4470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4484); goto B4484 end else begin D.Step(4478); goto B4478 end;
  B4478:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B4484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4489;
    D.Enter(17,D.Frame^);
    Exit;
  B4489:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4494); goto B4494 end else begin D.Step(4493); goto B4493 end;
  B4493:
    D.ReturnFrame();
    Exit;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4504;
    D.Enter(6,D.Frame^);
    Exit;
  B4504:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4505, B4511, B4517, B4519, B4521, B4522, B4529, B4535, B4540;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4505: goto B4505;
      4511: goto B4511;
      4517: goto B4517;
      4519: goto B4519;
      4521: goto B4521;
      4522: goto B4522;
      4529: goto B4529;
      4535: goto B4535;
      4540: goto B4540;
    else D.Trap('invalid continuation') end;
  B4505:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4517); goto B4517 end end else begin D.Step(4511); goto B4511 end;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4517); goto B4517 end;
  B4517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4522); goto B4522 end else begin D.Step(4519); goto B4519 end;
  B4519:
    PC := 4521;
    D.Enter(66,D.Frame^);
    Exit;
  B4521:
    D.ReturnFrame();
    Exit;
  B4522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(4535); goto B4535 end else begin D.Step(4529); goto B4529 end;
  B4529:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B4535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4540;
    D.Enter(18,D.Frame^);
    Exit;
  B4540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4541, B4550, B4556, B4558, B4560, B4561, B4572, B4584, B4607, B4637;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4541: goto B4541;
      4550: goto B4550;
      4556: goto B4556;
      4558: goto B4558;
      4560: goto B4560;
      4561: goto B4561;
      4572: goto B4572;
      4584: goto B4584;
      4607: goto B4607;
      4637: goto B4637;
    else D.Trap('invalid continuation') end;
  B4541:
    D.SaveValues();
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4556); goto B4556 end end else begin D.Step(4550); goto B4550 end;
  B4550:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4556); goto B4556 end;
  B4556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4561); goto B4561 end else begin D.Step(4558); goto B4558 end;
  B4558:
    PC := 4560;
    D.Enter(66,D.Frame^);
    Exit;
  B4560:
    D.ReturnFrame();
    Exit;
  B4561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+13)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(4584); goto B4584 end else begin D.Step(4572); goto B4572 end;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+13)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    Dec(D.Words[D.Check(v2)],v5);
    begin D.Step(4607); goto B4607 end;
  B4584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+13)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := -(v10);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v11);
    PC := 4607;
    D.Enter(86,D.Frame^);
    Exit;
  B4607:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+12)];
    D.Words[D.Check(Int64(v1)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+13)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 4637;
    D.Enter(83,D.Frame^);
    Exit;
  B4637:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B4640, B4662, B4718, B4733, B4737, B4738, B4743, B4747, B4751, B4752, B4759, B4763, B4767, B4768, B4837;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      4640: goto B4640;
      4662: goto B4662;
      4718: goto B4718;
      4733: goto B4733;
      4737: goto B4737;
      4738: goto B4738;
      4743: goto B4743;
      4747: goto B4747;
      4751: goto B4751;
      4752: goto B4752;
      4759: goto B4759;
      4763: goto B4763;
      4767: goto B4767;
      4768: goto B4768;
      4837: goto B4837;
    else D.Trap('invalid continuation') end;
  B4640:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4662;
    D.Invoke(D.Target(14),24);
    Exit;
  B4662:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Global(18)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Global(19)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (4));
    v13 := LongInt(Int64(v12) + (4));
    v14 := D.Argument();
    D.Words[D.Check(Int64(v14)+2)] := v13;
    v15 := D.Words[D.Check(D.Frame^-1)];
    v16 := D.Words[D.Global(18)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (4));
    D.Words[D.Check(Int64(v15)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^-1)];
    v20 := D.Words[D.Check(D.Frame^-4)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := D.Words[D.Check(Int64(v21)+2)];
    v23 := SarLongInt(v22,1 and 31);
    v24 := LongInt(Int64(v20) - (v23));
    D.Words[D.Check(Int64(v19)+0)] := v24;
    v25 := D.Words[D.Check(D.Frame^-1)];
    v26 := D.Words[D.Check(D.Frame^-3)];
    v27 := D.Words[D.Check(D.Frame^-1)];
    v28 := D.Words[D.Check(Int64(v27)+3)];
    v29 := SarLongInt(v28,1 and 31);
    v30 := LongInt(Int64(v26) - (v29));
    D.Words[D.Check(Int64(v25)+1)] := v30;
    v31 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v31);
    PC := 4718;
    D.Enter(95,D.Frame^);
    Exit;
  B4718:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 4733;
    D.Enter(15,D.Frame^);
    Exit;
  B4733:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4738); goto B4738 end else begin D.Step(4737); goto B4737 end;
  B4737:
    D.ReturnFrame();
    Exit;
  B4738:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4743;
    D.Enter(17,D.Frame^);
    Exit;
  B4743:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4752); goto B4752 end else begin D.Step(4747); goto B4747 end;
  B4747:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 4751;
    D.Enter(16,D.Frame^);
    Exit;
  B4751:
    D.ReturnFrame();
    Exit;
  B4752:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4759;
    D.Enter(102,D.Frame^);
    Exit;
  B4759:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4768); goto B4768 end else begin D.Step(4763); goto B4763 end;
  B4763:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 4767;
    D.Enter(16,D.Frame^);
    Exit;
  B4767:
    D.ReturnFrame();
    Exit;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v4,v5,4);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Global(9)];
    v9 := v7 xor (v8);
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+0)] := 2;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v14) + (3));
    v16 := D.Words[D.Global(18)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := SarLongInt(v17,1 and 31);
    v19 := LongInt(Int64(v15) + (v18));
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) + (4));
    v22 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v21)],v22);
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := LongInt(Int64(v23) + (6));
    v25 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v24)],v25);
    v26 := D.Reserve(3);
    v27 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v26)+0)] := v27;
    v28 := D.Words[D.Global(18)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := SarLongInt(v29,1 and 31);
    D.Words[D.Check(Int64(v26)+1)] := v30;
    D.Words[D.Check(Int64(v26)+2)] := 0;
    v31 := D.Words[D.Global(18)];
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v34);
    D.ResultWord(v35);
    PC := 4837;
    D.Enter(82,D.Frame^);
    Exit;
  B4837:
    D.Release(3);
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v12)],v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B4865, B4901, B4907, B4908, B4910, B4930, B4938, B4951, B4957, B4959, B4960, B4962, B4966, B4967, B4970, B4974, B4977, B4986, B4992, B4996;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4865: goto B4865;
      4901: goto B4901;
      4907: goto B4907;
      4908: goto B4908;
      4910: goto B4910;
      4930: goto B4930;
      4938: goto B4938;
      4951: goto B4951;
      4957: goto B4957;
      4959: goto B4959;
      4960: goto B4960;
      4962: goto B4962;
      4966: goto B4966;
      4967: goto B4967;
      4970: goto B4970;
      4974: goto B4974;
      4977: goto B4977;
      4986: goto B4986;
      4992: goto B4992;
      4996: goto B4996;
    else D.Trap('invalid continuation') end;
  B4865:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(5);
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 4901;
    D.Enter(105,D.Frame^);
    Exit;
  B4901:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4908); goto B4908 end else begin D.Step(4907); goto B4907 end;
  B4907:
    D.ReturnFrame();
    Exit;
  B4908:
    PC := 4910;
    D.Enter(89,D.Frame^);
    Exit;
  B4910:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Global(15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Global(16)] := v9;
    v10 := D.Words[D.Global(33)];
    D.Words[D.Check(D.Frame^+14)] := v10;
    D.Words[D.Global(33)] := 1;
    begin D.Step(4930); goto B4930 end;
  B4930:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4938;
    D.Enter(97,D.Frame^);
    Exit;
  B4938:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v3 = 13);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4960); goto B4960 end end else begin D.Step(4951); goto B4951 end;
  B4951:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4960); goto B4960 end end else begin D.Step(4957); goto B4957 end;
  B4957:
    PC := 4959;
    D.Enter(90,D.Frame^);
    Exit;
  B4959:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(4960); goto B4960 end;
  B4960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4962); goto B4962 end;
  B4962:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4966;
    D.Enter(16,D.Frame^);
    Exit;
  B4966:
    D.ReturnFrame();
    Exit;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(4930); goto B4930 end else begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4974;
    D.Enter(100,D.Frame^);
    Exit;
  B4974:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(33)] := v1;
    begin D.Step(4977); goto B4977 end;
  B4977:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4986;
    D.Invoke(D.Target(5),1);
    Exit;
  B4986:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4977); goto B4977 end else begin D.Step(4992); goto B4992 end;
  B4992:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4996;
    D.Enter(16,D.Frame^);
    Exit;
  B4996:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B4997, B5020, B5032, B5036, B5037, B5053, B5064, B5069, B5071, B5073, B5075, B5080, B5088, B5099, B5107, B5112, B5131, B5141;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4997: goto B4997;
      5020: goto B5020;
      5032: goto B5032;
      5036: goto B5036;
      5037: goto B5037;
      5053: goto B5053;
      5064: goto B5064;
      5069: goto B5069;
      5071: goto B5071;
      5073: goto B5073;
      5075: goto B5075;
      5080: goto B5080;
      5088: goto B5088;
      5099: goto B5099;
      5107: goto B5107;
      5112: goto B5112;
      5131: goto B5131;
      5141: goto B5141;
    else D.Trap('invalid continuation') end;
  B4997:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    begin D.Step(5020); goto B5020 end;
  B5020:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(Int64(v4)+64);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 5032;
    D.Enter(70,D.Frame^);
    Exit;
  B5032:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5037); goto B5037 end else begin D.Step(5036); goto B5036 end;
  B5036:
    D.ReturnFrame();
    Exit;
  B5037:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5053;
    D.Invoke(D.Target(18),6);
    Exit;
  B5053:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2 >= 256);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5071); goto B5071 end end else begin D.Step(5064); goto B5064 end;
  B5064:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5069;
    D.Invoke(D.Target(16),1);
    Exit;
  B5069:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(5071); goto B5071 end;
  B5071:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5020); goto B5020 end else begin D.Step(5073); goto B5073 end;
  B5073:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(5075); goto B5075 end;
  B5075:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5112); goto B5112 end else begin D.Step(5080); goto B5080 end;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(5112); goto B5112 end else begin D.Step(5088); goto B5088 end;
  B5088:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 < 32);
    if v5=0 then begin D.Step(5107); goto B5107 end else begin D.Step(5099); goto B5099 end;
  B5099:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    begin D.Step(5107); goto B5107 end;
  B5107:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5075); goto B5075 end;
  B5112:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+6;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5131;
    D.Enter(13,D.Frame^);
    Exit;
  B5131:
    D.Release(2);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5141;
    D.Enter(70,D.Frame^);
    Exit;
  B5141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B5142, B5168, B5178, B5188, B5209, B5219, B5223, B5247;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      5142: goto B5142;
      5168: goto B5168;
      5178: goto B5178;
      5188: goto B5188;
      5209: goto B5209;
      5219: goto B5219;
      5223: goto B5223;
      5247: goto B5247;
    else D.Trap('invalid continuation') end;
  B5142:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    v11 := D.Words[D.Global(19)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := Ord(v13 > v16);
    if v17=0 then begin D.Step(5178); goto B5178 end else begin D.Step(5168); goto B5168 end;
  B5168:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(5178); goto B5178 end;
  B5178:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(19)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 5188;
    D.Enter(79,D.Frame^);
    Exit;
  B5188:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Global(19)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := Ord(v9 > v12);
    if v13=0 then begin D.Step(5219); goto B5219 end else begin D.Step(5209); goto B5209 end;
  B5209:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(5219); goto B5219 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5247); goto B5247 end else begin D.Step(5223); goto B5223 end;
  B5223:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Global(12)];
    v5 := v3 xor (v4);
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    D.Words[D.Check(Int64(v9)+0)] := 2;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+13)];
    v14 := D.Words[D.Global(19)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.ResultWord(0);
    PC := 5247;
    D.Enter(79,D.Frame^);
    Exit;
  B5247:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B5254, B5263, B5267, B5282, B5315, B5325, B5341, B5354, B5387, B5407, B5439;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      5254: goto B5254;
      5263: goto B5263;
      5267: goto B5267;
      5282: goto B5282;
      5315: goto B5315;
      5325: goto B5325;
      5341: goto B5341;
      5354: goto B5354;
      5387: goto B5387;
      5407: goto B5407;
      5439: goto B5439;
    else D.Trap('invalid continuation') end;
  B5254:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(5354); goto B5354 end else begin D.Step(5263); goto B5263 end;
  B5263:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5267); goto B5267 end;
  B5267:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := Ord(v7 > v10);
    if v11=0 then begin D.Step(5325); goto B5325 end else begin D.Step(5282); goto B5282 end;
  B5282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(18)];
    v3 := D.Pool()+7;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (2));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if (v12<0) or (v12>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v8,v12)];
    D.Words[D.Check(Int64(v5)+0)] := v16;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5315;
    D.Invoke(D.Target(14),24);
    Exit;
  B5315:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(5267); goto B5267 end;
  B5325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 5341;
    D.Enter(86,D.Frame^);
    Exit;
  B5341:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(Int64(v6)+13)] := v10;
    D.ReturnFrame();
    Exit;
  B5354:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(18)];
    v4 := D.Pool()+8;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+14)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if (v11<0) or (v11>v14) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v9,v11)];
    D.Words[D.Check(Int64(v6)+0)] := v15;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 5387;
    D.Invoke(D.Target(14),24);
    Exit;
  B5387:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := -(v9);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 5407;
    D.Enter(86,D.Frame^);
    Exit;
  B5407:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+13)] := v5;
    v6 := D.Reserve(3);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.Words[D.Check(Int64(v6)+1)] := 0;
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v9 := D.Words[D.Global(18)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (2));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+14)];
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(1);
    PC := 5439;
    D.Enter(80,D.Frame^);
    Exit;
  B5439:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B5442, B5462, B5464, B5465, B5476, B5484, B5522, B5528, B5529, B5540, B5542, B5543, B5589, B5595, B5604, B5624, B5641, B5644, B5646, B5648, B5658, B5661, B5674, B5688, B5695, B5698, B5705, B5710, B5716, B5721, B5723, B5728, B5733, B5738, B5742, B5744, B5747, B5777, B5781, B5786, B5799, B5802, B5804, B5809, B5818, B5824, B5827, B5855, B5872, B5875, B5880, B5886, B5892, B5894, B5895, B5897, B5902, B5912, B5920, B5932, B5936, B5943, B5952, B5954, B5958;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      5442: goto B5442;
      5462: goto B5462;
      5464: goto B5464;
      5465: goto B5465;
      5476: goto B5476;
      5484: goto B5484;
      5522: goto B5522;
      5528: goto B5528;
      5529: goto B5529;
      5540: goto B5540;
      5542: goto B5542;
      5543: goto B5543;
      5589: goto B5589;
      5595: goto B5595;
      5604: goto B5604;
      5624: goto B5624;
      5641: goto B5641;
      5644: goto B5644;
      5646: goto B5646;
      5648: goto B5648;
      5658: goto B5658;
      5661: goto B5661;
      5674: goto B5674;
      5688: goto B5688;
      5695: goto B5695;
      5698: goto B5698;
      5705: goto B5705;
      5710: goto B5710;
      5716: goto B5716;
      5721: goto B5721;
      5723: goto B5723;
      5728: goto B5728;
      5733: goto B5733;
      5738: goto B5738;
      5742: goto B5742;
      5744: goto B5744;
      5747: goto B5747;
      5777: goto B5777;
      5781: goto B5781;
      5786: goto B5786;
      5799: goto B5799;
      5802: goto B5802;
      5804: goto B5804;
      5809: goto B5809;
      5818: goto B5818;
      5824: goto B5824;
      5827: goto B5827;
      5855: goto B5855;
      5872: goto B5872;
      5875: goto B5875;
      5880: goto B5880;
      5886: goto B5886;
      5892: goto B5892;
      5894: goto B5894;
      5895: goto B5895;
      5897: goto B5897;
      5902: goto B5902;
      5912: goto B5912;
      5920: goto B5920;
      5932: goto B5932;
      5936: goto B5936;
      5943: goto B5943;
      5952: goto B5952;
      5954: goto B5954;
      5958: goto B5958;
    else D.Trap('invalid continuation') end;
  B5442:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(5465); goto B5465 end else begin D.Step(5462); goto B5462 end;
  B5462:
    PC := 5464;
    D.Enter(65,D.Frame^);
    Exit;
  B5464:
    D.ReturnFrame();
    Exit;
  B5465:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Global(18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(5484); goto B5484 end else begin D.Step(5476); goto B5476 end;
  B5476:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^-3)] := v3;
    begin D.Step(5484); goto B5484 end;
  B5484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Reserve(5);
    v6 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v5)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (4));
    D.Words[D.Check(Int64(v5)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 5522;
    D.Enter(105,D.Frame^);
    Exit;
  B5522:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5529); goto B5529 end else begin D.Step(5528); goto B5528 end;
  B5528:
    D.ReturnFrame();
    Exit;
  B5529:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(18)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(5543); goto B5543 end else begin D.Step(5540); goto B5540 end;
  B5540:
    PC := 5542;
    D.Enter(65,D.Frame^);
    Exit;
  B5542:
    D.ReturnFrame();
    Exit;
  B5543:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Global(9)];
    v6 := v4 xor (v5);
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v8,v9,10);
    D.Words[D.Check(D.Frame^+13)] := 0;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := SarLongInt(v13,1 and 31);
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Global(15)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Global(16)] := v18;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v19 := D.Words[D.Check(D.Frame^-1)];
    v20 := D.Pool()+9;
    D.CompareText(v19,v20,v21,v22);
    v23 := Ord(v21 <> v22);
    if v23=0 then begin D.Step(5646); goto B5646 end else begin D.Step(5589); goto B5589 end;
  B5589:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5646); goto B5646 end else begin D.Step(5595); goto B5595 end;
  B5595:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(5646); goto B5646 end else begin D.Step(5604); goto B5604 end;
  B5604:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 5624;
    D.Enter(81,D.Frame^);
    Exit;
  B5624:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Global(18)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(5589); goto B5589 end else begin D.Step(5641); goto B5641 end;
  B5641:
    D.ResultWord(1);
    PC := 5644;
    D.Enter(108,D.Frame^);
    Exit;
  B5644:
    begin D.Step(5589); goto B5589 end;
  B5646:
    PC := 5648;
    D.Enter(89,D.Frame^);
    Exit;
  B5648:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    D.Words[D.Global(33)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 0;
    begin D.Step(5658); goto B5658 end;
  B5658:
    D.ResultWord(0);
    PC := 5661;
    D.Enter(107,D.Frame^);
    Exit;
  B5661:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5674;
    D.Enter(97,D.Frame^);
    Exit;
  B5674:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(5),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := v2 and (1);
    if v3=0 then begin D.Step(5698); goto B5698 end else begin D.Step(5688); goto B5688 end;
  B5688:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5695;
    D.Enter(9,D.Frame^);
    Exit;
  B5695:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5912); goto B5912 end else begin D.Step(5698); goto B5698 end;
  B5698:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(5710); goto B5710 end else begin D.Step(5705); goto B5705 end;
  B5705:
    D.Words[D.Check(D.Frame^+19)] := 1;
    begin D.Step(5912); goto B5912 end;
  B5710:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5728); goto B5728 end else begin D.Step(5716); goto B5716 end;
  B5716:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5721;
    D.Enter(9,D.Frame^);
    Exit;
  B5721:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5728); goto B5728 end else begin D.Step(5723); goto B5723 end;
  B5723:
    D.Words[D.Check(D.Frame^+19)] := 1;
    begin D.Step(5912); goto B5912 end;
  B5728:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5733); goto B5733 end;
  B5733:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 8);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5742); goto B5742 end end else begin D.Step(5738); goto B5738 end;
  B5738:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 131);
    D.ResultWord(v2);
    begin D.Step(5742); goto B5742 end;
  B5742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5744); goto B5744 end;
  B5744:
    D.ResultWord(1);
    PC := 5747;
    D.Enter(107,D.Frame^);
    Exit;
  B5747:
    v1 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(18)];
    v4 := D.Pool()+10;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 5777;
    D.Invoke(D.Target(14),24);
    Exit;
  B5777:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin D.Step(5781); goto B5781 end;
  B5781:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5804); goto B5804 end else begin D.Step(5786); goto B5786 end;
  B5786:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(5804); goto B5804 end else begin D.Step(5799); goto B5799 end;
  B5799:
    D.ResultWord(0);
    PC := 5802;
    D.Enter(108,D.Frame^);
    Exit;
  B5802:
    begin D.Step(5781); goto B5781 end;
  B5804:
    D.Words[D.Global(33)] := 0;
    begin D.Step(5902); goto B5902 end;
  B5809:
    v1 := D.Words[D.Global(13)];
    v2 := v1 and (127);
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(5880); goto B5880 end else begin D.Step(5818); goto B5818 end;
  B5818:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5880); goto B5880 end else begin D.Step(5824); goto B5824 end;
  B5824:
    D.ResultWord(1);
    PC := 5827;
    D.Enter(107,D.Frame^);
    Exit;
  B5827:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(13)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Reserve(3);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 5855;
    D.Enter(81,D.Frame^);
    Exit;
  B5855:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Global(18)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(5875); goto B5875 end else begin D.Step(5872); goto B5872 end;
  B5872:
    D.ResultWord(1);
    PC := 5875;
    D.Enter(108,D.Frame^);
    Exit;
  B5875:
    D.Words[D.Global(33)] := 0;
    begin D.Step(5902); goto B5902 end;
  B5880:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 13);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5912); goto B5912 end else begin D.Step(5886); goto B5886 end;
  B5886:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5895); goto B5895 end end else begin D.Step(5892); goto B5892 end;
  B5892:
    PC := 5894;
    D.Enter(90,D.Frame^);
    Exit;
  B5894:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(5895); goto B5895 end;
  B5895:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5902); goto B5902 end else begin D.Step(5897); goto B5897 end;
  B5897:
    D.Words[D.Check(D.Frame^+19)] := 1;
    begin D.Step(5912); goto B5912 end;
  B5902:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(5658); goto B5658 end;
  B5912:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Global(33)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    if v2=0 then begin D.Step(5932); goto B5932 end else begin D.Step(5920); goto B5920 end;
  B5920:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5932;
    D.Enter(100,D.Frame^);
    Exit;
  B5932:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(5936); goto B5936 end;
  B5936:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(5954); goto B5954 end else begin D.Step(5943); goto B5943 end;
  B5943:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5952;
    D.Invoke(D.Target(5),1);
    Exit;
  B5952:
    begin D.Step(5936); goto B5936 end;
  B5954:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 5958;
    D.Enter(16,D.Frame^);
    Exit;
  B5958:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B5961, B6003;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      5961: goto B5961;
      6003: goto B6003;
    else D.Trap('invalid continuation') end;
  B5961:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Pool()+11;
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Reserve(5);
    v7 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v6)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 6003;
    D.Enter(106,D.Frame^);
    Exit;
  B6003:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B6006, B6034;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6006: goto B6006;
      6034: goto B6034;
    else D.Trap('invalid continuation') end;
  B6006:
    D.SaveValues();
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6034;
    D.Enter(106,D.Frame^);
    Exit;
  B6034:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B6037, B6046, B6050, B6051, B6103, B6235, B6239, B6243, B6244, B6256, B6260, B6264, B6265, B6301, B6319, B6321, B6323, B6327, B6328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53: LongInt;
  begin
    case PC of
      6037: goto B6037;
      6046: goto B6046;
      6050: goto B6050;
      6051: goto B6051;
      6103: goto B6103;
      6235: goto B6235;
      6239: goto B6239;
      6243: goto B6243;
      6244: goto B6244;
      6256: goto B6256;
      6260: goto B6260;
      6264: goto B6264;
      6265: goto B6265;
      6301: goto B6301;
      6319: goto B6319;
      6321: goto B6321;
      6323: goto B6323;
      6327: goto B6327;
      6328: goto B6328;
    else D.Trap('invalid continuation') end;
  B6037:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(51);
    PC := 6046;
    D.Enter(69,D.Frame^);
    Exit;
  B6046:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6051); goto B6051 end else begin D.Step(6050); goto B6050 end;
  B6050:
    D.ReturnFrame();
    Exit;
  B6051:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Global(22)];
    D.ForwardWords(v3,v4,10);
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v6)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Check(Int64(v8)+16);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v13)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v15)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v17)+46)] := 0;
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v18)+47)] := 0;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Check(Int64(v19)+16);
    D.ResultWord(v20);
    PC := 6103;
    D.Enter(95,D.Frame^);
    Exit;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (10));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v13) + (5));
    v15 := LongInt(Int64(v14) + (1));
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    D.Words[D.Check(Int64(v14)+0)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v17)+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v19)+9)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v21)+7)] := 2147483520;
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v22)+49)] := v23;
    v24 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v24)+50)] := 1;
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Check(Int64(v25)+34);
    D.Words[D.Check(D.Frame^+11)] := v26;
    D.Words[D.Check(Int64(v26)+2)] := 0;
    v27 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v27)+3)] := 0;
    v28 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v28)+0)] := 0;
    v29 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v29)+1)] := 0;
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := D.Check(Int64(v30)+26);
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := D.Check(Int64(v32)+34);
    D.ForwardWords(v31,v33,4);
    v34 := D.Words[D.Check(D.Frame^+9)];
    v35 := D.Check(Int64(v34)+42);
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := D.Check(Int64(v36)+34);
    D.ForwardWords(v35,v37,4);
    v38 := D.Words[D.Check(D.Frame^+9)];
    v39 := D.Check(Int64(v38)+38);
    v40 := D.Words[D.Check(D.Frame^+9)];
    v41 := D.Check(Int64(v40)+34);
    D.ForwardWords(v39,v41,4);
    v42 := D.Words[D.Check(D.Frame^+9)];
    v43 := D.Check(Int64(v42)+22);
    v44 := D.Words[D.Check(D.Frame^+9)];
    v45 := D.Check(Int64(v44)+34);
    D.ForwardWords(v43,v45,4);
    v46 := D.Words[D.Check(D.Frame^+9)];
    v47 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v46)+0)] := v47;
    v48 := D.Words[D.Check(D.Frame^+9)];
    v49 := LongInt(Int64(v48) + (1));
    v50 := D.Words[D.Check(D.Frame^+7)];
    v51 := D.Words[D.Check(D.Frame^+6)];
    v52 := D.Words[D.Check(D.Frame^+5)];
    v53 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v49);
    D.ResultWord(v50);
    D.ResultWord(v51);
    D.ResultWord(v52);
    D.ResultWord(v53);
    PC := 6235;
    D.Enter(71,D.Frame^);
    Exit;
  B6235:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6244); goto B6244 end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 6243;
    D.Enter(29,D.Frame^);
    Exit;
  B6243:
    D.ReturnFrame();
    Exit;
  B6244:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 6256;
    D.Enter(15,D.Frame^);
    Exit;
  B6256:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6265); goto B6265 end else begin D.Step(6260); goto B6260 end;
  B6260:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 6264;
    D.Enter(29,D.Frame^);
    Exit;
  B6264:
    D.ReturnFrame();
    Exit;
  B6265:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (1));
    D.ForwardWords(v2,v5,4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (4));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (4));
    v14 := LongInt(Int64(v9) - (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+1)];
    if v17=0 then D.Trap('division by zero');
    v18 := KronosDivide(v14,v17,kdDiv);
    D.Words[D.Check(Int64(v6)+48)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+48)];
    v21 := Ord(v20 < 2);
    if v21<>0 then begin D.ResultWord(1); begin D.Step(6319); goto B6319 end end else begin D.Step(6301); goto B6301 end;
  B6301:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v8,v11,kdDiv);
    v13 := Ord(v12 < 2);
    D.ResultWord(v13);
    begin D.Step(6319); goto B6319 end;
  B6319:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6328); goto B6328 end else begin D.Step(6321); goto B6321 end;
  B6321:
    PC := 6323;
    D.Enter(65,D.Frame^);
    Exit;
  B6323:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 6327;
    D.Enter(29,D.Frame^);
    Exit;
  B6327:
    D.ReturnFrame();
    Exit;
  B6328:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (12));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := 3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B6342, B6351, B6358, B6360, B6361, B6372, B6383;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6342: goto B6342;
      6351: goto B6351;
      6358: goto B6358;
      6360: goto B6360;
      6361: goto B6361;
      6372: goto B6372;
      6383: goto B6383;
    else D.Trap('invalid continuation') end;
  B6342:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6358); goto B6358 end end else begin D.Step(6351); goto B6351 end;
  B6351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(30)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(6358); goto B6358 end;
  B6358:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6361); goto B6361 end else begin D.Step(6360); goto B6360 end;
  B6360:
    D.ReturnFrame();
    Exit;
  B6361:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v5);
    PC := 6372;
    D.Enter(16,D.Frame^);
    Exit;
  B6372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(51);
    PC := 6383;
    D.Invoke(D.Target(9),5);
    Exit;
  B6383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B6388, B6398, B6406, B6412, B6415, B6418, B6433, B6436, B6471, B6476;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      6388: goto B6388;
      6398: goto B6398;
      6406: goto B6406;
      6412: goto B6412;
      6415: goto B6415;
      6418: goto B6418;
      6433: goto B6433;
      6436: goto B6436;
      6471: goto B6471;
      6476: goto B6476;
    else D.Trap('invalid continuation') end;
  B6388:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(6412); goto B6412 end end else begin D.Step(6398); goto B6398 end;
  B6398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(6412); goto B6412 end end else begin D.Step(6406); goto B6406 end;
  B6406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6412); goto B6412 end;
  B6412:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6418); goto B6418 end else begin D.Step(6415); goto B6415 end;
  B6415:
    D.Trap('TRAP 72');
    Exit;
  B6418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+48)];
    v8 := Ord(v5 <= v7);
    if v8=0 then begin D.Step(6436); goto B6436 end else begin D.Step(6433); goto B6433 end;
  B6433:
    D.Trap('TRAP 72');
    Exit;
  B6436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+38);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    D.Words[D.Check(Int64(v6)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v14)],2);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (2));
    Dec(D.Words[D.Check(v16)],4);
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := Ord(v18 < v19);
    if v20=0 then begin D.Step(6476); goto B6476 end else begin D.Step(6471); goto B6471 end;
  B6471:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(6476); goto B6476 end;
  B6476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+41)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (4));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+41)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+48)];
    v22 := LongInt(Int64(v19) - (v21));
    if v22=0 then D.Trap('division by zero');
    v23 := KronosDivide(v18,v22,kdDiv);
    v24 := LongInt(Int64(v15) - (v23));
    D.Words[D.Check(Int64(v7)+1)] := v24;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B6509, B6537, B6553, B6568, B6584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6509: goto B6509;
      6537: goto B6537;
      6553: goto B6553;
      6568: goto B6568;
      6584: goto B6584;
    else D.Trap('invalid continuation') end;
  B6509:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 9+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (4));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(11)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := v10 xor (v11);
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v16);
    PC := 6537;
    D.Enter(76,D.Frame^);
    Exit;
  B6537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 6553;
    D.Enter(76,D.Frame^);
    Exit;
  B6553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v2 xor (v3);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 6568;
    D.Enter(76,D.Frame^);
    Exit;
  B6568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 6584;
    D.Enter(76,D.Frame^);
    Exit;
  B6584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B6585, B6603, B6611, B6617, B6620, B6623, B6638, B6639, B6648, B6660, B6667, B6674, B6685, B6696, B6700, B6711, B6713, B6736, B6749, B6760, B6768, B6772, B6793, B6795, B6822, B6835, B6846, B6854;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      6585: goto B6585;
      6603: goto B6603;
      6611: goto B6611;
      6617: goto B6617;
      6620: goto B6620;
      6623: goto B6623;
      6638: goto B6638;
      6639: goto B6639;
      6648: goto B6648;
      6660: goto B6660;
      6667: goto B6667;
      6674: goto B6674;
      6685: goto B6685;
      6696: goto B6696;
      6700: goto B6700;
      6711: goto B6711;
      6713: goto B6713;
      6736: goto B6736;
      6749: goto B6749;
      6760: goto B6760;
      6768: goto B6768;
      6772: goto B6772;
      6793: goto B6793;
      6795: goto B6795;
      6822: goto B6822;
      6835: goto B6835;
      6846: goto B6846;
      6854: goto B6854;
    else D.Trap('invalid continuation') end;
  B6585:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.ResultWord(0); begin D.Step(6617); goto B6617 end end else begin D.Step(6603); goto B6603 end;
  B6603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(6617); goto B6617 end end else begin D.Step(6611); goto B6611 end;
  B6611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(6617); goto B6617 end;
  B6617:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6623); goto B6623 end else begin D.Step(6620); goto B6620 end;
  B6620:
    D.Trap('TRAP 72');
    Exit;
  B6623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(6639); goto B6639 end else begin D.Step(6638); goto B6638 end;
  B6638:
    D.ReturnFrame();
    Exit;
  B6639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6648;
    D.Enter(109,D.Frame^);
    Exit;
  B6648:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(6685); goto B6685 end else begin D.Step(6660); goto B6660 end;
  B6660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6667;
    D.Enter(109,D.Frame^);
    Exit;
  B6667:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(6685); goto B6685 end else begin D.Step(6674); goto B6674 end;
  B6674:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Global(10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6685;
    D.Enter(110,D.Frame^);
    Exit;
  B6685:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Global(10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6696;
    D.Enter(110,D.Frame^);
    Exit;
  B6696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6711); goto B6711 end end else begin D.Step(6700); goto B6700 end;
  B6700:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2=0);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+46)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v7=0);
    v9 := Ord(v3 <> v8);
    D.ResultWord(v9);
    begin D.Step(6711); goto B6711 end;
  B6711:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6768); goto B6768 end else begin D.Step(6713); goto B6713 end;
  B6713:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(Int64(v6)+34);
    D.ForwardWords(v5,v7,4);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := Ord(v11 > 0);
    if v12=0 then begin D.Step(6749); goto B6749 end else begin D.Step(6736); goto B6736 end;
  B6736:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(6760); goto B6760 end;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6760); goto B6760 end;
  B6760:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6768;
    D.Enter(79,D.Frame^);
    Exit;
  B6768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6793); goto B6793 end end else begin D.Step(6772); goto B6772 end;
  B6772:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <> v6);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+48)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 <> v15);
    v17 := Ord(v7 <> v16);
    D.ResultWord(v17);
    begin D.Step(6793); goto B6793 end;
  B6793:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6854); goto B6854 end else begin D.Step(6795); goto B6795 end;
  B6795:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(Int64(v6)+42);
    D.ForwardWords(v5,v7,4);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+48)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 < v15);
    if v16=0 then begin D.Step(6835); goto B6835 end else begin D.Step(6822); goto B6822 end;
  B6822:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(6846); goto B6846 end;
  B6835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6846); goto B6846 end;
  B6846:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6854;
    D.Enter(79,D.Frame^);
    Exit;
  B6854:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B6855;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6855: goto B6855;
    else D.Trap('invalid continuation') end;
  B6855:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v4) - (v10));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B6874, B6934, B6954, B6970, B6985, B7001;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      6874: goto B6874;
      6934: goto B6934;
      6954: goto B6954;
      6970: goto B6970;
      6985: goto B6985;
      7001: goto B7001;
    else D.Trap('invalid continuation') end;
  B6874:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (12));
    D.ForwardWords(v5,v7,10);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 2;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (4));
    D.Words[D.Check(D.Frame^+9)] := v12;
    Dec(D.Words[D.Check(v12)],2);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v13) + (2));
    Inc(D.Words[D.Check(v14)],4);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v15)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+17)];
    D.ResultWord(v20);
    D.ResultWord(v22);
    D.SaveValues();
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+47)];
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+46)];
    v28 := LongInt(Int64(v25) - (v27));
    D.ResultWord(v23);
    D.ResultWord(v28);
    PC := 6934;
    D.Enter(112,D.Frame^);
    Exit;
  B6934:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+1)] := v5;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(11)];
    v9 := D.Words[D.Global(12)];
    v10 := v8 xor (v9);
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v11);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.ResultWord(0);
    PC := 6954;
    D.Enter(76,D.Frame^);
    Exit;
  B6954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 6970;
    D.Enter(76,D.Frame^);
    Exit;
  B6970:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(10)];
    v4 := v2 xor (v3);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 6985;
    D.Enter(76,D.Frame^);
    Exit;
  B6985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 7001;
    D.Enter(76,D.Frame^);
    Exit;
  B7001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B7002, B7016, B7066, B7104, B7108, B7161, B7163, B7167, B7168, B7192, B7197, B7227, B7263, B7271, B7287, B7296, B7307, B7311, B7315, B7332, B7374, B7385, B7388, B7395, B7399, B7408, B7426, B7433;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      7002: goto B7002;
      7016: goto B7016;
      7066: goto B7066;
      7104: goto B7104;
      7108: goto B7108;
      7161: goto B7161;
      7163: goto B7163;
      7167: goto B7167;
      7168: goto B7168;
      7192: goto B7192;
      7197: goto B7197;
      7227: goto B7227;
      7263: goto B7263;
      7271: goto B7271;
      7287: goto B7287;
      7296: goto B7296;
      7307: goto B7307;
      7311: goto B7311;
      7315: goto B7315;
      7332: goto B7332;
      7374: goto B7374;
      7385: goto B7385;
      7388: goto B7388;
      7395: goto B7395;
      7399: goto B7399;
      7408: goto B7408;
      7426: goto B7426;
      7433: goto B7433;
    else D.Trap('invalid continuation') end;
  B7002:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(7168); goto B7168 end else begin D.Step(7016); goto B7016 end;
  B7016:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+34);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+26);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+34);
    D.ForwardWords(v7,v9,4);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+42);
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(Int64(v12)+34);
    D.ForwardWords(v11,v13,4);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Check(Int64(v14)+38);
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Check(Int64(v16)+34);
    D.ForwardWords(v15,v17,4);
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(Int64(v18)+11)];
    v20 := LongInt(Int64(v19) + (1));
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+48)];
    v23 := Ord(v20 <= v22);
    if v23=0 then begin D.Step(7108); goto B7108 end else begin D.Step(7066); goto B7066 end;
  B7066:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+22);
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+30);
    D.Words[D.Check(Int64(v2)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+26);
    v12 := D.Pool()+12;
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(2);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v13)+0)] := v15;
    D.RestoreValues(v13);
    D.ResultWord(0);
    PC := 7104;
    D.Enter(103,D.Frame^);
    Exit;
  B7104:
    D.Release(4);
    begin D.Step(7163); goto B7163 end;
  B7108:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(6);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+22);
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+30);
    D.Words[D.Check(Int64(v2)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+26);
    D.Words[D.Check(Int64(v2)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(Int64(v12)+34);
    D.Words[D.Check(Int64(v2)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Check(Int64(v14)+38);
    D.Words[D.Check(Int64(v2)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Check(Int64(v16)+42);
    v18 := D.Pool()+13;
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(2);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    D.Words[D.Check(Int64(v19)+0)] := v21;
    D.RestoreValues(v19);
    D.ResultWord(0);
    PC := 7161;
    D.Enter(104,D.Frame^);
    Exit;
  B7161:
    D.Release(7);
    begin D.Step(7163); goto B7163 end;
  B7163:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7168); goto B7168 end else begin D.Step(7167); goto B7167 end;
  B7167:
    D.ReturnFrame();
    Exit;
  B7168:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(Int64(v3)+22);
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(Int64(v5)+16);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v7,v10,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(7197); goto B7197 end else begin D.Step(7192); goto B7192 end;
  B7192:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(7197); goto B7197 end;
  B7197:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,1 and 31);
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := SarLongInt(v12,1 and 31);
    Inc(D.Words[D.Check(v11)],v13);
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v15)],v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=0 then begin D.Step(7271); goto B7271 end else begin D.Step(7227); goto B7227 end;
  B7227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+38);
    D.ForwardWords(v9,v11,4);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v12);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 7263;
    D.Enter(77,D.Frame^);
    Exit;
  B7263:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(Int64(v3)+16);
    D.ForwardWords(v2,v4,4);
    begin D.Step(7271); goto B7271 end;
  B7271:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := Ord(v6 > v9);
    if v10=0 then begin D.Step(7296); goto B7296 end else begin D.Step(7287); goto B7287 end;
  B7287:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+46)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(7296); goto B7296 end;
  B7296:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7385); goto B7385 end else begin D.Step(7307); goto B7307 end;
  B7307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7311;
    D.Enter(112,D.Frame^);
    Exit;
  B7311:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(7332); goto B7332 end else begin D.Step(7315); goto B7315 end;
  B7315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v11);
    PC := 7332;
    D.Enter(77,D.Frame^);
    Exit;
  B7332:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (12));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Pool()+14;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) + (10));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+46)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Check(v11);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := LongInt(Int64(v15) + (v15));
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v20;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 7374;
    D.Enter(83,D.Frame^);
    Exit;
  B7374:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7307); goto B7307 end else begin D.Step(7385); goto B7385 end;
  B7385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7388); goto B7388 end;
  B7388:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+48)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7395); goto B7395 end;
  B7395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7399;
    D.Enter(112,D.Frame^);
    Exit;
  B7399:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 7408;
    D.Enter(112,D.Frame^);
    Exit;
  B7408:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    PC := 7426;
    D.Enter(77,D.Frame^);
    Exit;
  B7426:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+12)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7433;
    D.Enter(111,D.Frame^);
    Exit;
  B7433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B7434, B7446, B7453, B7455, B7457, B7458, B7463, B7469, B7471, B7473, B7474, B7491, B7492, B7520, B7530, B7539, B7552, B7554, B7555, B7566, B7600, B7644;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      7434: goto B7434;
      7446: goto B7446;
      7453: goto B7453;
      7455: goto B7455;
      7457: goto B7457;
      7458: goto B7458;
      7463: goto B7463;
      7469: goto B7469;
      7471: goto B7471;
      7473: goto B7473;
      7474: goto B7474;
      7491: goto B7491;
      7492: goto B7492;
      7520: goto B7520;
      7530: goto B7530;
      7539: goto B7539;
      7552: goto B7552;
      7554: goto B7554;
      7555: goto B7555;
      7566: goto B7566;
      7600: goto B7600;
      7644: goto B7644;
    else D.Trap('invalid continuation') end;
  B7434:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7453); goto B7453 end end else begin D.Step(7446); goto B7446 end;
  B7446:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7453); goto B7453 end;
  B7453:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7458); goto B7458 end else begin D.Step(7455); goto B7455 end;
  B7455:
    PC := 7457;
    D.Enter(66,D.Frame^);
    Exit;
  B7457:
    D.ReturnFrame();
    Exit;
  B7458:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7469); goto B7469 end end else begin D.Step(7463); goto B7463 end;
  B7463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(7469); goto B7469 end;
  B7469:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7474); goto B7474 end else begin D.Step(7471); goto B7471 end;
  B7471:
    PC := 7473;
    D.Enter(65,D.Frame^);
    Exit;
  B7473:
    D.ReturnFrame();
    Exit;
  B7474:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(7492); goto B7492 end else begin D.Step(7491); goto B7491 end;
  B7491:
    D.ReturnFrame();
    Exit;
  B7492:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v10);
    D.Words[D.Check(Int64(v1)+1)] := v9;
    v11 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 7520;
    D.Invoke(D.Target(16),4);
    Exit;
  B7520:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7552); goto B7552 end end else begin D.Step(7530); goto B7530 end;
  B7530:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7552); goto B7552 end end else begin D.Step(7539); goto B7539 end;
  B7539:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(7552); goto B7552 end;
  B7552:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7555); goto B7555 end else begin D.Step(7554); goto B7554 end;
  B7554:
    D.ReturnFrame();
    Exit;
  B7555:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := LongInt(Int64(v2) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 7566;
    D.Enter(112,D.Frame^);
    Exit;
  B7566:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (12));
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^-1)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := LongInt(Int64(v16) + (v17));
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 7600;
    D.Enter(77,D.Frame^);
    Exit;
  B7600:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (12));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Pool()+15;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Int64(v12) + (v12));
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v17;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 7644;
    D.Enter(83,D.Frame^);
    Exit;
  B7644:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B7647, B7659, B7665, B7667, B7669, B7670, B7692, B7696, B7701, B7705, B7713, B7718, B7731, B7738, B7740, B7752, B7764, B7775, B7782, B7786, B7793, B7807;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7647: goto B7647;
      7659: goto B7659;
      7665: goto B7665;
      7667: goto B7667;
      7669: goto B7669;
      7670: goto B7670;
      7692: goto B7692;
      7696: goto B7696;
      7701: goto B7701;
      7705: goto B7705;
      7713: goto B7713;
      7718: goto B7718;
      7731: goto B7731;
      7738: goto B7738;
      7740: goto B7740;
      7752: goto B7752;
      7764: goto B7764;
      7775: goto B7775;
      7782: goto B7782;
      7786: goto B7786;
      7793: goto B7793;
      7807: goto B7807;
    else D.Trap('invalid continuation') end;
  B7647:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 1+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7665); goto B7665 end end else begin D.Step(7659); goto B7659 end;
  B7659:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7665); goto B7665 end;
  B7665:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7670); goto B7670 end else begin D.Step(7667); goto B7667 end;
  B7667:
    PC := 7669;
    D.Enter(66,D.Frame^);
    Exit;
  B7669:
    D.ReturnFrame();
    Exit;
  B7670:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (10));
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v7,v8,2);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(7696); goto B7696 end else begin D.Step(7692); goto B7692 end;
  B7692:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+46)] := v2;
    begin D.Step(7696); goto B7696 end;
  B7696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7705); goto B7705 end else begin D.Step(7701); goto B7701 end;
  B7701:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    begin D.Step(7705); goto B7705 end;
  B7705:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7718); goto B7718 end else begin D.Step(7713); goto B7713 end;
  B7713:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+47)] := v3;
    begin D.Step(7718); goto B7718 end;
  B7718:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+47)];
    v8 := Ord(v5 <= v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(7738); goto B7738 end end else begin D.Step(7731); goto B7731 end;
  B7731:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7738); goto B7738 end;
  B7738:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7752); goto B7752 end else begin D.Step(7740); goto B7740 end;
  B7740:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(Int64(v1)+46)] := v6;
    begin D.Step(7752); goto B7752 end;
  B7752:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(7775); goto B7775 end else begin D.Step(7764); goto B7764 end;
  B7764:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+46)] := v7;
    begin D.Step(7775); goto B7775 end;
  B7775:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(7786); goto B7786 end else begin D.Step(7782); goto B7782 end;
  B7782:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+46)] := 0;
    begin D.Step(7786); goto B7786 end;
  B7786:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7807); goto B7807 end else begin D.Step(7793); goto B7793 end;
  B7793:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := Ord(v2 <= v4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    v9 := Ord(v6 <= v8);
    v10 := Ord(v5 = v9);
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 7807;
    D.Enter(114,D.Frame^);
    Exit;
  B7807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B7808, B7817, B7823, B7825, B7827, B7828, B7836, B7840, B7842, B7844, B7845, B7852, B7863, B7868, B7877;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7808: goto B7808;
      7817: goto B7817;
      7823: goto B7823;
      7825: goto B7825;
      7827: goto B7827;
      7828: goto B7828;
      7836: goto B7836;
      7840: goto B7840;
      7842: goto B7842;
      7844: goto B7844;
      7845: goto B7845;
      7852: goto B7852;
      7863: goto B7863;
      7868: goto B7868;
      7877: goto B7877;
    else D.Trap('invalid continuation') end;
  B7808:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7823); goto B7823 end end else begin D.Step(7817); goto B7817 end;
  B7817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7823); goto B7823 end;
  B7823:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7828); goto B7828 end else begin D.Step(7825); goto B7825 end;
  B7825:
    PC := 7827;
    D.Enter(66,D.Frame^);
    Exit;
  B7827:
    D.ReturnFrame();
    Exit;
  B7828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7840); goto B7840 end end else begin D.Step(7836); goto B7836 end;
  B7836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(7840); goto B7840 end;
  B7840:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7845); goto B7845 end else begin D.Step(7842); goto B7842 end;
  B7842:
    PC := 7844;
    D.Enter(65,D.Frame^);
    Exit;
  B7844:
    D.ReturnFrame();
    Exit;
  B7845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(7868); goto B7868 end else begin D.Step(7852); goto B7852 end;
  B7852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(7868); goto B7868 end else begin D.Step(7863); goto B7863 end;
  B7863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    D.ReturnFrame();
    Exit;
  B7868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := -(1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7877;
    D.Enter(30,D.Frame^);
    Exit;
  B7877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B7878, B7887, B7893, B7895, B7897, B7898;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7878: goto B7878;
      7887: goto B7887;
      7893: goto B7893;
      7895: goto B7895;
      7897: goto B7897;
      7898: goto B7898;
    else D.Trap('invalid continuation') end;
  B7878:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7893); goto B7893 end end else begin D.Step(7887); goto B7887 end;
  B7887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7893); goto B7893 end;
  B7893:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7898); goto B7898 end else begin D.Step(7895); goto B7895 end;
  B7895:
    PC := 7897;
    D.Enter(66,D.Frame^);
    Exit;
  B7897:
    D.ReturnFrame();
    Exit;
  B7898:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    D.ForwardWords(v1,v3,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B7908, B7914, B7920, B7922, B7924, B7925, B7933, B7939, B7944, B7948, B7949, B7953;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7908: goto B7908;
      7914: goto B7914;
      7920: goto B7920;
      7922: goto B7922;
      7924: goto B7924;
      7925: goto B7925;
      7933: goto B7933;
      7939: goto B7939;
      7944: goto B7944;
      7948: goto B7948;
      7949: goto B7949;
      7953: goto B7953;
    else D.Trap('invalid continuation') end;
  B7908:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7920); goto B7920 end end else begin D.Step(7914); goto B7914 end;
  B7914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7920); goto B7920 end;
  B7920:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7925); goto B7925 end else begin D.Step(7922); goto B7922 end;
  B7922:
    PC := 7924;
    D.Enter(66,D.Frame^);
    Exit;
  B7924:
    D.ReturnFrame();
    Exit;
  B7925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7939); goto B7939 end else begin D.Step(7933); goto B7933 end;
  B7933:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B7939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7944;
    D.Enter(17,D.Frame^);
    Exit;
  B7944:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7949); goto B7949 end else begin D.Step(7948); goto B7948 end;
  B7948:
    D.ReturnFrame();
    Exit;
  B7949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7953;
    D.Enter(114,D.Frame^);
    Exit;
  B7953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B7954, B7960, B7966, B7968, B7970, B7971, B7978, B7984, B7989;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7954: goto B7954;
      7960: goto B7960;
      7966: goto B7966;
      7968: goto B7968;
      7970: goto B7970;
      7971: goto B7971;
      7978: goto B7978;
      7984: goto B7984;
      7989: goto B7989;
    else D.Trap('invalid continuation') end;
  B7954:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7966); goto B7966 end end else begin D.Step(7960); goto B7960 end;
  B7960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7966); goto B7966 end;
  B7966:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7971); goto B7971 end else begin D.Step(7968); goto B7968 end;
  B7968:
    PC := 7970;
    D.Enter(66,D.Frame^);
    Exit;
  B7970:
    D.ReturnFrame();
    Exit;
  B7971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(7984); goto B7984 end else begin D.Step(7978); goto B7978 end;
  B7978:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B7984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7989;
    D.Enter(18,D.Frame^);
    Exit;
  B7989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B7990, B8000;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7990: goto B7990;
      8000: goto B8000;
    else D.Trap('invalid continuation') end;
  B7990:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Global(16)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8000;
    D.Enter(9,D.Frame^);
    Exit;
  B8000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B8001, B8017, B8023, B8028, B8030, B8031, B8034, B8041, B8058, B8067, B8070, B8084, B8090, B8117, B8142, B8146, B8157, B8168, B8171, B8186, B8191, B8218, B8243, B8245, B8252, B8259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8001: goto B8001;
      8017: goto B8017;
      8023: goto B8023;
      8028: goto B8028;
      8030: goto B8030;
      8031: goto B8031;
      8034: goto B8034;
      8041: goto B8041;
      8058: goto B8058;
      8067: goto B8067;
      8070: goto B8070;
      8084: goto B8084;
      8090: goto B8090;
      8117: goto B8117;
      8142: goto B8142;
      8146: goto B8146;
      8157: goto B8157;
      8168: goto B8168;
      8171: goto B8171;
      8186: goto B8186;
      8191: goto B8191;
      8218: goto B8218;
      8243: goto B8243;
      8245: goto B8245;
      8252: goto B8252;
      8259: goto B8259;
    else D.Trap('invalid continuation') end;
  B8001:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 < 0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(8028); goto B8028 end end else begin D.Step(8017); goto B8017 end;
  B8017:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8028); goto B8028 end end else begin D.Step(8023); goto B8023 end;
  B8023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+47)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(8028); goto B8028 end;
  B8028:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8031); goto B8031 end else begin D.Step(8030); goto B8030 end;
  B8030:
    D.ReturnFrame();
    Exit;
  B8031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8041); goto B8041 end else begin D.Step(8034); goto B8034 end;
  B8034:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8041;
    D.Enter(113,D.Frame^);
    Exit;
  B8041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+46)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(8146); goto B8146 end else begin D.Step(8058); goto B8058 end;
  B8058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(8070); goto B8070 end else begin D.Step(8067); goto B8067 end;
  B8067:
    D.Trap('TRAP 72');
    Exit;
  B8070:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 8084;
    D.Enter(86,D.Frame^);
    Exit;
  B8084:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8090;
    D.Enter(111,D.Frame^);
    Exit;
  B8090:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+46);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (12));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ResultWord(v4);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+46)];
    v12 := LongInt(Int64(v9) - (v11));
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 8117;
    D.Enter(112,D.Frame^);
    Exit;
  B8117:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Pool()+16;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (10));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v15;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 8142;
    D.Enter(83,D.Frame^);
    Exit;
  B8142:
    D.Release(4);
    begin D.Step(8245); goto B8245 end;
  B8146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(8245); goto B8245 end else begin D.Step(8157); goto B8157 end;
  B8157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 <> v6);
    if v7=0 then begin D.Step(8171); goto B8171 end else begin D.Step(8168); goto B8168 end;
  B8168:
    D.Trap('TRAP 72');
    Exit;
  B8171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := -(v7);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 8186;
    D.Enter(86,D.Frame^);
    Exit;
  B8186:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8191;
    D.Enter(111,D.Frame^);
    Exit;
  B8191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+46);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (12));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ResultWord(v4);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+46)];
    v12 := LongInt(Int64(v9) - (v11));
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 8218;
    D.Enter(112,D.Frame^);
    Exit;
  B8218:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Pool()+17;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (10));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v15;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 8243;
    D.Enter(83,D.Frame^);
    Exit;
  B8243:
    D.Release(4);
    begin D.Step(8245); goto B8245 end;
  B8245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(8259); goto B8259 end else begin D.Step(8252); goto B8252 end;
  B8252:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8259;
    D.Enter(113,D.Frame^);
    Exit;
  B8259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B8260, B8276, B8287, B8292, B8293, B8300, B8310, B8317;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8260: goto B8260;
      8276: goto B8276;
      8287: goto B8287;
      8292: goto B8292;
      8293: goto B8293;
      8300: goto B8300;
      8310: goto B8310;
      8317: goto B8317;
    else D.Trap('invalid continuation') end;
  B8260:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v4 >= v7);
    if v8=0 then begin D.Step(8293); goto B8293 end else begin D.Step(8276); goto B8276 end;
  B8276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 <= v6);
    if v7=0 then begin D.Step(8293); goto B8293 end else begin D.Step(8287); goto B8287 end;
  B8287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8292;
    D.Enter(116,v2);
    Exit;
  B8292:
    D.ReturnFrame();
    Exit;
  B8293:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8300;
    D.Enter(113,D.Frame^);
    Exit;
  B8300:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8310;
    D.Enter(30,D.Frame^);
    Exit;
  B8310:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8317;
    D.Enter(113,D.Frame^);
    Exit;
  B8317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B8318, B8342, B8350, B8380, B8389, B8400, B8405, B8415, B8427, B8438, B8444, B8445, B8448, B8475, B8491, B8496, B8504, B8508;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8318: goto B8318;
      8342: goto B8342;
      8350: goto B8350;
      8380: goto B8380;
      8389: goto B8389;
      8400: goto B8400;
      8405: goto B8405;
      8415: goto B8415;
      8427: goto B8427;
      8438: goto B8438;
      8444: goto B8444;
      8445: goto B8445;
      8448: goto B8448;
      8475: goto B8475;
      8491: goto B8491;
      8496: goto B8496;
      8504: goto B8504;
      8508: goto B8508;
    else D.Trap('invalid continuation') end;
  B8318:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+47)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    D.ResultWord(0);
    PC := 8342;
    D.Invoke(D.Target(17),5);
    Exit;
  B8342:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8350;
    D.Enter(113,D.Frame^);
    Exit;
  B8350:
    D.Words[D.Check(D.Frame^+7)] := 200;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (2));
    Inc(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (3));
    Inc(D.Words[D.Check(v9)],4);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8380;
    D.Enter(98,D.Frame^);
    Exit;
  B8380:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8448); goto B8448 end else begin D.Step(8389); goto B8389 end;
  B8389:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v4 < v7);
    if v8=0 then begin D.Step(8448); goto B8448 end else begin D.Step(8400); goto B8400 end;
  B8400:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(8448); goto B8448 end else begin D.Step(8405); goto B8405 end;
  B8405:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 8415;
    D.Enter(116,v6);
    Exit;
  B8415:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := LongInt(Int64(v6) + (11));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 8427;
    D.Enter(96,D.Frame^);
    Exit;
  B8427:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := v5 and (1);
    D.ResultWord(v2);
    if v6=0 then begin D.ResultWord(0); begin D.Step(8445); goto B8445 end end else begin D.Step(8438); goto B8438 end;
  B8438:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 8444;
    D.Enter(115,v3);
    Exit;
  B8444:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(8445); goto B8445 end;
  B8445:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+8)] := v1;
    begin D.Step(8380); goto B8380 end;
  B8448:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (2));
    Inc(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (3));
    Inc(D.Words[D.Check(v9)],4);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8475;
    D.Enter(98,D.Frame^);
    Exit;
  B8475:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+47)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(8496); goto B8496 end else begin D.Step(8491); goto B8491 end;
  B8491:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+47)] := v3;
    begin D.Step(8496); goto B8496 end;
  B8496:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8504;
    D.Enter(113,D.Frame^);
    Exit;
  B8504:
    D.ResultWord(1);
    PC := 8508;
    D.Invoke(D.Target(17),5);
    Exit;
  B8508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B8509, B8529, B8565, B8576, B8604, B8616, B8626, B8641, B8647, B8654, B8685, B8689, B8700, B8708, B8717, B8728, B8733, B8746, B8754, B8758, B8760, B8782, B8789, B8820, B8824, B8835, B8843, B8848, B8857, B8862, B8873, B8875, B8880, B8885, B8892, B8900, B8912, B8920, B8930, B8934;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      8509: goto B8509;
      8529: goto B8529;
      8565: goto B8565;
      8576: goto B8576;
      8604: goto B8604;
      8616: goto B8616;
      8626: goto B8626;
      8641: goto B8641;
      8647: goto B8647;
      8654: goto B8654;
      8685: goto B8685;
      8689: goto B8689;
      8700: goto B8700;
      8708: goto B8708;
      8717: goto B8717;
      8728: goto B8728;
      8733: goto B8733;
      8746: goto B8746;
      8754: goto B8754;
      8758: goto B8758;
      8760: goto B8760;
      8782: goto B8782;
      8789: goto B8789;
      8820: goto B8820;
      8824: goto B8824;
      8835: goto B8835;
      8843: goto B8843;
      8848: goto B8848;
      8857: goto B8857;
      8862: goto B8862;
      8873: goto B8873;
      8875: goto B8875;
      8880: goto B8880;
      8885: goto B8885;
      8892: goto B8892;
      8900: goto B8900;
      8912: goto B8912;
      8920: goto B8920;
      8930: goto B8930;
      8934: goto B8934;
    else D.Trap('invalid continuation') end;
  B8509:
    D.Reserve(12);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.ResultWord(0);
    PC := 8529;
    D.Invoke(D.Target(17),5);
    Exit;
  B8529:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v9) + (12));
    D.ForwardWords(v8,v10,10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := 2;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(v16)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 8565;
    D.Enter(109,D.Frame^);
    Exit;
  B8565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Global(10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8576;
    D.Enter(110,D.Frame^);
    Exit;
  B8576:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Check(Int64(v2)+38);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+41)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (4));
    D.Words[D.Check(Int64(v4)+3)] := v10;
    v11 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(16)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := Ord(v13 < v15);
    if v16=0 then begin D.Step(8616); goto B8616 end else begin D.Step(8604); goto B8604 end;
  B8604:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Global(16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(8647); goto B8647 end;
  B8616:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(8641); goto B8641 end else begin D.Step(8626); goto B8626 end;
  B8626:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Global(16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    begin D.Step(8647); goto B8647 end;
  B8641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (4));
    D.Words[D.Global(16)] := v3;
    begin D.Step(8647); goto B8647 end;
  B8647:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8654;
    D.Enter(94,D.Frame^);
    Exit;
  B8654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(16)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := LongInt(Int64(v10) - (v14));
    v16 := LongInt(Int64(v7) * (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v16,v19,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v20;
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(8689); goto B8689 end else begin D.Step(8685); goto B8685 end;
  B8685:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(8708); goto B8708 end;
  B8689:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(8708); goto B8708 end else begin D.Step(8700); goto B8700 end;
  B8700:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(8708); goto B8708 end;
  B8708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8717;
    D.Enter(109,D.Frame^);
    Exit;
  B8717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8728;
    D.Enter(110,D.Frame^);
    Exit;
  B8728:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(8733); goto B8733 end;
  B8733:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := LongInt(Int64(v5) + (11));
    D.ResultWord(20);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 8746;
    D.Enter(96,D.Frame^);
    Exit;
  B8746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8758); goto B8758 end end else begin D.Step(8754); goto B8754 end;
  B8754:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(8758); goto B8758 end;
  B8758:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8733); goto B8733 end else begin D.Step(8760); goto B8760 end;
  B8760:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Global(16)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v5)],v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+11)];
    v12 := v11 and (1);
    v13 := Ord(v12=0);
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(8875); goto B8875 end else begin D.Step(8782); goto B8782 end;
  B8782:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8789;
    D.Enter(94,D.Frame^);
    Exit;
  B8789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(16)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := LongInt(Int64(v10) - (v14));
    v16 := LongInt(Int64(v7) * (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v16,v19,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v20;
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(8824); goto B8824 end else begin D.Step(8820); goto B8820 end;
  B8820:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(8843); goto B8843 end;
  B8824:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8835); goto B8835 end;
  B8835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(8843); goto B8843 end;
  B8843:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8728); goto B8728 end else begin D.Step(8848); goto B8848 end;
  B8848:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8857;
    D.Enter(109,D.Frame^);
    Exit;
  B8857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8862;
    D.Enter(110,D.Frame^);
    Exit;
  B8862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8873;
    D.Enter(110,D.Frame^);
    Exit;
  B8873:
    begin D.Step(8728); goto B8728 end;
  B8875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8880;
    D.Enter(110,D.Frame^);
    Exit;
  B8880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8885;
    D.Enter(110,D.Frame^);
    Exit;
  B8885:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(8920); goto B8920 end else begin D.Step(8892); goto B8892 end;
  B8892:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8900;
    D.Enter(113,D.Frame^);
    Exit;
  B8900:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8912;
    D.Enter(30,D.Frame^);
    Exit;
  B8912:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8920;
    D.Enter(113,D.Frame^);
    Exit;
  B8920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8930;
    D.Invoke(D.Target(17),4);
    Exit;
  B8930:
    D.ResultWord(1);
    PC := 8934;
    D.Invoke(D.Target(17),5);
    Exit;
  B8934:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B8935, B8947, B8949, B8956, B8963, B8965, B8971, B8973, B8985, B8993, B8995, B9001, B9003, B9011, B9013, B9015, B9021, B9023, B9029, B9035, B9037, B9039, B9045, B9047, B9061, B9065, B9067, B9074, B9081, B9083, B9090, B9095, B9097, B9104, B9112;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8935: goto B8935;
      8947: goto B8947;
      8949: goto B8949;
      8956: goto B8956;
      8963: goto B8963;
      8965: goto B8965;
      8971: goto B8971;
      8973: goto B8973;
      8985: goto B8985;
      8993: goto B8993;
      8995: goto B8995;
      9001: goto B9001;
      9003: goto B9003;
      9011: goto B9011;
      9013: goto B9013;
      9015: goto B9015;
      9021: goto B9021;
      9023: goto B9023;
      9029: goto B9029;
      9035: goto B9035;
      9037: goto B9037;
      9039: goto B9039;
      9045: goto B9045;
      9047: goto B9047;
      9061: goto B9061;
      9065: goto B9065;
      9067: goto B9067;
      9074: goto B9074;
      9081: goto B9081;
      9083: goto B9083;
      9090: goto B9090;
      9095: goto B9095;
      9097: goto B9097;
      9104: goto B9104;
      9112: goto B9112;
    else D.Trap('invalid continuation') end;
  B8935:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(Int64(v2)+34);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 8947;
    D.Enter(115,v4);
    Exit;
  B8947:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8965); goto B8965 end else begin D.Step(8949); goto B8949 end;
  B8949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8965); goto B8965 end else begin D.Step(8956); goto B8956 end;
  B8956:
    v1 := -(1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+34);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8963;
    D.Enter(119,D.Frame^);
    Exit;
  B8963:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+42);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8971;
    D.Enter(115,v3);
    Exit;
  B8971:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8995); goto B8995 end else begin D.Step(8973); goto B8973 end;
  B8973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(8995); goto B8995 end else begin D.Step(8985); goto B8985 end;
  B8985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8993;
    D.Enter(119,D.Frame^);
    Exit;
  B8993:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+38);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9001;
    D.Enter(115,v3);
    Exit;
  B9001:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9015); goto B9015 end else begin D.Step(9003); goto B9003 end;
  B9003:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(9015); goto B9015 end else begin D.Step(9011); goto B9011 end;
  B9011:
    PC := 9013;
    D.Enter(120,D.Frame^);
    Exit;
  B9013:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9021;
    D.Enter(115,v3);
    Exit;
  B9021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9029); goto B9029 end else begin D.Step(9023); goto B9023 end;
  B9023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9035;
    D.Enter(115,v3);
    Exit;
  B9035:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9039); goto B9039 end else begin D.Step(9037); goto B9037 end;
  B9037:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9047); goto B9047 end else begin D.Step(9045); goto B9045 end;
  B9045:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+49)];
    v6 := v5 and (4);
    D.ResultWord(v4);
    if v6=0 then begin D.ResultWord(0); begin D.Step(9065); goto B9065 end end else begin D.Step(9061); goto B9061 end;
  B9061:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(9065); goto B9065 end;
  B9065:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9112); goto B9112 end end else begin D.Step(9067); goto B9067 end;
  B9067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := v2 and (8);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9081); goto B9081 end end else begin D.Step(9074); goto B9074 end;
  B9074:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(9081); goto B9081 end;
  B9081:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9112); goto B9112 end end else begin D.Step(9083); goto B9083 end;
  B9083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := v2 and (2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9095); goto B9095 end end else begin D.Step(9090); goto B9090 end;
  B9090:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(9095); goto B9095 end;
  B9095:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9112); goto B9112 end end else begin D.Step(9097); goto B9097 end;
  B9097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := v2 and (1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9112); goto B9112 end end else begin D.Step(9104); goto B9104 end;
  B9104:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(9112); goto B9112 end;
  B9112:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+50)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+50)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B9118, B9131, B9135, B9137, B9142, B9151, B9153, B9154, B9163, B9164, B9183, B9185, B9190, B9203, B9213, B9214, B9219, B9234, B9244, B9245, B9253, B9262, B9273, B9278, B9288, B9293, B9298, B9310, B9320, B9329, B9337, B9350, B9362, B9371, B9379, B9387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9118: goto B9118;
      9131: goto B9131;
      9135: goto B9135;
      9137: goto B9137;
      9142: goto B9142;
      9151: goto B9151;
      9153: goto B9153;
      9154: goto B9154;
      9163: goto B9163;
      9164: goto B9164;
      9183: goto B9183;
      9185: goto B9185;
      9190: goto B9190;
      9203: goto B9203;
      9213: goto B9213;
      9214: goto B9214;
      9219: goto B9219;
      9234: goto B9234;
      9244: goto B9244;
      9245: goto B9245;
      9253: goto B9253;
      9262: goto B9262;
      9273: goto B9273;
      9278: goto B9278;
      9288: goto B9288;
      9293: goto B9293;
      9298: goto B9298;
      9310: goto B9310;
      9320: goto B9320;
      9329: goto B9329;
      9337: goto B9337;
      9350: goto B9350;
      9362: goto B9362;
      9371: goto B9371;
      9379: goto B9379;
      9387: goto B9387;
    else D.Trap('invalid continuation') end;
  B9118:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.ResultWord(0); begin D.Step(9135); goto B9135 end end else begin D.Step(9131); goto B9131 end;
  B9131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(9135); goto B9135 end;
  B9135:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9151); goto B9151 end end else begin D.Step(9137); goto B9137 end;
  B9137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9154); goto B9154 end else begin D.Step(9142); goto B9142 end;
  B9142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord(v2 = v6);
    D.ResultWord(v7);
    begin D.Step(9151); goto B9151 end;
  B9151:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9154); goto B9154 end else begin D.Step(9153); goto B9153 end;
  B9153:
    D.ReturnFrame();
    Exit;
  B9154:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(9164); goto B9164 end else begin D.Step(9163); goto B9163 end;
  B9163:
    D.ReturnFrame();
    Exit;
  B9164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+48)];
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := Ord(v8 <= 0);
    if v9=0 then begin D.Step(9185); goto B9185 end else begin D.Step(9183); goto B9183 end;
  B9183:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(9185); goto B9185 end;
  B9185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9214); goto B9214 end else begin D.Step(9190); goto B9190 end;
  B9190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v4 >= v7);
    if v8=0 then begin D.Step(9214); goto B9214 end else begin D.Step(9203); goto B9203 end;
  B9203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 9213;
    D.Enter(116,v6);
    Exit;
  B9213:
    D.ReturnFrame();
    Exit;
  B9214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9245); goto B9245 end else begin D.Step(9219); goto B9219 end;
  B9219:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := Ord(v4 <= v9);
    if v10=0 then begin D.Step(9245); goto B9245 end else begin D.Step(9234); goto B9234 end;
  B9234:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 9244;
    D.Enter(116,v6);
    Exit;
  B9244:
    D.ReturnFrame();
    Exit;
  B9245:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9253;
    D.Enter(113,D.Frame^);
    Exit;
  B9253:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(9293); goto B9293 end else begin D.Step(9262); goto B9262 end;
  B9262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v4 < v7);
    if v8=0 then begin D.Step(9293); goto B9293 end else begin D.Step(9273); goto B9273 end;
  B9273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9293); goto B9293 end else begin D.Step(9278); goto B9278 end;
  B9278:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 9288;
    D.Enter(116,v6);
    Exit;
  B9288:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(9253); goto B9253 end;
  B9293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(9310); goto B9310 end else begin D.Step(9298); goto B9298 end;
  B9298:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v1)+47)] := v6;
    begin D.Step(9320); goto B9320 end;
  B9310:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v1)+47)] := v6;
    begin D.Step(9320); goto B9320 end;
  B9320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(9337); goto B9337 end else begin D.Step(9329); goto B9329 end;
  B9329:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    begin D.Step(9362); goto B9362 end;
  B9337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(9362); goto B9362 end else begin D.Step(9350); goto B9350 end;
  B9350:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+47)] := v6;
    begin D.Step(9362); goto B9362 end;
  B9362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(9379); goto B9379 end else begin D.Step(9371); goto B9371 end;
  B9371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+47)] := v5;
    begin D.Step(9379); goto B9379 end;
  B9379:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9387;
    D.Enter(113,D.Frame^);
    Exit;
  B9387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B9388, B9398, B9415, B9417, B9421, B9423, B9436, B9438, B9442, B9444, B9453, B9456, B9458, B9464, B9470, B9484, B9493, B9495, B9503, B9517, B9526, B9528, B9542, B9556, B9560, B9562, B9567, B9569, B9575, B9580, B9582, B9586, B9588, B9600, B9608, B9610, B9617, B9619, B9620, B9626, B9628, B9643, B9654;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9388: goto B9388;
      9398: goto B9398;
      9415: goto B9415;
      9417: goto B9417;
      9421: goto B9421;
      9423: goto B9423;
      9436: goto B9436;
      9438: goto B9438;
      9442: goto B9442;
      9444: goto B9444;
      9453: goto B9453;
      9456: goto B9456;
      9458: goto B9458;
      9464: goto B9464;
      9470: goto B9470;
      9484: goto B9484;
      9493: goto B9493;
      9495: goto B9495;
      9503: goto B9503;
      9517: goto B9517;
      9526: goto B9526;
      9528: goto B9528;
      9542: goto B9542;
      9556: goto B9556;
      9560: goto B9560;
      9562: goto B9562;
      9567: goto B9567;
      9569: goto B9569;
      9575: goto B9575;
      9580: goto B9580;
      9582: goto B9582;
      9586: goto B9586;
      9588: goto B9588;
      9600: goto B9600;
      9608: goto B9608;
      9610: goto B9610;
      9617: goto B9617;
      9619: goto B9619;
      9620: goto B9620;
      9626: goto B9626;
      9628: goto B9628;
      9643: goto B9643;
      9654: goto B9654;
    else D.Trap('invalid continuation') end;
  B9388:
    D.Reserve(3);
    v1 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 9398;
    D.Invoke(D.Target(17),5);
    Exit;
  B9398:
    D.Words[D.Global(33)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v2)+4)];
    v5 := D.Words[D.Global(13)];
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9415;
    D.Enter(73,D.Frame^);
    Exit;
  B9415:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9423); goto B9423 end else begin D.Step(9417); goto B9417 end;
  B9417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9421;
    D.Enter(117,v2);
    Exit;
  B9421:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v1)+6)];
    v4 := D.Words[D.Global(13)];
    v5 := v4 and not (32);
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9436;
    D.Enter(73,D.Frame^);
    Exit;
  B9436:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9444); goto B9444 end else begin D.Step(9438); goto B9438 end;
  B9438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9442;
    D.Enter(117,v2);
    Exit;
  B9442:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9444:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=122));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9453); goto B9453 end;
  B9453:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9456:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9484); goto B9484 end else begin D.Step(9470); goto B9470 end;
  B9470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 1 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B9484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 9493;
    D.Enter(116,v4);
    Exit;
  B9493:
    begin D.Step(9620); goto B9620 end;
  B9495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(9517); goto B9517 end else begin D.Step(9503); goto B9503 end;
  B9503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 2 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B9517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 9526;
    D.Enter(116,v4);
    Exit;
  B9526:
    begin D.Step(9620); goto B9620 end;
  B9528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 8 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B9542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 4 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B9556:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 9560;
    D.Enter(122,D.Frame^);
    Exit;
  B9560:
    begin D.Step(9620); goto B9620 end;
  B9562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    D.ResultWord(v2);
    PC := 9567;
    D.Enter(122,D.Frame^);
    Exit;
  B9567:
    begin D.Step(9620); goto B9620 end;
  B9569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9582); goto B9582 end else begin D.Step(9575); goto B9575 end;
  B9575:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 9580;
    D.Enter(116,v1);
    Exit;
  B9580:
    begin D.Step(9620); goto B9620 end;
  B9582:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 9586;
    D.Enter(117,v1);
    Exit;
  B9586:
    begin D.Step(9620); goto B9620 end;
  B9588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(9610); goto B9610 end else begin D.Step(9600); goto B9600 end;
  B9600:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 9608;
    D.Enter(116,v4);
    Exit;
  B9608:
    begin D.Step(9620); goto B9620 end;
  B9610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 9617;
    D.Enter(117,v4);
    Exit;
  B9617:
    begin D.Step(9620); goto B9620 end;
  B9619:
    v1 := D.Argument();
    begin D.Step(9620); goto B9620 end;
  B9620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9626;
    D.Enter(115,v3);
    Exit;
  B9626:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9654); goto B9654 end else begin D.Step(9628); goto B9628 end;
  B9628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+46)];
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 9643;
    D.Enter(112,D.Frame^);
    Exit;
  B9643:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Global(16)] := v9;
    begin D.Step(9654); goto B9654 end;
  B9654:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B9656, B9664, B9670, B9672, B9674, B9675, B9682, B9684, B9685, B9712, B9715, B9719, B9720, B9750, B9769, B9780, B9789, B9798, B9803, B9809, B9814, B9819, B9822, B9824, B9825, B9827, B9829, B9832, B9839, B9845, B9848, B9856, B9860, B9864, B9871, B9874, B9876, B9879, B9884, B9888, B9890, B9896, B9898, B9932, B9936, B9940, B9945, B9948, B9950, B9952, B9956, B9963, B9969, B9976, B9981, B9986, B9995, B9997, B10003, B10010, B10016, B10019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      9656: goto B9656;
      9664: goto B9664;
      9670: goto B9670;
      9672: goto B9672;
      9674: goto B9674;
      9675: goto B9675;
      9682: goto B9682;
      9684: goto B9684;
      9685: goto B9685;
      9712: goto B9712;
      9715: goto B9715;
      9719: goto B9719;
      9720: goto B9720;
      9750: goto B9750;
      9769: goto B9769;
      9780: goto B9780;
      9789: goto B9789;
      9798: goto B9798;
      9803: goto B9803;
      9809: goto B9809;
      9814: goto B9814;
      9819: goto B9819;
      9822: goto B9822;
      9824: goto B9824;
      9825: goto B9825;
      9827: goto B9827;
      9829: goto B9829;
      9832: goto B9832;
      9839: goto B9839;
      9845: goto B9845;
      9848: goto B9848;
      9856: goto B9856;
      9860: goto B9860;
      9864: goto B9864;
      9871: goto B9871;
      9874: goto B9874;
      9876: goto B9876;
      9879: goto B9879;
      9884: goto B9884;
      9888: goto B9888;
      9890: goto B9890;
      9896: goto B9896;
      9898: goto B9898;
      9932: goto B9932;
      9936: goto B9936;
      9940: goto B9940;
      9945: goto B9945;
      9948: goto B9948;
      9950: goto B9950;
      9952: goto B9952;
      9956: goto B9956;
      9963: goto B9963;
      9969: goto B9969;
      9976: goto B9976;
      9981: goto B9981;
      9986: goto B9986;
      9995: goto B9995;
      9997: goto B9997;
      10003: goto B10003;
      10010: goto B10010;
      10016: goto B10016;
      10019: goto B10019;
    else D.Trap('invalid continuation') end;
  B9656:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9670); goto B9670 end end else begin D.Step(9664); goto B9664 end;
  B9664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9670); goto B9670 end;
  B9670:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9675); goto B9675 end else begin D.Step(9672); goto B9672 end;
  B9672:
    PC := 9674;
    D.Enter(66,D.Frame^);
    Exit;
  B9674:
    D.ReturnFrame();
    Exit;
  B9675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9685); goto B9685 end else begin D.Step(9682); goto B9682 end;
  B9682:
    PC := 9684;
    D.Enter(68,D.Frame^);
    Exit;
  B9684:
    D.ReturnFrame();
    Exit;
  B9685:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(33)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Global(33)] := 0;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    if v8=0 then begin D.Step(9715); goto B9715 end else begin D.Step(9712); goto B9712 end;
  B9712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9715;
    D.Enter(33,D.Frame^);
    Exit;
  B9715:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9720); goto B9720 end else begin D.Step(9719); goto B9719 end;
  B9719:
    D.ReturnFrame();
    Exit;
  B9720:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Global(15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+17)];
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(Int64(v11)+47)];
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := D.Words[D.Check(Int64(v13)+46)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v10);
    D.ResultWord(v15);
    PC := 9750;
    D.Enter(112,D.Frame^);
    Exit;
  B9750:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Global(16)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(Int64(v11)+47)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 9769;
    D.Enter(113,D.Frame^);
    Exit;
  B9769:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Global(13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+50)] := 0;
    begin D.Step(9780); goto B9780 end;
  B9780:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    PC := 9789;
    D.Enter(89,D.Frame^);
    Exit;
  B9789:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9798;
    D.Enter(96,D.Frame^);
    Exit;
  B9798:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9825); goto B9825 end end else begin D.Step(9803); goto B9803 end;
  B9803:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9825); goto B9825 end end else begin D.Step(9809); goto B9809 end;
  B9809:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9825); goto B9825 end end else begin D.Step(9814); goto B9814 end;
  B9814:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9825); goto B9825 end end else begin D.Step(9819); goto B9819 end;
  B9819:
    v1 := D.Words[D.Global(13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9825); goto B9825 end end else begin D.Step(9822); goto B9822 end;
  B9822:
    PC := 9824;
    D.Enter(90,D.Frame^);
    Exit;
  B9824:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(9825); goto B9825 end;
  B9825:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9789); goto B9789 end else begin D.Step(9827); goto B9827 end;
  B9827:
    PC := 9829;
    D.Enter(90,D.Frame^);
    Exit;
  B9829:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9839); goto B9839 end else begin D.Step(9832); goto B9832 end;
  B9832:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    begin D.Step(9952); goto B9952 end;
  B9839:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9848); goto B9848 end end else begin D.Step(9845); goto B9845 end;
  B9845:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(9848); goto B9848 end;
  B9848:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(23)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(9860); goto B9860 end end else begin D.Step(9856); goto B9856 end;
  B9856:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    D.ResultWord(v3);
    begin D.Step(9860); goto B9860 end;
  B9860:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(9871); goto B9871 end else begin D.Step(9864); goto B9864 end;
  B9864:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    begin D.Step(9952); goto B9952 end;
  B9871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(9879); goto B9879 end else begin D.Step(9874); goto B9874 end;
  B9874:
    PC := 9876;
    D.Enter(118,D.Frame^);
    Exit;
  B9876:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9952); goto B9952 end else begin D.Step(9879); goto B9879 end;
  B9879:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9888); goto B9888 end end else begin D.Step(9884); goto B9884 end;
  B9884:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(9888); goto B9888 end;
  B9888:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9945); goto B9945 end else begin D.Step(9890); goto B9890 end;
  B9890:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 9896;
    D.Enter(115,D.Frame^);
    Exit;
  B9896:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9945); goto B9945 end else begin D.Step(9898); goto B9898 end;
  B9898:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(16)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v5) - (v9));
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v10,v13,kdDiv);
    v15 := LongInt(Int64(v2) + (v14));
    D.Words[D.Check(D.Frame^+15)] := v15;
    v16 := D.Words[D.Check(D.Frame^+16)];
    v17 := D.Words[D.Check(Int64(v16)+47)];
    v18 := Ord(v15 <> v17);
    if v18=0 then begin D.Step(9945); goto B9945 end else begin D.Step(9932); goto B9932 end;
  B9932:
    D.ResultWord(0);
    PC := 9936;
    D.Invoke(D.Target(17),5);
    Exit;
  B9936:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9940;
    D.Enter(116,D.Frame^);
    Exit;
  B9940:
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    PC := 9945;
    D.Invoke(D.Target(17),5);
    Exit;
  B9945:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(9780); goto B9780 end else begin D.Step(9948); goto B9948 end;
  B9948:
    PC := 9950;
    D.Enter(121,D.Frame^);
    Exit;
  B9950:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9780); goto B9780 end else begin D.Step(9952); goto B9952 end;
  B9952:
    D.ResultWord(0);
    PC := 9956;
    D.Invoke(D.Target(17),5);
    Exit;
  B9956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9963;
    D.Enter(113,D.Frame^);
    Exit;
  B9963:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+50)];
    if v2=0 then begin D.Step(9976); goto B9976 end else begin D.Step(9969); goto B9969 end;
  B9969:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+30);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9976;
    D.Enter(100,D.Frame^);
    Exit;
  B9976:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Global(33)] := 0;
    begin D.Step(9981); goto B9981 end;
  B9981:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(9997); goto B9997 end else begin D.Step(9986); goto B9986 end;
  B9986:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9995;
    D.Enter(96,D.Frame^);
    Exit;
  B9995:
    begin D.Step(9981); goto B9981 end;
  B9997:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+50)];
    if v2=0 then begin D.Step(10010); goto B10010 end else begin D.Step(10003); goto B10003 end;
  B10003:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10010;
    D.Enter(100,D.Frame^);
    Exit;
  B10010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(33)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=0 then begin D.Step(10019); goto B10019 end else begin D.Step(10016); goto B10016 end;
  B10016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10019;
    D.Enter(34,D.Frame^);
    Exit;
  B10019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B10020, B10026, B10032, B10034, B10036;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10020: goto B10020;
      10026: goto B10026;
      10032: goto B10032;
      10034: goto B10034;
      10036: goto B10036;
    else D.Trap('invalid continuation') end;
  B10020:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10032); goto B10032 end end else begin D.Step(10026); goto B10026 end;
  B10026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10032); goto B10032 end;
  B10032:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10036); goto B10036 end else begin D.Step(10034); goto B10034 end;
  B10034:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B10036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+50)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B10042, B10048, B10054, B10056, B10059;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10042: goto B10042;
      10048: goto B10048;
      10054: goto B10054;
      10056: goto B10056;
      10059: goto B10059;
    else D.Trap('invalid continuation') end;
  B10042:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10054); goto B10054 end end else begin D.Step(10048); goto B10048 end;
  B10048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10054); goto B10054 end;
  B10054:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10059); goto B10059 end else begin D.Step(10056); goto B10056 end;
  B10056:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+47)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B10064, B10071, B10078, B10080, B10082, B10083, B10092, B10099, B10101, B10103, B10104;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      10064: goto B10064;
      10071: goto B10071;
      10078: goto B10078;
      10080: goto B10080;
      10082: goto B10082;
      10083: goto B10083;
      10092: goto B10092;
      10099: goto B10099;
      10101: goto B10101;
      10103: goto B10103;
      10104: goto B10104;
    else D.Trap('invalid continuation') end;
  B10064:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10078); goto B10078 end end else begin D.Step(10071); goto B10071 end;
  B10071:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(30)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10078); goto B10078 end;
  B10078:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10083); goto B10083 end else begin D.Step(10080); goto B10080 end;
  B10080:
    PC := 10082;
    D.Enter(66,D.Frame^);
    Exit;
  B10082:
    D.ReturnFrame();
    Exit;
  B10083:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10099); goto B10099 end end else begin D.Step(10092); goto B10092 end;
  B10092:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(10099); goto B10099 end;
  B10099:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10104); goto B10104 end else begin D.Step(10101); goto B10101 end;
  B10101:
    PC := 10103;
    D.Enter(68,D.Frame^);
    Exit;
  B10103:
    D.ReturnFrame();
    Exit;
  B10104:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+34);
    D.ForwardWords(v4,v6,4);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^-3)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Check(Int64(v8)+26);
    D.ForwardWords(v7,v9,4);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^-3)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Check(Int64(v11)+42);
    D.ForwardWords(v10,v12,4);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^-3)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Check(Int64(v14)+30);
    D.ForwardWords(v13,v15,4);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^-3)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Check(Int64(v17)+38);
    D.ForwardWords(v16,v18,4);
    v19 := D.Words[D.Check(D.Frame^-1)];
    v20 := D.Words[D.Check(D.Frame^-3)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Check(Int64(v20)+16);
    D.ForwardWords(v19,v21,4);
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B10165, B10173, B10177, B10178, B10223, B10229, B10233, B10234, B10257, B10261, B10265, B10266, B10276, B10303, B10313, B10337, B10341, B10345, B10346, B10367, B10379, B10383, B10387, B10388, B10400, B10404, B10408, B10409, B10422, B10445;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      10165: goto B10165;
      10173: goto B10173;
      10177: goto B10177;
      10178: goto B10178;
      10223: goto B10223;
      10229: goto B10229;
      10233: goto B10233;
      10234: goto B10234;
      10257: goto B10257;
      10261: goto B10261;
      10265: goto B10265;
      10266: goto B10266;
      10276: goto B10276;
      10303: goto B10303;
      10313: goto B10313;
      10337: goto B10337;
      10341: goto B10341;
      10345: goto B10345;
      10346: goto B10346;
      10367: goto B10367;
      10379: goto B10379;
      10383: goto B10383;
      10387: goto B10387;
      10388: goto B10388;
      10400: goto B10400;
      10404: goto B10404;
      10408: goto B10408;
      10409: goto B10409;
      10422: goto B10422;
      10445: goto B10445;
    else D.Trap('invalid continuation') end;
  B10165:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 10173;
    D.Enter(69,D.Frame^);
    Exit;
  B10173:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10178); goto B10178 end else begin D.Step(10177); goto B10177 end;
  B10177:
    D.ReturnFrame();
    Exit;
  B10178:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Reserve(5);
    v8 := D.Words[D.Check(D.Frame^-5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v7)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v7)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v7)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 10223;
    D.Enter(28,D.Frame^);
    Exit;
  B10223:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10234); goto B10234 end else begin D.Step(10229); goto B10229 end;
  B10229:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 10233;
    D.Enter(41,D.Frame^);
    Exit;
  B10233:
    D.ReturnFrame();
    Exit;
  B10234:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := LongInt(Int64(v3) + (10));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(8);
    PC := 10257;
    D.Enter(70,D.Frame^);
    Exit;
  B10257:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10266); goto B10266 end else begin D.Step(10261); goto B10261 end;
  B10261:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 10265;
    D.Enter(41,D.Frame^);
    Exit;
  B10265:
    D.ReturnFrame();
    Exit;
  B10266:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(10303); goto B10303 end else begin D.Step(10276); goto B10276 end;
  B10276:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(10276); goto B10276 end else begin D.Step(10303); goto B10303 end;
  B10303:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(10367); goto B10367 end else begin D.Step(10313); goto B10313 end;
  B10313:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+18)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v11,v14,kdDiv);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(1);
    PC := 10337;
    D.Enter(70,D.Frame^);
    Exit;
  B10337:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10346); goto B10346 end else begin D.Step(10341); goto B10341 end;
  B10341:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 10345;
    D.Enter(41,D.Frame^);
    Exit;
  B10345:
    D.ReturnFrame();
    Exit;
  B10346:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(0);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(10313); goto B10313 end else begin D.Step(10367); goto B10367 end;
  B10367:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 10379;
    D.Enter(70,D.Frame^);
    Exit;
  B10379:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10388); goto B10388 end else begin D.Step(10383); goto B10383 end;
  B10383:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 10387;
    D.Enter(41,D.Frame^);
    Exit;
  B10387:
    D.ReturnFrame();
    Exit;
  B10388:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 10400;
    D.Enter(70,D.Frame^);
    Exit;
  B10400:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10409); goto B10409 end else begin D.Step(10404); goto B10404 end;
  B10404:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 10408;
    D.Enter(41,D.Frame^);
    Exit;
  B10408:
    D.ReturnFrame();
    Exit;
  B10409:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(10445); goto B10445 end else begin D.Step(10422); goto B10422 end;
  B10422:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    D.Bytes[D.ByteIndex(v10,v8)] := Byte(0);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(10422); goto B10422 end else begin D.Step(10445); goto B10445 end;
  B10445:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B10446, B10455, B10462, B10464, B10465, B10477, B10493, B10508, B10517, B10527, B10537, B10547, B10554, B10564;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      10446: goto B10446;
      10455: goto B10455;
      10462: goto B10462;
      10464: goto B10464;
      10465: goto B10465;
      10477: goto B10477;
      10493: goto B10493;
      10508: goto B10508;
      10517: goto B10517;
      10527: goto B10527;
      10537: goto B10537;
      10547: goto B10547;
      10554: goto B10554;
      10564: goto B10564;
    else D.Trap('invalid continuation') end;
  B10446:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10462); goto B10462 end end else begin D.Step(10455); goto B10455 end;
  B10455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(29)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(10462); goto B10462 end;
  B10462:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10465); goto B10465 end else begin D.Step(10464); goto B10464 end;
  B10464:
    D.ReturnFrame();
    Exit;
  B10465:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(10547); goto B10547 end else begin D.Step(10477); goto B10477 end;
  B10477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(10517); goto B10517 end else begin D.Step(10493); goto B10493 end;
  B10493:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (10));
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
    PC := 10508;
    D.Enter(70,D.Frame^);
    Exit;
  B10508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10493); goto B10493 end else begin D.Step(10517); goto B10517 end;
  B10517:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 10527;
    D.Enter(70,D.Frame^);
    Exit;
  B10527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10537;
    D.Enter(70,D.Frame^);
    Exit;
  B10537:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10547;
    D.Enter(70,D.Frame^);
    Exit;
  B10547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 10554;
    D.Enter(29,D.Frame^);
    Exit;
  B10554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 10564;
    D.Invoke(D.Target(9),5);
    Exit;
  B10564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B10569, B10576, B10583, B10585, B10587, B10588, B10600;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10569: goto B10569;
      10576: goto B10576;
      10583: goto B10583;
      10585: goto B10585;
      10587: goto B10587;
      10588: goto B10588;
      10600: goto B10600;
    else D.Trap('invalid continuation') end;
  B10569:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10583); goto B10583 end end else begin D.Step(10576); goto B10576 end;
  B10576:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10583); goto B10583 end;
  B10583:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10588); goto B10588 end else begin D.Step(10585); goto B10585 end;
  B10585:
    PC := 10587;
    D.Enter(66,D.Frame^);
    Exit;
  B10587:
    D.ReturnFrame();
    Exit;
  B10588:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 10600;
    D.Enter(31,D.Frame^);
    Exit;
  B10600:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B10603, B10609, B10615, B10617, B10619, B10620, B10630, B10635, B10637, B10639, B10640, B10657;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      10603: goto B10603;
      10609: goto B10609;
      10615: goto B10615;
      10617: goto B10617;
      10619: goto B10619;
      10620: goto B10620;
      10630: goto B10630;
      10635: goto B10635;
      10637: goto B10637;
      10639: goto B10639;
      10640: goto B10640;
      10657: goto B10657;
    else D.Trap('invalid continuation') end;
  B10603:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10615); goto B10615 end end else begin D.Step(10609); goto B10609 end;
  B10609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10615); goto B10615 end;
  B10615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10620); goto B10620 end else begin D.Step(10617); goto B10617 end;
  B10617:
    PC := 10619;
    D.Enter(66,D.Frame^);
    Exit;
  B10619:
    D.ReturnFrame();
    Exit;
  B10620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10635); goto B10635 end end else begin D.Step(10630); goto B10630 end;
  B10630:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+48)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(10635); goto B10635 end;
  B10635:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10640); goto B10640 end else begin D.Step(10637); goto B10637 end;
  B10637:
    PC := 10639;
    D.Enter(65,D.Frame^);
    Exit;
  B10639:
    D.ReturnFrame();
    Exit;
  B10640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(v5) + (v5));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 10657;
    D.Invoke(D.Target(16),3);
    Exit;
  B10657:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B10660, B10666, B10672, B10674, B10676, B10677, B10687, B10692, B10694, B10696, B10697, B10709, B10719, B10731, B10733;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10660: goto B10660;
      10666: goto B10666;
      10672: goto B10672;
      10674: goto B10674;
      10676: goto B10676;
      10677: goto B10677;
      10687: goto B10687;
      10692: goto B10692;
      10694: goto B10694;
      10696: goto B10696;
      10697: goto B10697;
      10709: goto B10709;
      10719: goto B10719;
      10731: goto B10731;
      10733: goto B10733;
    else D.Trap('invalid continuation') end;
  B10660:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10672); goto B10672 end end else begin D.Step(10666); goto B10666 end;
  B10666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10672); goto B10672 end;
  B10672:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10677); goto B10677 end else begin D.Step(10674); goto B10674 end;
  B10674:
    PC := 10676;
    D.Enter(66,D.Frame^);
    Exit;
  B10676:
    D.ReturnFrame();
    Exit;
  B10677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10692); goto B10692 end end else begin D.Step(10687); goto B10687 end;
  B10687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+48)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(10692); goto B10692 end;
  B10692:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10697); goto B10697 end else begin D.Step(10694); goto B10694 end;
  B10694:
    PC := 10696;
    D.Enter(65,D.Frame^);
    Exit;
  B10696:
    D.ReturnFrame();
    Exit;
  B10697:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(v6);
    D.Words[D.Global(2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=0 then begin D.Step(10733); goto B10733 end else begin D.Step(10709); goto B10709 end;
  B10709:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.ResultWord(v5);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 10719;
    D.Invoke(D.Target(4),2);
    Exit;
  B10719:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    D.ResultWord(v9);
    D.ResultWord(v7);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    PC := 10731;
    D.Invoke(D.Target(4),3);
    Exit;
  B10731:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(10733); goto B10733 end;
  B10733:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B10734, B10740, B10746, B10748, B10750, B10751, B10756;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10734: goto B10734;
      10740: goto B10740;
      10746: goto B10746;
      10748: goto B10748;
      10750: goto B10750;
      10751: goto B10751;
      10756: goto B10756;
    else D.Trap('invalid continuation') end;
  B10734:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10746); goto B10746 end end else begin D.Step(10740); goto B10740 end;
  B10740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10746); goto B10746 end;
  B10746:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10751); goto B10751 end else begin D.Step(10748); goto B10748 end;
  B10748:
    PC := 10750;
    D.Enter(66,D.Frame^);
    Exit;
  B10750:
    D.ReturnFrame();
    Exit;
  B10751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10756;
    D.Enter(33,D.Frame^);
    Exit;
  B10756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B10757, B10763, B10769, B10771, B10773, B10774, B10779;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10757: goto B10757;
      10763: goto B10763;
      10769: goto B10769;
      10771: goto B10771;
      10773: goto B10773;
      10774: goto B10774;
      10779: goto B10779;
    else D.Trap('invalid continuation') end;
  B10757:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10769); goto B10769 end end else begin D.Step(10763); goto B10763 end;
  B10763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10769); goto B10769 end;
  B10769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10774); goto B10774 end else begin D.Step(10771); goto B10771 end;
  B10771:
    PC := 10773;
    D.Enter(66,D.Frame^);
    Exit;
  B10773:
    D.ReturnFrame();
    Exit;
  B10774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10779;
    D.Enter(34,D.Frame^);
    Exit;
  B10779:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B10780, B10786, B10792, B10794, B10796, B10797, B10802;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10780: goto B10780;
      10786: goto B10786;
      10792: goto B10792;
      10794: goto B10794;
      10796: goto B10796;
      10797: goto B10797;
      10802: goto B10802;
    else D.Trap('invalid continuation') end;
  B10780:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10792); goto B10792 end end else begin D.Step(10786); goto B10786 end;
  B10786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10792); goto B10792 end;
  B10792:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10797); goto B10797 end else begin D.Step(10794); goto B10794 end;
  B10794:
    PC := 10796;
    D.Enter(66,D.Frame^);
    Exit;
  B10796:
    D.ReturnFrame();
    Exit;
  B10797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10802;
    D.Enter(35,D.Frame^);
    Exit;
  B10802:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B10803, B10809, B10815, B10817, B10819, B10824;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10803: goto B10803;
      10809: goto B10809;
      10815: goto B10815;
      10817: goto B10817;
      10819: goto B10819;
      10824: goto B10824;
    else D.Trap('invalid continuation') end;
  B10803:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10815); goto B10815 end end else begin D.Step(10809); goto B10809 end;
  B10809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10815); goto B10815 end;
  B10815:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10819); goto B10819 end else begin D.Step(10817); goto B10817 end;
  B10817:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B10819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10824;
    D.Enter(36,D.Frame^);
    Exit;
  B10824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B10825, B10834, B10840, B10842, B10844, B10845, B10851;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10825: goto B10825;
      10834: goto B10834;
      10840: goto B10840;
      10842: goto B10842;
      10844: goto B10844;
      10845: goto B10845;
      10851: goto B10851;
    else D.Trap('invalid continuation') end;
  B10825:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10840); goto B10840 end end else begin D.Step(10834); goto B10834 end;
  B10834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10840); goto B10840 end;
  B10840:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10845); goto B10845 end else begin D.Step(10842); goto B10842 end;
  B10842:
    PC := 10844;
    D.Enter(66,D.Frame^);
    Exit;
  B10844:
    D.ReturnFrame();
    Exit;
  B10845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10851;
    D.Enter(37,D.Frame^);
    Exit;
  B10851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B10852, B10858, B10864, B10866, B10868, B10871, B10876;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10852: goto B10852;
      10858: goto B10858;
      10864: goto B10864;
      10866: goto B10866;
      10868: goto B10868;
      10871: goto B10871;
      10876: goto B10876;
    else D.Trap('invalid continuation') end;
  B10852:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10864); goto B10864 end end else begin D.Step(10858); goto B10858 end;
  B10858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10864); goto B10864 end;
  B10864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10871); goto B10871 end else begin D.Step(10866); goto B10866 end;
  B10866:
    PC := 10868;
    D.Enter(66,D.Frame^);
    Exit;
  B10868:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10876;
    D.Enter(38,D.Frame^);
    Exit;
  B10876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B10877, B10883, B10889, B10891, B10893, B10894, B10906, B10913, B10915, B10917, B10918;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      10877: goto B10877;
      10883: goto B10883;
      10889: goto B10889;
      10891: goto B10891;
      10893: goto B10893;
      10894: goto B10894;
      10906: goto B10906;
      10913: goto B10913;
      10915: goto B10915;
      10917: goto B10917;
      10918: goto B10918;
    else D.Trap('invalid continuation') end;
  B10877:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10889); goto B10889 end end else begin D.Step(10883); goto B10883 end;
  B10883:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10889); goto B10889 end;
  B10889:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10894); goto B10894 end else begin D.Step(10891); goto B10891 end;
  B10891:
    PC := 10893;
    D.Enter(66,D.Frame^);
    Exit;
  B10893:
    D.ReturnFrame();
    Exit;
  B10894:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+24)];
    v4 := Ord(v3 <= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10913); goto B10913 end end else begin D.Step(10906); goto B10906 end;
  B10906:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+25)];
    v4 := Ord(v3 <= 0);
    D.ResultWord(v4);
    begin D.Step(10913); goto B10913 end;
  B10913:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10918); goto B10918 end else begin D.Step(10915); goto B10915 end;
  B10915:
    PC := 10917;
    D.Enter(68,D.Frame^);
    Exit;
  B10917:
    D.ReturnFrame();
    Exit;
  B10918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+22);
    D.ForwardWords(v1,v4,4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Check(Int64(v7)+16);
    D.ForwardWords(v5,v8,4);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Check(Int64(v11)+26);
    D.ForwardWords(v9,v12,4);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Check(Int64(v15)+30);
    D.ForwardWords(v13,v16,4);
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B10953, B10994;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      10953: goto B10953;
      10994: goto B10994;
    else D.Trap('invalid continuation') end;
  B10953:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.ExternalWord(D.Target(3),9);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(Int64(v6)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := SarLongInt(v17,2 and 31);
    v19 := LongInt(Int64(v15) + (v18));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 10994;
    D.Enter(14,D.Frame^);
    Exit;
  B10994:
    D.Release(2);
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B11001, B11014, B11016, B11021, B11029, B11031, B11041, B11044, B11046, B11051, B11060, B11062, B11067, B11076, B11078, B11084, B11093, B11095;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11001: goto B11001;
      11014: goto B11014;
      11016: goto B11016;
      11021: goto B11021;
      11029: goto B11029;
      11031: goto B11031;
      11041: goto B11041;
      11044: goto B11044;
      11046: goto B11046;
      11051: goto B11051;
      11060: goto B11060;
      11062: goto B11062;
      11067: goto B11067;
      11076: goto B11076;
      11078: goto B11078;
      11084: goto B11084;
      11093: goto B11093;
      11095: goto B11095;
    else D.Trap('invalid continuation') end;
  B11001:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+141;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(11016); goto B11016 end else begin D.Step(11014); goto B11014 end;
  B11014:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B11016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(11031); goto B11031 end else begin D.Step(11021); goto B11021 end;
  B11021:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (1);
    if v4=0 then begin D.Step(11031); goto B11031 end else begin D.Step(11029); goto B11029 end;
  B11029:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B11031:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 11041;
    D.Invoke(D.Target(11),3);
    Exit;
  B11041:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11046); goto B11046 end else begin D.Step(11044); goto B11044 end;
  B11044:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(11062); goto B11062 end else begin D.Step(11051); goto B11051 end;
  B11051:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (4);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11062); goto B11062 end else begin D.Step(11060); goto B11060 end;
  B11060:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(11078); goto B11078 end else begin D.Step(11067); goto B11067 end;
  B11067:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (8);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11078); goto B11078 end else begin D.Step(11076); goto B11076 end;
  B11076:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11095); goto B11095 end else begin D.Step(11084); goto B11084 end;
  B11084:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11095); goto B11095 end else begin D.Step(11093); goto B11093 end;
  B11093:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11095:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B11097, B11117, B11123, B11133, B11134, B11140, B11143, B11158, B11168, B11193, B11199, B11205, B11215, B11216, B11225, B11235, B11237, B11243, B11245, B11250, B11256, B11266, B11267, B11272, B11278, B11288, B11289, B11304, B11308, B11309, B11321, B11348, B11360, B11364, B11365, B11377, B11393, B11405, B11421, B11425, B11426, B11435, B11441, B11447, B11457, B11458, B11472, B11503, B11513, B11515, B11521, B11523, B11529, B11563, B11568, B11574, B11584, B11585, B11590, B11596, B11606, B11607, B11614, B11656, B11661, B11663, B11669, B11684, B11689, B11695, B11698, B11708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      11097: goto B11097;
      11117: goto B11117;
      11123: goto B11123;
      11133: goto B11133;
      11134: goto B11134;
      11140: goto B11140;
      11143: goto B11143;
      11158: goto B11158;
      11168: goto B11168;
      11193: goto B11193;
      11199: goto B11199;
      11205: goto B11205;
      11215: goto B11215;
      11216: goto B11216;
      11225: goto B11225;
      11235: goto B11235;
      11237: goto B11237;
      11243: goto B11243;
      11245: goto B11245;
      11250: goto B11250;
      11256: goto B11256;
      11266: goto B11266;
      11267: goto B11267;
      11272: goto B11272;
      11278: goto B11278;
      11288: goto B11288;
      11289: goto B11289;
      11304: goto B11304;
      11308: goto B11308;
      11309: goto B11309;
      11321: goto B11321;
      11348: goto B11348;
      11360: goto B11360;
      11364: goto B11364;
      11365: goto B11365;
      11377: goto B11377;
      11393: goto B11393;
      11405: goto B11405;
      11421: goto B11421;
      11425: goto B11425;
      11426: goto B11426;
      11435: goto B11435;
      11441: goto B11441;
      11447: goto B11447;
      11457: goto B11457;
      11458: goto B11458;
      11472: goto B11472;
      11503: goto B11503;
      11513: goto B11513;
      11515: goto B11515;
      11521: goto B11521;
      11523: goto B11523;
      11529: goto B11529;
      11563: goto B11563;
      11568: goto B11568;
      11574: goto B11574;
      11584: goto B11584;
      11585: goto B11585;
      11590: goto B11590;
      11596: goto B11596;
      11606: goto B11606;
      11607: goto B11607;
      11614: goto B11614;
      11656: goto B11656;
      11661: goto B11661;
      11663: goto B11663;
      11669: goto B11669;
      11684: goto B11684;
      11689: goto B11689;
      11695: goto B11695;
      11698: goto B11698;
      11708: goto B11708;
    else D.Trap('invalid continuation') end;
  B11097:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(v6);
    PC := 11117;
    D.Invoke(D.Target(3),24);
    Exit;
  B11117:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11134); goto B11134 end else begin D.Step(11123); goto B11123 end;
  B11123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+142;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11133;
    D.Enter(123,D.Frame^);
    Exit;
  B11133:
    D.ReturnFrame();
    Exit;
  B11134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(11143); goto B11143 end else begin D.Step(11140); goto B11140 end;
  B11140:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B11143:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+146;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(11193); goto B11193 end else begin D.Step(11158); goto B11158 end;
  B11158:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(11193); goto B11193 end else begin D.Step(11168); goto B11168 end;
  B11168:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Int64(v12) + (4));
    v14 := SarLongInt(v13,2 and 31);
    D.ForwardWords(v1,v11,v14);
    begin D.Step(11193); goto B11193 end;
  B11193:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 11199;
    D.Invoke(D.Target(3),64);
    Exit;
  B11199:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11216); goto B11216 end else begin D.Step(11205); goto B11205 end;
  B11205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+147;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11215;
    D.Enter(123,D.Frame^);
    Exit;
  B11215:
    D.ReturnFrame();
    Exit;
  B11216:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := 1 and (v2);
    v4 := Ord(v3 <> 0);
    v5 := LongInt(Int64(0) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(11225); goto B11225 end;
  B11225:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 11235;
    D.Invoke(D.Target(3),65);
    Exit;
  B11235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11250); goto B11250 end else begin D.Step(11237); goto B11237 end;
  B11237:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 11243;
    D.Enter(125,D.Frame^);
    Exit;
  B11243:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11225); goto B11225 end else begin D.Step(11245); goto B11245 end;
  B11245:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(11225); goto B11225 end;
  B11250:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11267); goto B11267 end else begin D.Step(11256); goto B11256 end;
  B11256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+151;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11266;
    D.Enter(123,D.Frame^);
    Exit;
  B11266:
    D.ReturnFrame();
    Exit;
  B11267:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 11272;
    D.Invoke(D.Target(3),67);
    Exit;
  B11272:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11289); goto B11289 end else begin D.Step(11278); goto B11278 end;
  B11278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+155;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11288;
    D.Enter(123,D.Frame^);
    Exit;
  B11288:
    D.ReturnFrame();
    Exit;
  B11289:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 11304;
    D.Enter(70,D.Frame^);
    Exit;
  B11304:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11309); goto B11309 end else begin D.Step(11308); goto B11308 end;
  B11308:
    D.ReturnFrame();
    Exit;
  B11309:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(11348); goto B11348 end else begin D.Step(11321); goto B11321 end;
  B11321:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(11321); goto B11321 end else begin D.Step(11348); goto B11348 end;
  B11348:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 11360;
    D.Enter(70,D.Frame^);
    Exit;
  B11360:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11365); goto B11365 end else begin D.Step(11364); goto B11364 end;
  B11364:
    D.ReturnFrame();
    Exit;
  B11365:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(11393); goto B11393 end else begin D.Step(11377); goto B11377 end;
  B11377:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(11377); goto B11377 end else begin D.Step(11393); goto B11393 end;
  B11393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(11435); goto B11435 end else begin D.Step(11405); goto B11405 end;
  B11405:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(32);
    D.ResultWord(1);
    PC := 11421;
    D.Enter(70,D.Frame^);
    Exit;
  B11421:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11426); goto B11426 end else begin D.Step(11425); goto B11425 end;
  B11425:
    D.ReturnFrame();
    Exit;
  B11426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11405); goto B11405 end else begin D.Step(11435); goto B11435 end;
  B11435:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 11441;
    D.Invoke(D.Target(3),64);
    Exit;
  B11441:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11458); goto B11458 end else begin D.Step(11447); goto B11447 end;
  B11447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+159;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11457;
    D.Enter(123,D.Frame^);
    Exit;
  B11457:
    D.ReturnFrame();
    Exit;
  B11458:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := 1 and (v2);
    v4 := Ord(v3 <> 0);
    v5 := LongInt(Int64(0) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(11503); goto B11503 end else begin D.Step(11472); goto B11472 end;
  B11472:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := D.Pool()+163;
    if (2<0) or (2>v8) then D.Trap('range');
    v10 := LongInt(Int64(2) + (4));
    v11 := SarLongInt(v10,2 and 31);
    D.ForwardWords(v7,v9,v11);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v12) + (8));
    v14 := D.Check(v13);
    if (0<0) or (0>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    D.Bytes[D.ByteIndex(v15,0)] := Byte(0);
    begin D.Step(11503); goto B11503 end;
  B11503:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 11513;
    D.Invoke(D.Target(3),65);
    Exit;
  B11513:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11568); goto B11568 end else begin D.Step(11515); goto B11515 end;
  B11515:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 11521;
    D.Enter(125,D.Frame^);
    Exit;
  B11521:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11503); goto B11503 end else begin D.Step(11523); goto B11523 end;
  B11523:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(11563); goto B11563 end else begin D.Step(11529); goto B11529 end;
  B11529:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (31<0) or (31>v9) then D.Trap('range');
    v11 := LongInt(Int64(31) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v10,v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := v18 and (1);
    v20 := Ord(v19 <> 0);
    D.Bytes[D.ByteIndex(v17,v15)] := Byte(v20);
    begin D.Step(11563); goto B11563 end;
  B11563:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(11503); goto B11503 end;
  B11568:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11585); goto B11585 end else begin D.Step(11574); goto B11574 end;
  B11574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+164;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11584;
    D.Enter(123,D.Frame^);
    Exit;
  B11584:
    D.ReturnFrame();
    Exit;
  B11585:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 11590;
    D.Invoke(D.Target(3),67);
    Exit;
  B11590:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11607); goto B11607 end else begin D.Step(11596); goto B11596 end;
  B11596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+168;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11606;
    D.Enter(123,D.Frame^);
    Exit;
  B11606:
    D.ReturnFrame();
    Exit;
  B11607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(11193); goto B11193 end else begin D.Step(11614); goto B11614 end;
  B11614:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Pool()+172;
    if (2<0) or (2>v9) then D.Trap('range');
    v11 := LongInt(Int64(2) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v10,v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    D.Bytes[D.ByteIndex(v17,v15)] := Byte(0);
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+5)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Pool()+173;
    D.CompareText(v20,v21,v22,v23);
    v24 := Ord(v22 = v23);
    if v24=0 then begin D.Step(11661); goto B11661 end else begin D.Step(11656); goto B11656 end;
  B11656:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(11698); goto B11698 end;
  B11661:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(11663); goto B11663 end;
  B11663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(11689); goto B11689 end else begin D.Step(11669); goto B11669 end;
  B11669:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v1,v9,v10,v11);
    v12 := Ord(v10 <> v11);
    if v12=0 then begin D.Step(11689); goto B11689 end else begin D.Step(11684); goto B11684 end;
  B11684:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(11663); goto B11663 end;
  B11689:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(11698); goto B11698 end else begin D.Step(11695); goto B11695 end;
  B11695:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(11698); goto B11698 end;
  B11698:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11708;
    D.Enter(30,D.Frame^);
    Exit;
  B11708:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B11711, B11721, B11725, B11726, B11822, B11827, B11835, B11843, B11844, B11880, B11886, B11890, B11891, B11906, B11910, B11914, B11915, B11930, B11936, B11954, B11960, B11961;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      11711: goto B11711;
      11721: goto B11721;
      11725: goto B11725;
      11726: goto B11726;
      11822: goto B11822;
      11827: goto B11827;
      11835: goto B11835;
      11843: goto B11843;
      11844: goto B11844;
      11880: goto B11880;
      11886: goto B11886;
      11890: goto B11890;
      11891: goto B11891;
      11906: goto B11906;
      11910: goto B11910;
      11914: goto B11914;
      11915: goto B11915;
      11930: goto B11930;
      11936: goto B11936;
      11954: goto B11954;
      11960: goto B11960;
      11961: goto B11961;
    else D.Trap('invalid continuation') end;
  B11711:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 11721;
    D.Enter(69,D.Frame^);
    Exit;
  B11721:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11726); goto B11726 end else begin D.Step(11725); goto B11725 end;
  B11725:
    D.ReturnFrame();
    Exit;
  B11726:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^-6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^-6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^-6)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^-6)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := LongInt(Int64(v20) + (6));
    v22 := LongInt(Int64(v21) + (1));
    v23 := -(1);
    D.Words[D.Check(Int64(v22)+0)] := v23;
    D.Words[D.Check(Int64(v21)+0)] := 2147483520;
    v24 := D.Words[D.Check(D.Frame^-6)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := LongInt(Int64(v25) + (10));
    v27 := LongInt(Int64(v26) + (1));
    v28 := -(1);
    D.Words[D.Check(Int64(v27)+0)] := v28;
    D.Words[D.Check(Int64(v26)+0)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^-6)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    v31 := LongInt(Int64(v30) + (8));
    v32 := LongInt(Int64(v31) + (1));
    v33 := -(1);
    D.Words[D.Check(Int64(v32)+0)] := v33;
    D.Words[D.Check(Int64(v31)+0)] := 2147483520;
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := D.Words[D.Check(D.Frame^-6)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v37);
    begin D.Step(11822); goto B11822 end;
  B11822:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 11827;
    D.Invoke(D.Target(11),1);
    Exit;
  B11827:
    v1 := D.ExternalWord(D.Target(11),3);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11844); goto B11844 end else begin D.Step(11835); goto B11835 end;
  B11835:
    v1 := D.ExternalWord(D.Target(11),5);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v2);
    PC := 11843;
    D.Enter(53,D.Frame^);
    Exit;
  B11843:
    D.ReturnFrame();
    Exit;
  B11844:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^-6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Pool()+174;
    v11 := -(1);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 11880;
    D.Enter(28,D.Frame^);
    Exit;
  B11880:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11891); goto B11891 end else begin D.Step(11886); goto B11886 end;
  B11886:
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    PC := 11890;
    D.Enter(53,D.Frame^);
    Exit;
  B11890:
    D.ReturnFrame();
    Exit;
  B11891:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 11906;
    D.Enter(70,D.Frame^);
    Exit;
  B11906:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11915); goto B11915 end else begin D.Step(11910); goto B11910 end;
  B11910:
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    PC := 11914;
    D.Enter(53,D.Frame^);
    Exit;
  B11914:
    D.ReturnFrame();
    Exit;
  B11915:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Pool()+175;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 11930;
    D.Invoke(D.Target(3),1);
    Exit;
  B11930:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11961); goto B11961 end else begin D.Step(11936); goto B11936 end;
  B11936:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+176;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11954;
    D.Enter(123,D.Frame^);
    Exit;
  B11954:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    PC := 11960;
    D.Enter(53,D.Frame^);
    Exit;
  B11960:
    D.ReturnFrame();
    Exit;
  B11961:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v2)+7)];
    v5 := D.Pool()+179;
    if (0<0) or (0>v4) then D.Trap('range');
    v6 := LongInt(Int64(0) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v3,v5,v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B11982, B11991, B11998, B12000, B12001, B12017, B12034, B12043, B12055, B12067, B12079, B12087, B12095, B12102, B12112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11982: goto B11982;
      11991: goto B11991;
      11998: goto B11998;
      12000: goto B12000;
      12001: goto B12001;
      12017: goto B12017;
      12034: goto B12034;
      12043: goto B12043;
      12055: goto B12055;
      12067: goto B12067;
      12079: goto B12079;
      12087: goto B12087;
      12095: goto B12095;
      12102: goto B12102;
      12112: goto B12112;
    else D.Trap('invalid continuation') end;
  B11982:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(11998); goto B11998 end end else begin D.Step(11991); goto B11991 end;
  B11991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(31)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(11998); goto B11998 end;
  B11998:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12001); goto B12001 end else begin D.Step(12000); goto B12000 end;
  B12000:
    D.ReturnFrame();
    Exit;
  B12001:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(12043); goto B12043 end else begin D.Step(12017); goto B12017 end;
  B12017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12034;
    D.Enter(70,D.Frame^);
    Exit;
  B12034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(12017); goto B12017 end else begin D.Step(12043); goto B12043 end;
  B12043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 12055;
    D.Enter(70,D.Frame^);
    Exit;
  B12055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12067;
    D.Enter(70,D.Frame^);
    Exit;
  B12067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12079;
    D.Enter(70,D.Frame^);
    Exit;
  B12079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 12087;
    D.Invoke(D.Target(11),7);
    Exit;
  B12087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 12095;
    D.Invoke(D.Target(3),3);
    Exit;
  B12095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 12102;
    D.Enter(29,D.Frame^);
    Exit;
  B12102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(12);
    PC := 12112;
    D.Invoke(D.Target(9),5);
    Exit;
  B12112:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B12117, B12123, B12129, B12131, B12133, B12134, B12137, B12141, B12142, B12147;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12117: goto B12117;
      12123: goto B12123;
      12129: goto B12129;
      12131: goto B12131;
      12133: goto B12133;
      12134: goto B12134;
      12137: goto B12137;
      12141: goto B12141;
      12142: goto B12142;
      12147: goto B12147;
    else D.Trap('invalid continuation') end;
  B12117:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(12129); goto B12129 end end else begin D.Step(12123); goto B12123 end;
  B12123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12129); goto B12129 end;
  B12129:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12134); goto B12134 end else begin D.Step(12131); goto B12131 end;
  B12131:
    PC := 12133;
    D.Enter(66,D.Frame^);
    Exit;
  B12133:
    D.ReturnFrame();
    Exit;
  B12134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12137;
    D.Enter(124,D.Frame^);
    Exit;
  B12137:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12142); goto B12142 end else begin D.Step(12141); goto B12141 end;
  B12141:
    D.ReturnFrame();
    Exit;
  B12142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 12147;
    D.Enter(33,D.Frame^);
    Exit;
  B12147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B12148, B12154, B12160, B12162, B12164, B12165, B12170;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12148: goto B12148;
      12154: goto B12154;
      12160: goto B12160;
      12162: goto B12162;
      12164: goto B12164;
      12165: goto B12165;
      12170: goto B12170;
    else D.Trap('invalid continuation') end;
  B12148:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(12160); goto B12160 end end else begin D.Step(12154); goto B12154 end;
  B12154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12160); goto B12160 end;
  B12160:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12165); goto B12165 end else begin D.Step(12162); goto B12162 end;
  B12162:
    PC := 12164;
    D.Enter(66,D.Frame^);
    Exit;
  B12164:
    D.ReturnFrame();
    Exit;
  B12165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 12170;
    D.Enter(34,D.Frame^);
    Exit;
  B12170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B12171, B12181, B12187, B12189, B12191, B12192, B12195, B12199, B12200, B12202, B12209, B12226, B12231, B12238, B12244, B12250;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      12171: goto B12171;
      12181: goto B12181;
      12187: goto B12187;
      12189: goto B12189;
      12191: goto B12191;
      12192: goto B12192;
      12195: goto B12195;
      12199: goto B12199;
      12200: goto B12200;
      12202: goto B12202;
      12209: goto B12209;
      12226: goto B12226;
      12231: goto B12231;
      12238: goto B12238;
      12244: goto B12244;
      12250: goto B12250;
    else D.Trap('invalid continuation') end;
  B12171:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(12187); goto B12187 end end else begin D.Step(12181); goto B12181 end;
  B12181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12187); goto B12187 end;
  B12187:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12192); goto B12192 end else begin D.Step(12189); goto B12189 end;
  B12189:
    PC := 12191;
    D.Enter(66,D.Frame^);
    Exit;
  B12191:
    D.ReturnFrame();
    Exit;
  B12192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 12195;
    D.Enter(124,D.Frame^);
    Exit;
  B12195:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12200); goto B12200 end else begin D.Step(12199); goto B12199 end;
  B12199:
    D.ReturnFrame();
    Exit;
  B12200:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(12202); goto B12202 end;
  B12202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(12231); goto B12231 end else begin D.Step(12209); goto B12209 end;
  B12209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 <> v11);
    if v12=0 then begin D.Step(12231); goto B12231 end else begin D.Step(12226); goto B12226 end;
  B12226:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(12202); goto B12202 end;
  B12231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(12244); goto B12244 end else begin D.Step(12238); goto B12238 end;
  B12238:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B12244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12250;
    D.Enter(37,D.Frame^);
    Exit;
  B12250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B12251, B12267, B12273, B12275, B12277, B12278, B12293, B12296, B12300, B12301, B12304, B12308, B12309, B12319, B12324, B12335, B12341, B12347, B12401, B12430, B12467, B12473, B12478, B12482, B12486, B12496, B12568, B12575, B12587, B12589, B12602, B12603, B12612, B12616, B12620, B12625, B12631, B12653, B12656, B12659;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      12251: goto B12251;
      12267: goto B12267;
      12273: goto B12273;
      12275: goto B12275;
      12277: goto B12277;
      12278: goto B12278;
      12293: goto B12293;
      12296: goto B12296;
      12300: goto B12300;
      12301: goto B12301;
      12304: goto B12304;
      12308: goto B12308;
      12309: goto B12309;
      12319: goto B12319;
      12324: goto B12324;
      12335: goto B12335;
      12341: goto B12341;
      12347: goto B12347;
      12401: goto B12401;
      12430: goto B12430;
      12467: goto B12467;
      12473: goto B12473;
      12478: goto B12478;
      12482: goto B12482;
      12486: goto B12486;
      12496: goto B12496;
      12568: goto B12568;
      12575: goto B12575;
      12587: goto B12587;
      12589: goto B12589;
      12602: goto B12602;
      12603: goto B12603;
      12612: goto B12612;
      12616: goto B12616;
      12620: goto B12620;
      12625: goto B12625;
      12631: goto B12631;
      12653: goto B12653;
      12656: goto B12656;
      12659: goto B12659;
    else D.Trap('invalid continuation') end;
  B12251:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(12273); goto B12273 end end else begin D.Step(12267); goto B12267 end;
  B12267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12273); goto B12273 end;
  B12273:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12278); goto B12278 end else begin D.Step(12275); goto B12275 end;
  B12275:
    PC := 12277;
    D.Enter(66,D.Frame^);
    Exit;
  B12277:
    D.ReturnFrame();
    Exit;
  B12278:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=0 then begin D.Step(12296); goto B12296 end else begin D.Step(12293); goto B12293 end;
  B12293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12296;
    D.Enter(54,D.Frame^);
    Exit;
  B12296:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12301); goto B12301 end else begin D.Step(12300); goto B12300 end;
  B12300:
    D.ReturnFrame();
    Exit;
  B12301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12304;
    D.Enter(124,D.Frame^);
    Exit;
  B12304:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12309); goto B12309 end else begin D.Step(12308); goto B12308 end;
  B12308:
    D.ReturnFrame();
    Exit;
  B12309:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12319;
    D.Invoke(D.Target(3),11);
    Exit;
  B12319:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(12335); goto B12335 end else begin D.Step(12324); goto B12324 end;
  B12324:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 12335;
    D.Invoke(D.Target(3),55);
    Exit;
  B12335:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12347); goto B12347 end else begin D.Step(12341); goto B12341 end;
  B12341:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+180;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(12347); goto B12347 end;
  B12347:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Pool()+181;
    if (0<0) or (0>v3) then D.Trap('range');
    v5 := LongInt(Int64(0) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v4,v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (12));
    D.ForwardWords(v7,v10,10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Check(Int64(v14)+26);
    D.ForwardWords(v12,v15,4);
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+0)] := 0;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v17)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+6)];
    v22 := LongInt(Int64(v21) - (1));
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    v25 := LongInt(Int64(v24) - (1));
    D.ResultWord(v19);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v22);
    D.ResultWord(v25);
    PC := 12401;
    D.Enter(77,D.Frame^);
    Exit;
  B12401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Pool()+182;
    v10 := D.Reserve(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v10);
    v11 := D.Take();
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 12430;
    D.Invoke(D.Target(14),24);
    Exit;
  B12430:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(3);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(Int64(v6)+1)] := v9;
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Pool()+183;
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(2);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.RestoreValues(v14);
    D.ResultWord(0);
    PC := 12467;
    D.Enter(83,D.Frame^);
    Exit;
  B12467:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 12473;
    D.Enter(35,D.Frame^);
    Exit;
  B12473:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12653); goto B12653 end else begin D.Step(12478); goto B12478 end;
  B12478:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 12482;
    D.Enter(36,D.Frame^);
    Exit;
  B12482:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12653); goto B12653 end else begin D.Step(12486); goto B12486 end;
  B12486:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(12589); goto B12589 end else begin D.Step(12496); goto B12496 end;
  B12496:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Pool()+184;
    if (0<0) or (0>v3) then D.Trap('range');
    v5 := LongInt(Int64(0) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v4,v6);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Reserve(5);
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := SarLongInt(v15,1 and 31);
    v17 := LongInt(Int64(v13) + (v16));
    D.Words[D.Check(Int64(v11)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Global(18)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) + (4));
    v24 := LongInt(Int64(v23) + (4));
    D.Words[D.Check(Int64(v11)+1)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    D.Words[D.Check(Int64(v11)+2)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(Int64(v27)+6)];
    v29 := D.Words[D.Check(Int64(v27)+7)];
    D.Store(v29);
    D.Words[D.Check(Int64(v11)+4)] := v28;
    v30 := D.Take();
    D.Words[D.Check(Int64(v11)+3)] := v30;
    v31 := D.Pool()+185;
    v32 := -(1);
    D.ResultWord(v31);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v32);
    PC := 12568;
    D.Enter(21,D.Frame^);
    Exit;
  B12568:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12653); goto B12653 end else begin D.Step(12575); goto B12575 end;
  B12575:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+186;
    v3 := D.Words[D.Check(Int64(v1)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(12301); goto B12301 end else begin D.Step(12587); goto B12587 end;
  B12587:
    begin D.Step(12653); goto B12653 end;
  B12589:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+47)];
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(12603); goto B12603 end else begin D.Step(12602); goto B12602 end;
  B12602:
    D.ReturnFrame();
    Exit;
  B12603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Pool()+187;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 12612;
    D.Enter(61,D.Frame^);
    Exit;
  B12612:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(12301); goto B12301 end else begin D.Step(12616); goto B12616 end;
  B12616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 12620;
    D.Invoke(D.Target(3),22);
    Exit;
  B12620:
    v1 := D.Argument();
    v2 := v1 and (2);
    if v2=0 then begin D.Step(12301); goto B12301 end else begin D.Step(12625); goto B12625 end;
  B12625:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 12631;
    D.Invoke(D.Target(3),3);
    Exit;
  B12631:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+46)] := 0;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+47)] := 0;
    begin D.Step(12301); goto B12301 end;
  B12653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(12659); goto B12659 end else begin D.Step(12656); goto B12656 end;
  B12656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12659;
    D.Enter(55,D.Frame^);
    Exit;
  B12659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B12660, B12666, B12672, B12674, B12676, B12681;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12660: goto B12660;
      12666: goto B12666;
      12672: goto B12672;
      12674: goto B12674;
      12676: goto B12676;
      12681: goto B12681;
    else D.Trap('invalid continuation') end;
  B12660:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(12672); goto B12672 end end else begin D.Step(12666); goto B12666 end;
  B12666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12672); goto B12672 end;
  B12672:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12676); goto B12676 end else begin D.Step(12674); goto B12674 end;
  B12674:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 12681;
    D.Enter(36,D.Frame^);
    Exit;
  B12681:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B12682, B12692, B12698, B12700, B12702, B12703, B12706, B12709, B12711, B12712, B12726, B12744, B12746, B12757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      12682: goto B12682;
      12692: goto B12692;
      12698: goto B12698;
      12700: goto B12700;
      12702: goto B12702;
      12703: goto B12703;
      12706: goto B12706;
      12709: goto B12709;
      12711: goto B12711;
      12712: goto B12712;
      12726: goto B12726;
      12744: goto B12744;
      12746: goto B12746;
      12757: goto B12757;
    else D.Trap('invalid continuation') end;
  B12682:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(12698); goto B12698 end end else begin D.Step(12692); goto B12692 end;
  B12692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12698); goto B12698 end;
  B12698:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12703); goto B12703 end else begin D.Step(12700); goto B12700 end;
  B12700:
    PC := 12702;
    D.Enter(66,D.Frame^);
    Exit;
  B12702:
    D.ReturnFrame();
    Exit;
  B12703:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 12706;
    D.Enter(58,D.Frame^);
    Exit;
  B12706:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12712); goto B12712 end else begin D.Step(12709); goto B12709 end;
  B12709:
    PC := 12711;
    D.Enter(68,D.Frame^);
    Exit;
  B12711:
    D.ReturnFrame();
    Exit;
  B12712:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(12746); goto B12746 end else begin D.Step(12726); goto B12726 end;
  B12726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(v5) + (v5));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 12744;
    D.Invoke(D.Target(16),3);
    Exit;
  B12744:
    begin D.Step(12757); goto B12757 end;
  B12746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12757;
    D.Invoke(D.Target(16),3);
    Exit;
  B12757:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B12760, B12770, B12776, B12778, B12780, B12781, B12784, B12787, B12789, B12790, B12804, B12812, B12818, B12828, B12829, B12837, B12870, B12874, B12907, B12911, B12923, B12934, B12935, B12943, B12949, B12959, B12960, B12968, B12994, B12998, B13024, B13026;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      12760: goto B12760;
      12770: goto B12770;
      12776: goto B12776;
      12778: goto B12778;
      12780: goto B12780;
      12781: goto B12781;
      12784: goto B12784;
      12787: goto B12787;
      12789: goto B12789;
      12790: goto B12790;
      12804: goto B12804;
      12812: goto B12812;
      12818: goto B12818;
      12828: goto B12828;
      12829: goto B12829;
      12837: goto B12837;
      12870: goto B12870;
      12874: goto B12874;
      12907: goto B12907;
      12911: goto B12911;
      12923: goto B12923;
      12934: goto B12934;
      12935: goto B12935;
      12943: goto B12943;
      12949: goto B12949;
      12959: goto B12959;
      12960: goto B12960;
      12968: goto B12968;
      12994: goto B12994;
      12998: goto B12998;
      13024: goto B13024;
      13026: goto B13026;
    else D.Trap('invalid continuation') end;
  B12760:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(12776); goto B12776 end end else begin D.Step(12770); goto B12770 end;
  B12770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(12776); goto B12776 end;
  B12776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12781); goto B12781 end else begin D.Step(12778); goto B12778 end;
  B12778:
    PC := 12780;
    D.Enter(66,D.Frame^);
    Exit;
  B12780:
    D.ReturnFrame();
    Exit;
  B12781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 12784;
    D.Enter(58,D.Frame^);
    Exit;
  B12784:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12790); goto B12790 end else begin D.Step(12787); goto B12787 end;
  B12787:
    PC := 12789;
    D.Enter(68,D.Frame^);
    Exit;
  B12789:
    D.ReturnFrame();
    Exit;
  B12790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(12911); goto B12911 end else begin D.Step(12804); goto B12804 end;
  B12804:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12812;
    D.Invoke(D.Target(3),11);
    Exit;
  B12812:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12829); goto B12829 end else begin D.Step(12818); goto B12818 end;
  B12818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+188;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12828;
    D.Enter(123,D.Frame^);
    Exit;
  B12828:
    D.ReturnFrame();
    Exit;
  B12829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+191;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(12874); goto B12874 end else begin D.Step(12837); goto B12837 end;
  B12837:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+192;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Int64(v9) + (v9));
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v14;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 12870;
    D.Invoke(D.Target(16),5);
    Exit;
  B12870:
    D.Release(3);
    begin D.Step(13026); goto B13026 end;
  B12874:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+193;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Int64(v9) + (v9));
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v14;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 12907;
    D.Invoke(D.Target(16),5);
    Exit;
  B12907:
    D.Release(3);
    begin D.Step(13026); goto B13026 end;
  B12911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 47);
    if v6=0 then begin D.Step(12935); goto B12935 end else begin D.Step(12923); goto B12923 end;
  B12923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12934;
    D.Invoke(D.Target(16),3);
    Exit;
  B12934:
    D.ReturnFrame();
    Exit;
  B12935:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12943;
    D.Invoke(D.Target(3),11);
    Exit;
  B12943:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12960); goto B12960 end else begin D.Step(12949); goto B12949 end;
  B12949:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+194;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12959;
    D.Enter(123,D.Frame^);
    Exit;
  B12959:
    D.ReturnFrame();
    Exit;
  B12960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+197;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(12998); goto B12998 end else begin D.Step(12968); goto B12968 end;
  B12968:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+198;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 12994;
    D.Invoke(D.Target(16),5);
    Exit;
  B12994:
    D.Release(3);
    begin D.Step(13026); goto B13026 end;
  B12998:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+199;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 13024;
    D.Invoke(D.Target(16),5);
    Exit;
  B13024:
    D.Release(3);
    begin D.Step(13026); goto B13026 end;
  B13026:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B13029, B13039, B13045, B13047, B13049, B13050, B13053, B13056, B13058, B13059, B13073, B13096, B13100, B13116, B13118, B13123, B13126, B13133, B13162, B13165, B13187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      13029: goto B13029;
      13039: goto B13039;
      13045: goto B13045;
      13047: goto B13047;
      13049: goto B13049;
      13050: goto B13050;
      13053: goto B13053;
      13056: goto B13056;
      13058: goto B13058;
      13059: goto B13059;
      13073: goto B13073;
      13096: goto B13096;
      13100: goto B13100;
      13116: goto B13116;
      13118: goto B13118;
      13123: goto B13123;
      13126: goto B13126;
      13133: goto B13133;
      13162: goto B13162;
      13165: goto B13165;
      13187: goto B13187;
    else D.Trap('invalid continuation') end;
  B13029:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(13045); goto B13045 end end else begin D.Step(13039); goto B13039 end;
  B13039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13045); goto B13045 end;
  B13045:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13050); goto B13050 end else begin D.Step(13047); goto B13047 end;
  B13047:
    PC := 13049;
    D.Enter(66,D.Frame^);
    Exit;
  B13049:
    D.ReturnFrame();
    Exit;
  B13050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 13053;
    D.Enter(58,D.Frame^);
    Exit;
  B13053:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13059); goto B13059 end else begin D.Step(13056); goto B13056 end;
  B13056:
    PC := 13058;
    D.Enter(68,D.Frame^);
    Exit;
  B13058:
    D.ReturnFrame();
    Exit;
  B13059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(13100); goto B13100 end else begin D.Step(13073); goto B13073 end;
  B13073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 13096;
    D.Invoke(D.Target(3),46);
    Exit;
  B13096:
    D.Release(1);
    begin D.Step(13118); goto B13118 end;
  B13100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v4)+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 13116;
    D.Invoke(D.Target(3),46);
    Exit;
  B13116:
    D.Release(1);
    begin D.Step(13118); goto B13118 end;
  B13118:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(13126); goto B13126 end else begin D.Step(13123); goto B13123 end;
  B13123:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B13126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(13165); goto B13165 end else begin D.Step(13133); goto B13133 end;
  B13133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+200;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (10));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v13;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 13162;
    D.Enter(123,D.Frame^);
    Exit;
  B13162:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B13165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+205;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 13187;
    D.Enter(123,D.Frame^);
    Exit;
  B13187:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B13190, B13199, B13205, B13207, B13209, B13210;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13190: goto B13190;
      13199: goto B13199;
      13205: goto B13205;
      13207: goto B13207;
      13209: goto B13209;
      13210: goto B13210;
    else D.Trap('invalid continuation') end;
  B13190:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13205); goto B13205 end end else begin D.Step(13199); goto B13199 end;
  B13199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13205); goto B13205 end;
  B13205:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13210); goto B13210 end else begin D.Step(13207); goto B13207 end;
  B13207:
    PC := 13209;
    D.Enter(66,D.Frame^);
    Exit;
  B13209:
    D.ReturnFrame();
    Exit;
  B13210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B13218, B13225, B13232, B13234, B13236, B13237, B13259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      13218: goto B13218;
      13225: goto B13225;
      13232: goto B13232;
      13234: goto B13234;
      13236: goto B13236;
      13237: goto B13237;
      13259: goto B13259;
    else D.Trap('invalid continuation') end;
  B13218:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13232); goto B13232 end end else begin D.Step(13225); goto B13225 end;
  B13225:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13232); goto B13232 end;
  B13232:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13237); goto B13237 end else begin D.Step(13234); goto B13234 end;
  B13234:
    PC := 13236;
    D.Enter(66,D.Frame^);
    Exit;
  B13236:
    D.ReturnFrame();
    Exit;
  B13237:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 13259;
    D.Enter(39,D.Frame^);
    Exit;
  B13259:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine126;
  label B13262, B13299, B13303, B13312, B13319, B13324, B13328, B13337, B13344, B13372, B13377, B13397, B13422, B13435, B13463, B13469, B13497, B13547, B13597, B13733, B13742, B13756;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60: LongInt;
  begin
    case PC of
      13262: goto B13262;
      13299: goto B13299;
      13303: goto B13303;
      13312: goto B13312;
      13319: goto B13319;
      13324: goto B13324;
      13328: goto B13328;
      13337: goto B13337;
      13344: goto B13344;
      13372: goto B13372;
      13377: goto B13377;
      13397: goto B13397;
      13422: goto B13422;
      13435: goto B13435;
      13463: goto B13463;
      13469: goto B13469;
      13497: goto B13497;
      13547: goto B13547;
      13597: goto B13597;
      13733: goto B13733;
      13742: goto B13742;
      13756: goto B13756;
    else D.Trap('invalid continuation') end;
  B13262:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Reserve(552);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(184);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (11));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (46));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (11));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (46));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(13303); goto B13303 end else begin D.Step(13299); goto B13299 end;
  B13299:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(13319); goto B13319 end;
  B13303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+23);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(13319); goto B13319 end else begin D.Step(13312); goto B13312 end;
  B13312:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) - (23));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(13319); goto B13319 end;
  B13319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(13328); goto B13328 end else begin D.Step(13324); goto B13324 end;
  B13324:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(13344); goto B13344 end;
  B13328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+23);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(13344); goto B13344 end else begin D.Step(13337); goto B13337 end;
  B13337:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (23));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(13344); goto B13344 end;
  B13344:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(20)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Global(21)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := SarLongInt(v10,5 and 31);
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := v13 and (31);
    D.Words[D.Check(D.Frame^+18)] := v14;
    begin D.Step(13372); goto B13372 end;
  B13372:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(13422); goto B13422 end else begin D.Step(13377); goto B13377 end;
  B13377:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(Int64(v1)+Int64(v2)*23);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Global(20)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+17)] := v9;
    D.Words[D.Check(D.Frame^+15)] := 23;
    begin D.Step(13397); goto B13397 end;
  B13397:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    D.BitTransfer(False);
    v4 := D.Check(D.Frame^+17);
    v5 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(13397); goto B13397 end else begin D.Step(13422); goto B13422 end;
  B13422:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(13372); goto B13372 end else begin D.Step(13435); goto B13435 end;
  B13435:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(20)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Global(21)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := SarLongInt(v10,5 and 31);
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := v13 and (31);
    D.Words[D.Check(D.Frame^+18)] := v14;
    begin D.Step(13463); goto B13463 end;
  B13463:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(13742); goto B13742 end else begin D.Step(13469); goto B13469 end;
  B13469:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Check(Int64(v7)+Int64(v8)*69);
    D.Words[D.Check(D.Frame^+20)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Check(Int64(v10)+Int64(v11)*23);
    D.Words[D.Check(D.Frame^+14)] := v12;
    D.Words[D.Check(D.Frame^+19)] := 92;
    begin D.Step(13497); goto B13497 end;
  B13497:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v2)+0)] := v7;
    v8 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+20)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Bytes[D.ByteIndex(v12,1)];
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    D.Words[D.Check(Int64(v9)+0)] := v14;
    v15 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+20)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+14)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Bytes[D.ByteIndex(v19,2)];
    v21 := D.Words[D.Check(Int64(v18)+(v20))];
    D.Words[D.Check(Int64(v16)+0)] := v21;
    v22 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v22)],1);
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    if v24=0 then begin D.Step(13597); goto B13597 end else begin D.Step(13547); goto B13547 end;
  B13547:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.ForwardWords(v1,v2,3);
    v3 := D.Check(D.Frame^+17);
    v4 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+21)];
    D.ForwardWords(v5,v6,3);
    v7 := D.Check(D.Frame^+17);
    v8 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := D.Words[D.Check(D.Frame^+21)];
    D.ForwardWords(v9,v10,3);
    v11 := D.Check(D.Frame^+17);
    v12 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+17)];
    v14 := D.Words[D.Check(D.Frame^+21)];
    D.ForwardWords(v13,v14,3);
    v15 := D.Check(D.Frame^+17);
    v16 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v15)],v16);
    v17 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v17)],4);
    begin D.Step(13733); goto B13733 end;
  B13597:
    v1 := D.Pool()+319;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+21)];
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Pool()+226;
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.BitTransfer(False);
    v13 := D.Check(D.Frame^+17);
    v14 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v13)],v14);
    v15 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v15)],1);
    v16 := D.Pool()+319;
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := D.Words[D.Check(Int64(v16)+(v17))];
    D.Words[D.Check(D.Frame^+16)] := v18;
    v19 := D.Words[D.Check(D.Frame^+17)];
    v20 := D.Words[D.Check(D.Frame^+18)];
    v21 := D.Words[D.Check(D.Frame^+16)];
    v22 := LongInt(Int64(v20) + (v21));
    v23 := D.Words[D.Check(D.Frame^+21)];
    v24 := D.Words[D.Check(D.Frame^+16)];
    v25 := D.Pool()+226;
    v26 := D.Words[D.Check(D.Frame^+19)];
    v27 := D.Words[D.Check(Int64(v25)+(v26))];
    D.ResultWord(v19);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v27);
    D.BitTransfer(False);
    v28 := D.Check(D.Frame^+17);
    v29 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v28)],v29);
    v30 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v30)],1);
    v31 := D.Pool()+319;
    v32 := D.Words[D.Check(D.Frame^+19)];
    v33 := D.Words[D.Check(Int64(v31)+(v32))];
    D.Words[D.Check(D.Frame^+16)] := v33;
    v34 := D.Words[D.Check(D.Frame^+17)];
    v35 := D.Words[D.Check(D.Frame^+18)];
    v36 := D.Words[D.Check(D.Frame^+16)];
    v37 := LongInt(Int64(v35) + (v36));
    v38 := D.Words[D.Check(D.Frame^+21)];
    v39 := D.Words[D.Check(D.Frame^+16)];
    v40 := D.Pool()+226;
    v41 := D.Words[D.Check(D.Frame^+19)];
    v42 := D.Words[D.Check(Int64(v40)+(v41))];
    D.ResultWord(v34);
    D.ResultWord(v37);
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(v42);
    D.BitTransfer(False);
    v43 := D.Check(D.Frame^+17);
    v44 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v43)],v44);
    v45 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v45)],1);
    v46 := D.Pool()+319;
    v47 := D.Words[D.Check(D.Frame^+19)];
    v48 := D.Words[D.Check(Int64(v46)+(v47))];
    D.Words[D.Check(D.Frame^+16)] := v48;
    v49 := D.Words[D.Check(D.Frame^+17)];
    v50 := D.Words[D.Check(D.Frame^+18)];
    v51 := D.Words[D.Check(D.Frame^+16)];
    v52 := LongInt(Int64(v50) + (v51));
    v53 := D.Words[D.Check(D.Frame^+21)];
    v54 := D.Words[D.Check(D.Frame^+16)];
    v55 := D.Pool()+226;
    v56 := D.Words[D.Check(D.Frame^+19)];
    v57 := D.Words[D.Check(Int64(v55)+(v56))];
    D.ResultWord(v49);
    D.ResultWord(v52);
    D.ResultWord(v53);
    D.ResultWord(v54);
    D.ResultWord(v57);
    D.BitTransfer(False);
    v58 := D.Check(D.Frame^+17);
    v59 := D.Words[D.Global(21)];
    Dec(D.Words[D.Check(v58)],v59);
    v60 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v60)],1);
    begin D.Step(13733); goto B13733 end;
  B13733:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(13497); goto B13497 end else begin D.Step(13742); goto B13742 end;
  B13742:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(13463); goto B13463 end else begin D.Step(13756); goto B13756 end;
  B13756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B13757, B13787, B13790, B13798, B13811, B13829, B13842, B13846, B13859, B13871, B13875, B13876, B13880, B13884, B13885, B13894;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      13757: goto B13757;
      13787: goto B13787;
      13790: goto B13790;
      13798: goto B13798;
      13811: goto B13811;
      13829: goto B13829;
      13842: goto B13842;
      13846: goto B13846;
      13859: goto B13859;
      13871: goto B13871;
      13875: goto B13875;
      13876: goto B13876;
      13880: goto B13880;
      13884: goto B13884;
      13885: goto B13885;
      13894: goto B13894;
    else D.Trap('invalid continuation') end;
  B13757:
    D.Reserve(5);
    v1 := D.Pool()+412;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(Int64(v5)+2)] := 160;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+3)] := 107;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(13842); goto B13842 end else begin D.Step(13787); goto B13787 end;
  B13787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B13790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    begin D.Step(13846); goto B13846 end;
  B13798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v2)+0)] := v7;
    begin D.Step(13846); goto B13846 end;
  B13811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(22)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(Int64(v7)+0)] := v12;
    begin D.Step(13846); goto B13846 end;
  B13829:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    begin D.Step(13846); goto B13846 end;
  B13842:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B13846:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := v4 and (3);
    D.Words[D.Check(Int64(v1)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (11));
    D.ResultWord(v7);
    PC := 13859;
    D.Enter(16,D.Frame^);
    Exit;
  B13859:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 13871;
    D.Enter(15,D.Frame^);
    Exit;
  B13871:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13876); goto B13876 end else begin D.Step(13875); goto B13875 end;
  B13875:
    D.ReturnFrame();
    Exit;
  B13876:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 13880;
    D.Enter(17,D.Frame^);
    Exit;
  B13880:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13885); goto B13885 end else begin D.Step(13884); goto B13884 end;
  B13884:
    D.ReturnFrame();
    Exit;
  B13885:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 13894;
    D.Enter(102,D.Frame^);
    Exit;
  B13894:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(22)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.ForwardWords(v6,v8,4);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v13)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    D.Words[D.Check(Int64(v16)+0)] := 0;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+9)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+9)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := SarLongInt(v23,1 and 31);
    v25 := LongInt(Int64(v20) + (v24));
    D.Words[D.Check(Int64(v17)+12)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+9)];
    v29 := D.Words[D.Check(Int64(v28)+1)];
    v30 := D.Words[D.Check(D.Frame^)];
    v31 := D.Words[D.Check(Int64(v30)+9)];
    v32 := D.Words[D.Check(Int64(v31)+3)];
    v33 := SarLongInt(v32,1 and 31);
    v34 := LongInt(Int64(v29) + (v33));
    D.Words[D.Check(Int64(v26)+13)] := v34;
    v35 := D.Words[D.Check(D.Frame^)];
    v36 := D.Words[D.Check(Int64(v35)+9)];
    D.Words[D.Check(D.Frame^+8)] := v36;
    Dec(D.Words[D.Check(v36)],12);
    v37 := D.Words[D.Check(D.Frame^+8)];
    v38 := LongInt(Int64(v37) + (1));
    Dec(D.Words[D.Check(v38)],12);
    v39 := D.Words[D.Check(D.Frame^+8)];
    v40 := LongInt(Int64(v39) + (2));
    Inc(D.Words[D.Check(v40)],24);
    v41 := D.Words[D.Check(D.Frame^+8)];
    v42 := LongInt(Int64(v41) + (3));
    Inc(D.Words[D.Check(v42)],24);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B13966, B13975, B13991, B13993, B14000, B14004, B14005, B14063, B14095;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      13966: goto B13966;
      13975: goto B13975;
      13991: goto B13991;
      13993: goto B13993;
      14000: goto B14000;
      14004: goto B14004;
      14005: goto B14005;
      14063: goto B14063;
      14095: goto B14095;
    else D.Trap('invalid continuation') end;
  B13966:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=0 then begin D.Step(13993); goto B13993 end else begin D.Step(13975); goto B13975 end;
  B13975:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (11));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (11));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (12));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 13991;
    D.Enter(78,D.Frame^);
    Exit;
  B13991:
    begin D.Step(14000); goto B14000 end;
  B13993:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 14000;
    D.Enter(85,D.Frame^);
    Exit;
  B14000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14005); goto B14005 end else begin D.Step(14004); goto B14004 end;
  B14004:
    D.ReturnFrame();
    Exit;
  B14005:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.ExternalWord(D.Target(12),2);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := D.ExternalWord(D.Target(12),2);
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v12) - (v15));
    D.Words[D.Check(D.Frame^+8)] := v16;
    v17 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Reserve(3);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v18)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+2)] := v22;
    v23 := D.ExternalWord(D.Target(12),2);
    v24 := D.Pool()+416;
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(4);
    D.SaveValues();
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v25)+0)] := v26;
    D.RestoreValues(v25);
    D.ResultWord(0);
    PC := 14063;
    D.Enter(83,D.Frame^);
    Exit;
  B14063:
    D.Release(4);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.ExternalWord(D.Target(12),2);
    v7 := D.Pool()+418;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(3);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 14095;
    D.Enter(83,D.Frame^);
    Exit;
  B14095:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B14098, B14107;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      14098: goto B14098;
      14107: goto B14107;
    else D.Trap('invalid continuation') end;
  B14098:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 14107;
    D.Enter(102,D.Frame^);
    Exit;
  B14107:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B14113, B14149, B14195, B14203, B14230, B14240, B14260, B14268, B14275, B14278, B14282, B14284, B14300, B14314, B14317, B14319, B14321, B14330, B14337, B14343, B14350, B14353, B14355, B14357, B14364, B14371, B14380, B14384, B14390, B14396, B14404, B14412, B14413, B14421, B14426, B14428, B14434, B14436, B14439, B14446, B14450, B14452, B14455, B14457, B14459, B14464, B14466, B14468, B14470, B14479, B14487, B14491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      14113: goto B14113;
      14149: goto B14149;
      14195: goto B14195;
      14203: goto B14203;
      14230: goto B14230;
      14240: goto B14240;
      14260: goto B14260;
      14268: goto B14268;
      14275: goto B14275;
      14278: goto B14278;
      14282: goto B14282;
      14284: goto B14284;
      14300: goto B14300;
      14314: goto B14314;
      14317: goto B14317;
      14319: goto B14319;
      14321: goto B14321;
      14330: goto B14330;
      14337: goto B14337;
      14343: goto B14343;
      14350: goto B14350;
      14353: goto B14353;
      14355: goto B14355;
      14357: goto B14357;
      14364: goto B14364;
      14371: goto B14371;
      14380: goto B14380;
      14384: goto B14384;
      14390: goto B14390;
      14396: goto B14396;
      14404: goto B14404;
      14412: goto B14412;
      14413: goto B14413;
      14421: goto B14421;
      14426: goto B14426;
      14428: goto B14428;
      14434: goto B14434;
      14436: goto B14436;
      14439: goto B14439;
      14446: goto B14446;
      14450: goto B14450;
      14452: goto B14452;
      14455: goto B14455;
      14457: goto B14457;
      14459: goto B14459;
      14464: goto B14464;
      14466: goto B14466;
      14468: goto B14468;
      14470: goto B14470;
      14479: goto B14479;
      14487: goto B14487;
      14491: goto B14491;
    else D.Trap('invalid continuation') end;
  B14113:
    D.Reserve(21);
    v1 := D.Pool()+419;
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v7;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 255;
    begin D.Step(14149); goto B14149 end;
  B14149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    if (v2<0) or (v2>255) then D.Trap('range');
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Pool()+210;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := v4 and (15);
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Pool()+210;
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := SarLongInt(v8,4 and 31);
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := LongInt(RolDWord(Cardinal(v10),16 and 31));
    v12 := v6 or (v11);
    D.Words[D.Check(Int64(v1)+(v2))] := v12;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+19)] := v14;
    v15 := D.Words[D.Check(D.Frame^+23)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(14149); goto B14149 end else begin D.Step(14195); goto B14195 end;
  B14195:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 14203;
    D.Enter(127,D.Frame^);
    Exit;
  B14203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(20)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Global(22)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Global(15)] := v9;
    v10 := D.Words[D.Global(22)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := SarLongInt(v11,1 and 31);
    D.Words[D.Global(16)] := v12;
    begin D.Step(14230); goto B14230 end;
  B14230:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 14240;
    D.Enter(94,D.Frame^);
    Exit;
  B14240:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    D.Words[D.Check(D.Frame^+21)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14260;
    D.Enter(84,D.Frame^);
    Exit;
  B14260:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 14268;
    D.Enter(126,D.Frame^);
    Exit;
  B14268:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 14275;
    D.Enter(128,D.Frame^);
    Exit;
  B14275:
    PC := 14278;
    D.Invoke(D.Target(5),2);
    Exit;
  B14278:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(14319); goto B14319 end else begin D.Step(14282); goto B14282 end;
  B14282:
    PC := 14284;
    D.Enter(89,D.Frame^);
    Exit;
  B14284:
    v1 := D.ExternalWord(D.Target(5),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+16);
    v5 := D.Check(D.Frame^+20);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14300;
    D.Invoke(D.Target(5),1);
    Exit;
  B14300:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(15)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(16)] := v6;
    PC := 14314;
    D.Invoke(D.Target(5),2);
    Exit;
  B14314:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14282); goto B14282 end else begin D.Step(14317); goto B14317 end;
  B14317:
    begin D.Step(14357); goto B14357 end;
  B14319:
    PC := 14321;
    D.Enter(89,D.Frame^);
    Exit;
  B14321:
    v1 := D.Check(D.Frame^+21);
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 14330;
    D.Enter(96,D.Frame^);
    Exit;
  B14330:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14355); goto B14355 end end else begin D.Step(14337); goto B14337 end;
  B14337:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14355); goto B14355 end end else begin D.Step(14343); goto B14343 end;
  B14343:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14355); goto B14355 end end else begin D.Step(14350); goto B14350 end;
  B14350:
    v1 := D.Words[D.Global(13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(14355); goto B14355 end end else begin D.Step(14353); goto B14353 end;
  B14353:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(14355); goto B14355 end;
  B14355:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14319); goto B14319 end else begin D.Step(14357); goto B14357 end;
  B14357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14364;
    D.Enter(84,D.Frame^);
    Exit;
  B14364:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 14371;
    D.Enter(128,D.Frame^);
    Exit;
  B14371:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (128));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(14412); goto B14412 end else begin D.Step(14380); goto B14380 end;
  B14380:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B14384:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Global(15)] := v2;
    begin D.Step(14413); goto B14413 end;
  B14390:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Global(15)] := v2;
    begin D.Step(14413); goto B14413 end;
  B14396:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Global(16)] := v2;
    begin D.Step(14413); goto B14413 end;
  B14404:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Global(16)] := v2;
    begin D.Step(14413); goto B14413 end;
  B14412:
    v1 := D.Argument();
    begin D.Step(14413); goto B14413 end;
  B14413:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.ResultWord(0); begin D.Step(14426); goto B14426 end end else begin D.Step(14421); goto B14421 end;
  B14421:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    D.ResultWord(v3);
    begin D.Step(14426); goto B14426 end;
  B14426:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(14436); goto B14436 end end else begin D.Step(14428); goto B14428 end;
  B14428:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(14436); goto B14436 end end else begin D.Step(14434); goto B14434 end;
  B14434:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(14436); goto B14436 end;
  B14436:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14470); goto B14470 end else begin D.Step(14439); goto B14439 end;
  B14439:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(14450); goto B14450 end end else begin D.Step(14446); goto B14446 end;
  B14446:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(14450); goto B14450 end;
  B14450:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(14455); goto B14455 end end else begin D.Step(14452); goto B14452 end;
  B14452:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 13);
    D.ResultWord(v2);
    begin D.Step(14455); goto B14455 end;
  B14455:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14459); goto B14459 end else begin D.Step(14457); goto B14457 end;
  B14457:
    PC := 14459;
    D.Enter(129,D.Frame^);
    Exit;
  B14459:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14464;
    D.Enter(9,D.Frame^);
    Exit;
  B14464:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14230); goto B14230 end else begin D.Step(14466); goto B14466 end;
  B14466:
    PC := 14468;
    D.Enter(127,D.Frame^);
    Exit;
  B14468:
    begin D.Step(14230); goto B14230 end;
  B14470:
    v1 := D.Check(D.Frame^+21);
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 14479;
    D.Enter(96,D.Frame^);
    Exit;
  B14479:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Global(23)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(14470); goto B14470 end else begin D.Step(14487); goto B14487 end;
  B14487:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 14491;
    D.Enter(16,D.Frame^);
    Exit;
  B14491:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B14492, B14530, B14544, B14552, B14557, B14562, B14564, B14568, B14571, B14581, B14587, B14593, B14734, B14748, B14767, B14773, B14779, B14783, B14795, B14807, B14825, B14831, B14845, B14854, B14864, B14865;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      14492: goto B14492;
      14530: goto B14530;
      14544: goto B14544;
      14552: goto B14552;
      14557: goto B14557;
      14562: goto B14562;
      14564: goto B14564;
      14568: goto B14568;
      14571: goto B14571;
      14581: goto B14581;
      14587: goto B14587;
      14593: goto B14593;
      14734: goto B14734;
      14748: goto B14748;
      14767: goto B14767;
      14773: goto B14773;
      14779: goto B14779;
      14783: goto B14783;
      14795: goto B14795;
      14807: goto B14807;
      14825: goto B14825;
      14831: goto B14831;
      14845: goto B14845;
      14854: goto B14854;
      14864: goto B14864;
      14865: goto B14865;
    else D.Trap('invalid continuation') end;
  B14492:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    v1 := D.Global(18);
    v2 := D.Pool()+423;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 14530;
    D.Invoke(D.Target(12),3);
    Exit;
  B14530:
    v1 := D.Pool()+425;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(12),3);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 14544;
    D.Invoke(D.Target(19),12);
    Exit;
  B14544:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14557); goto B14557 end else begin D.Step(14552); goto B14552 end;
  B14552:
    v1 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Global(18)] := v1;
    begin D.Step(14557); goto B14557 end;
  B14557:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 14562;
    D.Invoke(D.Target(12),6);
    Exit;
  B14562:
    PC := 14564;
    D.Enter(91,D.Frame^);
    Exit;
  B14564:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14571); goto B14571 end else begin D.Step(14568); goto B14568 end;
  B14568:
    D.Trap('TRAP 72');
    Exit;
  B14571:
    v1 := D.Global(20);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 14581;
    D.Invoke(D.Target(10),8);
    Exit;
  B14581:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14593); goto B14593 end else begin D.Step(14587); goto B14587 end;
  B14587:
    v1 := D.ExternalWord(D.Target(10),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B14593:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(21)] := v2;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(28)] := 5264720;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(29)] := 1431192909;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(30)] := 1280069458;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(31)] := 5788228;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(32)] := 4674882;
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Global(14)] := v4;
    v5 := -(2);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Global(17)] := v6;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    v7 := D.Words[D.Global(22)];
    v8 := LongInt(Int64(v7) + (4));
    D.Words[D.Global(38)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Global(38)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Global(38)];
    v11 := D.ExternalWord(D.Target(10),4);
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.Words[D.Check(Int64(v10)+2)] := v12;
    v13 := D.Words[D.Global(38)];
    v14 := D.ExternalWord(D.Target(10),4);
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+3)];
    D.Words[D.Check(Int64(v13)+3)] := v15;
    v16 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v16)+8)] := 0;
    v17 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v17)+9)] := 0;
    v18 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v18)+0)] := 0;
    v19 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v19)+1)] := 0;
    v20 := -(1);
    D.Words[D.Global(36)] := v20;
    v21 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v21)+3)] := 0;
    v22 := -(1);
    D.Words[D.Global(37)] := v22;
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(35)] := 7;
    D.Words[D.Global(38)] := 0;
    begin D.Step(14734); goto B14734 end;
  B14734:
    v1 := D.Words[D.Global(20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(35)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(14783); goto B14783 end else begin D.Step(14748); goto B14748 end;
  B14748:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(35)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    v5 := D.Global(27);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(37)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(14773); goto B14773 end else begin D.Step(14767); goto B14767 end;
  B14767:
    v1 := D.Words[D.Global(35)];
    D.Words[D.Global(37)] := v1;
    begin D.Step(14783); goto B14783 end;
  B14773:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(14783); goto B14783 end else begin D.Step(14779); goto B14779 end;
  B14779:
    v1 := D.Words[D.Global(35)];
    D.Words[D.Global(36)] := v1;
    begin D.Step(14783); goto B14783 end;
  B14783:
    v1 := D.Words[D.Global(35)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(35)] := v2;
    v3 := D.Words[D.Global(38)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(14734); goto B14734 end else begin D.Step(14795); goto B14795 end;
  B14795:
    D.Words[D.Global(9)] := 0;
    v1 := D.ExternalWord(D.Target(10),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 73);
    if v3=0 then begin D.Step(14825); goto B14825 end else begin D.Step(14807); goto B14807 end;
  B14807:
    v1 := D.Words[D.Global(36)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(37)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(36)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := D.Words[D.Global(37)];
    if Cardinal(v7)>31 then D.Trap('set element');
    v8 := LongInt(Cardinal(1) shl v7);
    v9 := v6 or (v8);
    D.Words[D.Global(12)] := v9;
    begin D.Step(14831); goto B14831 end;
  B14825:
    D.Words[D.Global(10)] := 8;
    D.Words[D.Global(11)] := 7;
    D.Words[D.Global(12)] := 15;
    begin D.Step(14831); goto B14831 end;
  B14831:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(11)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Global(10)];
    v5 := v3 or (v4);
    D.Words[D.Global(25)] := v5;
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    PC := 14845;
    D.Invoke(D.Target(5),8);
    Exit;
  B14845:
    v1 := D.ExternalWord(D.Target(5),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(14864); goto B14864 end else begin D.Step(14854); goto B14854 end;
  B14854:
    v1 := D.ExternalWord(D.Target(5),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Global(23)] := v4;
    begin D.Step(14864); goto B14864 end;
  B14864:
    PC := 14865;
    D.Enter(2,D.Frame^);
    Exit;
  B14865:
    D.Words[D.Global(33)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    520..520: Routine65;
    526..526: Routine66;
    532..532: Routine67;
    539..539: Routine68;
    545..564: Routine69;
    565..583: Routine70;
    584..674: Routine71;
    675..675: Routine72;
    698..739: Routine73;
    741..765: Routine74;
    768..792: Routine75;
    795..819: Routine76;
    822..846: Routine77;
    849..873: Routine78;
    876..894: Routine79;
    897..931: Routine80;
    934..968: Routine81;
    975..1009: Routine82;
    1016..1050: Routine83;
    1053..1072: Routine84;
    1073..1089: Routine85;
    1090..1103: Routine86;
    1104..1121: Routine87;
    1140..1181: Routine88;
    1184..1213: Routine3;
    1217..1227: Routine4;
    1231..1235: Routine89;
    1241..1261: Routine90;
    1265..1265: Routine92;
    1286..1326: Routine93;
    1327..1699: Routine91;
    1700..1736: Routine1;
    1760..1905: Routine2;
    1906..1974: Routine94;
    1975..2045: Routine95;
    2046..2083: Routine9;
    2084..2147: Routine10;
    2150..2276: Routine96;
    2277..2372: Routine97;
    2373..2457: Routine11;
    2458..2492: Routine12;
    2493..2638: Routine15;
    2650..2706: Routine16;
    2711..2840: Routine17;
    2847..2975: Routine18;
    2982..2998: Routine19;
    3002..3022: Routine20;
    3032..3188: Routine98;
    3211..3298: Routine99;
    3299..3313: Routine5;
    3314..3441: Routine100;
    3444..3476: Routine7;
    3477..3514: Routine8;
    3517..3549: Routine101;
    3552..3611: Routine6;
    3614..3698: Routine102;
    3699..3916: Routine103;
    3919..4196: Routine104;
    4199..4389: Routine23;
    4403..4443: Routine24;
    4448..4504: Routine25;
    4505..4540: Routine26;
    4541..4637: Routine27;
    4640..4837: Routine105;
    4865..4996: Routine13;
    4997..5141: Routine14;
    5142..5247: Routine107;
    5254..5439: Routine108;
    5442..5958: Routine106;
    5961..6003: Routine21;
    6006..6034: Routine22;
    6037..6328: Routine28;
    6342..6383: Routine29;
    6388..6476: Routine109;
    6509..6584: Routine110;
    6585..6854: Routine111;
    6855..6855: Routine112;
    6874..7001: Routine113;
    7002..7433: Routine114;
    7434..7644: Routine31;
    7647..7807: Routine30;
    7808..7877: Routine37;
    7878..7898: Routine32;
    7908..7953: Routine33;
    7954..7989: Routine34;
    7990..8000: Routine115;
    8001..8259: Routine116;
    8260..8317: Routine117;
    8318..8508: Routine119;
    8509..8934: Routine120;
    8935..9112: Routine118;
    9118..9387: Routine122;
    9388..9654: Routine121;
    9656..10019: Routine35;
    10020..10036: Routine36;
    10042..10059: Routine38;
    10064..10104: Routine39;
    10165..10445: Routine40;
    10446..10564: Routine41;
    10569..10600: Routine42;
    10603..10657: Routine43;
    10660..10733: Routine44;
    10734..10756: Routine45;
    10757..10779: Routine46;
    10780..10802: Routine47;
    10803..10824: Routine48;
    10825..10851: Routine49;
    10852..10876: Routine50;
    10877..10918: Routine51;
    10953..10994: Routine123;
    11001..11095: Routine125;
    11097..11708: Routine124;
    11711..11961: Routine52;
    11982..12112: Routine53;
    12117..12147: Routine54;
    12148..12170: Routine55;
    12171..12250: Routine56;
    12251..12659: Routine57;
    12660..12681: Routine58;
    12682..12757: Routine59;
    12760..13026: Routine60;
    13029..13187: Routine61;
    13190..13210: Routine62;
    13218..13259: Routine63;
    13262..13756: Routine126;
    13757..13894: Routine127;
    13966..14095: Routine128;
    14098..14107: Routine129;
    14113..14491: Routine64;
    14492..14865: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

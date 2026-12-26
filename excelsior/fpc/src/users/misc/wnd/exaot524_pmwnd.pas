unit ExAot524_pmWnd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wnd/pmWnd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init524(var Image: TCodeModule);
procedure Run524(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init524(var Image: TCodeModule);
  const DataBytes: array[0..1147] of Byte = (
    112,109,87,110,100,0,0,0,157,4,0,0,2,5,0,0,68,73,83,80,79,83,69,0,99,108,105,112,100,101,115,107,
    40,37,100,44,37,100,44,37,100,44,37,100,32,32,37,100,32,37,100,32,37,100,32,37,100,41,32,32,32,0,0,0,
    99,108,105,112,100,101,115,107,40,37,100,44,37,100,44,37,100,44,37,100,41,32,32,32,0,0,0,0,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,114,101,102,100,115,107,40,37,48,56,104,44,
    37,48,56,104,44,37,100,44,37,100,44,37,100,44,37,100,41,32,32,32,0,0,0,0,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    0,0,0,0,99,108,101,97,114,40,37,48,56,104,44,37,48,56,104,44,37,100,44,37,100,44,37,100,44,37,100,41,
    32,32,32,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,0,115,105,110,107,117,112,40,37,48,56,104,44,37,48,56,104,
    44,37,100,44,37,100,44,37,100,44,37,100,41,32,32,32,0,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,115,105,110,107,40,37,48,56,
    104,44,37,48,56,104,44,37,100,44,37,100,44,37,100,44,37,100,41,32,32,32,0,0,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,101,109,101,114,
    103,101,117,112,40,37,48,56,104,44,37,48,56,104,44,37,100,44,37,100,44,37,100,44,37,100,41,32,32,32,0,0,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,0,0,0,101,109,101,114,103,101,40,37,48,56,104,44,37,48,56,104,44,37,100,44,37,100,44,37,100,44,37,100,
    41,32,32,32,0,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,0,0,0,215,23,0,0,4,24,0,0,39,23,0,0,86,23,0,0,0,0,0,0,
    193,33,0,0,100,33,0,0,198,33,0,0,168,33,0,0,210,33,0,0,220,33,0,0,237,33,0,0,5,34,0,0,
    22,34,0,0,165,34,0,0,128,33,0,0,80,34,0,0,39,34,0,0,51,34,0,0,63,34,0,0,134,34,0,0,
    107,34,0,0,98,46,0,0,176,1,0,0,218,5,0,0,2,7,0,0,101,8,0,0,254,19,0,0,201,20,0,0,
    8,21,0,0,145,21,0,0,150,22,0,0,51,24,0,0,57,19,0,0,91,19,0,0,202,19,0,0,172,26,0,0,
    87,28,0,0,142,28,0,0,178,27,0,0,252,26,0,0,208,25,0,0,193,28,0,0,14,29,0,0,52,29,0,0,
    80,29,0,0,12,30,0,0,31,30,0,0,73,30,0,0,115,30,0,0,53,31,0,0,117,31,0,0,246,31,0,0,
    25,32,0,0,156,32,0,0,29,36,0,0,249,36,0,0,69,41,0,0,117,36,0,0,14,37,0,0,138,37,0,0,
    246,37,0,0,89,38,0,0,205,38,0,0,83,39,0,0,217,39,0,0,111,40,0,0,3,42,0,0,45,43,0,0,
    162,43,0,0,32,44,0,0,150,44,0,0,119,42,0,0,210,42,0,0,233,45,0,0,193,45,0,0,7,46,0,0,
    249,44,0,0,37,46,0,0,68,46,0,0,78,46,0,0,88,46,0,0,180,1,0,0,193,1,0,0,206,1,0,0,
    212,1,0,0,218,1,0,0,224,1,0,0,246,1,0,0,11,2,0,0,123,2,0,0,27,3,0,0,156,3,0,0,
    104,3,0,0,92,5,0,0,36,4,0,0,83,4,0,0,216,5,0,0,122,7,0,0,201,9,0,0,192,10,0,0,
    228,10,0,0,12,11,0,0,131,12,0,0,209,13,0,0,211,13,0,0,70,14,0,0,101,15,0,0,142,15,0,0,
    176,15,0,0,217,15,0,0,2,16,0,0,128,16,0,0,3,17,0,0,111,17,0,0,1,18,0,0,132,18,0,0,
    34,19,0,0,103,20,0,0,152,20,0,0,85,21,0,0,97,22,0,0,73,26,0,0,238,26,0,0,166,27,0,0,
    159,29,0,0,187,32,0,0,180,34,0,0,124,35,0,0,156,45,0,0,13,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'pmWnd'; Path := Name+'.pas';
    Pool := 177; Procs := 108; Code := Procs;
    Multi := 1; Extra := 10;
    Globals := 31; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 129;
    Imports[2].Target := 33;
    Imports[3].Target := 130;
    Imports[4].Target := 37;
    Imports[5].Target := 128;
    Imports[6].Target := 56;
    Imports[7].Target := 55;
    Imports[8].Target := 35;
    Imports[9].Target := 66;
    Imports[10].Target := 67;
    Imports[11].Target := 68;
  end end;

procedure Run524(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B432;
  var v1, v2: LongInt;
  begin
    case PC of
      432: goto B432;
    else D.Trap('invalid continuation') end;
  B432:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B436, B445, B447;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      436: goto B436;
      445: goto B445;
      447: goto B447;
    else D.Trap('invalid continuation') end;
  B436:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(447); goto B447 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B449, B458, B460;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      449: goto B449;
      458: goto B458;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B449:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(460); goto B460 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B462;
  begin
    case PC of
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B462:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B468;
  begin
    case PC of
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B468:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B474;
  begin
    case PC of
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B474:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 165;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B480, B489, B497, B501;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      480: goto B480;
      489: goto B489;
      497: goto B497;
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
    D.Invoke(D.Target(8),4);
    Exit;
  B489:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(501); goto B501 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(501); goto B501 end;
  B501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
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
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(522); goto B522 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(522); goto B522 end;
  B522:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B523, B539, B542, B549, B552, B563, B573, B586, B592, B597, B603, B619;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      523: goto B523;
      539: goto B539;
      542: goto B542;
      549: goto B549;
      552: goto B552;
      563: goto B563;
      573: goto B573;
      586: goto B586;
      592: goto B592;
      597: goto B597;
      603: goto B603;
      619: goto B619;
    else D.Trap('invalid continuation') end;
  B523:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(542); goto B542 end else begin D.Step(539); goto B539 end;
  B539:
    D.Trap('TRAP 72');
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(552); goto B552 end else begin D.Step(549); goto B549 end;
  B549:
    D.Trap('TRAP 72');
    Exit;
  B552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(573); goto B573 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+57)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+58)] := 2147483520;
    begin D.Step(619); goto B619 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(592); goto B592 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+68)];
    D.Words[D.Check(Int64(v1)+57)] := v3;
    begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(603); goto B603 end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    D.Words[D.Check(Int64(v1)+58)] := v3;
    begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+68)];
    D.Words[D.Check(Int64(v2)+68)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+68)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+67)];
    D.Words[D.Check(Int64(v6)+67)] := v8;
    begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+33);
    D.ForwardWords(v1,v2,33);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+67)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+68)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B635, B649, B652, B659, B662, B671, B678, B681, B688, B691, B715, B722, B725, B732, B735, B742, B745, B774, B777, B783, B787, B794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      635: goto B635;
      649: goto B649;
      652: goto B652;
      659: goto B659;
      662: goto B662;
      671: goto B671;
      678: goto B678;
      681: goto B681;
      688: goto B688;
      691: goto B691;
      715: goto B715;
      722: goto B722;
      725: goto B725;
      732: goto B732;
      735: goto B735;
      742: goto B742;
      745: goto B745;
      774: goto B774;
      777: goto B777;
      783: goto B783;
      787: goto B787;
      794: goto B794;
    else D.Trap('invalid continuation') end;
  B635:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(652); goto B652 end else begin D.Step(649); goto B649 end;
  B649:
    D.Trap('TRAP 72');
    Exit;
  B652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(662); goto B662 end else begin D.Step(659); goto B659 end;
  B659:
    D.Trap('TRAP 72');
    Exit;
  B662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(715); goto B715 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(681); goto B681 end else begin D.Step(678); goto B678 end;
  B678:
    D.Trap('TRAP 72');
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(691); goto B691 end else begin D.Step(688); goto B688 end;
  B688:
    D.Trap('TRAP 72');
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+57)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+58)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+67)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+68)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(Int64(v7)+33);
    D.ForwardWords(v7,v8,33);
    D.ReturnFrame();
    Exit;
  B715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+56)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(725); goto B725 end else begin D.Step(722); goto B722 end;
  B722:
    D.Trap('TRAP 72');
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(735); goto B735 end else begin D.Step(732); goto B732 end;
  B732:
    D.Trap('TRAP 72');
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(745); goto B745 end else begin D.Step(742); goto B742 end;
  B742:
    D.Trap('TRAP 72');
    Exit;
  B745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    D.Words[D.Check(Int64(v1)+67)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+68)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+67)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+68)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+68)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+67)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+57)];
    v15 := Ord(v12 = v14);
    if v15=0 then begin D.Step(794); goto B794 end else begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(783); goto B783 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+57)] := v2;
    begin D.Step(787); goto B787 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+58)] := v2;
    begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+33);
    D.ForwardWords(v1,v2,33);
    begin D.Step(794); goto B794 end;
  B794:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B795, B807, B808, B816, B827, B842, B851, B860;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      795: goto B795;
      807: goto B807;
      808: goto B808;
      816: goto B816;
      827: goto B827;
      842: goto B842;
      851: goto B851;
      860: goto B860;
    else D.Trap('invalid continuation') end;
  B795:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+77)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(808); goto B808 end else begin D.Step(807); goto B807 end;
  B807:
    D.ReturnFrame();
    Exit;
  B808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(842); goto B842 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 842;
    D.Invoke(D.Target(8),5);
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(816); goto B816 end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 860;
    D.Invoke(D.Target(8),5);
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+77)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+33);
    D.ForwardWords(v2,v3,33);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B872, B879, B891, B909, B918, B923;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      872: goto B872;
      879: goto B879;
      891: goto B891;
      909: goto B909;
      918: goto B918;
      923: goto B923;
    else D.Trap('invalid continuation') end;
  B872:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(909); goto B909 end else begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v8) * (v11));
    D.ResultWord(v5);
    D.ResultWord(v12);
    PC := 909;
    D.Invoke(D.Target(8),5);
    Exit;
  B909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(879); goto B879 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 923;
    D.Invoke(D.Target(8),5);
    Exit;
  B923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B924, B938, B942, B943, B972, B975, B978, B990, B996, B1010, B1014, B1018, B1019, B1034, B1043, B1045, B1048;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      924: goto B924;
      938: goto B938;
      942: goto B942;
      943: goto B943;
      972: goto B972;
      975: goto B975;
      978: goto B978;
      990: goto B990;
      996: goto B996;
      1010: goto B1010;
      1014: goto B1014;
      1018: goto B1018;
      1019: goto B1019;
      1034: goto B1034;
      1043: goto B1043;
      1045: goto B1045;
      1048: goto B1048;
    else D.Trap('invalid continuation') end;
  B924:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(14);
    PC := 938;
    D.Enter(65,D.Frame^);
    Exit;
  B938:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(943); goto B943 end else begin D.Step(942); goto B942 end;
  B942:
    D.ReturnFrame();
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+40)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+3)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) + (6));
    D.ResultWord(v14);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    PC := 972;
    D.Invoke(D.Target(4),6);
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1045); goto B1045 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1045); goto B1045 end else begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := v3 and (31);
    Inc(D.Words[D.Check(v1)],v4);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1034); goto B1034 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1010;
    D.Enter(65,D.Frame^);
    Exit;
  B1010:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1019); goto B1019 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1018;
    D.Enter(71,D.Frame^);
    Exit;
  B1018:
    D.ReturnFrame();
    Exit;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1034;
    D.Invoke(D.Target(4),3);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(990); goto B990 end else begin D.Step(1043); goto B1043 end;
  B1043:
    begin D.Step(1048); goto B1048 end;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+77)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v3)+33);
    D.ForwardWords(v3,v4,33);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B1060, B1071, B1082, B1097, B1106;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1060: goto B1060;
      1071: goto B1071;
      1082: goto B1082;
      1097: goto B1097;
      1106: goto B1106;
    else D.Trap('invalid continuation') end;
  B1060:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 13+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1097;
    D.Invoke(D.Target(8),5);
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1106); goto B1106 end;
  B1106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B1107, B1130, B1134, B1135, B1150, B1156, B1163, B1168, B1169, B1178, B1181, B1223, B1227, B1243, B1248, B1281, B1282, B1308, B1312, B1328, B1333, B1366, B1367, B1371;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1107: goto B1107;
      1130: goto B1130;
      1134: goto B1134;
      1135: goto B1135;
      1150: goto B1150;
      1156: goto B1156;
      1163: goto B1163;
      1168: goto B1168;
      1169: goto B1169;
      1178: goto B1178;
      1181: goto B1181;
      1223: goto B1223;
      1227: goto B1227;
      1243: goto B1243;
      1248: goto B1248;
      1281: goto B1281;
      1282: goto B1282;
      1308: goto B1308;
      1312: goto B1312;
      1328: goto B1328;
      1333: goto B1333;
      1366: goto B1366;
      1367: goto B1367;
      1371: goto B1371;
    else D.Trap('invalid continuation') end;
  B1107:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (6));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v10) * (v12));
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1130;
    D.Enter(65,D.Frame^);
    Exit;
  B1130:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.ReturnFrame();
    Exit;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1150;
    D.Invoke(D.Target(4),3);
    Exit;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1156;
    D.Enter(60,D.Frame^);
    Exit;
  B1156:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1163;
    D.Enter(60,D.Frame^);
    Exit;
  B1163:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1169); goto B1169 end else begin D.Step(1168); goto B1168 end;
  B1168:
    D.ReturnFrame();
    Exit;
  B1169:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+60)];
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := LongInt(Int64(v4) + (v10));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (6));
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>7) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) * (v20));
    v22 := LongInt(Int64(v15) + (v21));
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := v24 and (31);
    D.Words[D.Check(D.Frame^+8)] := v25;
    v26 := Ord(v25=0);
    if v26=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1223); goto B1223 end;
  B1223:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1243); goto B1243 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>31) then D.Trap('range');
    v2 := LongInt(Int64(31) - (v1));
    v3 := Ord(v2 >= 0);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    v5 := SarLongInt(v4,v2 and 31);
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := v8 and not (v9);
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Check(D.Frame^+11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    Dec(D.Words[D.Check(v11)],v13);
    v14 := D.Check(D.Frame^+9);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    Dec(D.Words[D.Check(v14)],v16);
    v17 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := Ord(v18=0);
    if v19=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1281); goto B1281 end;
  B1281:
    D.ReturnFrame();
    Exit;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (6));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := v10 and (31);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1308); goto B1308 end;
  B1308:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1328); goto B1328 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>31) then D.Trap('range');
    v2 := LongInt(Int64(31) - (v1));
    v3 := Ord(v2 >= 0);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    v5 := SarLongInt(v4,v2 and 31);
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := v8 and not (v9);
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Check(D.Frame^+11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    Inc(D.Words[D.Check(v11)],v13);
    v14 := D.Check(D.Frame^+9);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    Inc(D.Words[D.Check(v14)],v16);
    v17 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := Ord(v18=0);
    if v19=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1366); goto B1366 end;
  B1366:
    D.ReturnFrame();
    Exit;
  B1367:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B1372, B1391, B1396, B1397, B1426, B1429, B1432, B1436, B1442, B1447, B1451, B1454, B1455, B1466, B1474, B1483, B1485, B1488, B1491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1372: goto B1372;
      1391: goto B1391;
      1396: goto B1396;
      1397: goto B1397;
      1426: goto B1426;
      1429: goto B1429;
      1432: goto B1432;
      1436: goto B1436;
      1442: goto B1442;
      1447: goto B1447;
      1451: goto B1451;
      1454: goto B1454;
      1455: goto B1455;
      1466: goto B1466;
      1474: goto B1474;
      1483: goto B1483;
      1485: goto B1485;
      1488: goto B1488;
      1491: goto B1491;
    else D.Trap('invalid continuation') end;
  B1372:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+77)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1396;
    D.Enter(70,D.Frame^);
    Exit;
  B1396:
    D.ReturnFrame();
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+40)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+3)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v13) + (6));
    D.ResultWord(v14);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    PC := 1426;
    D.Invoke(D.Target(4),6);
    Exit;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1432); goto B1432 end;
  B1432:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 7;
    begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1447;
    D.Enter(74,D.Frame^);
    Exit;
  B1447:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1454;
    D.Enter(73,D.Frame^);
    Exit;
  B1454:
    D.ReturnFrame();
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1483); goto B1483 end;
  B1483:
    begin D.Step(1488); goto B1488 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1491;
    D.Enter(73,D.Frame^);
    Exit;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B1496;
  begin
    case PC of
      1496: goto B1496;
    else D.Trap('invalid continuation') end;
  B1496:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1498, B1513, B1518, B1523, B1525, B1527, B1528, B1534, B1538, B1543, B1723, B1728, B1732, B1739, B1740, B1745, B1752, B1772, B1780;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63: LongInt;
  begin
    case PC of
      1498: goto B1498;
      1513: goto B1513;
      1518: goto B1518;
      1523: goto B1523;
      1525: goto B1525;
      1527: goto B1527;
      1528: goto B1528;
      1534: goto B1534;
      1538: goto B1538;
      1543: goto B1543;
      1723: goto B1723;
      1728: goto B1728;
      1732: goto B1732;
      1739: goto B1739;
      1740: goto B1740;
      1745: goto B1745;
      1752: goto B1752;
      1772: goto B1772;
      1780: goto B1780;
    else D.Trap('invalid continuation') end;
  B1498:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1523); goto B1523 end end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1525); goto B1525 end;
  B1525:
    PC := 1527;
    D.Enter(63,D.Frame^);
    Exit;
  B1527:
    D.ReturnFrame();
    Exit;
  B1528:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 1534;
    D.Enter(65,D.Frame^);
    Exit;
  B1534:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+66)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Words[D.Global(13)];
    D.ForwardWords(v3,v4,10);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+52)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v7)+33)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+35)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+53)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v13)+34)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+36)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Global(6)];
    v20 := v18 and (v19);
    D.Words[D.Check(Int64(v17)+41)] := v20;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Global(8)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := v22 and (v24);
    D.Words[D.Check(Int64(v21)+40)] := v25;
    v26 := D.Words[D.Check(D.Frame^+11)];
    v27 := D.Words[D.Check(Int64(v26)+40)];
    D.Words[D.Check(Int64(v26)+42)] := v27;
    v28 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v28)+39)] := 3;
    v29 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v29)+44)] := 1;
    v30 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v30)+45)] := 0;
    v31 := D.Words[D.Check(D.Frame^+11)];
    v32 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v31)+56)] := v32;
    v33 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v33)+57)] := 2147483520;
    v34 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v34)+58)] := 2147483520;
    v35 := D.Words[D.Check(D.Frame^+11)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Token(0,4);
    v38 := Ord(v36 = v37);
    D.Words[D.Check(Int64(v35)+43)] := v38;
    v39 := D.Words[D.Check(D.Frame^+11)];
    v40 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v39)+65)] := v40;
    v41 := D.Words[D.Check(D.Frame^+11)];
    v42 := D.Token(0,75);
    D.Words[D.Check(Int64(v41)+59)] := v42;
    v43 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v43)+60)] := 0;
    v44 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v44)+61)] := 0;
    v45 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v45)+63)] := 4096;
    v46 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v46)+62)] := 0;
    v47 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v47)+64)] := 4096;
    v48 := D.Words[D.Check(D.Frame^+11)];
    v49 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v48)+69)] := v49;
    v50 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v50)+77)] := 2147483520;
    v51 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v51)+67)] := 2147483520;
    v52 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v52)+68)] := 2147483520;
    D.Words[D.Check(D.Frame^-3)] := 2147483520;
    v53 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v53)+72)] := 2147483520;
    v54 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v54)+73)] := 2147483520;
    v55 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v55)+74)] := 2147483520;
    v56 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v56)+75)] := 2147483520;
    v57 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v57)+76)] := 2147483520;
    v58 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v58)+71)] := 2147483520;
    v59 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v59)+70)] := 1;
    v60 := D.Words[D.Check(D.Frame^+11)];
    v61 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v60)+66)] := v61;
    v62 := D.Words[D.Check(D.Frame^+9)];
    v63 := D.Words[D.Check(Int64(v62)+43)];
    if v63=0 then begin D.Step(1740); goto B1740 end else begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1728;
    D.Enter(70,D.Frame^);
    Exit;
  B1728:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1740); goto B1740 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 1739;
    D.Invoke(D.Target(8),5);
    Exit;
  B1739:
    D.ReturnFrame();
    Exit;
  B1740:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+57)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1752;
    D.Enter(68,D.Frame^);
    Exit;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+37)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+38)] := v10;
    begin D.Step(1780); goto B1780 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+37)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+38)] := 0;
    begin D.Step(1780); goto B1780 end;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+33);
    D.ForwardWords(v1,v2,33);
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1794, B1811, B1818, B1821, B1823, B1824, B1828, B1833, B1843, B1848, B1853, B1861, B1865, B1870, B1875, B1881, B1890, B1893, B1896, B1899, B1910;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1794: goto B1794;
      1811: goto B1811;
      1818: goto B1818;
      1821: goto B1821;
      1823: goto B1823;
      1824: goto B1824;
      1828: goto B1828;
      1833: goto B1833;
      1843: goto B1843;
      1848: goto B1848;
      1853: goto B1853;
      1861: goto B1861;
      1865: goto B1865;
      1870: goto B1870;
      1875: goto B1875;
      1881: goto B1881;
      1890: goto B1890;
      1893: goto B1893;
      1896: goto B1896;
      1899: goto B1899;
      1910: goto B1910;
    else D.Trap('invalid continuation') end;
  B1794:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1821); goto B1821 end end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1821); goto B1821 end end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.ReturnFrame();
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Pool()+4;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1828); goto B1828 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 1861;
    D.IndirectCall();
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1865); goto B1865 end;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 1875;
    D.Enter(3,D.Frame^);
    Exit;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1865); goto B1865 end;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+44)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1890); goto B1890 end;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1893;
    D.Enter(7,D.Frame^);
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1896;
    D.Enter(69,D.Frame^);
    Exit;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1899;
    D.Enter(67,D.Frame^);
    Exit;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+66)] := 0;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(78);
    PC := 1910;
    D.Invoke(D.Target(8),5);
    Exit;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B1914, B1963, B1964, B1985, B1995, B2000, B2010, B2018, B2023, B2031, B2036, B2041, B2044, B2046, B2047, B2069, B2086, B2092, B2114, B2131, B2148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1914: goto B1914;
      1963: goto B1963;
      1964: goto B1964;
      1985: goto B1985;
      1995: goto B1995;
      2000: goto B2000;
      2010: goto B2010;
      2018: goto B2018;
      2023: goto B2023;
      2031: goto B2031;
      2036: goto B2036;
      2041: goto B2041;
      2044: goto B2044;
      2046: goto B2046;
      2047: goto B2047;
      2069: goto B2069;
      2086: goto B2086;
      2092: goto B2092;
      2114: goto B2114;
      2131: goto B2131;
      2148: goto B2148;
    else D.Trap('invalid continuation') end;
  B1914:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(13)];
    D.ForwardWords(v3,v4,10);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+40)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+40)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+77)];
    D.Words[D.Check(D.Frame^+15)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+37)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(D.Frame^+16)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(Int64(v18)+38)];
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(D.Frame^+17)] := v20;
    v21 := D.Words[D.Check(D.Frame^+15)];
    v22 := Ord(v21 = 2147483520);
    if v22=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1963); goto B1963 end;
  B1963:
    D.ReturnFrame();
    Exit;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(1995); goto B1995 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2010); goto B2010 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2023); goto B2023 end else begin D.Step(2018); goto B2018 end;
  B2018:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2044); goto B2044 end end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2044); goto B2044 end;
  B2044:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2046); goto B2046 end;
  B2046:
    D.ReturnFrame();
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(8)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) * (v17));
    D.Words[D.Check(D.Frame^+19)] := v18;
    begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v2 and (v4);
    D.Words[D.Check(D.Frame^+20)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(D.Frame^+22)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v8) + (6));
    D.Words[D.Check(D.Frame^+21)] := v9;
    begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2114); goto B2114 end else begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+22)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(2114); goto B2114 end;
  B2114:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+22);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2086); goto B2086 end else begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+19);
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2069); goto B2069 end else begin D.Step(2148); goto B2148 end;
  B2148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2149, B2166, B2167, B2176, B2177, B2200, B2212, B2217, B2229, B2238, B2244, B2253, B2259, B2265, B2269, B2271, B2272, B2304, B2321, B2326, B2347, B2361, B2379, B2380, B2401, B2406, B2425, B2430, B2447, B2462, B2486, B2504;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2149: goto B2149;
      2166: goto B2166;
      2167: goto B2167;
      2176: goto B2176;
      2177: goto B2177;
      2200: goto B2200;
      2212: goto B2212;
      2217: goto B2217;
      2229: goto B2229;
      2238: goto B2238;
      2244: goto B2244;
      2253: goto B2253;
      2259: goto B2259;
      2265: goto B2265;
      2269: goto B2269;
      2271: goto B2271;
      2272: goto B2272;
      2304: goto B2304;
      2321: goto B2321;
      2326: goto B2326;
      2347: goto B2347;
      2361: goto B2361;
      2379: goto B2379;
      2380: goto B2380;
      2401: goto B2401;
      2406: goto B2406;
      2425: goto B2425;
      2430: goto B2430;
      2447: goto B2447;
      2462: goto B2462;
      2486: goto B2486;
      2504: goto B2504;
    else D.Trap('invalid continuation') end;
  B2149:
    D.SaveValues();
    D.Reserve(12);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2167); goto B2167 end else begin D.Step(2166); goto B2166 end;
  B2166:
    D.ReturnFrame();
    Exit;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2177); goto B2177 end else begin D.Step(2176); goto B2176 end;
  B2176:
    D.ReturnFrame();
    Exit;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2212); goto B2212 end;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+17)] := v4;
    begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2259); goto B2259 end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+16)] := v4;
    begin D.Step(2259); goto B2259 end;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2269); goto B2269 end end else begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2271); goto B2271 end;
  B2271:
    D.ReturnFrame();
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(8)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) * (v17));
    D.Words[D.Check(D.Frame^+19)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+70)];
    v21 := v20 and (1);
    v22 := Ord(v21=0);
    if v22=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2304); goto B2304 end;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+40)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v2 and (v4);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(D.Frame^+21)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (6));
    D.Words[D.Check(D.Frame^+20)] := v9;
    begin D.Step(2321); goto B2321 end;
  B2321:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2326); goto B2326 end;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    begin D.Step(2347); goto B2347 end;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2321); goto B2321 end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+19);
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+16);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2379); goto B2379 end;
  B2379:
    D.ReturnFrame();
    Exit;
  B2380:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (6));
    D.Words[D.Check(D.Frame^+20)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+41)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Global(8)];
    v10 := LongInt(Int64(v9) + (6));
    D.Words[D.Check(D.Frame^+21)] := v10;
    begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2425); goto B2425 end else begin D.Step(2406); goto B2406 end;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BitTransfer(False);
    begin D.Step(2462); goto B2462 end;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2447); goto B2447 end else begin D.Step(2430); goto B2430 end;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := v7 and (31);
    v9 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(2462); goto B2462 end;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := v7 and (31);
    v9 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.BitTransfer(False);
    begin D.Step(2462); goto B2462 end;
  B2462:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2486); goto B2486 end;
  B2486:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+19);
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+16);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2504); goto B2504 end;
  B2504:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B2505, B2517, B2523, B2526, B2529, B2535, B2538, B2545, B2548, B2553, B2556, B2558, B2559, B2578, B2585, B2590, B2597, B2607, B2614, B2624, B2631, B2636, B2639, B2641, B2642, B2650, B2656, B2716, B2718, B2746;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      2505: goto B2505;
      2517: goto B2517;
      2523: goto B2523;
      2526: goto B2526;
      2529: goto B2529;
      2535: goto B2535;
      2538: goto B2538;
      2545: goto B2545;
      2548: goto B2548;
      2553: goto B2553;
      2556: goto B2556;
      2558: goto B2558;
      2559: goto B2559;
      2578: goto B2578;
      2585: goto B2585;
      2590: goto B2590;
      2597: goto B2597;
      2607: goto B2607;
      2614: goto B2614;
      2624: goto B2624;
      2631: goto B2631;
      2636: goto B2636;
      2639: goto B2639;
      2641: goto B2641;
      2642: goto B2642;
      2650: goto B2650;
      2656: goto B2656;
      2716: goto B2716;
      2718: goto B2718;
      2746: goto B2746;
    else D.Trap('invalid continuation') end;
  B2505:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2523); goto B2523 end end else begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2529); goto B2529 end else begin D.Step(2526); goto B2526 end;
  B2526:
    D.Trap('TRAP 72');
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(2538); goto B2538 end else begin D.Step(2535); goto B2535 end;
  B2535:
    D.Trap('TRAP 72');
    Exit;
  B2538:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2548); goto B2548 end else begin D.Step(2545); goto B2545 end;
  B2545:
    D.Trap('TRAP 72');
    Exit;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2556); goto B2556 end end else begin D.Step(2553); goto B2553 end;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2559); goto B2559 end else begin D.Step(2558); goto B2558 end;
  B2558:
    D.ReturnFrame();
    Exit;
  B2559:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2590); goto B2590 end;
  B2590:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2597); goto B2597 end;
  B2597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2614); goto B2614 end else begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(2614); goto B2614 end;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+36)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2631); goto B2631 end else begin D.Step(2624); goto B2624 end;
  B2624:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(2631); goto B2631 end;
  B2631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2639); goto B2639 end end else begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2639); goto B2639 end;
  B2639:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2642); goto B2642 end else begin D.Step(2641); goto B2641 end;
  B2641:
    D.ReturnFrame();
    Exit;
  B2642:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+41)];
    if v2=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(Int64(v2)+46);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+41)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(Int64(v8)+41)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Global(8)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := D.Words[D.Check(Int64(v13)+37)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := D.Words[D.Check(Int64(v17)+38)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := D.Words[D.Check(Int64(v21)+37)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := LongInt(Int64(v22) + (v23));
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := LongInt(Int64(v24) + (v25));
    v27 := LongInt(Int64(v26) - (1));
    v28 := D.Words[D.Check(D.Frame^-1)];
    v29 := D.Words[D.Check(Int64(v28)+38)];
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := LongInt(Int64(v29) + (v30));
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := LongInt(Int64(v31) + (v32));
    v34 := LongInt(Int64(v33) - (1));
    D.ResultWord(v12);
    D.ResultWord(v16);
    D.ResultWord(v20);
    D.ResultWord(v27);
    D.ResultWord(v34);
    PC := 2716;
    D.Invoke(D.Target(7),10);
    Exit;
  B2716:
    D.Release(1);
    begin D.Step(2718); goto B2718 end;
  B2718:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+70)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+70)];
    v5 := v4 or (2);
    v6 := v5 or (8);
    D.Words[D.Check(Int64(v3)+70)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+69)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2746;
    D.IndirectCall();
    Exit;
  B2746:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+70)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B2752, B2785;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2752: goto B2752;
      2785: goto B2785;
    else D.Trap('invalid continuation') end;
  B2752:
    D.SaveValues();
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(13)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(8)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 2785;
    D.Invoke(D.Target(7),10);
    Exit;
  B2785:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B2788, B2798, B2809, B2818, B2827;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2788: goto B2788;
      2798: goto B2798;
      2809: goto B2809;
      2818: goto B2818;
      2827: goto B2827;
    else D.Trap('invalid continuation') end;
  B2788:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := Ord(v3 <= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2827); goto B2827 end end else begin D.Step(2798); goto B2798 end;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2827); goto B2827 end end else begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := Ord(v3 <= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2827); goto B2827 end end else begin D.Step(2818); goto B2818 end;
  B2818:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+36)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <= v6);
    D.ResultWord(v7);
    begin D.Step(2827); goto B2827 end;
  B2827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B2828, B2840, B2843, B2845, B2846, B2852, B2860, B2867, B2869, B2882, B2885, B2900, B2921, B2924, B2931, B2940, B2942, B2964, B2967, B2975, B2984, B3007, B3017, B3025, B3043, B3070, B3074, B3083, B3093, B3116, B3128, B3137, B3156, B3183, B3187, B3200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2828: goto B2828;
      2840: goto B2840;
      2843: goto B2843;
      2845: goto B2845;
      2846: goto B2846;
      2852: goto B2852;
      2860: goto B2860;
      2867: goto B2867;
      2869: goto B2869;
      2882: goto B2882;
      2885: goto B2885;
      2900: goto B2900;
      2921: goto B2921;
      2924: goto B2924;
      2931: goto B2931;
      2940: goto B2940;
      2942: goto B2942;
      2964: goto B2964;
      2967: goto B2967;
      2975: goto B2975;
      2984: goto B2984;
      3007: goto B3007;
      3017: goto B3017;
      3025: goto B3025;
      3043: goto B3043;
      3070: goto B3070;
      3074: goto B3074;
      3083: goto B3083;
      3093: goto B3093;
      3116: goto B3116;
      3128: goto B3128;
      3137: goto B3137;
      3156: goto B3156;
      3183: goto B3183;
      3187: goto B3187;
      3200: goto B3200;
    else D.Trap('invalid continuation') end;
  B2828:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2843); goto B2843 end end else begin D.Step(2840); goto B2840 end;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(2843); goto B2843 end;
  B2843:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2846); goto B2846 end else begin D.Step(2845); goto B2845 end;
  B2845:
    D.ReturnFrame();
    Exit;
  B2846:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2867); goto B2867 end end else begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2867); goto B2867 end end else begin D.Step(2860); goto B2860 end;
  B2860:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+76)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(2867); goto B2867 end;
  B2867:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2885); goto B2885 end else begin D.Step(2869); goto B2869 end;
  B2869:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2882;
    D.IndirectCall();
    Exit;
  B2882:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2885:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2900); goto B2900 end;
  B2900:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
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
    PC := 2921;
    D.Enter(80,D.Frame^);
    Exit;
  B2921:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2924:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2940); goto B2940 end end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2940;
    D.Enter(79,D.Frame^);
    Exit;
  B2940:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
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
    PC := 2964;
    D.Enter(80,D.Frame^);
    Exit;
  B2964:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+38)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3017); goto B3017 end else begin D.Step(2975); goto B2975 end;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+38)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2984;
    D.Enter(60,D.Frame^);
    Exit;
  B2984:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3007;
    D.Enter(80,D.Frame^);
    Exit;
  B3007:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(3017); goto B3017 end;
  B3017:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3025); goto B3025 end;
  B3025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+38)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+36)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3043;
    D.Enter(60,D.Frame^);
    Exit;
  B3043:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 3070;
    D.Enter(80,D.Frame^);
    Exit;
  B3070:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3074); goto B3074 end;
  B3074:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3128); goto B3128 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3093;
    D.Enter(60,D.Frame^);
    Exit;
  B3093:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3116;
    D.Enter(80,D.Frame^);
    Exit;
  B3116:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^-1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3128); goto B3128 end;
  B3128:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3187); goto B3187 end else begin D.Step(3137); goto B3137 end;
  B3137:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3156;
    D.Enter(60,D.Frame^);
    Exit;
  B3156:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v2)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 3183;
    D.Enter(80,D.Frame^);
    Exit;
  B3183:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3187); goto B3187 end;
  B3187:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3200;
    D.IndirectCall();
    Exit;
  B3200:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B3203, B3217, B3220, B3225, B3228, B3230, B3231, B3237, B3250, B3253, B3264, B3268, B3273, B3280, B3289, B3291, B3310, B3313, B3321, B3330, B3350, B3360, B3368, B3386, B3410, B3414, B3423, B3433, B3453, B3465, B3474, B3493, B3517, B3521, B3534;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3203: goto B3203;
      3217: goto B3217;
      3220: goto B3220;
      3225: goto B3225;
      3228: goto B3228;
      3230: goto B3230;
      3231: goto B3231;
      3237: goto B3237;
      3250: goto B3250;
      3253: goto B3253;
      3264: goto B3264;
      3268: goto B3268;
      3273: goto B3273;
      3280: goto B3280;
      3289: goto B3289;
      3291: goto B3291;
      3310: goto B3310;
      3313: goto B3313;
      3321: goto B3321;
      3330: goto B3330;
      3350: goto B3350;
      3360: goto B3360;
      3368: goto B3368;
      3386: goto B3386;
      3410: goto B3410;
      3414: goto B3414;
      3423: goto B3423;
      3433: goto B3433;
      3453: goto B3453;
      3465: goto B3465;
      3474: goto B3474;
      3493: goto B3493;
      3517: goto B3517;
      3521: goto B3521;
      3534: goto B3534;
    else D.Trap('invalid continuation') end;
  B3203:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3220); goto B3220 end else begin D.Step(3217); goto B3217 end;
  B3217:
    D.Trap('TRAP 72');
    Exit;
  B3220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3228); goto B3228 end end else begin D.Step(3225); goto B3225 end;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(3228); goto B3228 end;
  B3228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3231); goto B3231 end else begin D.Step(3230); goto B3230 end;
  B3230:
    D.ReturnFrame();
    Exit;
  B3231:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3253); goto B3253 end else begin D.Step(3237); goto B3237 end;
  B3237:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3250;
    D.IndirectCall();
    Exit;
  B3250:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3253:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3268); goto B3268 end else begin D.Step(3264); goto B3264 end;
  B3264:
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    begin D.Step(3273); goto B3273 end;
  B3268:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(3273); goto B3273 end;
  B3273:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3289); goto B3289 end end else begin D.Step(3280); goto B3280 end;
  B3280:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3289;
    D.Enter(79,D.Frame^);
    Exit;
  B3289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3313); goto B3313 end else begin D.Step(3291); goto B3291 end;
  B3291:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3310;
    D.Enter(81,D.Frame^);
    Exit;
  B3310:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B3313:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+38)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3321); goto B3321 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+38)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3330;
    D.Enter(60,D.Frame^);
    Exit;
  B3330:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3350;
    D.Enter(81,D.Frame^);
    Exit;
  B3350:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(3360); goto B3360 end;
  B3360:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3414); goto B3414 end else begin D.Step(3368); goto B3368 end;
  B3368:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+38)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+36)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3386;
    D.Enter(60,D.Frame^);
    Exit;
  B3386:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3410;
    D.Enter(81,D.Frame^);
    Exit;
  B3410:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3414); goto B3414 end;
  B3414:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3423); goto B3423 end;
  B3423:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3433;
    D.Enter(60,D.Frame^);
    Exit;
  B3433:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3453;
    D.Enter(81,D.Frame^);
    Exit;
  B3453:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^-1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3465); goto B3465 end;
  B3465:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3521); goto B3521 end else begin D.Step(3474); goto B3474 end;
  B3474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3493;
    D.Enter(60,D.Frame^);
    Exit;
  B3493:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(Int64(v2)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3517;
    D.Enter(81,D.Frame^);
    Exit;
  B3517:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3521); goto B3521 end;
  B3521:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3534;
    D.IndirectCall();
    Exit;
  B3534:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B3537;
  begin
    case PC of
      3537: goto B3537;
    else D.Trap('invalid continuation') end;
  B3537:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B3539, B3547, B3550, B3560, B3565, B3572, B3575, B3605, B3611, B3620, B3626, B3651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3539: goto B3539;
      3547: goto B3547;
      3550: goto B3550;
      3560: goto B3560;
      3565: goto B3565;
      3572: goto B3572;
      3575: goto B3575;
      3605: goto B3605;
      3611: goto B3611;
      3620: goto B3620;
      3626: goto B3626;
      3651: goto B3651;
    else D.Trap('invalid continuation') end;
  B3539:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3550); goto B3550 end else begin D.Step(3547); goto B3547 end;
  B3547:
    D.Trap('TRAP 72');
    Exit;
  B3550:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3626); goto B3626 end else begin D.Step(3560); goto B3560 end;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(3611); goto B3611 end else begin D.Step(3565); goto B3565 end;
  B3565:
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
    PC := 3572;
    D.Enter(79,D.Frame^);
    Exit;
  B3572:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3611); goto B3611 end else begin D.Step(3575); goto B3575 end;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.Words[D.Check(Int64(v1)+76)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+67)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Token(0,83);
    v13 := D.Token(0,82);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 3605;
    D.Enter(80,D.Frame^);
    Exit;
  B3605:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+76)] := 2147483520;
    begin D.Step(3611); goto B3611 end;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+58)];
    v4 := Ord(v1 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3626); goto B3626 end else begin D.Step(3620); goto B3620 end;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3560); goto B3560 end;
  B3626:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Token(0,77);
    v10 := D.Token(0,82);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3651;
    D.Enter(81,D.Frame^);
    Exit;
  B3651:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B3654, B3664, B3665, B3688, B3749, B3751, B3757, B3766, B3772, B3781, B3792, B3800, B3811, B3819, B3822, B3871, B3878, B3907, B3938, B3940;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3654: goto B3654;
      3664: goto B3664;
      3665: goto B3665;
      3688: goto B3688;
      3749: goto B3749;
      3751: goto B3751;
      3757: goto B3757;
      3766: goto B3766;
      3772: goto B3772;
      3781: goto B3781;
      3792: goto B3792;
      3800: goto B3800;
      3811: goto B3811;
      3819: goto B3819;
      3822: goto B3822;
      3871: goto B3871;
      3878: goto B3878;
      3907: goto B3907;
      3938: goto B3938;
      3940: goto B3940;
    else D.Trap('invalid continuation') end;
  B3654:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3665); goto B3665 end else begin D.Step(3664); goto B3664 end;
  B3664:
    D.ReturnFrame();
    Exit;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+37)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+35)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+36)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := D.Words[D.Global(10)];
    if v10=0 then begin D.Step(3751); goto B3751 end else begin D.Step(3688); goto B3688 end;
  B3688:
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+6;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(37);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v7)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v7)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v7)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+4)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v7)+7)] := v19;
    D.RestoreValues(v7);
    D.ResultWord(7);
    PC := 3749;
    D.Invoke(D.Target(7),29);
    Exit;
  B3749:
    D.Release(12);
    begin D.Step(3751); goto B3751 end;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3766); goto B3766 end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    begin D.Step(3766); goto B3766 end;
  B3766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3781); goto B3781 end else begin D.Step(3772); goto B3772 end;
  B3772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    begin D.Step(3781); goto B3781 end;
  B3781:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := Ord(v5 > v8);
    if v9=0 then begin D.Step(3800); goto B3800 end else begin D.Step(3792); goto B3792 end;
  B3792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(3800); goto B3800 end;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := Ord(v5 > v8);
    if v9=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3811); goto B3811 end;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(3819); goto B3819 end;
  B3819:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(3940); goto B3940 end else begin D.Step(3822); goto B3822 end;
  B3822:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 280;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+16;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(24);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v7)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v7)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v7)+3)] := v15;
    D.RestoreValues(v7);
    D.ResultWord(3);
    PC := 3871;
    D.Invoke(D.Target(7),29);
    Exit;
  B3871:
    D.Release(8);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 3878;
    D.Invoke(D.Target(12),1);
    Exit;
  B3878:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+23;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3907;
    D.Invoke(D.Target(7),29);
    Exit;
  B3907:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 280;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+34;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3938;
    D.Invoke(D.Target(7),29);
    Exit;
  B3938:
    D.Release(4);
    begin D.Step(3940); goto B3940 end;
  B3940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B3941, B3954, B3979;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3941: goto B3941;
      3954: goto B3954;
      3979: goto B3979;
    else D.Trap('invalid continuation') end;
  B3941:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3954;
    D.Enter(84,D.Frame^);
    Exit;
  B3954:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Token(0,83);
    v10 := D.Token(0,82);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3979;
    D.Enter(80,D.Frame^);
    Exit;
  B3979:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B3982, B4013;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3982: goto B3982;
      4013: goto B4013;
    else D.Trap('invalid continuation') end;
  B3982:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(3);
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+58)];
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Token(0,77);
    v12 := D.Token(0,82);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 4013;
    D.Enter(81,D.Frame^);
    Exit;
  B4013:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B4016, B4029, B4054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4016: goto B4016;
      4029: goto B4029;
      4054: goto B4054;
    else D.Trap('invalid continuation') end;
  B4016:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4029;
    D.Enter(84,D.Frame^);
    Exit;
  B4029:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Token(0,86);
    v10 := D.Token(0,82);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4054;
    D.Enter(80,D.Frame^);
    Exit;
  B4054:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B4057, B4070, B4095;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4057: goto B4057;
      4070: goto B4070;
      4095: goto B4095;
    else D.Trap('invalid continuation') end;
  B4057:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4070;
    D.Enter(84,D.Frame^);
    Exit;
  B4070:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Token(0,77);
    v10 := D.Token(0,82);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4095;
    D.Enter(80,D.Frame^);
    Exit;
  B4095:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B4098, B4106, B4158, B4165, B4194, B4196, B4207, B4210, B4221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4098: goto B4098;
      4106: goto B4106;
      4158: goto B4158;
      4165: goto B4165;
      4194: goto B4194;
      4196: goto B4196;
      4207: goto B4207;
      4210: goto B4210;
      4221: goto B4221;
    else D.Trap('invalid continuation') end;
  B4098:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4196); goto B4196 end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+45;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4158;
    D.Invoke(D.Target(7),29);
    Exit;
  B4158:
    D.Release(10);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4165;
    D.Invoke(D.Target(12),1);
    Exit;
  B4165:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+54;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4194;
    D.Invoke(D.Target(7),29);
    Exit;
  B4194:
    D.Release(4);
    begin D.Step(4196); goto B4196 end;
  B4196:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+45)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4210); goto B4210 end else begin D.Step(4207); goto B4207 end;
  B4207:
    D.Trap('TRAP 72');
    Exit;
  B4210:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4221;
    D.Enter(85,D.Frame^);
    Exit;
  B4221:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B4224, B4228, B4280, B4287, B4316, B4318, B4330, B4352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4224: goto B4224;
      4228: goto B4228;
      4280: goto B4280;
      4287: goto B4287;
      4316: goto B4316;
      4318: goto B4318;
      4330: goto B4330;
      4352: goto B4352;
    else D.Trap('invalid continuation') end;
  B4224:
    D.SaveValues();
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4318); goto B4318 end else begin D.Step(4228); goto B4228 end;
  B4228:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+65;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4280;
    D.Invoke(D.Target(7),29);
    Exit;
  B4280:
    D.Release(10);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4287;
    D.Invoke(D.Target(12),1);
    Exit;
  B4287:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+73;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4316;
    D.Invoke(D.Target(7),29);
    Exit;
  B4316:
    D.Release(4);
    begin D.Step(4318); goto B4318 end;
  B4318:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4330;
    D.Enter(84,D.Frame^);
    Exit;
  B4330:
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
    v8 := D.Token(0,89);
    v9 := D.Token(0,82);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4352;
    D.Enter(80,D.Frame^);
    Exit;
  B4352:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B4355, B4359, B4411, B4418, B4447, B4449, B4460;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4355: goto B4355;
      4359: goto B4359;
      4411: goto B4411;
      4418: goto B4418;
      4447: goto B4447;
      4449: goto B4449;
      4460: goto B4460;
    else D.Trap('invalid continuation') end;
  B4355:
    D.SaveValues();
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4449); goto B4449 end else begin D.Step(4359); goto B4359 end;
  B4359:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+84;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4411;
    D.Invoke(D.Target(7),29);
    Exit;
  B4411:
    D.Release(10);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4418;
    D.Invoke(D.Target(12),1);
    Exit;
  B4418:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+93;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4447;
    D.Invoke(D.Target(7),29);
    Exit;
  B4447:
    D.Release(4);
    begin D.Step(4449); goto B4449 end;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4460;
    D.Enter(85,D.Frame^);
    Exit;
  B4460:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B4463, B4467, B4521, B4528, B4557, B4559, B4571, B4601;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4463: goto B4463;
      4467: goto B4467;
      4521: goto B4521;
      4528: goto B4528;
      4557: goto B4557;
      4559: goto B4559;
      4571: goto B4571;
      4601: goto B4601;
    else D.Trap('invalid continuation') end;
  B4463:
    D.SaveValues();
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4559); goto B4559 end else begin D.Step(4467); goto B4467 end;
  B4467:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+102;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(30);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Token(0,26);
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4521;
    D.Invoke(D.Target(7),29);
    Exit;
  B4521:
    D.Release(10);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4528;
    D.Invoke(D.Target(12),1);
    Exit;
  B4528:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+110;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4557;
    D.Invoke(D.Target(7),29);
    Exit;
  B4557:
    D.Release(4);
    begin D.Step(4559); goto B4559 end;
  B4559:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4571;
    D.Enter(84,D.Frame^);
    Exit;
  B4571:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+76)] := v2;
    v3 := D.Reserve(3);
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+67)];
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Token(0,82);
    v12 := D.Token(0,91);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 4601;
    D.Enter(80,D.Frame^);
    Exit;
  B4601:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+76)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B4609, B4617, B4669, B4676, B4705, B4707, B4732;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4609: goto B4609;
      4617: goto B4617;
      4669: goto B4669;
      4676: goto B4676;
      4705: goto B4705;
      4707: goto B4707;
      4732: goto B4732;
    else D.Trap('invalid continuation') end;
  B4609:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4707); goto B4707 end else begin D.Step(4617); goto B4617 end;
  B4617:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+119;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(34);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4669;
    D.Invoke(D.Target(7),29);
    Exit;
  B4669:
    D.Release(10);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4676;
    D.Invoke(D.Target(12),1);
    Exit;
  B4676:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+128;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4705;
    D.Invoke(D.Target(7),29);
    Exit;
  B4705:
    D.Release(4);
    begin D.Step(4707); goto B4707 end;
  B4707:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+75)];
    D.Words[D.Check(Int64(v3)+67)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(Int64(v6)+67)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4732;
    D.Enter(85,D.Frame^);
    Exit;
  B4732:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+67)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B4740, B4744, B4797, B4804, B4833, B4835, B4847, B4885;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4740: goto B4740;
      4744: goto B4744;
      4797: goto B4797;
      4804: goto B4804;
      4833: goto B4833;
      4835: goto B4835;
      4847: goto B4847;
      4885: goto B4885;
    else D.Trap('invalid continuation') end;
  B4740:
    D.SaveValues();
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4744); goto B4744 end;
  B4744:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 300;
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Pool()+137;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4797;
    D.Invoke(D.Target(7),29);
    Exit;
  B4797:
    D.Release(10);
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4804;
    D.Invoke(D.Target(12),1);
    Exit;
  B4804:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 300;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Pool()+146;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4833;
    D.Invoke(D.Target(7),29);
    Exit;
  B4833:
    D.Release(4);
    begin D.Step(4835); goto B4835 end;
  B4835:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4847;
    D.Enter(84,D.Frame^);
    Exit;
  B4847:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+75)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.Words[D.Check(Int64(v3)+76)] := v5;
    v6 := D.Reserve(3);
    v7 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(Int64(v8)+67)];
    D.Words[D.Check(Int64(v6)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Token(0,82);
    v15 := D.Token(0,93);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 4885;
    D.Enter(80,D.Frame^);
    Exit;
  B4885:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+76)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+75)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B4898, B4918;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4898: goto B4898;
      4918: goto B4918;
    else D.Trap('invalid continuation') end;
  B4898:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+37)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+38)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+35)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+36)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4918;
    D.Enter(85,D.Frame^);
    Exit;
  B4918:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B4921, B4934, B4939, B4941, B4943, B4944;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4921: goto B4921;
      4934: goto B4934;
      4939: goto B4939;
      4941: goto B4941;
      4943: goto B4943;
      4944: goto B4944;
    else D.Trap('invalid continuation') end;
  B4921:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4939); goto B4939 end end else begin D.Step(4934); goto B4934 end;
  B4934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4939); goto B4939 end;
  B4939:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4944); goto B4944 end else begin D.Step(4941); goto B4941 end;
  B4941:
    PC := 4943;
    D.Enter(63,D.Frame^);
    Exit;
  B4943:
    D.ReturnFrame();
    Exit;
  B4944:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+59)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+26)] := v4;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B4955, B4965, B4970, B4972, B4974, B4975, B4980, B4982, B4987, B4989, B4994, B5001, B5004, B5006, B5008, B5009, B5014, B5023, B5026, B5028, B5030, B5031;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4955: goto B4955;
      4965: goto B4965;
      4970: goto B4970;
      4972: goto B4972;
      4974: goto B4974;
      4975: goto B4975;
      4980: goto B4980;
      4982: goto B4982;
      4987: goto B4987;
      4989: goto B4989;
      4994: goto B4994;
      5001: goto B5001;
      5004: goto B5004;
      5006: goto B5006;
      5008: goto B5008;
      5009: goto B5009;
      5014: goto B5014;
      5023: goto B5023;
      5026: goto B5026;
      5028: goto B5028;
      5030: goto B5030;
      5031: goto B5031;
    else D.Trap('invalid continuation') end;
  B4955:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4970); goto B4970 end end else begin D.Step(4965); goto B4965 end;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4975); goto B4975 end else begin D.Step(4972); goto B4972 end;
  B4972:
    PC := 4974;
    D.Enter(63,D.Frame^);
    Exit;
  B4974:
    D.ReturnFrame();
    Exit;
  B4975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4982); goto B4982 end else begin D.Step(4980); goto B4980 end;
  B4980:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4982); goto B4982 end;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4989); goto B4989 end else begin D.Step(4987); goto B4987 end;
  B4987:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4989); goto B4989 end;
  B4989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5004); goto B5004 end end else begin D.Step(4994); goto B4994 end;
  B4994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5004); goto B5004 end end else begin D.Step(5001); goto B5001 end;
  B5001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(5004); goto B5004 end;
  B5004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5009); goto B5009 end else begin D.Step(5006); goto B5006 end;
  B5006:
    PC := 5008;
    D.Enter(62,D.Frame^);
    Exit;
  B5008:
    D.ReturnFrame();
    Exit;
  B5009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5026); goto B5026 end end else begin D.Step(5014); goto B5014 end;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 65536);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5026); goto B5026 end end else begin D.Step(5023); goto B5023 end;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(5026); goto B5026 end;
  B5026:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5031); goto B5031 end else begin D.Step(5028); goto B5028 end;
  B5028:
    PC := 5030;
    D.Enter(62,D.Frame^);
    Exit;
  B5030:
    D.ReturnFrame();
    Exit;
  B5031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+61)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+28)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+62)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+29)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+63)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+30)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+64)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+31)] := v16;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B5066, B5079, B5084, B5086, B5088, B5089, B5095, B5097, B5098, B5104, B5106, B5107;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5066: goto B5066;
      5079: goto B5079;
      5084: goto B5084;
      5086: goto B5086;
      5088: goto B5088;
      5089: goto B5089;
      5095: goto B5095;
      5097: goto B5097;
      5098: goto B5098;
      5104: goto B5104;
      5106: goto B5106;
      5107: goto B5107;
    else D.Trap('invalid continuation') end;
  B5066:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5084); goto B5084 end end else begin D.Step(5079); goto B5079 end;
  B5079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5084); goto B5084 end;
  B5084:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5089); goto B5089 end else begin D.Step(5086); goto B5086 end;
  B5086:
    PC := 5088;
    D.Enter(63,D.Frame^);
    Exit;
  B5088:
    D.ReturnFrame();
    Exit;
  B5089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(15) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5098); goto B5098 end else begin D.Step(5095); goto B5095 end;
  B5095:
    PC := 5097;
    D.Enter(62,D.Frame^);
    Exit;
  B5097:
    D.ReturnFrame();
    Exit;
  B5098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5107); goto B5107 end else begin D.Step(5104); goto B5104 end;
  B5104:
    PC := 5106;
    D.Enter(62,D.Frame^);
    Exit;
  B5106:
    D.ReturnFrame();
    Exit;
  B5107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+60)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+27)] := v4;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B5118, B5131, B5136, B5138, B5140, B5141, B5150, B5151, B5158, B5163, B5166, B5182, B5186, B5187, B5192, B5195, B5202, B5219, B5222;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5118: goto B5118;
      5131: goto B5131;
      5136: goto B5136;
      5138: goto B5138;
      5140: goto B5140;
      5141: goto B5141;
      5150: goto B5150;
      5151: goto B5151;
      5158: goto B5158;
      5163: goto B5163;
      5166: goto B5166;
      5182: goto B5182;
      5186: goto B5186;
      5187: goto B5187;
      5192: goto B5192;
      5195: goto B5195;
      5202: goto B5202;
      5219: goto B5219;
      5222: goto B5222;
    else D.Trap('invalid continuation') end;
  B5118:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5136); goto B5136 end end else begin D.Step(5131); goto B5131 end;
  B5131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5136); goto B5136 end;
  B5136:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5141); goto B5141 end else begin D.Step(5138); goto B5138 end;
  B5138:
    PC := 5140;
    D.Enter(63,D.Frame^);
    Exit;
  B5140:
    D.ReturnFrame();
    Exit;
  B5141:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+65)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5151); goto B5151 end else begin D.Step(5150); goto B5150 end;
  B5150:
    D.ReturnFrame();
    Exit;
  B5151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,4);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5187); goto B5187 end else begin D.Step(5158); goto B5158 end;
  B5158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(5166); goto B5166 end else begin D.Step(5163); goto B5163 end;
  B5163:
    D.Trap('TRAP 72');
    Exit;
  B5166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+43)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+10)] := 1;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+36)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5182;
    D.Enter(70,D.Frame^);
    Exit;
  B5182:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5202); goto B5202 end else begin D.Step(5186); goto B5186 end;
  B5186:
    D.ReturnFrame();
    Exit;
  B5187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(5202); goto B5202 end else begin D.Step(5192); goto B5192 end;
  B5192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5195;
    D.Enter(69,D.Frame^);
    Exit;
  B5195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+43)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+10)] := 0;
    begin D.Step(5202); goto B5202 end;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+65)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+32)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+69)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+45)];
    if v8=0 then begin D.Step(5222); goto B5222 end else begin D.Step(5219); goto B5219 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5222;
    D.Enter(95,D.Frame^);
    Exit;
  B5222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B5223, B5242, B5243, B5256, B5257, B5260, B5265, B5266;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5223: goto B5223;
      5242: goto B5242;
      5243: goto B5243;
      5256: goto B5256;
      5257: goto B5257;
      5260: goto B5260;
      5265: goto B5265;
      5266: goto B5266;
    else D.Trap('invalid continuation') end;
  B5223:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+45)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+12)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+44)];
    if v5=0 then begin D.Step(5243); goto B5243 end else begin D.Step(5242); goto B5242 end;
  B5242:
    D.ReturnFrame();
    Exit;
  B5243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(5257); goto B5257 end else begin D.Step(5256); goto B5256 end;
  B5256:
    D.ReturnFrame();
    Exit;
  B5257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5260;
    D.Enter(96,D.Frame^);
    Exit;
  B5260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5266); goto B5266 end else begin D.Step(5265); goto B5265 end;
  B5265:
    D.ReturnFrame();
    Exit;
  B5266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5257); goto B5257 end;
  end;
  procedure Routine97;
  label B5272, B5284, B5285, B5305, B5306, B5309, B5314, B5315;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5272: goto B5272;
      5284: goto B5284;
      5285: goto B5285;
      5305: goto B5305;
      5306: goto B5306;
      5309: goto B5309;
      5314: goto B5314;
      5315: goto B5315;
    else D.Trap('invalid continuation') end;
  B5272:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+44)];
    if v3=0 then begin D.Step(5285); goto B5285 end else begin D.Step(5284); goto B5284 end;
  B5284:
    D.ReturnFrame();
    Exit;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+45)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+12)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+57)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+58)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5305); goto B5305 end;
  B5305:
    D.ReturnFrame();
    Exit;
  B5306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5309;
    D.Enter(97,D.Frame^);
    Exit;
  B5309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5315); goto B5315 end else begin D.Step(5314); goto B5314 end;
  B5314:
    D.ReturnFrame();
    Exit;
  B5315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5306); goto B5306 end;
  end;
  procedure Routine6;
  label B5321, B5335, B5340, B5342, B5344, B5345, B5352, B5356, B5358, B5359, B5376, B5377, B5380, B5383;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5321: goto B5321;
      5335: goto B5335;
      5340: goto B5340;
      5342: goto B5342;
      5344: goto B5344;
      5345: goto B5345;
      5352: goto B5352;
      5356: goto B5356;
      5358: goto B5358;
      5359: goto B5359;
      5376: goto B5376;
      5377: goto B5377;
      5380: goto B5380;
      5383: goto B5383;
    else D.Trap('invalid continuation') end;
  B5321:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5340); goto B5340 end end else begin D.Step(5335); goto B5335 end;
  B5335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5340); goto B5340 end;
  B5340:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5345); goto B5345 end else begin D.Step(5342); goto B5342 end;
  B5342:
    PC := 5344;
    D.Enter(63,D.Frame^);
    Exit;
  B5344:
    D.ReturnFrame();
    Exit;
  B5345:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5356); goto B5356 end end else begin D.Step(5352); goto B5352 end;
  B5352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(5356); goto B5356 end;
  B5356:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5359); goto B5359 end else begin D.Step(5358); goto B5358 end;
  B5358:
    D.ReturnFrame();
    Exit;
  B5359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+44)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+56)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+45)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5377); goto B5377 end else begin D.Step(5376); goto B5376 end;
  B5376:
    D.ReturnFrame();
    Exit;
  B5377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5380;
    D.Enter(97,D.Frame^);
    Exit;
  B5380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5383;
    D.Enter(95,D.Frame^);
    Exit;
  B5383:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B5384, B5396, B5401, B5403, B5405, B5406, B5411, B5416, B5423, B5424, B5427, B5439, B5458, B5460;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5384: goto B5384;
      5396: goto B5396;
      5401: goto B5401;
      5403: goto B5403;
      5405: goto B5405;
      5406: goto B5406;
      5411: goto B5411;
      5416: goto B5416;
      5423: goto B5423;
      5424: goto B5424;
      5427: goto B5427;
      5439: goto B5439;
      5458: goto B5458;
      5460: goto B5460;
    else D.Trap('invalid continuation') end;
  B5384:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5401); goto B5401 end end else begin D.Step(5396); goto B5396 end;
  B5396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5401); goto B5401 end;
  B5401:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5406); goto B5406 end else begin D.Step(5403); goto B5403 end;
  B5403:
    PC := 5405;
    D.Enter(63,D.Frame^);
    Exit;
  B5405:
    D.ReturnFrame();
    Exit;
  B5406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5416); goto B5416 end else begin D.Step(5411); goto B5411 end;
  B5411:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(5416); goto B5416 end;
  B5416:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(5424); goto B5424 end else begin D.Step(5423); goto B5423 end;
  B5423:
    D.ReturnFrame();
    Exit;
  B5424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5427;
    D.Enter(96,D.Frame^);
    Exit;
  B5427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+44)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+45)];
    if v4=0 then begin D.Step(5460); goto B5460 end else begin D.Step(5439); goto B5439 end;
  B5439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+35)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+36)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 5458;
    D.Enter(90,D.Frame^);
    Exit;
  B5458:
    D.Release(1);
    begin D.Step(5460); goto B5460 end;
  B5460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B5461, B5503, B5504, B5509, B5514, B5515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      5461: goto B5461;
      5503: goto B5503;
      5504: goto B5504;
      5509: goto B5509;
      5514: goto B5514;
      5515: goto B5515;
    else D.Trap('invalid continuation') end;
  B5461:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v4)+37);
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(Int64(v10)+38);
    v12 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (5));
    v15 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v14)],v15);
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+57)];
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+58)];
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := Ord(v20 = 2147483520);
    if v21=0 then begin D.Step(5504); goto B5504 end else begin D.Step(5503); goto B5503 end;
  B5503:
    D.ReturnFrame();
    Exit;
  B5504:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5509;
    D.Enter(98,D.Frame^);
    Exit;
  B5509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5515); goto B5515 end else begin D.Step(5514); goto B5514 end;
  B5514:
    D.ReturnFrame();
    Exit;
  B5515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5504); goto B5504 end;
  end;
  procedure Routine8;
  label B5521, B5535, B5540, B5542, B5544, B5545, B5550, B5556, B5565, B5572, B5573, B5620, B5626, B5627, B5630, B5637, B5639, B5650, B5653, B5660, B5676, B5680, B5692, B5698, B5705, B5711, B5726;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      5521: goto B5521;
      5535: goto B5535;
      5540: goto B5540;
      5542: goto B5542;
      5544: goto B5544;
      5545: goto B5545;
      5550: goto B5550;
      5556: goto B5556;
      5565: goto B5565;
      5572: goto B5572;
      5573: goto B5573;
      5620: goto B5620;
      5626: goto B5626;
      5627: goto B5627;
      5630: goto B5630;
      5637: goto B5637;
      5639: goto B5639;
      5650: goto B5650;
      5653: goto B5653;
      5660: goto B5660;
      5676: goto B5676;
      5680: goto B5680;
      5692: goto B5692;
      5698: goto B5698;
      5705: goto B5705;
      5711: goto B5711;
      5726: goto B5726;
    else D.Trap('invalid continuation') end;
  B5521:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5540); goto B5540 end end else begin D.Step(5535); goto B5535 end;
  B5535:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5540); goto B5540 end;
  B5540:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5545); goto B5545 end else begin D.Step(5542); goto B5542 end;
  B5542:
    PC := 5544;
    D.Enter(63,D.Frame^);
    Exit;
  B5544:
    D.ReturnFrame();
    Exit;
  B5545:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5556); goto B5556 end else begin D.Step(5550); goto B5550 end;
  B5550:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  B5556:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5573); goto B5573 end else begin D.Step(5565); goto B5565 end;
  B5565:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5573); goto B5573 end else begin D.Step(5572); goto B5572 end;
  B5572:
    D.ReturnFrame();
    Exit;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+35)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+33)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+38)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+36)];
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+34)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+33)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+34)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v23)+1)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(D.Frame^+12)];
    v27 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 5620;
    D.Enter(98,D.Frame^);
    Exit;
  B5620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5627); goto B5627 end else begin D.Step(5626); goto B5626 end;
  B5626:
    D.ReturnFrame();
    Exit;
  B5627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5630;
    D.Enter(95,D.Frame^);
    Exit;
  B5630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5637;
    D.Enter(79,D.Frame^);
    Exit;
  B5637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5653); goto B5653 end else begin D.Step(5639); goto B5639 end;
  B5639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5650;
    D.Enter(90,D.Frame^);
    Exit;
  B5650:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B5653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5680); goto B5680 end else begin D.Step(5660); goto B5660 end;
  B5660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := Abs(v10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 5676;
    D.Enter(90,D.Frame^);
    Exit;
  B5676:
    D.Release(1);
    begin D.Step(5698); goto B5698 end;
  B5680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := Abs(v7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 5692;
    D.Enter(90,D.Frame^);
    Exit;
  B5692:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5698); goto B5698 end;
  B5698:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5711); goto B5711 end else begin D.Step(5705); goto B5705 end;
  B5705:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(5711); goto B5711 end;
  B5711:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Abs(v6);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := Abs(v9);
    v11 := LongInt(Int64(v8) - (v10));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 5726;
    D.Enter(90,D.Frame^);
    Exit;
  B5726:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B5729, B5751, B5752, B5775, B5776;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5729: goto B5729;
      5751: goto B5751;
      5752: goto B5752;
      5775: goto B5775;
      5776: goto B5776;
    else D.Trap('invalid continuation') end;
  B5729:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+57)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+58)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v8 = 2147483520);
    if v9=0 then begin D.Step(5752); goto B5752 end else begin D.Step(5751); goto B5751 end;
  B5751:
    D.ReturnFrame();
    Exit;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+33);
    v3 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Check(Int64(v6)+34);
    v8 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(5776); goto B5776 end else begin D.Step(5775); goto B5775 end;
  B5775:
    D.ReturnFrame();
    Exit;
  B5776:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5752); goto B5752 end;
  end;
  procedure Routine9;
  label B5782, B5806, B5811, B5813, B5815, B5816, B5821, B5827, B5834, B5836, B5837, B5844, B5846, B5851, B5853, B5860, B5867, B5868, B5889, B5894, B5898, B5899, B5908, B5913, B5916, B5924, B5927, B5945, B5967, B5970, B5974, B5990, B6001, B6022, B6025, B6029, B6033, B6036, B6059, B6064, B6074, B6087, B6088, B6100, B6103, B6119, B6123, B6142, B6145, B6148, B6161, B6171, B6187, B6190, B6194;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5782: goto B5782;
      5806: goto B5806;
      5811: goto B5811;
      5813: goto B5813;
      5815: goto B5815;
      5816: goto B5816;
      5821: goto B5821;
      5827: goto B5827;
      5834: goto B5834;
      5836: goto B5836;
      5837: goto B5837;
      5844: goto B5844;
      5846: goto B5846;
      5851: goto B5851;
      5853: goto B5853;
      5860: goto B5860;
      5867: goto B5867;
      5868: goto B5868;
      5889: goto B5889;
      5894: goto B5894;
      5898: goto B5898;
      5899: goto B5899;
      5908: goto B5908;
      5913: goto B5913;
      5916: goto B5916;
      5924: goto B5924;
      5927: goto B5927;
      5945: goto B5945;
      5967: goto B5967;
      5970: goto B5970;
      5974: goto B5974;
      5990: goto B5990;
      6001: goto B6001;
      6022: goto B6022;
      6025: goto B6025;
      6029: goto B6029;
      6033: goto B6033;
      6036: goto B6036;
      6059: goto B6059;
      6064: goto B6064;
      6074: goto B6074;
      6087: goto B6087;
      6088: goto B6088;
      6100: goto B6100;
      6103: goto B6103;
      6119: goto B6119;
      6123: goto B6123;
      6142: goto B6142;
      6145: goto B6145;
      6148: goto B6148;
      6161: goto B6161;
      6171: goto B6171;
      6187: goto B6187;
      6190: goto B6190;
      6194: goto B6194;
    else D.Trap('invalid continuation') end;
  B5782:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+155;
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Pool()+157;
    D.Words[D.Check(D.Frame^+14)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5811); goto B5811 end end else begin D.Step(5806); goto B5806 end;
  B5806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5811); goto B5811 end;
  B5811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5816); goto B5816 end else begin D.Step(5813); goto B5813 end;
  B5813:
    PC := 5815;
    D.Enter(63,D.Frame^);
    Exit;
  B5815:
    D.ReturnFrame();
    Exit;
  B5816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5827); goto B5827 end else begin D.Step(5821); goto B5821 end;
  B5821:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  B5827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(5837); goto B5837 end else begin D.Step(5834); goto B5834 end;
  B5834:
    PC := 5836;
    D.Enter(64,D.Frame^);
    Exit;
  B5836:
    D.ReturnFrame();
    Exit;
  B5837:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5846); goto B5846 end else begin D.Step(5844); goto B5844 end;
  B5844:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5846); goto B5846 end;
  B5846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5853); goto B5853 end else begin D.Step(5851); goto B5851 end;
  B5851:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5853); goto B5853 end;
  B5853:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5868); goto B5868 end else begin D.Step(5860); goto B5860 end;
  B5860:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5868); goto B5868 end else begin D.Step(5867); goto B5867 end;
  B5867:
    D.ReturnFrame();
    Exit;
  B5868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+36)];
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+43)];
    if v12=0 then begin D.Step(5899); goto B5899 end else begin D.Step(5889); goto B5889 end;
  B5889:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5894;
    D.Enter(72,D.Frame^);
    Exit;
  B5894:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5899); goto B5899 end else begin D.Step(5898); goto B5898 end;
  B5898:
    D.ReturnFrame();
    Exit;
  B5899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5908;
    D.IndirectCall();
    Exit;
  B5908:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(6036); goto B6036 end else begin D.Step(5913); goto B5913 end;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5916;
    D.Enter(96,D.Frame^);
    Exit;
  B5916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+60)];
    v3 := Ord((v2>=0) and (v2<=1));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6029); goto B6029 end else begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := -(v11);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 5945;
    D.Enter(90,D.Frame^);
    Exit;
  B5945:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := -(v10);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5967;
    D.Enter(60,D.Frame^);
    Exit;
  B5967:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5970;
    D.Enter(90,D.Frame^);
    Exit;
  B5970:
    D.Release(1);
    begin D.Step(6033); goto B6033 end;
  B5974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := -(v9);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 5990;
    D.Enter(90,D.Frame^);
    Exit;
  B5990:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := -(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 6001;
    D.Enter(61,D.Frame^);
    Exit;
  B6001:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+67)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+37)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := -(v13);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6022;
    D.Enter(60,D.Frame^);
    Exit;
  B6022:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6025;
    D.Enter(90,D.Frame^);
    Exit;
  B6025:
    D.Release(1);
    begin D.Step(6033); goto B6033 end;
  B6029:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B6033:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6036;
    D.Enter(97,D.Frame^);
    Exit;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+35)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+52)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+36)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+53)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+60)];
    v11 := Ord(v10 = 1);
    if v11=0 then begin D.Step(6074); goto B6074 end else begin D.Step(6059); goto B6059 end;
  B6059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 6064;
    D.Enter(99,D.Frame^);
    Exit;
  B6064:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+34);
    v3 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+38);
    v6 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(6074); goto B6074 end;
  B6074:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+33);
    D.ForwardWords(v1,v2,33);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+45)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6088); goto B6088 end else begin D.Step(6087); goto B6087 end;
  B6087:
    D.ReturnFrame();
    Exit;
  B6088:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+60)];
    v5 := Ord((v4>=0) and (v4<=1));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(6190); goto B6190 end else begin D.Step(6100); goto B6100 end;
  B6100:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6119;
    D.Enter(61,D.Frame^);
    Exit;
  B6119:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 6123;
    D.Enter(85,D.Frame^);
    Exit;
  B6123:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+38)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 6142;
    D.Enter(61,D.Frame^);
    Exit;
  B6142:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6145;
    D.Enter(85,D.Frame^);
    Exit;
  B6145:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6161;
    D.Enter(85,D.Frame^);
    Exit;
  B6161:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 6171;
    D.Enter(61,D.Frame^);
    Exit;
  B6171:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+37)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 6187;
    D.Enter(85,D.Frame^);
    Exit;
  B6187:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6190:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B6194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B6195, B6207, B6212, B6214, B6216, B6217, B6222, B6228, B6235, B6237, B6238, B6245, B6247, B6252, B6254, B6261, B6268, B6275, B6282, B6283, B6290, B6297, B6301, B6302, B6309, B6316, B6320, B6321, B6326, B6331, B6335, B6336, B6345, B6368, B6371, B6390, B6413, B6416, B6421, B6448, B6453, B6466, B6495, B6496, B6499, B6503, B6508, B6516, B6518, B6529, B6532, B6539, B6555, B6559, B6571, B6577, B6584, B6590, B6605;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6195: goto B6195;
      6207: goto B6207;
      6212: goto B6212;
      6214: goto B6214;
      6216: goto B6216;
      6217: goto B6217;
      6222: goto B6222;
      6228: goto B6228;
      6235: goto B6235;
      6237: goto B6237;
      6238: goto B6238;
      6245: goto B6245;
      6247: goto B6247;
      6252: goto B6252;
      6254: goto B6254;
      6261: goto B6261;
      6268: goto B6268;
      6275: goto B6275;
      6282: goto B6282;
      6283: goto B6283;
      6290: goto B6290;
      6297: goto B6297;
      6301: goto B6301;
      6302: goto B6302;
      6309: goto B6309;
      6316: goto B6316;
      6320: goto B6320;
      6321: goto B6321;
      6326: goto B6326;
      6331: goto B6331;
      6335: goto B6335;
      6336: goto B6336;
      6345: goto B6345;
      6368: goto B6368;
      6371: goto B6371;
      6390: goto B6390;
      6413: goto B6413;
      6416: goto B6416;
      6421: goto B6421;
      6448: goto B6448;
      6453: goto B6453;
      6466: goto B6466;
      6495: goto B6495;
      6496: goto B6496;
      6499: goto B6499;
      6503: goto B6503;
      6508: goto B6508;
      6516: goto B6516;
      6518: goto B6518;
      6529: goto B6529;
      6532: goto B6532;
      6539: goto B6539;
      6555: goto B6555;
      6559: goto B6559;
      6571: goto B6571;
      6577: goto B6577;
      6584: goto B6584;
      6590: goto B6590;
      6605: goto B6605;
    else D.Trap('invalid continuation') end;
  B6195:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6212); goto B6212 end end else begin D.Step(6207); goto B6207 end;
  B6207:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6212); goto B6212 end;
  B6212:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6217); goto B6217 end else begin D.Step(6214); goto B6214 end;
  B6214:
    PC := 6216;
    D.Enter(63,D.Frame^);
    Exit;
  B6216:
    D.ReturnFrame();
    Exit;
  B6217:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6228); goto B6228 end else begin D.Step(6222); goto B6222 end;
  B6222:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  B6228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(6238); goto B6238 end else begin D.Step(6235); goto B6235 end;
  B6235:
    PC := 6237;
    D.Enter(64,D.Frame^);
    Exit;
  B6237:
    D.ReturnFrame();
    Exit;
  B6238:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6247); goto B6247 end else begin D.Step(6245); goto B6245 end;
  B6245:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6247); goto B6247 end;
  B6247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6254); goto B6254 end else begin D.Step(6252); goto B6252 end;
  B6252:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(6254); goto B6254 end;
  B6254:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6283); goto B6283 end else begin D.Step(6261); goto B6261 end;
  B6261:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+34)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6283); goto B6283 end else begin D.Step(6268); goto B6268 end;
  B6268:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6283); goto B6283 end else begin D.Step(6275); goto B6275 end;
  B6275:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6283); goto B6283 end else begin D.Step(6282); goto B6282 end;
  B6282:
    D.ReturnFrame();
    Exit;
  B6283:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+33)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6302); goto B6302 end else begin D.Step(6290); goto B6290 end;
  B6290:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+34)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6302); goto B6302 end else begin D.Step(6297); goto B6297 end;
  B6297:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6301;
    D.Enter(9,D.Frame^);
    Exit;
  B6301:
    D.ReturnFrame();
    Exit;
  B6302:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6321); goto B6321 end else begin D.Step(6309); goto B6309 end;
  B6309:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6321); goto B6321 end else begin D.Step(6316); goto B6316 end;
  B6316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6320;
    D.Enter(8,D.Frame^);
    Exit;
  B6320:
    D.ReturnFrame();
    Exit;
  B6321:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(6336); goto B6336 end else begin D.Step(6326); goto B6326 end;
  B6326:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6331;
    D.Enter(72,D.Frame^);
    Exit;
  B6331:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6336); goto B6336 end else begin D.Step(6335); goto B6335 end;
  B6335:
    D.ReturnFrame();
    Exit;
  B6336:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+26)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6345;
    D.IndirectCall();
    Exit;
  B6345:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+36)];
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+17)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+45)];
    if v12=0 then begin D.Step(6421); goto B6421 end else begin D.Step(6368); goto B6368 end;
  B6368:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6371;
    D.Enter(96,D.Frame^);
    Exit;
  B6371:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := -(v11);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 6390;
    D.Enter(90,D.Frame^);
    Exit;
  B6390:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := -(v10);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 6413;
    D.Enter(60,D.Frame^);
    Exit;
  B6413:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 6416;
    D.Enter(90,D.Frame^);
    Exit;
  B6416:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6421;
    D.Enter(97,D.Frame^);
    Exit;
  B6421:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+33)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+38)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+34)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(D.Frame^+15)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+60)];
    v15 := Ord(v14 = 1);
    if v15=0 then begin D.Step(6453); goto B6453 end else begin D.Step(6448); goto B6448 end;
  B6448:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+17)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(6453); goto B6453 end;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+33)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+34)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6466;
    D.Enter(98,D.Frame^);
    Exit;
  B6466:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+35)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+52)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+36)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+53)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Check(Int64(v9)+33);
    D.ForwardWords(v9,v10,33);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+45)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(6496); goto B6496 end else begin D.Step(6495); goto B6495 end;
  B6495:
    D.ReturnFrame();
    Exit;
  B6496:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6499;
    D.Enter(95,D.Frame^);
    Exit;
  B6499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6503;
    D.Enter(60,D.Frame^);
    Exit;
  B6503:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6508;
    D.Enter(60,D.Frame^);
    Exit;
  B6508:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6516;
    D.Enter(79,D.Frame^);
    Exit;
  B6516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6532); goto B6532 end else begin D.Step(6518); goto B6518 end;
  B6518:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6529;
    D.Enter(90,D.Frame^);
    Exit;
  B6529:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6532:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6539); goto B6539 end;
  B6539:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := Abs(v10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 6555;
    D.Enter(90,D.Frame^);
    Exit;
  B6555:
    D.Release(1);
    begin D.Step(6577); goto B6577 end;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := Abs(v7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 6571;
    D.Enter(90,D.Frame^);
    Exit;
  B6571:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+38)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(6577); goto B6577 end;
  B6577:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(6590); goto B6590 end else begin D.Step(6584); goto B6584 end;
  B6584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(6590); goto B6590 end;
  B6590:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := Abs(v6);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := Abs(v9);
    v11 := LongInt(Int64(v8) - (v10));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 6605;
    D.Enter(90,D.Frame^);
    Exit;
  B6605:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B6608, B6625, B6630, B6632, B6634, B6635, B6640, B6645, B6647, B6649, B6650, B6655, B6660, B6669, B6670, B6694, B6696, B6699, B6710, B6722, B6726, B6728;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6608: goto B6608;
      6625: goto B6625;
      6630: goto B6630;
      6632: goto B6632;
      6634: goto B6634;
      6635: goto B6635;
      6640: goto B6640;
      6645: goto B6645;
      6647: goto B6647;
      6649: goto B6649;
      6650: goto B6650;
      6655: goto B6655;
      6660: goto B6660;
      6669: goto B6669;
      6670: goto B6670;
      6694: goto B6694;
      6696: goto B6696;
      6699: goto B6699;
      6710: goto B6710;
      6722: goto B6722;
      6726: goto B6726;
      6728: goto B6728;
    else D.Trap('invalid continuation') end;
  B6608:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(6630); goto B6630 end end else begin D.Step(6625); goto B6625 end;
  B6625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6630); goto B6630 end;
  B6630:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6635); goto B6635 end else begin D.Step(6632); goto B6632 end;
  B6632:
    PC := 6634;
    D.Enter(63,D.Frame^);
    Exit;
  B6634:
    D.ReturnFrame();
    Exit;
  B6635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6645); goto B6645 end end else begin D.Step(6640); goto B6640 end;
  B6640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6645); goto B6645 end;
  B6645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6650); goto B6650 end else begin D.Step(6647); goto B6647 end;
  B6647:
    PC := 6649;
    D.Enter(63,D.Frame^);
    Exit;
  B6649:
    D.ReturnFrame();
    Exit;
  B6650:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6660); goto B6660 end else begin D.Step(6655); goto B6655 end;
  B6655:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6660); goto B6660 end;
  B6660:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6670); goto B6670 end else begin D.Step(6669); goto B6669 end;
  B6669:
    D.ReturnFrame();
    Exit;
  B6670:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+44)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(6696); goto B6696 end else begin D.Step(6694); goto B6694 end;
  B6694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6696;
    D.Enter(7,D.Frame^);
    Exit;
  B6696:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6699;
    D.Enter(67,D.Frame^);
    Exit;
  B6699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+56)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+57)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 6710;
    D.Enter(68,D.Frame^);
    Exit;
  B6710:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+33);
    D.ForwardWords(v1,v2,33);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6722;
    D.Enter(98,D.Frame^);
    Exit;
  B6722:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6728); goto B6728 end else begin D.Step(6726); goto B6726 end;
  B6726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6728;
    D.Enter(6,D.Frame^);
    Exit;
  B6728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B6729, B6746, B6748, B6761, B6763, B6768, B6770, B6777, B6783, B6785, B6787, B6795, B6801, B6818, B6823, B6827;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6729: goto B6729;
      6746: goto B6746;
      6748: goto B6748;
      6761: goto B6761;
      6763: goto B6763;
      6768: goto B6768;
      6770: goto B6770;
      6777: goto B6777;
      6783: goto B6783;
      6785: goto B6785;
      6787: goto B6787;
      6795: goto B6795;
      6801: goto B6801;
      6818: goto B6818;
      6823: goto B6823;
      6827: goto B6827;
    else D.Trap('invalid continuation') end;
  B6729:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(6748); goto B6748 end else begin D.Step(6746); goto B6746 end;
  B6746:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(6801); goto B6801 end else begin D.Step(6761); goto B6761 end;
  B6761:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(6763); goto B6763 end;
  B6763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6770); goto B6770 end else begin D.Step(6768); goto B6768 end;
  B6768:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+57)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6787); goto B6787 end else begin D.Step(6777); goto B6777 end;
  B6777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+57)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6783;
    D.Enter(100,D.Frame^);
    Exit;
  B6783:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6787); goto B6787 end else begin D.Step(6785); goto B6785 end;
  B6785:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6801); goto B6801 end else begin D.Step(6795); goto B6795 end;
  B6795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6763); goto B6763 end;
  B6801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.ResultWord(0); begin D.Step(6827); goto B6827 end end else begin D.Step(6818); goto B6818 end;
  B6818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(6827); goto B6827 end end else begin D.Step(6823); goto B6823 end;
  B6823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6827;
    D.Enter(100,D.Frame^);
    Exit;
  B6827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B6828, B6845, B6847, B6852, B6857, B6859, B6861, B6866, B6871, B6873, B6875, B6880, B6882, B6887, B6889, B6893;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6828: goto B6828;
      6845: goto B6845;
      6847: goto B6847;
      6852: goto B6852;
      6857: goto B6857;
      6859: goto B6859;
      6861: goto B6861;
      6866: goto B6866;
      6871: goto B6871;
      6873: goto B6873;
      6875: goto B6875;
      6880: goto B6880;
      6882: goto B6882;
      6887: goto B6887;
      6889: goto B6889;
      6893: goto B6893;
    else D.Trap('invalid continuation') end;
  B6828:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(6847); goto B6847 end else begin D.Step(6845); goto B6845 end;
  B6845:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6857); goto B6857 end end else begin D.Step(6852); goto B6852 end;
  B6852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6857); goto B6857 end;
  B6857:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6861); goto B6861 end else begin D.Step(6859); goto B6859 end;
  B6859:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6861:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6871); goto B6871 end end else begin D.Step(6866); goto B6866 end;
  B6866:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6871); goto B6871 end;
  B6871:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6875); goto B6875 end else begin D.Step(6873); goto B6873 end;
  B6873:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6882); goto B6882 end else begin D.Step(6880); goto B6880 end;
  B6880:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6882:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6889); goto B6889 end else begin D.Step(6887); goto B6887 end;
  B6887:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6893;
    D.Enter(100,D.Frame^);
    Exit;
  B6893:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B6894, B6898, B6907;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6894: goto B6894;
      6898: goto B6898;
      6907: goto B6907;
    else D.Trap('invalid continuation') end;
  B6894:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 6898;
    D.Enter(67,D.Frame^);
    Exit;
  B6898:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 6907;
    D.Enter(68,D.Frame^);
    Exit;
  B6907:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B6908, B6929, B6934, B6936, B6938, B6939, B6944, B6949, B6951, B6953, B6954, B6959, B6962, B6964, B6969, B6978, B6983, B6994, B7001, B7006, B7008, B7009, B7015, B7017, B7018, B7021, B7023, B7029, B7046, B7049, B7073, B7077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6908: goto B6908;
      6929: goto B6929;
      6934: goto B6934;
      6936: goto B6936;
      6938: goto B6938;
      6939: goto B6939;
      6944: goto B6944;
      6949: goto B6949;
      6951: goto B6951;
      6953: goto B6953;
      6954: goto B6954;
      6959: goto B6959;
      6962: goto B6962;
      6964: goto B6964;
      6969: goto B6969;
      6978: goto B6978;
      6983: goto B6983;
      6994: goto B6994;
      7001: goto B7001;
      7006: goto B7006;
      7008: goto B7008;
      7009: goto B7009;
      7015: goto B7015;
      7017: goto B7017;
      7018: goto B7018;
      7021: goto B7021;
      7023: goto B7023;
      7029: goto B7029;
      7046: goto B7046;
      7049: goto B7049;
      7073: goto B7073;
      7077: goto B7077;
    else D.Trap('invalid continuation') end;
  B6908:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(6934); goto B6934 end end else begin D.Step(6929); goto B6929 end;
  B6929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6934); goto B6934 end;
  B6934:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6939); goto B6939 end else begin D.Step(6936); goto B6936 end;
  B6936:
    PC := 6938;
    D.Enter(63,D.Frame^);
    Exit;
  B6938:
    D.ReturnFrame();
    Exit;
  B6939:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6949); goto B6949 end end else begin D.Step(6944); goto B6944 end;
  B6944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6949); goto B6949 end;
  B6949:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6954); goto B6954 end else begin D.Step(6951); goto B6951 end;
  B6951:
    PC := 6953;
    D.Enter(63,D.Frame^);
    Exit;
  B6953:
    D.ReturnFrame();
    Exit;
  B6954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6962); goto B6962 end end else begin D.Step(6959); goto B6959 end;
  B6959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(6962); goto B6962 end;
  B6962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6969); goto B6969 end else begin D.Step(6964); goto B6964 end;
  B6964:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6969); goto B6969 end;
  B6969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+56)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(6983); goto B6983 end else begin D.Step(6978); goto B6978 end;
  B6978:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6983); goto B6983 end;
  B6983:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7006); goto B7006 end end else begin D.Step(6994); goto B6994 end;
  B6994:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+57)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(7009); goto B7009 end else begin D.Step(7001); goto B7001 end;
  B7001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(7006); goto B7006 end;
  B7006:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7009); goto B7009 end else begin D.Step(7008); goto B7008 end;
  B7008:
    D.ReturnFrame();
    Exit;
  B7009:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7018); goto B7018 end else begin D.Step(7015); goto B7015 end;
  B7015:
    PC := 7017;
    D.Enter(101,D.Frame^);
    Exit;
  B7017:
    D.ReturnFrame();
    Exit;
  B7018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7021;
    D.Enter(14,D.Frame^);
    Exit;
  B7021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7049); goto B7049 end else begin D.Step(7023); goto B7023 end;
  B7023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    PC := 7029;
    D.Enter(101,D.Frame^);
    Exit;
  B7029:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+35)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+36)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 7046;
    D.Enter(92,D.Frame^);
    Exit;
  B7046:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7049:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+68)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+37)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+35)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+36)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 7073;
    D.Enter(94,D.Frame^);
    Exit;
  B7073:
    D.Release(2);
    PC := 7077;
    D.Enter(101,D.Frame^);
    Exit;
  B7077:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B7078, B7082, B7089;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7078: goto B7078;
      7082: goto B7082;
      7089: goto B7089;
    else D.Trap('invalid continuation') end;
  B7078:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 7082;
    D.Enter(67,D.Frame^);
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 7089;
    D.Enter(68,D.Frame^);
    Exit;
  B7089:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B7090, B7111, B7116, B7118, B7120, B7121, B7126, B7131, B7133, B7135, B7136, B7141, B7146, B7155, B7160, B7171, B7178, B7183, B7185, B7186, B7192, B7194, B7195, B7198, B7200, B7206, B7223, B7226, B7250, B7254;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7090: goto B7090;
      7111: goto B7111;
      7116: goto B7116;
      7118: goto B7118;
      7120: goto B7120;
      7121: goto B7121;
      7126: goto B7126;
      7131: goto B7131;
      7133: goto B7133;
      7135: goto B7135;
      7136: goto B7136;
      7141: goto B7141;
      7146: goto B7146;
      7155: goto B7155;
      7160: goto B7160;
      7171: goto B7171;
      7178: goto B7178;
      7183: goto B7183;
      7185: goto B7185;
      7186: goto B7186;
      7192: goto B7192;
      7194: goto B7194;
      7195: goto B7195;
      7198: goto B7198;
      7200: goto B7200;
      7206: goto B7206;
      7223: goto B7223;
      7226: goto B7226;
      7250: goto B7250;
      7254: goto B7254;
    else D.Trap('invalid continuation') end;
  B7090:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(7116); goto B7116 end end else begin D.Step(7111); goto B7111 end;
  B7111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7116); goto B7116 end;
  B7116:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7121); goto B7121 end else begin D.Step(7118); goto B7118 end;
  B7118:
    PC := 7120;
    D.Enter(63,D.Frame^);
    Exit;
  B7120:
    D.ReturnFrame();
    Exit;
  B7121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7131); goto B7131 end end else begin D.Step(7126); goto B7126 end;
  B7126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7131); goto B7131 end;
  B7131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7136); goto B7136 end else begin D.Step(7133); goto B7133 end;
  B7133:
    PC := 7135;
    D.Enter(63,D.Frame^);
    Exit;
  B7135:
    D.ReturnFrame();
    Exit;
  B7136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7146); goto B7146 end else begin D.Step(7141); goto B7141 end;
  B7141:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(7146); goto B7146 end;
  B7146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+56)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(7160); goto B7160 end else begin D.Step(7155); goto B7155 end;
  B7155:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(7160); goto B7160 end;
  B7160:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7183); goto B7183 end end else begin D.Step(7171); goto B7171 end;
  B7171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+58)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(7186); goto B7186 end else begin D.Step(7178); goto B7178 end;
  B7178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(7183); goto B7183 end;
  B7183:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7186); goto B7186 end else begin D.Step(7185); goto B7185 end;
  B7185:
    D.ReturnFrame();
    Exit;
  B7186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7195); goto B7195 end else begin D.Step(7192); goto B7192 end;
  B7192:
    PC := 7194;
    D.Enter(102,D.Frame^);
    Exit;
  B7194:
    D.ReturnFrame();
    Exit;
  B7195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7198;
    D.Enter(14,D.Frame^);
    Exit;
  B7198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7226); goto B7226 end else begin D.Step(7200); goto B7200 end;
  B7200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    PC := 7206;
    D.Enter(102,D.Frame^);
    Exit;
  B7206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+38)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+35)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+36)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 7223;
    D.Enter(92,D.Frame^);
    Exit;
  B7223:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7226:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+37)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+38)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+35)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+36)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 7250;
    D.Enter(94,D.Frame^);
    Exit;
  B7250:
    D.Release(2);
    PC := 7254;
    D.Enter(102,D.Frame^);
    Exit;
  B7254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B7255, B7269, B7274, B7276, B7278, B7279, B7284, B7289, B7302, B7303, B7309;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7255: goto B7255;
      7269: goto B7269;
      7274: goto B7274;
      7276: goto B7276;
      7278: goto B7278;
      7279: goto B7279;
      7284: goto B7284;
      7289: goto B7289;
      7302: goto B7302;
      7303: goto B7303;
      7309: goto B7309;
    else D.Trap('invalid continuation') end;
  B7255:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7274); goto B7274 end end else begin D.Step(7269); goto B7269 end;
  B7269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7274); goto B7274 end;
  B7274:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7279); goto B7279 end else begin D.Step(7276); goto B7276 end;
  B7276:
    PC := 7278;
    D.Enter(63,D.Frame^);
    Exit;
  B7278:
    D.ReturnFrame();
    Exit;
  B7279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7289); goto B7289 end else begin D.Step(7284); goto B7284 end;
  B7284:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(7289); goto B7289 end;
  B7289:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+57)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(7303); goto B7303 end else begin D.Step(7302); goto B7302 end;
  B7302:
    D.ReturnFrame();
    Exit;
  B7303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+57)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7309;
    D.Enter(17,D.Frame^);
    Exit;
  B7309:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B7310, B7324, B7329, B7331, B7333, B7334, B7341, B7342, B7353, B7354, B7360;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7310: goto B7310;
      7324: goto B7324;
      7329: goto B7329;
      7331: goto B7331;
      7333: goto B7333;
      7334: goto B7334;
      7341: goto B7341;
      7342: goto B7342;
      7353: goto B7353;
      7354: goto B7354;
      7360: goto B7360;
    else D.Trap('invalid continuation') end;
  B7310:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7329); goto B7329 end end else begin D.Step(7324); goto B7324 end;
  B7324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7329); goto B7329 end;
  B7329:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7334); goto B7334 end else begin D.Step(7331); goto B7331 end;
  B7331:
    PC := 7333;
    D.Enter(63,D.Frame^);
    Exit;
  B7333:
    D.ReturnFrame();
    Exit;
  B7334:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7341); goto B7341 end;
  B7341:
    D.ReturnFrame();
    Exit;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+58)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(7354); goto B7354 end else begin D.Step(7353); goto B7353 end;
  B7353:
    D.ReturnFrame();
    Exit;
  B7354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7360;
    D.Enter(18,D.Frame^);
    Exit;
  B7360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B7361, B7371, B7376, B7378, B7380, B7381, B7389, B7394, B7397, B7399, B7400, B7427;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      7361: goto B7361;
      7371: goto B7371;
      7376: goto B7376;
      7378: goto B7378;
      7380: goto B7380;
      7381: goto B7381;
      7389: goto B7389;
      7394: goto B7394;
      7397: goto B7397;
      7399: goto B7399;
      7400: goto B7400;
      7427: goto B7427;
    else D.Trap('invalid continuation') end;
  B7361:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7376); goto B7376 end end else begin D.Step(7371); goto B7371 end;
  B7371:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7376); goto B7376 end;
  B7376:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7381); goto B7381 end else begin D.Step(7378); goto B7378 end;
  B7378:
    PC := 7380;
    D.Enter(63,D.Frame^);
    Exit;
  B7380:
    D.ReturnFrame();
    Exit;
  B7381:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7397); goto B7397 end end else begin D.Step(7389); goto B7389 end;
  B7389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7397); goto B7397 end end else begin D.Step(7394); goto B7394 end;
  B7394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(7397); goto B7397 end;
  B7397:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7400); goto B7400 end else begin D.Step(7399); goto B7399 end;
  B7399:
    D.ReturnFrame();
    Exit;
  B7400:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := v2 and not (1);
    D.Words[D.Check(Int64(v1)+70)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+67)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+37)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+38)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 7427;
    D.Enter(87,D.Frame^);
    Exit;
  B7427:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+70)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B7438, B7450, B7455, B7457, B7459, B7460, B7475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7438: goto B7438;
      7450: goto B7450;
      7455: goto B7455;
      7457: goto B7457;
      7459: goto B7459;
      7460: goto B7460;
      7475: goto B7475;
    else D.Trap('invalid continuation') end;
  B7438:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7455); goto B7455 end end else begin D.Step(7450); goto B7450 end;
  B7450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7455); goto B7455 end;
  B7455:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7460); goto B7460 end else begin D.Step(7457); goto B7457 end;
  B7457:
    PC := 7459;
    D.Enter(63,D.Frame^);
    Exit;
  B7459:
    D.ReturnFrame();
    Exit;
  B7460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+46);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 7475;
    D.Enter(20,D.Frame^);
    Exit;
  B7475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B7476, B7488, B7493, B7495, B7497, B7498, B7503;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7476: goto B7476;
      7488: goto B7488;
      7493: goto B7493;
      7495: goto B7495;
      7497: goto B7497;
      7498: goto B7498;
      7503: goto B7503;
    else D.Trap('invalid continuation') end;
  B7476:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7493); goto B7493 end end else begin D.Step(7488); goto B7488 end;
  B7488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7493); goto B7493 end;
  B7493:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7498); goto B7498 end else begin D.Step(7495); goto B7495 end;
  B7495:
    PC := 7497;
    D.Enter(63,D.Frame^);
    Exit;
  B7497:
    D.ReturnFrame();
    Exit;
  B7498:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7503;
    D.Enter(95,D.Frame^);
    Exit;
  B7503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B7504, B7514, B7519, B7521, B7523, B7524, B7532, B7537, B7542, B7546, B7548, B7549, B7574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      7504: goto B7504;
      7514: goto B7514;
      7519: goto B7519;
      7521: goto B7521;
      7523: goto B7523;
      7524: goto B7524;
      7532: goto B7532;
      7537: goto B7537;
      7542: goto B7542;
      7546: goto B7546;
      7548: goto B7548;
      7549: goto B7549;
      7574: goto B7574;
    else D.Trap('invalid continuation') end;
  B7504:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7519); goto B7519 end end else begin D.Step(7514); goto B7514 end;
  B7514:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7519); goto B7519 end;
  B7519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7524); goto B7524 end else begin D.Step(7521); goto B7521 end;
  B7521:
    PC := 7523;
    D.Enter(63,D.Frame^);
    Exit;
  B7523:
    D.ReturnFrame();
    Exit;
  B7524:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7546); goto B7546 end end else begin D.Step(7532); goto B7532 end;
  B7532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7546); goto B7546 end end else begin D.Step(7537); goto B7537 end;
  B7537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7546); goto B7546 end end else begin D.Step(7542); goto B7542 end;
  B7542:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(7546); goto B7546 end;
  B7546:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7549); goto B7549 end else begin D.Step(7548); goto B7548 end;
  B7548:
    D.ReturnFrame();
    Exit;
  B7549:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Token(0,76);
    D.Words[D.Check(Int64(v1)+69)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+67)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+37)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+38)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 7574;
    D.Enter(87,D.Frame^);
    Exit;
  B7574:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+65)];
    D.Words[D.Check(Int64(v1)+69)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B7583, B7603, B7612, B7620, B7622, B7624, B7630, B7632, B7666, B7668, B7675, B7683, B7685, B7687;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      7583: goto B7583;
      7603: goto B7603;
      7612: goto B7612;
      7620: goto B7620;
      7622: goto B7622;
      7624: goto B7624;
      7630: goto B7630;
      7632: goto B7632;
      7666: goto B7666;
      7668: goto B7668;
      7675: goto B7675;
      7683: goto B7683;
      7685: goto B7685;
      7687: goto B7687;
    else D.Trap('invalid continuation') end;
  B7583:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+67)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(7624); goto B7624 end else begin D.Step(7603); goto B7603 end;
  B7603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(7624); goto B7624 end else begin D.Step(7612); goto B7612 end;
  B7612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7620;
    D.Enter(103,D.Frame^);
    Exit;
  B7620:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7624); goto B7624 end else begin D.Step(7622); goto B7622 end;
  B7622:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7624:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7632); goto B7632 end else begin D.Step(7630); goto B7630 end;
  B7630:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+37)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+38)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := Ord(v9 >= 0);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+35)];
    v14 := Ord(v11 < v13);
    v15 := v10 and (v14);
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := Ord(v16 >= 0);
    v18 := v15 and (v17);
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+36)];
    v22 := Ord(v19 < v21);
    v23 := v18 and (v22);
    v24 := Ord(v23=0);
    if v24=0 then begin D.Step(7668); goto B7668 end else begin D.Step(7666); goto B7666 end;
  B7666:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7668:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(7687); goto B7687 end else begin D.Step(7675); goto B7675 end;
  B7675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7683;
    D.Enter(103,D.Frame^);
    Exit;
  B7683:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7687); goto B7687 end else begin D.Step(7685); goto B7685 end;
  B7685:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B7692, B7705, B7707, B7709;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7692: goto B7692;
      7705: goto B7705;
      7707: goto B7707;
      7709: goto B7709;
    else D.Trap('invalid continuation') end;
  B7692:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7705;
    D.Enter(103,D.Frame^);
    Exit;
  B7705:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7709); goto B7709 end else begin D.Step(7707); goto B7707 end;
  B7707:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7709:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B7711, B7725, B7730, B7732, B7734, B7747, B7749;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7711: goto B7711;
      7725: goto B7725;
      7730: goto B7730;
      7732: goto B7732;
      7734: goto B7734;
      7747: goto B7747;
      7749: goto B7749;
    else D.Trap('invalid continuation') end;
  B7711:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7730); goto B7730 end end else begin D.Step(7725); goto B7725 end;
  B7725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7730); goto B7730 end;
  B7730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7734); goto B7734 end else begin D.Step(7732); goto B7732 end;
  B7732:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+57)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(7749); goto B7749 end else begin D.Step(7747); goto B7747 end;
  B7747:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B7753, B7767, B7772, B7774, B7776, B7789, B7791;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7753: goto B7753;
      7767: goto B7767;
      7772: goto B7772;
      7774: goto B7774;
      7776: goto B7776;
      7789: goto B7789;
      7791: goto B7791;
    else D.Trap('invalid continuation') end;
  B7753:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7772); goto B7772 end end else begin D.Step(7767); goto B7767 end;
  B7767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7772); goto B7772 end;
  B7772:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7776); goto B7776 end else begin D.Step(7774); goto B7774 end;
  B7774:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+56)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(7791); goto B7791 end else begin D.Step(7789); goto B7789 end;
  B7789:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B7795, B7809, B7814, B7816, B7818, B7819, B7823, B7828, B7836, B7841, B7846, B7852, B7857, B7861, B7862, B7864, B7869, B7874, B7881, B7886, B7891, B7893, B7899, B7900, B7908, B7913, B7930, B7940, B7945, B7947, B7961, B7971, B7974;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7795: goto B7795;
      7809: goto B7809;
      7814: goto B7814;
      7816: goto B7816;
      7818: goto B7818;
      7819: goto B7819;
      7823: goto B7823;
      7828: goto B7828;
      7836: goto B7836;
      7841: goto B7841;
      7846: goto B7846;
      7852: goto B7852;
      7857: goto B7857;
      7861: goto B7861;
      7862: goto B7862;
      7864: goto B7864;
      7869: goto B7869;
      7874: goto B7874;
      7881: goto B7881;
      7886: goto B7886;
      7891: goto B7891;
      7893: goto B7893;
      7899: goto B7899;
      7900: goto B7900;
      7908: goto B7908;
      7913: goto B7913;
      7930: goto B7930;
      7940: goto B7940;
      7945: goto B7945;
      7947: goto B7947;
      7961: goto B7961;
      7971: goto B7971;
      7974: goto B7974;
    else D.Trap('invalid continuation') end;
  B7795:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7814); goto B7814 end end else begin D.Step(7809); goto B7809 end;
  B7809:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7814); goto B7814 end;
  B7814:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7819); goto B7819 end else begin D.Step(7816); goto B7816 end;
  B7816:
    PC := 7818;
    D.Enter(63,D.Frame^);
    Exit;
  B7818:
    D.ReturnFrame();
    Exit;
  B7819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(7823); goto B7823 end;
  B7823:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7841); goto B7841 end else begin D.Step(7828); goto B7828 end;
  B7828:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(7841); goto B7841 end else begin D.Step(7836); goto B7836 end;
  B7836:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(7823); goto B7823 end;
  B7841:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7852); goto B7852 end else begin D.Step(7846); goto B7846 end;
  B7846:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  B7852:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7857;
    D.Enter(65,D.Frame^);
    Exit;
  B7857:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7862); goto B7862 end else begin D.Step(7861); goto B7861 end;
  B7861:
    D.ReturnFrame();
    Exit;
  B7862:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(7864); goto B7864 end;
  B7864:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(7886); goto B7886 end else begin D.Step(7869); goto B7869 end;
  B7869:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7886); goto B7886 end else begin D.Step(7874); goto B7874 end;
  B7874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(7886); goto B7886 end else begin D.Step(7881); goto B7881 end;
  B7881:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7864); goto B7864 end;
  B7886:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 15);
    if v2=0 then begin D.Step(7900); goto B7900 end else begin D.Step(7891); goto B7891 end;
  B7891:
    PC := 7893;
    D.Enter(64,D.Frame^);
    Exit;
  B7893:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7899;
    D.Invoke(D.Target(8),5);
    Exit;
  B7899:
    D.ReturnFrame();
    Exit;
  B7900:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(7908); goto B7908 end;
  B7908:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7930); goto B7930 end else begin D.Step(7913); goto B7913 end;
  B7913:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(7908); goto B7908 end;
  B7930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+73)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7945); goto B7945 end end else begin D.Step(7940); goto B7940 end;
  B7940:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+74)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(7945); goto B7945 end;
  B7945:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7961); goto B7961 end else begin D.Step(7947); goto B7947 end;
  B7947:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+72)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+73)] := v7;
    D.ReturnFrame();
    Exit;
  B7961:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+74)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+73)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(7974); goto B7974 end else begin D.Step(7971); goto B7971 end;
  B7971:
    D.Trap('TRAP 72');
    Exit;
  B7974:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+74)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+73)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+73)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B7989, B8003, B8008, B8010, B8012, B8013, B8017, B8022, B8030, B8035, B8040, B8046;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7989: goto B7989;
      8003: goto B8003;
      8008: goto B8008;
      8010: goto B8010;
      8012: goto B8012;
      8013: goto B8013;
      8017: goto B8017;
      8022: goto B8022;
      8030: goto B8030;
      8035: goto B8035;
      8040: goto B8040;
      8046: goto B8046;
    else D.Trap('invalid continuation') end;
  B7989:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8008); goto B8008 end end else begin D.Step(8003); goto B8003 end;
  B8003:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8008); goto B8008 end;
  B8008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8013); goto B8013 end else begin D.Step(8010); goto B8010 end;
  B8010:
    PC := 8012;
    D.Enter(63,D.Frame^);
    Exit;
  B8012:
    D.ReturnFrame();
    Exit;
  B8013:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(8017); goto B8017 end;
  B8017:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8035); goto B8035 end else begin D.Step(8022); goto B8022 end;
  B8022:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(8035); goto B8035 end else begin D.Step(8030); goto B8030 end;
  B8030:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(8017); goto B8017 end;
  B8035:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8046); goto B8046 end else begin D.Step(8040); goto B8040 end;
  B8040:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B8046:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B8053, B8071, B8076, B8078, B8080, B8081, B8087, B8092, B8100, B8107, B8112, B8118, B8123, B8130, B8134, B8141, B8148, B8155, B8159, B8179;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8053: goto B8053;
      8071: goto B8071;
      8076: goto B8076;
      8078: goto B8078;
      8080: goto B8080;
      8081: goto B8081;
      8087: goto B8087;
      8092: goto B8092;
      8100: goto B8100;
      8107: goto B8107;
      8112: goto B8112;
      8118: goto B8118;
      8123: goto B8123;
      8130: goto B8130;
      8134: goto B8134;
      8141: goto B8141;
      8148: goto B8148;
      8155: goto B8155;
      8159: goto B8159;
      8179: goto B8179;
    else D.Trap('invalid continuation') end;
  B8053:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8076); goto B8076 end end else begin D.Step(8071); goto B8071 end;
  B8071:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8076); goto B8076 end;
  B8076:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8081); goto B8081 end else begin D.Step(8078); goto B8078 end;
  B8078:
    PC := 8080;
    D.Enter(63,D.Frame^);
    Exit;
  B8080:
    D.ReturnFrame();
    Exit;
  B8081:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(8087); goto B8087 end;
  B8087:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8107); goto B8107 end else begin D.Step(8092); goto B8092 end;
  B8092:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(8107); goto B8107 end else begin D.Step(8100); goto B8100 end;
  B8100:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(8087); goto B8087 end;
  B8107:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8118); goto B8118 end else begin D.Step(8112); goto B8112 end;
  B8112:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B8118:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8130); goto B8130 end else begin D.Step(8123); goto B8123 end;
  B8123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+72)] := v3;
    begin D.Step(8134); goto B8134 end;
  B8130:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(8134); goto B8134 end;
  B8134:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+73)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8148); goto B8148 end else begin D.Step(8141); goto B8141 end;
  B8141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    begin D.Step(8159); goto B8159 end;
  B8148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+74)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8159); goto B8159 end else begin D.Step(8155); goto B8155 end;
  B8155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+74)] := v2;
    begin D.Step(8159); goto B8159 end;
  B8159:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Pool()+159;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v7);
    D.ResultWord(6);
    PC := 8179;
    D.Invoke(D.Target(8),5);
    Exit;
  B8179:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B8182, B8194, B8199, B8201, B8203, B8204;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8182: goto B8182;
      8194: goto B8194;
      8199: goto B8199;
      8201: goto B8201;
      8203: goto B8203;
      8204: goto B8204;
    else D.Trap('invalid continuation') end;
  B8182:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8199); goto B8199 end end else begin D.Step(8194); goto B8194 end;
  B8194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8199); goto B8199 end;
  B8199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8204); goto B8204 end else begin D.Step(8201); goto B8201 end;
  B8201:
    PC := 8203;
    D.Enter(63,D.Frame^);
    Exit;
  B8203:
    D.ReturnFrame();
    Exit;
  B8204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(Int64(v1)+73)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+74)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B8217, B8224, B8231, B8236, B8238, B8240, B8242, B8251, B8253, B8259, B8264, B8269, B8278, B8283, B8288, B8290, B8292, B8298, B8303, B8320, B8336, B8342, B8346;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8217: goto B8217;
      8224: goto B8224;
      8231: goto B8231;
      8236: goto B8236;
      8238: goto B8238;
      8240: goto B8240;
      8242: goto B8242;
      8251: goto B8251;
      8253: goto B8253;
      8259: goto B8259;
      8264: goto B8264;
      8269: goto B8269;
      8278: goto B8278;
      8283: goto B8283;
      8288: goto B8288;
      8290: goto B8290;
      8292: goto B8292;
      8298: goto B8298;
      8303: goto B8303;
      8320: goto B8320;
      8336: goto B8336;
      8342: goto B8342;
      8346: goto B8346;
    else D.Trap('invalid continuation') end;
  B8217:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8236); goto B8236 end end else begin D.Step(8231); goto B8231 end;
  B8231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8236); goto B8236 end;
  B8236:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8242); goto B8242 end else begin D.Step(8238); goto B8238 end;
  B8238:
    PC := 8240;
    D.Enter(63,D.Frame^);
    Exit;
  B8240:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8242:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+73)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8253); goto B8253 end else begin D.Step(8251); goto B8251 end;
  B8251:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8253:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+73)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(8259); goto B8259 end;
  B8259:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(8283); goto B8283 end else begin D.Step(8264); goto B8264 end;
  B8264:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(8283); goto B8283 end else begin D.Step(8269); goto B8269 end;
  B8269:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(8283); goto B8283 end else begin D.Step(8278); goto B8278 end;
  B8278:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8259); goto B8259 end;
  B8283:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(8292); goto B8292 end else begin D.Step(8288); goto B8288 end;
  B8288:
    PC := 8290;
    D.Enter(64,D.Frame^);
    Exit;
  B8290:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(8298); goto B8298 end;
  B8298:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(8320); goto B8320 end else begin D.Step(8303); goto B8303 end;
  B8303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(8298); goto B8298 end;
  B8320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+73)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+73)];
    v9 := Ord(v8 <> 2147483520);
    if v9=0 then begin D.Step(8342); goto B8342 end else begin D.Step(8336); goto B8336 end;
  B8336:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+74)] := v2;
    begin D.Step(8346); goto B8346 end;
  B8342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+74)] := 2147483520;
    begin D.Step(8346); goto B8346 end;
  B8346:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B8348, B8361, B8366, B8368, B8369;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8348: goto B8348;
      8361: goto B8361;
      8366: goto B8366;
      8368: goto B8368;
      8369: goto B8369;
    else D.Trap('invalid continuation') end;
  B8348:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8366); goto B8366 end end else begin D.Step(8361); goto B8361 end;
  B8361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8366); goto B8366 end;
  B8366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8369); goto B8369 end else begin D.Step(8368); goto B8368 end;
  B8368:
    D.ReturnFrame();
    Exit;
  B8369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+39)] := v4;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B8379, B8460, B8496, B8502, B8506, B8508, B8509, B8516, B8525, B8533, B8544, B8548, B8573, B8576, B8611, B8616, B8638, B8641, B8645, B8646, B8657, B8658, B8667, B8668, B8682, B8685, B8706, B8709, B8723, B8726, B8740, B8743, B8754, B8755, B8766, B8767, B8781, B8784, B8808, B8811, B8835, B8838, B8866, B8869, B8878, B8879, B8883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      8379: goto B8379;
      8460: goto B8460;
      8496: goto B8496;
      8502: goto B8502;
      8506: goto B8506;
      8508: goto B8508;
      8509: goto B8509;
      8516: goto B8516;
      8525: goto B8525;
      8533: goto B8533;
      8544: goto B8544;
      8548: goto B8548;
      8573: goto B8573;
      8576: goto B8576;
      8611: goto B8611;
      8616: goto B8616;
      8638: goto B8638;
      8641: goto B8641;
      8645: goto B8645;
      8646: goto B8646;
      8657: goto B8657;
      8658: goto B8658;
      8667: goto B8667;
      8668: goto B8668;
      8682: goto B8682;
      8685: goto B8685;
      8706: goto B8706;
      8709: goto B8709;
      8723: goto B8723;
      8726: goto B8726;
      8740: goto B8740;
      8743: goto B8743;
      8754: goto B8754;
      8755: goto B8755;
      8766: goto B8766;
      8767: goto B8767;
      8781: goto B8781;
      8784: goto B8784;
      8808: goto B8808;
      8811: goto B8811;
      8835: goto B8835;
      8838: goto B8838;
      8866: goto B8866;
      8869: goto B8869;
      8878: goto B8878;
      8879: goto B8879;
      8883: goto B8883;
    else D.Trap('invalid continuation') end;
  B8379:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Pool()+160;
    D.Words[D.Check(D.Frame^+17)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+71)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ForwardWords(v6,v8,10);
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+16)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(Int64(v9)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    v18 := LongInt(Int64(v15) - (v17));
    D.Words[D.Check(Int64(v14)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+16)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+16)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := LongInt(Int64(v23) + (8));
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Check(Int64(v25)+37)];
    Inc(D.Words[D.Check(v24)],v26);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := LongInt(Int64(v27) + (9));
    v29 := D.Words[D.Check(D.Frame^+9)];
    v30 := D.Words[D.Check(Int64(v29)+38)];
    Inc(D.Words[D.Check(v28)],v30);
    v31 := D.Words[D.Check(D.Frame^+11)];
    v32 := LongInt(Int64(v31) + (4));
    v33 := D.Words[D.Check(D.Frame^+10)];
    v34 := D.Words[D.Check(D.Frame^+11)];
    v35 := LongInt(Int64(v34) + (4));
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v35);
    PC := 8460;
    D.Invoke(D.Target(7),1);
    Exit;
  B8460:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(0) - (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := LongInt(Int64(0) - (v7));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+16)];
    v13 := D.Words[D.Global(8)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(Int64(v12)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := LongInt(Int64(v15) + (4));
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := LongInt(Int64(v18) + (4));
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v19);
    PC := 8496;
    D.Invoke(D.Target(7),1);
    Exit;
  B8496:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8506); goto B8506 end end else begin D.Step(8502); goto B8502 end;
  B8502:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(8506); goto B8506 end;
  B8506:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8509); goto B8509 end else begin D.Step(8508); goto B8508 end;
  B8508:
    D.ReturnFrame();
    Exit;
  B8509:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(8525); goto B8525 end else begin D.Step(8516); goto B8516 end;
  B8516:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(8533); goto B8533 end;
  B8525:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(8533); goto B8533 end;
  B8533:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=16));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(8879); goto B8879 end else begin D.Step(8544); goto B8544 end;
  B8544:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8548:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(4194303);
    PC := 8573;
    D.Invoke(D.Target(7),5);
    Exit;
  B8573:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B8576:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Reserve(4);
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v4)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v4)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(16777215);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 8611;
    D.Invoke(D.Target(7),28);
    Exit;
  B8611:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B8616:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 8638;
    D.Invoke(D.Target(7),2);
    Exit;
  B8638:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B8641:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 8645;
    D.Invoke(D.Target(7),3);
    Exit;
  B8645:
    D.ReturnFrame();
    Exit;
  B8646:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8657;
    D.Invoke(D.Target(7),6);
    Exit;
  B8657:
    D.ReturnFrame();
    Exit;
  B8658:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8667;
    D.Invoke(D.Target(7),7);
    Exit;
  B8667:
    D.ReturnFrame();
    Exit;
  B8668:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 8682;
    D.Invoke(D.Target(7),8);
    Exit;
  B8682:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8685:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := LongInt(Int64(v12) + (10));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 8706;
    D.Invoke(D.Target(7),9);
    Exit;
  B8706:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B8709:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 8723;
    D.Invoke(D.Target(7),10);
    Exit;
  B8723:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8726:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 8740;
    D.Invoke(D.Target(7),11);
    Exit;
  B8740:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8743:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8754;
    D.Invoke(D.Target(7),14);
    Exit;
  B8754:
    D.ReturnFrame();
    Exit;
  B8755:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8766;
    D.Invoke(D.Target(7),15);
    Exit;
  B8766:
    D.ReturnFrame();
    Exit;
  B8767:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 8781;
    D.Invoke(D.Target(7),16);
    Exit;
  B8781:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8784:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 8808;
    D.Invoke(D.Target(7),21);
    Exit;
  B8808:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B8811:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 8835;
    D.Invoke(D.Target(7),13);
    Exit;
  B8835:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B8838:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(Int64(v16)+10)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 8866;
    D.Invoke(D.Target(7),12);
    Exit;
  B8866:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B8869:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8878;
    D.Invoke(D.Target(7),22);
    Exit;
  B8878:
    D.ReturnFrame();
    Exit;
  B8879:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B8883:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B8884, B8897, B8906, B8911, B8914, B8916, B8917, B8937, B8961, B8994, B8998, B9006, B9039, B9043, B9076, B9078;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      8884: goto B8884;
      8897: goto B8897;
      8906: goto B8906;
      8911: goto B8911;
      8914: goto B8914;
      8916: goto B8916;
      8917: goto B8917;
      8937: goto B8937;
      8961: goto B8961;
      8994: goto B8994;
      8998: goto B8998;
      9006: goto B9006;
      9039: goto B9039;
      9043: goto B9043;
      9076: goto B9076;
      9078: goto B9078;
    else D.Trap('invalid continuation') end;
  B8884:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+45)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8914); goto B8914 end end else begin D.Step(8897); goto B8897 end;
  B8897:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8914); goto B8914 end end else begin D.Step(8906); goto B8906 end;
  B8906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8914); goto B8914 end end else begin D.Step(8911); goto B8911 end;
  B8911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(8914); goto B8914 end;
  B8914:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8917); goto B8917 end else begin D.Step(8916); goto B8916 end;
  B8916:
    D.ReturnFrame();
    Exit;
  B8917:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (4));
    D.ResultWord(v9);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 8937;
    D.Invoke(D.Target(7),1);
    Exit;
  B8937:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+70)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+70)];
    v5 := v4 and not (1);
    v6 := v5 or (2);
    D.Words[D.Check(Int64(v3)+70)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+70)];
    v9 := 8 and (v8);
    if v9=0 then begin D.Step(8998); goto B8998 end else begin D.Step(8961); goto B8961 end;
  B8961:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := D.Words[D.Check(Int64(v12)+38)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v19);
    D.ResultWord(v21);
    D.ResultWord(v23);
    PC := 8994;
    D.Enter(77,D.Frame^);
    Exit;
  B8994:
    D.Release(1);
    begin D.Step(9078); goto B9078 end;
  B8998:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (8);
    if v3=0 then begin D.Step(9043); goto B9043 end else begin D.Step(9006); goto B9006 end;
  B9006:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := D.Words[D.Check(Int64(v12)+38)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v19);
    D.ResultWord(v21);
    D.ResultWord(v23);
    PC := 9039;
    D.Enter(88,D.Frame^);
    Exit;
  B9039:
    D.Release(1);
    begin D.Step(9078); goto B9078 end;
  B9043:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := D.Words[D.Check(Int64(v12)+38)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v19);
    D.ResultWord(v21);
    D.ResultWord(v23);
    PC := 9076;
    D.Enter(87,D.Frame^);
    Exit;
  B9076:
    D.Release(1);
    begin D.Step(9078); goto B9078 end;
  B9078:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+70)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B9084, B9124, B9155, B9159, B9166, B9197, B9201, B9232, B9234;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      9084: goto B9084;
      9124: goto B9124;
      9155: goto B9155;
      9159: goto B9159;
      9166: goto B9166;
      9197: goto B9197;
      9201: goto B9201;
      9232: goto B9232;
      9234: goto B9234;
    else D.Trap('invalid continuation') end;
  B9084:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+71)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Token(0,104);
    D.Words[D.Check(Int64(v5)+69)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+70)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+70)];
    v11 := v10 and not (1);
    v12 := v11 or (2);
    D.Words[D.Check(Int64(v9)+70)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (4));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+70)];
    v18 := 8 and (v17);
    if v18=0 then begin D.Step(9159); goto B9159 end else begin D.Step(9124); goto B9124 end;
  B9124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+38)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(Int64(v19)+9)];
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    D.ResultWord(v3);
    D.ResultWord(v12);
    D.ResultWord(v21);
    D.ResultWord(v23);
    D.ResultWord(v25);
    PC := 9155;
    D.Enter(77,D.Frame^);
    Exit;
  B9155:
    D.Release(1);
    begin D.Step(9234); goto B9234 end;
  B9159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (8);
    if v3=0 then begin D.Step(9201); goto B9201 end else begin D.Step(9166); goto B9166 end;
  B9166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+38)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(Int64(v19)+9)];
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    D.ResultWord(v3);
    D.ResultWord(v12);
    D.ResultWord(v21);
    D.ResultWord(v23);
    D.ResultWord(v25);
    PC := 9197;
    D.Enter(88,D.Frame^);
    Exit;
  B9197:
    D.Release(1);
    begin D.Step(9234); goto B9234 end;
  B9201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+67)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+38)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(Int64(v19)+9)];
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    D.ResultWord(v3);
    D.ResultWord(v12);
    D.ResultWord(v21);
    D.ResultWord(v23);
    D.ResultWord(v25);
    PC := 9232;
    D.Enter(87,D.Frame^);
    Exit;
  B9232:
    D.Release(1);
    begin D.Step(9234); goto B9234 end;
  B9234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+70)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+65)];
    D.Words[D.Check(Int64(v3)+69)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B9245, B9262, B9267, B9269, B9271, B9272, B9279, B9286, B9295, B9296, B9300, B9308, B9309, B9312, B9313, B9318, B9325, B9332;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9245: goto B9245;
      9262: goto B9262;
      9267: goto B9267;
      9269: goto B9269;
      9271: goto B9271;
      9272: goto B9272;
      9279: goto B9279;
      9286: goto B9286;
      9295: goto B9295;
      9296: goto B9296;
      9300: goto B9300;
      9308: goto B9308;
      9309: goto B9309;
      9312: goto B9312;
      9313: goto B9313;
      9318: goto B9318;
      9325: goto B9325;
      9332: goto B9332;
    else D.Trap('invalid continuation') end;
  B9245:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(9267); goto B9267 end end else begin D.Step(9262); goto B9262 end;
  B9262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9267); goto B9267 end;
  B9267:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9272); goto B9272 end else begin D.Step(9269); goto B9269 end;
  B9269:
    PC := 9271;
    D.Enter(63,D.Frame^);
    Exit;
  B9271:
    D.ReturnFrame();
    Exit;
  B9272:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9313); goto B9313 end else begin D.Step(9279); goto B9279 end;
  B9279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9313); goto B9313 end else begin D.Step(9286); goto B9286 end;
  B9286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9296); goto B9296 end else begin D.Step(9295); goto B9295 end;
  B9295:
    D.ReturnFrame();
    Exit;
  B9296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9300;
    D.Invoke(D.Target(7),3);
    Exit;
  B9300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9309); goto B9309 end else begin D.Step(9308); goto B9308 end;
  B9308:
    D.ReturnFrame();
    Exit;
  B9309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9312;
    D.Enter(21,D.Frame^);
    Exit;
  B9312:
    D.ReturnFrame();
    Exit;
  B9313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(9332); goto B9332 end else begin D.Step(9318); goto B9318 end;
  B9318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9332); goto B9332 end else begin D.Step(9325); goto B9325 end;
  B9325:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9332;
    D.Enter(106,D.Frame^);
    Exit;
  B9332:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B9333, B9351, B9356, B9358, B9360, B9361, B9368, B9375, B9384, B9385, B9401, B9411, B9412, B9426, B9429, B9434, B9441, B9464;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      9333: goto B9333;
      9351: goto B9351;
      9356: goto B9356;
      9358: goto B9358;
      9360: goto B9360;
      9361: goto B9361;
      9368: goto B9368;
      9375: goto B9375;
      9384: goto B9384;
      9385: goto B9385;
      9401: goto B9401;
      9411: goto B9411;
      9412: goto B9412;
      9426: goto B9426;
      9429: goto B9429;
      9434: goto B9434;
      9441: goto B9441;
      9464: goto B9464;
    else D.Trap('invalid continuation') end;
  B9333:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9356); goto B9356 end end else begin D.Step(9351); goto B9351 end;
  B9351:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9356); goto B9356 end;
  B9356:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9361); goto B9361 end else begin D.Step(9358); goto B9358 end;
  B9358:
    PC := 9360;
    D.Enter(63,D.Frame^);
    Exit;
  B9360:
    D.ReturnFrame();
    Exit;
  B9361:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9429); goto B9429 end else begin D.Step(9368); goto B9368 end;
  B9368:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9429); goto B9429 end else begin D.Step(9375); goto B9375 end;
  B9375:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9385); goto B9385 end else begin D.Step(9384); goto B9384 end;
  B9384:
    D.ReturnFrame();
    Exit;
  B9385:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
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
    PC := 9401;
    D.Invoke(D.Target(7),5);
    Exit;
  B9401:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9412); goto B9412 end else begin D.Step(9411); goto B9411 end;
  B9411:
    D.ReturnFrame();
    Exit;
  B9412:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 9426;
    D.Enter(105,D.Frame^);
    Exit;
  B9426:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9429:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(9464); goto B9464 end else begin D.Step(9434); goto B9434 end;
  B9434:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9464); goto B9464 end else begin D.Step(9441); goto B9441 end;
  B9441:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 9464;
    D.Enter(106,D.Frame^);
    Exit;
  B9464:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B9465, B9483;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9465: goto B9465;
      9483: goto B9483;
    else D.Trap('invalid continuation') end;
  B9465:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 9483;
    D.Enter(36,D.Frame^);
    Exit;
  B9483:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B9486, B9511, B9516, B9518, B9520, B9521, B9528, B9535, B9544, B9545, B9553, B9561, B9562, B9575, B9578, B9583, B9590, B9609;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      9486: goto B9486;
      9511: goto B9511;
      9516: goto B9516;
      9518: goto B9518;
      9520: goto B9520;
      9521: goto B9521;
      9528: goto B9528;
      9535: goto B9535;
      9544: goto B9544;
      9545: goto B9545;
      9553: goto B9553;
      9561: goto B9561;
      9562: goto B9562;
      9575: goto B9575;
      9578: goto B9578;
      9583: goto B9583;
      9590: goto B9590;
      9609: goto B9609;
    else D.Trap('invalid continuation') end;
  B9486:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v7 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v8 = 2147483520);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(9516); goto B9516 end end else begin D.Step(9511); goto B9511 end;
  B9511:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9516); goto B9516 end;
  B9516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9521); goto B9521 end else begin D.Step(9518); goto B9518 end;
  B9518:
    PC := 9520;
    D.Enter(63,D.Frame^);
    Exit;
  B9520:
    D.ReturnFrame();
    Exit;
  B9521:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9578); goto B9578 end else begin D.Step(9528); goto B9528 end;
  B9528:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9578); goto B9578 end else begin D.Step(9535); goto B9535 end;
  B9535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9545); goto B9545 end else begin D.Step(9544); goto B9544 end;
  B9544:
    D.ReturnFrame();
    Exit;
  B9545:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9553;
    D.Invoke(D.Target(7),6);
    Exit;
  B9553:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9562); goto B9562 end else begin D.Step(9561); goto B9561 end;
  B9561:
    D.ReturnFrame();
    Exit;
  B9562:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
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
    PC := 9575;
    D.Enter(105,D.Frame^);
    Exit;
  B9575:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9578:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(9609); goto B9609 end else begin D.Step(9583); goto B9583 end;
  B9583:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9609); goto B9609 end else begin D.Step(9590); goto B9590 end;
  B9590:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 9609;
    D.Enter(106,D.Frame^);
    Exit;
  B9609:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B9610, B9627, B9632, B9634, B9636, B9637, B9644, B9651, B9660, B9661, B9668, B9676, B9677, B9686, B9689, B9694, B9701, B9717;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9610: goto B9610;
      9627: goto B9627;
      9632: goto B9632;
      9634: goto B9634;
      9636: goto B9636;
      9637: goto B9637;
      9644: goto B9644;
      9651: goto B9651;
      9660: goto B9660;
      9661: goto B9661;
      9668: goto B9668;
      9676: goto B9676;
      9677: goto B9677;
      9686: goto B9686;
      9689: goto B9689;
      9694: goto B9694;
      9701: goto B9701;
      9717: goto B9717;
    else D.Trap('invalid continuation') end;
  B9610:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9632); goto B9632 end end else begin D.Step(9627); goto B9627 end;
  B9627:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9632); goto B9632 end;
  B9632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9637); goto B9637 end else begin D.Step(9634); goto B9634 end;
  B9634:
    PC := 9636;
    D.Enter(63,D.Frame^);
    Exit;
  B9636:
    D.ReturnFrame();
    Exit;
  B9637:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9689); goto B9689 end else begin D.Step(9644); goto B9644 end;
  B9644:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9689); goto B9689 end else begin D.Step(9651); goto B9651 end;
  B9651:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9661); goto B9661 end else begin D.Step(9660); goto B9660 end;
  B9660:
    D.ReturnFrame();
    Exit;
  B9661:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9668;
    D.Invoke(D.Target(7),7);
    Exit;
  B9668:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9677); goto B9677 end else begin D.Step(9676); goto B9676 end;
  B9676:
    D.ReturnFrame();
    Exit;
  B9677:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 9686;
    D.Enter(105,D.Frame^);
    Exit;
  B9686:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9689:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(9717); goto B9717 end else begin D.Step(9694); goto B9694 end;
  B9694:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9717); goto B9717 end else begin D.Step(9701); goto B9701 end;
  B9701:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 9717;
    D.Enter(106,D.Frame^);
    Exit;
  B9717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B9718, B9736, B9741, B9743, B9745, B9746, B9753, B9760, B9769, B9770, B9780, B9782, B9787, B9794, B9816;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      9718: goto B9718;
      9736: goto B9736;
      9741: goto B9741;
      9743: goto B9743;
      9745: goto B9745;
      9746: goto B9746;
      9753: goto B9753;
      9760: goto B9760;
      9769: goto B9769;
      9770: goto B9770;
      9780: goto B9780;
      9782: goto B9782;
      9787: goto B9787;
      9794: goto B9794;
      9816: goto B9816;
    else D.Trap('invalid continuation') end;
  B9718:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9741); goto B9741 end end else begin D.Step(9736); goto B9736 end;
  B9736:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9741); goto B9741 end;
  B9741:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9743); goto B9743 end;
  B9743:
    PC := 9745;
    D.Enter(63,D.Frame^);
    Exit;
  B9745:
    D.ReturnFrame();
    Exit;
  B9746:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9782); goto B9782 end else begin D.Step(9753); goto B9753 end;
  B9753:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9782); goto B9782 end else begin D.Step(9760); goto B9760 end;
  B9760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9770); goto B9770 end else begin D.Step(9769); goto B9769 end;
  B9769:
    D.ReturnFrame();
    Exit;
  B9770:
    v1 := D.Words[D.Check(D.Frame^+10)];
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
    PC := 9780;
    D.Invoke(D.Target(7),8);
    Exit;
  B9780:
    D.Release(1);
    begin D.Step(9782); goto B9782 end;
  B9782:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(9816); goto B9816 end else begin D.Step(9787); goto B9787 end;
  B9787:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9816); goto B9816 end else begin D.Step(9794); goto B9794 end;
  B9794:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 9816;
    D.Enter(106,D.Frame^);
    Exit;
  B9816:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B9817, B9835, B9840, B9842, B9844, B9845, B9852, B9859, B9868, B9869, B9888, B9890, B9895, B9902, B9928, B9932;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      9817: goto B9817;
      9835: goto B9835;
      9840: goto B9840;
      9842: goto B9842;
      9844: goto B9844;
      9845: goto B9845;
      9852: goto B9852;
      9859: goto B9859;
      9868: goto B9868;
      9869: goto B9869;
      9888: goto B9888;
      9890: goto B9890;
      9895: goto B9895;
      9902: goto B9902;
      9928: goto B9928;
      9932: goto B9932;
    else D.Trap('invalid continuation') end;
  B9817:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9840); goto B9840 end end else begin D.Step(9835); goto B9835 end;
  B9835:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9840); goto B9840 end;
  B9840:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9845); goto B9845 end else begin D.Step(9842); goto B9842 end;
  B9842:
    PC := 9844;
    D.Enter(63,D.Frame^);
    Exit;
  B9844:
    D.ReturnFrame();
    Exit;
  B9845:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9890); goto B9890 end else begin D.Step(9852); goto B9852 end;
  B9852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9890); goto B9890 end else begin D.Step(9859); goto B9859 end;
  B9859:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9869); goto B9869 end else begin D.Step(9868); goto B9868 end;
  B9868:
    D.ReturnFrame();
    Exit;
  B9869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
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
    PC := 9888;
    D.Invoke(D.Target(7),9);
    Exit;
  B9888:
    D.Release(2);
    begin D.Step(9890); goto B9890 end;
  B9890:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(9932); goto B9932 end else begin D.Step(9895); goto B9895 end;
  B9895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9932); goto B9932 end else begin D.Step(9902); goto B9902 end;
  B9902:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v12)+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 9928;
    D.Enter(106,D.Frame^);
    Exit;
  B9928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(9932); goto B9932 end;
  B9932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B9933, B9950, B9955, B9957, B9959, B9960, B9967, B9974, B9983, B9984, B9994, B10004, B10005, B10010, B10016, B10029, B10032, B10037, B10044, B10066;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      9933: goto B9933;
      9950: goto B9950;
      9955: goto B9955;
      9957: goto B9957;
      9959: goto B9959;
      9960: goto B9960;
      9967: goto B9967;
      9974: goto B9974;
      9983: goto B9983;
      9984: goto B9984;
      9994: goto B9994;
      10004: goto B10004;
      10005: goto B10005;
      10010: goto B10010;
      10016: goto B10016;
      10029: goto B10029;
      10032: goto B10032;
      10037: goto B10037;
      10044: goto B10044;
      10066: goto B10066;
    else D.Trap('invalid continuation') end;
  B9933:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9955); goto B9955 end end else begin D.Step(9950); goto B9950 end;
  B9950:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9955); goto B9955 end;
  B9955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9960); goto B9960 end else begin D.Step(9957); goto B9957 end;
  B9957:
    PC := 9959;
    D.Enter(63,D.Frame^);
    Exit;
  B9959:
    D.ReturnFrame();
    Exit;
  B9960:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10032); goto B10032 end else begin D.Step(9967); goto B9967 end;
  B9967:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10032); goto B10032 end else begin D.Step(9974); goto B9974 end;
  B9974:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9984); goto B9984 end else begin D.Step(9983); goto B9983 end;
  B9983:
    D.ReturnFrame();
    Exit;
  B9984:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9994;
    D.Invoke(D.Target(7),8);
    Exit;
  B9994:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10005); goto B10005 end else begin D.Step(10004); goto B10004 end;
  B10004:
    D.ReturnFrame();
    Exit;
  B10005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(10016); goto B10016 end else begin D.Step(10010); goto B10010 end;
  B10010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(10016); goto B10016 end;
  B10016:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 10029;
    D.Enter(105,D.Frame^);
    Exit;
  B10029:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10032:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10066); goto B10066 end else begin D.Step(10037); goto B10037 end;
  B10037:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10066); goto B10066 end else begin D.Step(10044); goto B10044 end;
  B10044:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 10066;
    D.Enter(106,D.Frame^);
    Exit;
  B10066:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B10067, B10084, B10089, B10091, B10093, B10094, B10101, B10108, B10117, B10118, B10128, B10138, B10139, B10144, B10150, B10163, B10166, B10171, B10178, B10200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      10067: goto B10067;
      10084: goto B10084;
      10089: goto B10089;
      10091: goto B10091;
      10093: goto B10093;
      10094: goto B10094;
      10101: goto B10101;
      10108: goto B10108;
      10117: goto B10117;
      10118: goto B10118;
      10128: goto B10128;
      10138: goto B10138;
      10139: goto B10139;
      10144: goto B10144;
      10150: goto B10150;
      10163: goto B10163;
      10166: goto B10166;
      10171: goto B10171;
      10178: goto B10178;
      10200: goto B10200;
    else D.Trap('invalid continuation') end;
  B10067:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10089); goto B10089 end end else begin D.Step(10084); goto B10084 end;
  B10084:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10089); goto B10089 end;
  B10089:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10094); goto B10094 end else begin D.Step(10091); goto B10091 end;
  B10091:
    PC := 10093;
    D.Enter(63,D.Frame^);
    Exit;
  B10093:
    D.ReturnFrame();
    Exit;
  B10094:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10166); goto B10166 end else begin D.Step(10101); goto B10101 end;
  B10101:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10166); goto B10166 end else begin D.Step(10108); goto B10108 end;
  B10108:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10118); goto B10118 end else begin D.Step(10117); goto B10117 end;
  B10117:
    D.ReturnFrame();
    Exit;
  B10118:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 10128;
    D.Invoke(D.Target(7),8);
    Exit;
  B10128:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10139); goto B10139 end else begin D.Step(10138); goto B10138 end;
  B10138:
    D.ReturnFrame();
    Exit;
  B10139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(10150); goto B10150 end else begin D.Step(10144); goto B10144 end;
  B10144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(10150); goto B10150 end;
  B10150:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v8);
    PC := 10163;
    D.Enter(105,D.Frame^);
    Exit;
  B10163:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10166:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10200); goto B10200 end else begin D.Step(10171); goto B10171 end;
  B10171:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10200); goto B10200 end else begin D.Step(10178); goto B10178 end;
  B10178:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 10200;
    D.Enter(106,D.Frame^);
    Exit;
  B10200:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B10201, B10219, B10224, B10226, B10228, B10229, B10236, B10243, B10252, B10253, B10263, B10273, B10274, B10279, B10285, B10290, B10296, B10313, B10316, B10321, B10328, B10350;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      10201: goto B10201;
      10219: goto B10219;
      10224: goto B10224;
      10226: goto B10226;
      10228: goto B10228;
      10229: goto B10229;
      10236: goto B10236;
      10243: goto B10243;
      10252: goto B10252;
      10253: goto B10253;
      10263: goto B10263;
      10273: goto B10273;
      10274: goto B10274;
      10279: goto B10279;
      10285: goto B10285;
      10290: goto B10290;
      10296: goto B10296;
      10313: goto B10313;
      10316: goto B10316;
      10321: goto B10321;
      10328: goto B10328;
      10350: goto B10350;
    else D.Trap('invalid continuation') end;
  B10201:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10224); goto B10224 end end else begin D.Step(10219); goto B10219 end;
  B10219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10224); goto B10224 end;
  B10224:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10229); goto B10229 end else begin D.Step(10226); goto B10226 end;
  B10226:
    PC := 10228;
    D.Enter(63,D.Frame^);
    Exit;
  B10228:
    D.ReturnFrame();
    Exit;
  B10229:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10316); goto B10316 end else begin D.Step(10236); goto B10236 end;
  B10236:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10316); goto B10316 end else begin D.Step(10243); goto B10243 end;
  B10243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10253); goto B10253 end else begin D.Step(10252); goto B10252 end;
  B10252:
    D.ReturnFrame();
    Exit;
  B10253:
    v1 := D.Words[D.Check(D.Frame^+11)];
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
    PC := 10263;
    D.Invoke(D.Target(7),10);
    Exit;
  B10263:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10274); goto B10274 end else begin D.Step(10273); goto B10273 end;
  B10273:
    D.ReturnFrame();
    Exit;
  B10274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(10285); goto B10285 end else begin D.Step(10279); goto B10279 end;
  B10279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(10285); goto B10285 end;
  B10285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(10296); goto B10296 end else begin D.Step(10290); goto B10290 end;
  B10290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(10296); goto B10296 end;
  B10296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 10313;
    D.Enter(105,D.Frame^);
    Exit;
  B10313:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10316:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10350); goto B10350 end else begin D.Step(10321); goto B10321 end;
  B10321:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10350); goto B10350 end else begin D.Step(10328); goto B10328 end;
  B10328:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 10350;
    D.Enter(106,D.Frame^);
    Exit;
  B10350:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B10351, B10369, B10374, B10376, B10378, B10379, B10386, B10393, B10402, B10403, B10413, B10420, B10426, B10428, B10429, B10434, B10440, B10445, B10451, B10468, B10471, B10473, B10482, B10485, B10494, B10505, B10516, B10527, B10530, B10535, B10542, B10564;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      10351: goto B10351;
      10369: goto B10369;
      10374: goto B10374;
      10376: goto B10376;
      10378: goto B10378;
      10379: goto B10379;
      10386: goto B10386;
      10393: goto B10393;
      10402: goto B10402;
      10403: goto B10403;
      10413: goto B10413;
      10420: goto B10420;
      10426: goto B10426;
      10428: goto B10428;
      10429: goto B10429;
      10434: goto B10434;
      10440: goto B10440;
      10445: goto B10445;
      10451: goto B10451;
      10468: goto B10468;
      10471: goto B10471;
      10473: goto B10473;
      10482: goto B10482;
      10485: goto B10485;
      10494: goto B10494;
      10505: goto B10505;
      10516: goto B10516;
      10527: goto B10527;
      10530: goto B10530;
      10535: goto B10535;
      10542: goto B10542;
      10564: goto B10564;
    else D.Trap('invalid continuation') end;
  B10351:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10374); goto B10374 end end else begin D.Step(10369); goto B10369 end;
  B10369:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10374); goto B10374 end;
  B10374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10379); goto B10379 end else begin D.Step(10376); goto B10376 end;
  B10376:
    PC := 10378;
    D.Enter(63,D.Frame^);
    Exit;
  B10378:
    D.ReturnFrame();
    Exit;
  B10379:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10530); goto B10530 end else begin D.Step(10386); goto B10386 end;
  B10386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10530); goto B10530 end else begin D.Step(10393); goto B10393 end;
  B10393:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10403); goto B10403 end else begin D.Step(10402); goto B10402 end;
  B10402:
    D.ReturnFrame();
    Exit;
  B10403:
    v1 := D.Words[D.Check(D.Frame^+10)];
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
    PC := 10413;
    D.Invoke(D.Target(7),11);
    Exit;
  B10413:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10426); goto B10426 end end else begin D.Step(10420); goto B10420 end;
  B10420:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(10426); goto B10426 end;
  B10426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10429); goto B10429 end else begin D.Step(10428); goto B10428 end;
  B10428:
    D.ReturnFrame();
    Exit;
  B10429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(10440); goto B10440 end else begin D.Step(10434); goto B10434 end;
  B10434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(10440); goto B10440 end;
  B10440:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(10451); goto B10451 end else begin D.Step(10445); goto B10445 end;
  B10445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(10451); goto B10451 end;
  B10451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := Ord(v8 = 1);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(10471); goto B10471 end end else begin D.Step(10468); goto B10468 end;
  B10468:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    D.ResultWord(v2);
    begin D.Step(10471); goto B10471 end;
  B10471:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10485); goto B10485 end else begin D.Step(10473); goto B10473 end;
  B10473:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 10482;
    D.Enter(105,D.Frame^);
    Exit;
  B10482:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10485:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 10494;
    D.Enter(105,D.Frame^);
    Exit;
  B10494:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 10505;
    D.Enter(105,D.Frame^);
    Exit;
  B10505:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 10516;
    D.Enter(105,D.Frame^);
    Exit;
  B10516:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 10527;
    D.Enter(105,D.Frame^);
    Exit;
  B10527:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10530:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10564); goto B10564 end else begin D.Step(10535); goto B10535 end;
  B10535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10564); goto B10564 end else begin D.Step(10542); goto B10542 end;
  B10542:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 10564;
    D.Enter(106,D.Frame^);
    Exit;
  B10564:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B10565, B10589, B10594, B10596, B10598, B10599, B10604, B10609, B10611, B10613, B10614, B10621, B10628, B10633, B10642, B10643, B10652, B10653, B10669, B10679, B10680, B10692, B10695, B10700, B10707, B10712, B10721, B10722, B10748, B10749;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      10565: goto B10565;
      10589: goto B10589;
      10594: goto B10594;
      10596: goto B10596;
      10598: goto B10598;
      10599: goto B10599;
      10604: goto B10604;
      10609: goto B10609;
      10611: goto B10611;
      10613: goto B10613;
      10614: goto B10614;
      10621: goto B10621;
      10628: goto B10628;
      10633: goto B10633;
      10642: goto B10642;
      10643: goto B10643;
      10652: goto B10652;
      10653: goto B10653;
      10669: goto B10669;
      10679: goto B10679;
      10680: goto B10680;
      10692: goto B10692;
      10695: goto B10695;
      10700: goto B10700;
      10707: goto B10707;
      10712: goto B10712;
      10721: goto B10721;
      10722: goto B10722;
      10748: goto B10748;
      10749: goto B10749;
    else D.Trap('invalid continuation') end;
  B10565:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(10594); goto B10594 end end else begin D.Step(10589); goto B10589 end;
  B10589:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10594); goto B10594 end;
  B10594:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10599); goto B10599 end else begin D.Step(10596); goto B10596 end;
  B10596:
    PC := 10598;
    D.Enter(63,D.Frame^);
    Exit;
  B10598:
    D.ReturnFrame();
    Exit;
  B10599:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10609); goto B10609 end end else begin D.Step(10604); goto B10604 end;
  B10604:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10609); goto B10609 end;
  B10609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10614); goto B10614 end else begin D.Step(10611); goto B10611 end;
  B10611:
    PC := 10613;
    D.Enter(63,D.Frame^);
    Exit;
  B10613:
    D.ReturnFrame();
    Exit;
  B10614:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10695); goto B10695 end else begin D.Step(10621); goto B10621 end;
  B10621:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10695); goto B10695 end else begin D.Step(10628); goto B10628 end;
  B10628:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10695); goto B10695 end else begin D.Step(10633); goto B10633 end;
  B10633:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10643); goto B10643 end else begin D.Step(10642); goto B10642 end;
  B10642:
    D.ReturnFrame();
    Exit;
  B10643:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10653); goto B10653 end else begin D.Step(10652); goto B10652 end;
  B10652:
    D.ReturnFrame();
    Exit;
  B10653:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 10669;
    D.Invoke(D.Target(7),2);
    Exit;
  B10669:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10680); goto B10680 end else begin D.Step(10679); goto B10679 end;
  B10679:
    D.ReturnFrame();
    Exit;
  B10680:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 10692;
    D.Enter(105,D.Frame^);
    Exit;
  B10692:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10695:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10749); goto B10749 end else begin D.Step(10700); goto B10700 end;
  B10700:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10749); goto B10749 end else begin D.Step(10707); goto B10707 end;
  B10707:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10749); goto B10749 end else begin D.Step(10712); goto B10712 end;
  B10712:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10722); goto B10722 end else begin D.Step(10721); goto B10721 end;
  B10721:
    D.ReturnFrame();
    Exit;
  B10722:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 10748;
    D.Enter(106,D.Frame^);
    Exit;
  B10748:
    D.ReturnFrame();
    Exit;
  B10749:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B10755, B10772, B10777, B10779, B10781, B10782, B10789, B10796, B10805, B10806, B10813, B10821, B10822, B10839, B10842, B10847, B10854, B10870;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      10755: goto B10755;
      10772: goto B10772;
      10777: goto B10777;
      10779: goto B10779;
      10781: goto B10781;
      10782: goto B10782;
      10789: goto B10789;
      10796: goto B10796;
      10805: goto B10805;
      10806: goto B10806;
      10813: goto B10813;
      10821: goto B10821;
      10822: goto B10822;
      10839: goto B10839;
      10842: goto B10842;
      10847: goto B10847;
      10854: goto B10854;
      10870: goto B10870;
    else D.Trap('invalid continuation') end;
  B10755:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10777); goto B10777 end end else begin D.Step(10772); goto B10772 end;
  B10772:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10777); goto B10777 end;
  B10777:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10782); goto B10782 end else begin D.Step(10779); goto B10779 end;
  B10779:
    PC := 10781;
    D.Enter(63,D.Frame^);
    Exit;
  B10781:
    D.ReturnFrame();
    Exit;
  B10782:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10842); goto B10842 end else begin D.Step(10789); goto B10789 end;
  B10789:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10842); goto B10842 end else begin D.Step(10796); goto B10796 end;
  B10796:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10806); goto B10806 end else begin D.Step(10805); goto B10805 end;
  B10805:
    D.ReturnFrame();
    Exit;
  B10806:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10813;
    D.Invoke(D.Target(7),22);
    Exit;
  B10813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10822); goto B10822 end else begin D.Step(10821); goto B10821 end;
  B10821:
    D.ReturnFrame();
    Exit;
  B10822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 10839;
    D.Enter(105,D.Frame^);
    Exit;
  B10839:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B10842:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10870); goto B10870 end else begin D.Step(10847); goto B10847 end;
  B10847:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10870); goto B10870 end else begin D.Step(10854); goto B10854 end;
  B10854:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 10870;
    D.Enter(106,D.Frame^);
    Exit;
  B10870:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B10871, B10888, B10893, B10895, B10897, B10898, B10905, B10912, B10921, B10922, B10930, B10935, B10942, B10961;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      10871: goto B10871;
      10888: goto B10888;
      10893: goto B10893;
      10895: goto B10895;
      10897: goto B10897;
      10898: goto B10898;
      10905: goto B10905;
      10912: goto B10912;
      10921: goto B10921;
      10922: goto B10922;
      10930: goto B10930;
      10935: goto B10935;
      10942: goto B10942;
      10961: goto B10961;
    else D.Trap('invalid continuation') end;
  B10871:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10893); goto B10893 end end else begin D.Step(10888); goto B10888 end;
  B10888:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10893); goto B10893 end;
  B10893:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10898); goto B10898 end else begin D.Step(10895); goto B10895 end;
  B10895:
    PC := 10897;
    D.Enter(63,D.Frame^);
    Exit;
  B10897:
    D.ReturnFrame();
    Exit;
  B10898:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10930); goto B10930 end else begin D.Step(10905); goto B10905 end;
  B10905:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10930); goto B10930 end else begin D.Step(10912); goto B10912 end;
  B10912:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10922); goto B10922 end else begin D.Step(10921); goto B10921 end;
  B10921:
    D.ReturnFrame();
    Exit;
  B10922:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10930;
    D.Invoke(D.Target(7),14);
    Exit;
  B10930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(10961); goto B10961 end else begin D.Step(10935); goto B10935 end;
  B10935:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10961); goto B10961 end else begin D.Step(10942); goto B10942 end;
  B10942:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 10961;
    D.Enter(106,D.Frame^);
    Exit;
  B10961:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B10962, B10979, B10984, B10986, B10988, B10989, B10996, B11003, B11012, B11013, B11021, B11026, B11033, B11052;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      10962: goto B10962;
      10979: goto B10979;
      10984: goto B10984;
      10986: goto B10986;
      10988: goto B10988;
      10989: goto B10989;
      10996: goto B10996;
      11003: goto B11003;
      11012: goto B11012;
      11013: goto B11013;
      11021: goto B11021;
      11026: goto B11026;
      11033: goto B11033;
      11052: goto B11052;
    else D.Trap('invalid continuation') end;
  B10962:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10984); goto B10984 end end else begin D.Step(10979); goto B10979 end;
  B10979:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10984); goto B10984 end;
  B10984:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10989); goto B10989 end else begin D.Step(10986); goto B10986 end;
  B10986:
    PC := 10988;
    D.Enter(63,D.Frame^);
    Exit;
  B10988:
    D.ReturnFrame();
    Exit;
  B10989:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(11021); goto B11021 end else begin D.Step(10996); goto B10996 end;
  B10996:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11021); goto B11021 end else begin D.Step(11003); goto B11003 end;
  B11003:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11013); goto B11013 end else begin D.Step(11012); goto B11012 end;
  B11012:
    D.ReturnFrame();
    Exit;
  B11013:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11021;
    D.Invoke(D.Target(7),15);
    Exit;
  B11021:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(11052); goto B11052 end else begin D.Step(11026); goto B11026 end;
  B11026:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(11052); goto B11052 end else begin D.Step(11033); goto B11033 end;
  B11033:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 11052;
    D.Enter(106,D.Frame^);
    Exit;
  B11052:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B11053, B11071, B11076, B11078, B11080, B11081, B11088, B11095, B11104, B11105, B11125, B11127, B11132, B11139, B11169;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      11053: goto B11053;
      11071: goto B11071;
      11076: goto B11076;
      11078: goto B11078;
      11080: goto B11080;
      11081: goto B11081;
      11088: goto B11088;
      11095: goto B11095;
      11104: goto B11104;
      11105: goto B11105;
      11125: goto B11125;
      11127: goto B11127;
      11132: goto B11132;
      11139: goto B11139;
      11169: goto B11169;
    else D.Trap('invalid continuation') end;
  B11053:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11076); goto B11076 end end else begin D.Step(11071); goto B11071 end;
  B11071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11076); goto B11076 end;
  B11076:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11081); goto B11081 end else begin D.Step(11078); goto B11078 end;
  B11078:
    PC := 11080;
    D.Enter(63,D.Frame^);
    Exit;
  B11080:
    D.ReturnFrame();
    Exit;
  B11081:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(11127); goto B11127 end else begin D.Step(11088); goto B11088 end;
  B11088:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11127); goto B11127 end else begin D.Step(11095); goto B11095 end;
  B11095:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11105); goto B11105 end else begin D.Step(11104); goto B11104 end;
  B11104:
    D.ReturnFrame();
    Exit;
  B11105:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 11125;
    D.Invoke(D.Target(7),21);
    Exit;
  B11125:
    D.Release(3);
    begin D.Step(11127); goto B11127 end;
  B11127:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(11169); goto B11169 end else begin D.Step(11132); goto B11132 end;
  B11132:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(11169); goto B11169 end else begin D.Step(11139); goto B11139 end;
  B11139:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 11169;
    D.Enter(106,D.Frame^);
    Exit;
  B11169:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B11170, B11188, B11193, B11195, B11197, B11198, B11205, B11212, B11221, B11222, B11246, B11248, B11253, B11260, B11295;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      11170: goto B11170;
      11188: goto B11188;
      11193: goto B11193;
      11195: goto B11195;
      11197: goto B11197;
      11198: goto B11198;
      11205: goto B11205;
      11212: goto B11212;
      11221: goto B11221;
      11222: goto B11222;
      11246: goto B11246;
      11248: goto B11248;
      11253: goto B11253;
      11260: goto B11260;
      11295: goto B11295;
    else D.Trap('invalid continuation') end;
  B11170:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11193); goto B11193 end end else begin D.Step(11188); goto B11188 end;
  B11188:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11193); goto B11193 end;
  B11193:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11198); goto B11198 end else begin D.Step(11195); goto B11195 end;
  B11195:
    PC := 11197;
    D.Enter(63,D.Frame^);
    Exit;
  B11197:
    D.ReturnFrame();
    Exit;
  B11198:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(11248); goto B11248 end else begin D.Step(11205); goto B11205 end;
  B11205:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11248); goto B11248 end else begin D.Step(11212); goto B11212 end;
  B11212:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11222); goto B11222 end else begin D.Step(11221); goto B11221 end;
  B11221:
    D.ReturnFrame();
    Exit;
  B11222:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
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
    PC := 11246;
    D.Invoke(D.Target(7),12);
    Exit;
  B11246:
    D.Release(4);
    begin D.Step(11248); goto B11248 end;
  B11248:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(11295); goto B11295 end else begin D.Step(11253); goto B11253 end;
  B11253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(11295); goto B11295 end else begin D.Step(11260); goto B11260 end;
  B11260:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 16;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+10)] := v17;
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 11295;
    D.Enter(106,D.Frame^);
    Exit;
  B11295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B11296, B11314, B11319, B11321, B11323, B11324, B11331, B11338, B11347, B11348, B11368, B11370, B11375, B11382, B11413;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      11296: goto B11296;
      11314: goto B11314;
      11319: goto B11319;
      11321: goto B11321;
      11323: goto B11323;
      11324: goto B11324;
      11331: goto B11331;
      11338: goto B11338;
      11347: goto B11347;
      11348: goto B11348;
      11368: goto B11368;
      11370: goto B11370;
      11375: goto B11375;
      11382: goto B11382;
      11413: goto B11413;
    else D.Trap('invalid continuation') end;
  B11296:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11319); goto B11319 end end else begin D.Step(11314); goto B11314 end;
  B11314:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11319); goto B11319 end;
  B11319:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11324); goto B11324 end else begin D.Step(11321); goto B11321 end;
  B11321:
    PC := 11323;
    D.Enter(63,D.Frame^);
    Exit;
  B11323:
    D.ReturnFrame();
    Exit;
  B11324:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(11370); goto B11370 end else begin D.Step(11331); goto B11331 end;
  B11331:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11370); goto B11370 end else begin D.Step(11338); goto B11338 end;
  B11338:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11348); goto B11348 end else begin D.Step(11347); goto B11347 end;
  B11347:
    D.ReturnFrame();
    Exit;
  B11348:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 11368;
    D.Invoke(D.Target(7),13);
    Exit;
  B11368:
    D.Release(3);
    begin D.Step(11370); goto B11370 end;
  B11370:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(11413); goto B11413 end else begin D.Step(11375); goto B11375 end;
  B11375:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(11413); goto B11413 end else begin D.Step(11382); goto B11382 end;
  B11382:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 17;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 11413;
    D.Enter(106,D.Frame^);
    Exit;
  B11413:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B11414, B11432, B11437, B11439, B11441, B11442, B11449, B11456, B11465, B11466, B11476, B11478, B11483, B11490, B11512;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      11414: goto B11414;
      11432: goto B11432;
      11437: goto B11437;
      11439: goto B11439;
      11441: goto B11441;
      11442: goto B11442;
      11449: goto B11449;
      11456: goto B11456;
      11465: goto B11465;
      11466: goto B11466;
      11476: goto B11476;
      11478: goto B11478;
      11483: goto B11483;
      11490: goto B11490;
      11512: goto B11512;
    else D.Trap('invalid continuation') end;
  B11414:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11437); goto B11437 end end else begin D.Step(11432); goto B11432 end;
  B11432:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11437); goto B11437 end;
  B11437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11442); goto B11442 end else begin D.Step(11439); goto B11439 end;
  B11439:
    PC := 11441;
    D.Enter(63,D.Frame^);
    Exit;
  B11441:
    D.ReturnFrame();
    Exit;
  B11442:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(11478); goto B11478 end else begin D.Step(11449); goto B11449 end;
  B11449:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11478); goto B11478 end else begin D.Step(11456); goto B11456 end;
  B11456:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11466); goto B11466 end else begin D.Step(11465); goto B11465 end;
  B11465:
    D.ReturnFrame();
    Exit;
  B11466:
    v1 := D.Words[D.Check(D.Frame^+10)];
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
    PC := 11476;
    D.Invoke(D.Target(7),16);
    Exit;
  B11476:
    D.Release(1);
    begin D.Step(11478); goto B11478 end;
  B11478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(11512); goto B11512 end else begin D.Step(11483); goto B11483 end;
  B11483:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(11512); goto B11512 end else begin D.Step(11490); goto B11490 end;
  B11490:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 11512;
    D.Enter(106,D.Frame^);
    Exit;
  B11512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B11513, B11531, B11536, B11538, B11540, B11543, B11550, B11557, B11566, B11569, B11593, B11603, B11624, B11628, B11633, B11640, B11671, B11674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      11513: goto B11513;
      11531: goto B11531;
      11536: goto B11536;
      11538: goto B11538;
      11540: goto B11540;
      11543: goto B11543;
      11550: goto B11550;
      11557: goto B11557;
      11566: goto B11566;
      11569: goto B11569;
      11593: goto B11593;
      11603: goto B11603;
      11624: goto B11624;
      11628: goto B11628;
      11633: goto B11633;
      11640: goto B11640;
      11671: goto B11671;
      11674: goto B11674;
    else D.Trap('invalid continuation') end;
  B11513:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11536); goto B11536 end end else begin D.Step(11531); goto B11531 end;
  B11531:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11536); goto B11536 end;
  B11536:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11543); goto B11543 end else begin D.Step(11538); goto B11538 end;
  B11538:
    PC := 11540;
    D.Enter(63,D.Frame^);
    Exit;
  B11540:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11543:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(11628); goto B11628 end else begin D.Step(11550); goto B11550 end;
  B11550:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(11628); goto B11628 end else begin D.Step(11557); goto B11557 end;
  B11557:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+77)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(11569); goto B11569 end else begin D.Step(11566); goto B11566 end;
  B11566:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11569:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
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
    PC := 11593;
    D.Invoke(D.Target(7),28);
    Exit;
  B11593:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+39)];
    v4 := v3 and (1);
    if v4=0 then begin D.Step(11674); goto B11674 end else begin D.Step(11603); goto B11603 end;
  B11603:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 11624;
    D.Enter(105,D.Frame^);
    Exit;
  B11624:
    D.Release(1);
    begin D.Step(11674); goto B11674 end;
  B11628:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+45)];
    if v2=0 then begin D.Step(11674); goto B11674 end else begin D.Step(11633); goto B11633 end;
  B11633:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(11674); goto B11674 end else begin D.Step(11640); goto B11640 end;
  B11640:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v14)+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 11671;
    D.Enter(106,D.Frame^);
    Exit;
  B11671:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(11674); goto B11674 end;
  B11674:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B11676, B11708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      11676: goto B11676;
      11708: goto B11708;
    else D.Trap('invalid continuation') end;
  B11676:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(Int64(v2)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 11708;
    D.Enter(55,D.Frame^);
    Exit;
  B11708:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B11713, B11748;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      11713: goto B11713;
      11748: goto B11748;
    else D.Trap('invalid continuation') end;
  B11713:
    D.SaveValues();
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v11);
    v12 := D.Token(0,107);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 11748;
    D.Invoke(D.Target(10),1);
    Exit;
  B11748:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B11753, B11778;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      11753: goto B11753;
      11778: goto B11778;
    else D.Trap('invalid continuation') end;
  B11753:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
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
    PC := 11778;
    D.Enter(53,D.Frame^);
    Exit;
  B11778:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^-2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B11783, B11808;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      11783: goto B11783;
      11808: goto B11808;
    else D.Trap('invalid continuation') end;
  B11783:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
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
    PC := 11808;
    D.Enter(55,D.Frame^);
    Exit;
  B11808:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^-2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B11813, B11840;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11813: goto B11813;
      11840: goto B11840;
    else D.Trap('invalid continuation') end;
  B11813:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 11840;
    D.Enter(55,D.Frame^);
    Exit;
  B11840:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B11844, B11853;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11844: goto B11844;
      11853: goto B11853;
    else D.Trap('invalid continuation') end;
  B11844:
    D.SaveValues();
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
    PC := 11853;
    D.Invoke(D.Target(7),24);
    Exit;
  B11853:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B11854, B11863;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11854: goto B11854;
      11863: goto B11863;
    else D.Trap('invalid continuation') end;
  B11854:
    D.SaveValues();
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
    PC := 11863;
    D.Invoke(D.Target(7),25);
    Exit;
  B11863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B11864, B11873;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11864: goto B11864;
      11873: goto B11873;
    else D.Trap('invalid continuation') end;
  B11864:
    D.SaveValues();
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
    PC := 11873;
    D.Invoke(D.Target(7),26);
    Exit;
  B11873:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B11874, B11893, B11905, B11911, B11917, B11923, B11929, B11935, B11937, B11945, B11951, B11957, B11963, B11965, B11971, B12070, B12084, B12093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      11874: goto B11874;
      11893: goto B11893;
      11905: goto B11905;
      11911: goto B11911;
      11917: goto B11917;
      11923: goto B11923;
      11929: goto B11929;
      11935: goto B11935;
      11937: goto B11937;
      11945: goto B11945;
      11951: goto B11951;
      11957: goto B11957;
      11963: goto B11963;
      11965: goto B11965;
      11971: goto B11971;
      12070: goto B12070;
      12084: goto B12084;
      12093: goto B12093;
    else D.Trap('invalid continuation') end;
  B11874:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v1);
    PC := 11893;
    D.Invoke(D.Target(11),6);
    Exit;
  B11893:
    D.Words[D.Global(10)] := 0;
    v1 := D.Global(8);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 11905;
    D.Invoke(D.Target(9),8);
    Exit;
  B11905:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11917); goto B11917 end else begin D.Step(11911); goto B11911 end;
  B11911:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11917:
    v1 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(128);
    PC := 11923;
    D.Enter(65,D.Frame^);
    Exit;
  B11923:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11937); goto B11937 end else begin D.Step(11929); goto B11929 end;
  B11929:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11935:
    begin D.Step(11945); goto B11945 end;
  B11937:
    v1 := D.Words[D.Global(14)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 11945;
    D.Invoke(D.Target(4),6);
    Exit;
  B11945:
    v1 := D.Global(15);
    D.ResultWord(v1);
    D.ResultWord(128);
    PC := 11951;
    D.Enter(65,D.Frame^);
    Exit;
  B11951:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11965); goto B11965 end else begin D.Step(11957); goto B11957 end;
  B11957:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11963:
    begin D.Step(11971); goto B11971 end;
  B11965:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 11971;
    D.Invoke(D.Target(4),5);
    Exit;
  B11971:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(11)] := 4476503;
    v1 := D.ExternalWord(D.Target(9),4);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(4)] := v2;
    v3 := D.ExternalWord(D.Target(9),4);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Global(6)] := v6;
    v7 := D.Words[D.Global(13)];
    D.Words[D.Global(17)] := v7;
    v8 := D.Words[D.Global(8)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Global(17)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v12)+8)] := 0;
    v13 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v13)+0)] := 0;
    v14 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v14)+3)] := 0;
    v15 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v15)+9)] := 0;
    v16 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v16)+4)] := 0;
    v17 := D.Words[D.Global(17)];
    v18 := D.ExternalWord(D.Target(9),4);
    v19 := D.Words[D.Check(Int64(v18)+2)];
    D.Words[D.Check(Int64(v17)+6)] := v19;
    v20 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v20)+5)] := 0;
    v21 := D.Words[D.Global(17)];
    v22 := D.ExternalWord(D.Target(9),4);
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.Words[D.Check(Int64(v21)+7)] := v23;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v24 := D.Reserve(4);
    v25 := D.Global(7);
    D.Words[D.Check(Int64(v24)+0)] := v25;
    D.Words[D.Check(Int64(v24)+1)] := 2147483520;
    D.Words[D.Check(Int64(v24)+2)] := 0;
    D.Words[D.Check(Int64(v24)+3)] := 0;
    v26 := D.Words[D.Global(4)];
    v27 := D.Words[D.Global(5)];
    v28 := D.Words[D.Global(6)];
    v29 := D.Token(0,78);
    D.ResultWord(v26);
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.ResultWord(0);
    D.ResultWord(v29);
    PC := 12070;
    D.Enter(2,D.Frame^);
    Exit;
  B12070:
    D.Release(4);
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(12)] := v1;
    D.Words[D.Check(Int64(v1)+44)] := 0;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    PC := 12084;
    D.Enter(97,D.Frame^);
    Exit;
  B12084:
    v1 := D.Words[D.Global(12)];
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12093;
    D.Enter(77,D.Frame^);
    Exit;
  B12093:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    432..432: Routine1;
    436..447: Routine60;
    449..460: Routine61;
    462..462: Routine62;
    468..468: Routine63;
    474..474: Routine64;
    480..501: Routine65;
    502..522: Routine66;
    523..619: Routine67;
    635..794: Routine68;
    795..860: Routine69;
    872..923: Routine71;
    924..1048: Routine70;
    1060..1106: Routine73;
    1107..1371: Routine74;
    1372..1491: Routine72;
    1496..1496: Routine75;
    1498..1780: Routine2;
    1794..1910: Routine3;
    1914..2148: Routine76;
    2149..2504: Routine4;
    2505..2746: Routine77;
    2752..2785: Routine78;
    2788..2827: Routine79;
    2828..3200: Routine80;
    3203..3534: Routine81;
    3537..3537: Routine82;
    3539..3651: Routine83;
    3654..3940: Routine84;
    3941..3979: Routine85;
    3982..4013: Routine86;
    4016..4054: Routine87;
    4057..4095: Routine88;
    4098..4221: Routine89;
    4224..4352: Routine90;
    4355..4460: Routine91;
    4463..4601: Routine92;
    4609..4732: Routine93;
    4740..4885: Routine94;
    4898..4918: Routine95;
    4921..4944: Routine11;
    4955..5031: Routine12;
    5066..5107: Routine13;
    5118..5222: Routine5;
    5223..5266: Routine96;
    5272..5315: Routine97;
    5321..5383: Routine6;
    5384..5460: Routine7;
    5461..5515: Routine98;
    5521..5726: Routine8;
    5729..5776: Routine99;
    5782..6194: Routine9;
    6195..6605: Routine10;
    6608..6728: Routine19;
    6729..6827: Routine100;
    6828..6893: Routine14;
    6894..6907: Routine101;
    6908..7077: Routine18;
    7078..7089: Routine102;
    7090..7254: Routine17;
    7255..7309: Routine15;
    7310..7360: Routine16;
    7361..7427: Routine20;
    7438..7475: Routine21;
    7476..7503: Routine22;
    7504..7574: Routine23;
    7583..7687: Routine103;
    7692..7709: Routine24;
    7711..7749: Routine25;
    7753..7791: Routine26;
    7795..7974: Routine27;
    7989..8046: Routine28;
    8053..8179: Routine29;
    8182..8204: Routine30;
    8217..8346: Routine31;
    8348..8369: Routine32;
    8379..8883: Routine104;
    8884..9078: Routine105;
    9084..9234: Routine106;
    9245..9332: Routine33;
    9333..9464: Routine36;
    9465..9483: Routine34;
    9486..9609: Routine37;
    9610..9717: Routine38;
    9718..9816: Routine39;
    9817..9932: Routine40;
    9933..10066: Routine41;
    10067..10200: Routine42;
    10201..10350: Routine43;
    10351..10564: Routine44;
    10565..10749: Routine35;
    10755..10870: Routine45;
    10871..10961: Routine50;
    10962..11052: Routine51;
    11053..11169: Routine46;
    11170..11295: Routine47;
    11296..11413: Routine48;
    11414..11512: Routine49;
    11513..11674: Routine55;
    11676..11708: Routine107;
    11713..11748: Routine53;
    11753..11778: Routine52;
    11783..11808: Routine54;
    11813..11840: Routine56;
    11844..11853: Routine57;
    11854..11863: Routine58;
    11864..11873: Routine59;
    11874..12093: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot29_mxGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/mxGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init29(var Image: TCodeModule);
procedure Run29(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init29(var Image: TCodeModule);
  const DataBytes: array[0..1719] of Byte = (
    109,120,71,101,110,0,0,0,208,197,210,197,205,197,206,206,217,200,0,0,190,3,0,0,190,3,0,0,199,3,0,0,
    234,3,0,0,209,3,0,0,219,3,0,0,239,3,0,0,185,3,0,0,98,4,0,0,222,4,0,0,222,4,0,0,
    222,4,0,0,222,4,0,0,99,4,0,0,204,4,0,0,222,4,0,0,230,4,0,0,176,4,0,0,111,5,0,0,
    156,5,0,0,172,5,0,0,165,5,0,0,144,5,0,0,17,6,0,0,191,6,0,0,199,6,0,0,131,6,0,0,
    191,6,0,0,19,6,0,0,76,6,0,0,18,6,0,0,175,6,0,0,31,6,0,0,130,8,0,0,160,8,0,0,
    160,8,0,0,160,8,0,0,160,8,0,0,131,8,0,0,154,8,0,0,169,8,0,0,169,8,0,0,144,8,0,0,
    47,9,0,0,77,9,0,0,77,9,0,0,77,9,0,0,77,9,0,0,48,9,0,0,63,9,0,0,77,9,0,0,
    70,9,0,0,53,9,0,0,212,9,0,0,214,9,0,0,214,9,0,0,168,9,0,0,193,9,0,0,207,9,0,0,
    222,9,0,0,180,9,0,0,119,13,0,0,111,13,0,0,111,13,0,0,111,13,0,0,111,13,0,0,67,13,0,0,
    75,13,0,0,111,13,0,0,62,13,0,0,81,13,0,0,92,110,42,42,42,32,100,101,112,116,104,61,37,100,32,42,
    42,42,92,110,0,0,0,0,50,18,0,0,55,18,0,0,61,18,0,0,40,18,0,0,45,18,0,0,30,18,0,0,
    35,18,0,0,22,18,0,0,61,18,0,0,61,18,0,0,26,18,0,0,18,18,0,0,14,18,0,0,146,18,0,0,
    150,18,0,0,163,18,0,0,138,18,0,0,142,18,0,0,130,18,0,0,134,18,0,0,94,18,0,0,98,18,0,0,
    102,18,0,0,106,18,0,0,90,18,0,0,86,18,0,0,154,18,0,0,158,18,0,0,116,18,0,0,219,18,0,0,
    223,18,0,0,188,18,0,0,228,18,0,0,228,18,0,0,208,18,0,0,213,18,0,0,200,18,0,0,228,18,0,0,
    228,18,0,0,204,18,0,0,196,18,0,0,192,18,0,0,0,0,0,0,1,0,0,0,255,255,255,255,4,0,0,0,
    3,0,0,0,6,0,0,0,5,0,0,0,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,2,2,63,2,
    2,2,2,4,4,4,4,7,5,1,1,4,2,2,63,2,2,2,2,63,63,63,63,63,63,63,63,63,2,2,63,2,
    2,2,2,63,63,63,63,63,63,63,63,63,2,2,0,63,63,10,10,8,63,63,8,8,8,63,63,63,11,11,63,11,
    11,11,11,9,63,63,9,9,9,63,63,63,2,2,63,2,2,2,2,4,4,4,4,7,5,1,1,4,12,12,63,63,
    63,63,63,63,63,63,63,63,63,63,63,63,2,2,63,2,2,2,2,63,63,63,63,63,63,63,63,63,63,63,63,63,
    63,63,63,63,63,63,63,63,63,63,63,63,2,2,63,2,2,2,2,63,63,63,63,63,63,63,63,63,2,2,63,63,
    63,63,63,63,63,63,63,63,63,63,63,63,6,6,63,63,63,63,63,63,63,63,63,63,63,63,63,63,6,6,63,63,
    63,63,63,63,63,63,63,63,63,63,63,63,2,2,0,63,63,10,10,8,63,63,8,8,8,63,63,63,3,3,63,3,
    3,3,3,63,63,63,63,63,63,63,63,63,3,3,63,3,3,3,3,63,63,63,63,63,63,63,63,63,63,63,63,63,
    63,63,63,63,63,63,63,63,63,63,63,63,3,3,63,3,3,3,3,63,63,63,63,63,63,63,63,63,217,20,0,0,
    246,20,0,0,27,21,0,0,69,21,0,0,127,21,0,0,149,21,0,0,170,21,0,0,197,21,0,0,219,21,0,0,
    241,21,0,0,7,22,0,0,34,22,0,0,61,22,0,0,93,22,0,0,33,34,0,0,2,34,0,0,167,33,0,0,
    167,33,0,0,167,33,0,0,235,33,0,0,162,33,0,0,162,33,0,0,52,34,0,0,162,33,0,0,162,33,0,0,
    82,69,83,73,90,69,0,0,161,37,0,0,100,37,0,0,246,36,0,0,36,37,0,0,199,36,0,0,192,36,0,0,
    102,36,0,0,30,36,0,0,168,36,0,0,102,36,0,0,30,36,0,0,68,39,0,0,79,40,0,0,126,40,0,0,
    70,41,0,0,26,41,0,0,189,40,0,0,70,41,0,0,238,40,0,0,138,40,0,0,188,41,0,0,202,41,0,0,
    195,41,0,0,174,41,0,0,252,39,0,0,99,39,0,0,181,41,0,0,146,39,0,0,208,210,207,195,197,196,213,210,
    0,0,0,0,208,193,210,193,205,197,212,210,207,215,0,0,109,120,0,0,121,47,0,0,141,3,0,0,245,2,0,0,
    24,3,0,0,123,17,0,0,147,17,0,0,190,17,0,0,102,3,0,0,122,3,0,0,128,3,0,0,115,20,0,0,
    127,22,0,0,255,22,0,0,104,23,0,0,37,3,0,0,85,3,0,0,131,15,0,0,184,15,0,0,255,15,0,0,
    77,17,0,0,238,8,0,0,121,9,0,0,245,11,0,0,91,8,0,0,0,6,0,0,14,27,0,0,112,27,0,0,
    227,29,0,0,1,31,0,0,64,31,0,0,119,32,0,0,64,33,0,0,227,41,0,0,132,33,0,0,76,12,0,0,
    218,14,0,0,247,23,0,0,255,23,0,0,251,23,0,0,3,24,0,0,7,24,0,0,19,24,0,0,23,24,0,0,
    27,24,0,0,125,24,0,0,178,24,0,0,201,24,0,0,224,24,0,0,17,25,0,0,24,25,0,0,39,24,0,0,
    51,24,0,0,55,24,0,0,47,25,0,0,92,25,0,0,128,25,0,0,197,25,0,0,201,25,0,0,205,25,0,0,
    213,23,0,0,217,23,0,0,59,24,0,0,72,24,0,0,113,24,0,0,119,24,0,0,251,25,0,0,64,26,0,0,
    176,43,0,0,209,43,0,0,157,44,0,0,39,42,0,0,221,42,0,0,33,43,0,0,52,43,0,0,120,43,0,0,
    132,43,0,0,24,44,0,0,207,44,0,0,218,44,0,0,240,44,0,0,13,45,0,0,84,45,0,0,157,46,0,0,
    12,47,0,0,111,47,0,0,117,47,0,0,116,2,0,0,159,2,0,0,184,2,0,0,196,2,0,0,223,2,0,0,
    21,4,0,0,66,4,0,0,231,4,0,0,91,5,0,0,200,5,0,0,200,6,0,0,222,6,0,0,67,7,0,0,
    193,7,0,0,248,7,0,0,65,8,0,0,66,10,0,0,146,10,0,0,184,10,0,0,68,11,0,0,154,11,0,0,
    44,13,0,0,120,13,0,0,213,13,0,0,26,14,0,0,59,15,0,0,235,18,0,0,252,17,0,0,68,18,0,0,
    170,18,0,0,77,19,0,0,128,19,0,0,112,19,0,0,250,19,0,0,32,20,0,0,167,22,0,0,171,23,0,0,
    221,25,0,0,225,25,0,0,240,25,0,0,70,26,0,0,175,26,0,0,64,28,0,0,114,28,0,0,153,28,0,0,
    186,28,0,0,218,28,0,0,7,29,0,0,55,29,0,0,140,29,0,0,252,35,0,0,109,34,0,0,185,34,0,0,
    214,34,0,0,253,34,0,0,51,35,0,0,168,35,0,0,219,35,0,0,46,39,0,0,227,37,0,0,124,38,0,0,
    85,42,0,0,173,42,0,0,11,44,0,0,118,45,0,0,126,45,0,0,159,45,0,0,187,45,0,0,24,46,0,0,
    49,46,0,0,121,46,0,0,10,0,0,0,1,0,0,0,7,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'mxGen'; Path := Name+'.pas';
    Pool := 269; Procs := 157; Code := Procs;
    Multi := 2; Extra := 257;
    Globals := 31; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 28;
    Imports[3].Target := 27;
    Imports[4].Target := 23;
    Imports[5].Target := 52;
    Imports[6].Target := 55;
    Imports[7].Target := 25;
  end end;

procedure Run29(var PC: Integer; const D: TDirectContext);
  procedure Routine86;
  label B628, B637, B639, B647, B659, B661;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      628: goto B628;
      637: goto B637;
      639: goto B639;
      647: goto B647;
      659: goto B659;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B628:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),11);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(637); goto B637 end;
  B637:
    D.Words[D.Global(3)] := 4;
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 255);
    if v4=0 then begin D.Step(661); goto B661 end else begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(79);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 659;
    D.Invoke(D.Target(5),7);
    Exit;
  B659:
    D.Words[D.Global(3)] := 4;
    begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Global(3)];
    D.Words[D.Global(4)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B671, B679, B682, B684, B688, B689;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      671: goto B671;
      679: goto B679;
      682: goto B682;
      684: goto B684;
      688: goto B688;
      689: goto B689;
    else D.Trap('invalid continuation') end;
  B671:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),11);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(682); goto B682 end end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Argument();
    if v1=0 then begin D.Step(689); goto B689 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 688;
    D.Enter(86,D.Frame^);
    Exit;
  B688:
    D.ReturnFrame();
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(4);
    Inc(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B696, B704, B707;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      696: goto B696;
      704: goto B704;
      707: goto B707;
    else D.Trap('invalid continuation') end;
  B696:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(707); goto B707 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(707); goto B707 end;
  B707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B708, B723;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      708: goto B708;
      723: goto B723;
    else D.Trap('invalid continuation') end;
  B708:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Global(9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 723;
    D.Invoke(D.Target(4),7);
    Exit;
  B723:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(8)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B735, B741, B743, B748, B749, B756;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      735: goto B735;
      741: goto B741;
      743: goto B743;
      748: goto B748;
      749: goto B749;
      756: goto B756;
    else D.Trap('invalid continuation') end;
  B735:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 741;
    D.Invoke(D.Target(1),23);
    Exit;
  B741:
    v1 := D.Argument();
    if v1=0 then begin D.Step(749); goto B749 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 748;
    D.Invoke(D.Target(6),9);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 756;
    D.Invoke(D.Target(6),36);
    Exit;
  B756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B757, B767, B791;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      757: goto B757;
      767: goto B767;
      791: goto B791;
    else D.Trap('invalid continuation') end;
  B757:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 767;
    D.Invoke(D.Target(4),7);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.ResultWord(v14);
    PC := 791;
    D.Enter(90,D.Frame^);
    Exit;
  B791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B792, B799, B804;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      792: goto B792;
      799: goto B799;
      804: goto B804;
    else D.Trap('invalid continuation') end;
  B792:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 799;
    D.Invoke(D.Target(6),44);
    Exit;
  B799:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 804;
    D.Enter(2,D.Frame^);
    Exit;
  B804:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B805, B816, B820, B825, B835, B838, B846, B852;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      805: goto B805;
      816: goto B816;
      820: goto B820;
      825: goto B825;
      835: goto B835;
      838: goto B838;
      846: goto B846;
      852: goto B852;
    else D.Trap('invalid continuation') end;
  B805:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2);
    if v6=0 then begin D.Step(835); goto B835 end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(825); goto B825 end else begin D.Step(820); goto B820 end;
  B820:
    D.ResultWord(25);
    PC := 825;
    D.Invoke(D.Target(5),4);
    Exit;
  B825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(846); goto B846 end;
  B835:
    PC := 838;
    D.Invoke(D.Target(6),8);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 852;
    D.Invoke(D.Target(4),8);
    Exit;
  B852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B853, B869;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      853: goto B853;
      869: goto B869;
    else D.Trap('invalid continuation') end;
  B853:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (5));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 869;
    D.Enter(14,D.Frame^);
    Exit;
  B869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B870, B879, B885;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      870: goto B870;
      879: goto B879;
      885: goto B885;
    else D.Trap('invalid continuation') end;
  B870:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(885); goto B885 end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B890;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      890: goto B890;
    else D.Trap('invalid continuation') end;
  B890:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B896;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B896:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 4);
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B909, B922, B950, B953, B958, B966, B967, B977, B987, B1002, B1007, B1022, B1023, B1041, B1044;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      909: goto B909;
      922: goto B922;
      950: goto B950;
      953: goto B953;
      958: goto B958;
      966: goto B966;
      967: goto B967;
      977: goto B977;
      987: goto B987;
      1002: goto B1002;
      1007: goto B1007;
      1022: goto B1022;
      1023: goto B1023;
      1041: goto B1041;
      1044: goto B1044;
    else D.Trap('invalid continuation') end;
  B909:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 922;
    D.Invoke(D.Target(4),7);
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.Words[D.Check(Int64(v12)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v16) - (1));
    v18 := Ord((v17>=0) and (v17<=7));
    D.ResultWord(v17);
    if v18=0 then begin D.Step(1023); goto B1023 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 966;
    D.Enter(90,D.Frame^);
    Exit;
  B966:
    D.ReturnFrame();
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    D.ReturnFrame();
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 3;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    D.ReturnFrame();
    Exit;
  B987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v8)+2)] := v10;
    D.ReturnFrame();
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.ResultWord(65);
    PC := 1022;
    D.Invoke(D.Target(5),4);
    Exit;
  B1022:
    D.ReturnFrame();
    Exit;
  B1023:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.ExternalWord(D.Target(5),11);
    v8 := Ord(v7 = 0);
    if v8=0 then begin D.Step(1044); goto B1044 end else begin D.Step(1041); goto B1041 end;
  B1041:
    D.Trap('TRAP 72');
    Exit;
  B1044:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B1045, B1053, B1060, B1062, B1069, B1075, B1080, B1082, B1086;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1045: goto B1045;
      1053: goto B1053;
      1060: goto B1060;
      1062: goto B1062;
      1069: goto B1069;
      1075: goto B1075;
      1080: goto B1080;
      1082: goto B1082;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B1045:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord((Cardinal(16)<32) and Odd(Cardinal(v3) shr (16 and 31)));
    if v4=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1060;
    D.Invoke(D.Target(6),35);
    Exit;
  B1060:
    begin D.Step(1086); goto B1086 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1069;
    D.Invoke(D.Target(6),33);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1080;
    D.Invoke(D.Target(1),23);
    Exit;
  B1080:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1082); goto B1082 end;
  B1082:
    D.ResultWord(0);
    PC := 1086;
    D.Invoke(D.Target(6),10);
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B1090, B1103, B1108, B1112, B1119, B1122, B1123, B1128, B1130, B1136, B1143, B1145, B1152, B1156, B1164, B1171, B1175, B1183, B1190, B1200, B1205, B1207, B1212, B1216, B1221, B1224, B1228, B1236, B1241, B1245, B1246, B1251, B1254;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1090: goto B1090;
      1103: goto B1103;
      1108: goto B1108;
      1112: goto B1112;
      1119: goto B1119;
      1122: goto B1122;
      1123: goto B1123;
      1128: goto B1128;
      1130: goto B1130;
      1136: goto B1136;
      1143: goto B1143;
      1145: goto B1145;
      1152: goto B1152;
      1156: goto B1156;
      1164: goto B1164;
      1171: goto B1171;
      1175: goto B1175;
      1183: goto B1183;
      1190: goto B1190;
      1200: goto B1200;
      1205: goto B1205;
      1207: goto B1207;
      1212: goto B1212;
      1216: goto B1216;
      1221: goto B1221;
      1224: goto B1224;
      1228: goto B1228;
      1236: goto B1236;
      1241: goto B1241;
      1245: goto B1245;
      1246: goto B1246;
      1251: goto B1251;
      1254: goto B1254;
    else D.Trap('invalid continuation') end;
  B1090:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(2)<32) and Odd(Cardinal(v4) shr (2 and 31)));
    if v5=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1103); goto B1103 end;
  B1103:
    D.ResultWord(29);
    PC := 1108;
    D.Invoke(D.Target(5),4);
    Exit;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1122:
    D.ReturnFrame();
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1128;
    D.Invoke(D.Target(1),23);
    Exit;
  B1128:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1143;
    D.Invoke(D.Target(6),33);
    Exit;
  B1143:
    begin D.Step(1152); goto B1152 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1152;
    D.Invoke(D.Target(6),35);
    Exit;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1171;
    D.Invoke(D.Target(6),33);
    Exit;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1190;
    D.Invoke(D.Target(6),35);
    Exit;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1205;
    D.Invoke(D.Target(1),26);
    Exit;
  B1205:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1207); goto B1207 end;
  B1207:
    D.ResultWord(29);
    PC := 1212;
    D.Invoke(D.Target(5),4);
    Exit;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1221;
    D.Invoke(D.Target(1),28);
    Exit;
  B1221:
    PC := 1224;
    D.Invoke(D.Target(6),20);
    Exit;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1241;
    D.Invoke(D.Target(6),12);
    Exit;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1245:
    v1 := D.Argument();
    begin D.Step(1246); goto B1246 end;
  B1246:
    D.ResultWord(29);
    PC := 1251;
    D.Invoke(D.Target(5),4);
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1254); goto B1254 end;
  B1254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B1255, B1265, B1271, B1274, B1281, B1290, B1298, B1306, B1313, B1315, B1321, B1327, B1329, B1335, B1340, B1346, B1349, B1352, B1356, B1361, B1367;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1255: goto B1255;
      1265: goto B1265;
      1271: goto B1271;
      1274: goto B1274;
      1281: goto B1281;
      1290: goto B1290;
      1298: goto B1298;
      1306: goto B1306;
      1313: goto B1313;
      1315: goto B1315;
      1321: goto B1321;
      1327: goto B1327;
      1329: goto B1329;
      1335: goto B1335;
      1340: goto B1340;
      1346: goto B1346;
      1349: goto B1349;
      1352: goto B1352;
      1356: goto B1356;
      1361: goto B1361;
      1367: goto B1367;
    else D.Trap('invalid continuation') end;
  B1255:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord((Cardinal(16)<32) and Odd(Cardinal(v3) shr (16 and 31)));
    if v4=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1271); goto B1271 end;
  B1271:
    D.Trap('TRAP 72');
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1281;
    D.Invoke(D.Target(6),33);
    Exit;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1290;
    D.Invoke(D.Target(6),33);
    Exit;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 16);
    begin D.Step(1367); goto B1367 end;
  B1298:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1313;
    D.Invoke(D.Target(6),33);
    Exit;
  B1313:
    begin D.Step(1349); goto B1349 end;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(1329); goto B1329 end else begin D.Step(1321); goto B1321 end;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1327;
    D.Invoke(D.Target(6),20);
    Exit;
  B1327:
    begin D.Step(1349); goto B1349 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1349); goto B1349 end;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1346); goto B1346 end;
  B1346:
    D.Trap('TRAP 72');
    Exit;
  B1349:
    PC := 1352;
    D.Invoke(D.Target(6),23);
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1356;
    D.Invoke(D.Target(6),10);
    Exit;
  B1356:
    D.ResultWord(240);
    PC := 1361;
    D.Invoke(D.Target(6),3);
    Exit;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1367;
    D.Invoke(D.Target(6),10);
    Exit;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B1371, B1388, B1391, B1398, B1407, B1415, B1418, B1422, B1424, B1430, B1434, B1436, B1443, B1445, B1449, B1451, B1452, B1457, B1461, B1468, B1474;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1371: goto B1371;
      1388: goto B1388;
      1391: goto B1391;
      1398: goto B1398;
      1407: goto B1407;
      1415: goto B1415;
      1418: goto B1418;
      1422: goto B1422;
      1424: goto B1424;
      1430: goto B1430;
      1434: goto B1434;
      1436: goto B1436;
      1443: goto B1443;
      1445: goto B1445;
      1449: goto B1449;
      1451: goto B1451;
      1452: goto B1452;
      1457: goto B1457;
      1461: goto B1461;
      1468: goto B1468;
      1474: goto B1474;
    else D.Trap('invalid continuation') end;
  B1371:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (5));
    v7 := Ord((v6>=0) and (v6<=4));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 1407;
    D.Invoke(D.Target(6),33);
    Exit;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 16);
    begin D.Step(1461); goto B1461 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1418;
    D.Enter(91,D.Frame^);
    Exit;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1422;
    D.Invoke(D.Target(6),10);
    Exit;
  B1422:
    begin D.Step(1461); goto B1461 end;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1430;
    D.Invoke(D.Target(6),20);
    Exit;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1434;
    D.Invoke(D.Target(6),10);
    Exit;
  B1434:
    begin D.Step(1461); goto B1461 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 1443;
    D.Invoke(D.Target(6),10);
    Exit;
  B1443:
    begin D.Step(1461); goto B1461 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1449;
    D.Invoke(D.Target(6),10);
    Exit;
  B1449:
    begin D.Step(1461); goto B1461 end;
  B1451:
    v1 := D.Argument();
    begin D.Step(1452); goto B1452 end;
  B1452:
    D.ResultWord(27);
    PC := 1457;
    D.Invoke(D.Target(5),4);
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B1480, B1487, B1490, B1491, B1497, B1503, B1504, B1510, B1515, B1516, B1522, B1523, B1527, B1532, B1535;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1480: goto B1480;
      1487: goto B1487;
      1490: goto B1490;
      1491: goto B1491;
      1497: goto B1497;
      1503: goto B1503;
      1504: goto B1504;
      1510: goto B1510;
      1515: goto B1515;
      1516: goto B1516;
      1522: goto B1522;
      1523: goto B1523;
      1527: goto B1527;
      1532: goto B1532;
      1535: goto B1535;
    else D.Trap('invalid continuation') end;
  B1480:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1487); goto B1487 end;
  B1487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1490;
    D.Enter(91,D.Frame^);
    Exit;
  B1490:
    D.ReturnFrame();
    Exit;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1503;
    D.Invoke(D.Target(6),20);
    Exit;
  B1503:
    D.ReturnFrame();
    Exit;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1515;
    D.Invoke(D.Target(6),12);
    Exit;
  B1515:
    D.ReturnFrame();
    Exit;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1522); goto B1522 end;
  B1522:
    D.ReturnFrame();
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1527); goto B1527 end;
  B1527:
    D.ResultWord(27);
    PC := 1532;
    D.Invoke(D.Target(5),4);
    Exit;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1535); goto B1535 end;
  B1535:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1536, B1550, B1553, B1554, B1555, B1563, B1566, B1567, B1572, B1574, B1579, B1581, B1586, B1588, B1593, B1596, B1600, B1605, B1608, B1612, B1617, B1619, B1626, B1631, B1633, B1638, B1643, B1646, B1650, B1658, B1663, B1667, B1673, B1677, B1679, B1684, B1688, B1693, B1699, B1704, B1707, B1711, B1716, B1718, B1722, B1726, B1727, B1732, B1735;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1536: goto B1536;
      1550: goto B1550;
      1553: goto B1553;
      1554: goto B1554;
      1555: goto B1555;
      1563: goto B1563;
      1566: goto B1566;
      1567: goto B1567;
      1572: goto B1572;
      1574: goto B1574;
      1579: goto B1579;
      1581: goto B1581;
      1586: goto B1586;
      1588: goto B1588;
      1593: goto B1593;
      1596: goto B1596;
      1600: goto B1600;
      1605: goto B1605;
      1608: goto B1608;
      1612: goto B1612;
      1617: goto B1617;
      1619: goto B1619;
      1626: goto B1626;
      1631: goto B1631;
      1633: goto B1633;
      1638: goto B1638;
      1643: goto B1643;
      1646: goto B1646;
      1650: goto B1650;
      1658: goto B1658;
      1663: goto B1663;
      1667: goto B1667;
      1673: goto B1673;
      1677: goto B1677;
      1679: goto B1679;
      1684: goto B1684;
      1688: goto B1688;
      1693: goto B1693;
      1699: goto B1699;
      1704: goto B1704;
      1707: goto B1707;
      1711: goto B1711;
      1716: goto B1716;
      1718: goto B1718;
      1722: goto B1722;
      1726: goto B1726;
      1727: goto B1727;
      1732: goto B1732;
      1735: goto B1735;
    else D.Trap('invalid continuation') end;
  B1536:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1553:
    D.ReturnFrame();
    Exit;
  B1554:
    D.ReturnFrame();
    Exit;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(1735); goto B1735 end else begin D.Step(1563); goto B1563 end;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1566;
    D.Enter(91,D.Frame^);
    Exit;
  B1566:
    D.ReturnFrame();
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1572;
    D.Invoke(D.Target(1),23);
    Exit;
  B1572:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1579;
    D.Invoke(D.Target(1),26);
    Exit;
  B1579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1588); goto B1588 end else begin D.Step(1581); goto B1581 end;
  B1581:
    D.ResultWord(64);
    PC := 1586;
    D.Invoke(D.Target(6),3);
    Exit;
  B1586:
    begin D.Step(1593); goto B1593 end;
  B1588:
    D.ResultWord(65);
    PC := 1593;
    D.Invoke(D.Target(6),3);
    Exit;
  B1593:
    PC := 1596;
    D.Invoke(D.Target(6),6);
    Exit;
  B1596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1605;
    D.Invoke(D.Target(1),28);
    Exit;
  B1605:
    PC := 1608;
    D.Invoke(D.Target(6),20);
    Exit;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1617;
    D.Invoke(D.Target(1),23);
    Exit;
  B1617:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1619); goto B1619 end;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 255);
    if v3=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1631;
    D.Invoke(D.Target(6),10);
    Exit;
  B1631:
    begin D.Step(1646); goto B1646 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1638;
    D.Invoke(D.Target(6),9);
    Exit;
  B1638:
    D.ResultWord(65);
    PC := 1643;
    D.Invoke(D.Target(6),3);
    Exit;
  B1643:
    PC := 1646;
    D.Invoke(D.Target(6),6);
    Exit;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(1735); goto B1735 end else begin D.Step(1658); goto B1658 end;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1663;
    D.Invoke(D.Target(6),12);
    Exit;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1677); goto B1677 end end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    begin D.Step(1677); goto B1677 end;
  B1677:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1679); goto B1679 end;
  B1679:
    D.ResultWord(30);
    PC := 1684;
    D.Invoke(D.Target(5),4);
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1688:
    D.ResultWord(235);
    PC := 1693;
    D.Invoke(D.Target(6),3);
    Exit;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 1699;
    D.Invoke(D.Target(6),2);
    Exit;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1704;
    D.Invoke(D.Target(6),2);
    Exit;
  B1704:
    PC := 1707;
    D.Invoke(D.Target(6),5);
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1716;
    D.Invoke(D.Target(1),23);
    Exit;
  B1716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1735); goto B1735 end else begin D.Step(1718); goto B1718 end;
  B1718:
    D.ResultWord(0);
    PC := 1722;
    D.Invoke(D.Target(6),10);
    Exit;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1726:
    v1 := D.Argument();
    begin D.Step(1727); goto B1727 end;
  B1727:
    D.ResultWord(30);
    PC := 1732;
    D.Invoke(D.Target(5),4);
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1735); goto B1735 end;
  B1735:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B1736, B1745, B1748, B1757;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1736: goto B1736;
      1745: goto B1745;
      1748: goto B1748;
      1757: goto B1757;
    else D.Trap('invalid continuation') end;
  B1736:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 16);
    if v5=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1745); goto B1745 end;
  B1745:
    D.Trap('TRAP 72');
    Exit;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1757;
    D.Invoke(D.Target(6),33);
    Exit;
  B1757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B1758, B1767, B1768, B1782, B1785, B1794, B1802, B1806, B1807, B1814, B1824, B1827, B1831, B1849, B1850, B1855;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1758: goto B1758;
      1767: goto B1767;
      1768: goto B1768;
      1782: goto B1782;
      1785: goto B1785;
      1794: goto B1794;
      1802: goto B1802;
      1806: goto B1806;
      1807: goto B1807;
      1814: goto B1814;
      1824: goto B1824;
      1827: goto B1827;
      1831: goto B1831;
      1849: goto B1849;
      1850: goto B1850;
      1855: goto B1855;
    else D.Trap('invalid continuation') end;
  B1758:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1768); goto B1768 end else begin D.Step(1767); goto B1767 end;
  B1767:
    D.ReturnFrame();
    Exit;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and not (3);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 16);
    if v7=0 then begin D.Step(1794); goto B1794 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1785;
    D.Enter(96,D.Frame^);
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1806;
    D.Enter(94,D.Frame^);
    Exit;
  B1806:
    D.ReturnFrame();
    Exit;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1814); goto B1814 end;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1824;
    D.Invoke(D.Target(1),27);
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 1849;
    D.Invoke(D.Target(6),9);
    Exit;
  B1849:
    D.ReturnFrame();
    Exit;
  B1850:
    D.ResultWord(28);
    PC := 1855;
    D.Invoke(D.Target(5),4);
    Exit;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B1859, B1871, B1880, B1884, B1891, B1892, B1897, B1899, B1900, B1908, B1917, B1921, B1928, B1933, B1942, B1943, B1950, B1951, B1956, B1963, B1968, B1969, B1973, B1980;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1859: goto B1859;
      1871: goto B1871;
      1880: goto B1880;
      1884: goto B1884;
      1891: goto B1891;
      1892: goto B1892;
      1897: goto B1897;
      1899: goto B1899;
      1900: goto B1900;
      1908: goto B1908;
      1917: goto B1917;
      1921: goto B1921;
      1928: goto B1928;
      1933: goto B1933;
      1942: goto B1942;
      1943: goto B1943;
      1950: goto B1950;
      1951: goto B1951;
      1956: goto B1956;
      1963: goto B1963;
      1968: goto B1968;
      1969: goto B1969;
      1973: goto B1973;
      1980: goto B1980;
    else D.Trap('invalid continuation') end;
  B1859:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(3072) shr (v4 and 31)));
    if v5=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := v1 and (8448);
    if v2=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1880); goto B1880 end;
  B1880:
    D.ResultWord(2147483520);
    PC := 1884;
    D.Invoke(D.Target(6),9);
    Exit;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1891;
    D.Invoke(D.Target(6),34);
    Exit;
  B1891:
    D.ReturnFrame();
    Exit;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1897;
    D.Invoke(D.Target(1),23);
    Exit;
  B1897:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1899); goto B1899 end;
  B1899:
    D.ReturnFrame();
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := v1 and (8448);
    if v2=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1917); goto B1917 end;
  B1917:
    D.ResultWord(2147483520);
    PC := 1921;
    D.Invoke(D.Target(6),9);
    Exit;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1928;
    D.Invoke(D.Target(6),34);
    Exit;
  B1928:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1933;
    D.Invoke(D.Target(6),9);
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1942;
    D.Invoke(D.Target(6),34);
    Exit;
  B1942:
    D.ReturnFrame();
    Exit;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1950); goto B1950 end;
  B1950:
    D.ReturnFrame();
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1956;
    D.Invoke(D.Target(1),28);
    Exit;
  B1956:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1969); goto B1969 end else begin D.Step(1963); goto B1963 end;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1968;
    D.Enter(89,D.Frame^);
    Exit;
  B1968:
    D.ReturnFrame();
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1973;
    D.Invoke(D.Target(6),29);
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1980;
    D.Invoke(D.Target(6),34);
    Exit;
  B1980:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B1985, B2000, B2014, B2021, B2025, B2026, B2035, B2039;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1985: goto B1985;
      2000: goto B2000;
      2014: goto B2014;
      2021: goto B2021;
      2025: goto B2025;
      2026: goto B2026;
      2035: goto B2035;
      2039: goto B2039;
    else D.Trap('invalid continuation') end;
  B1985:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 16);
    if v5=0 then begin D.Step(2026); goto B2026 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v9);
    PC := 2014;
    D.Invoke(D.Target(1),26);
    Exit;
  B2014:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 2021;
    D.Invoke(D.Target(1),28);
    Exit;
  B2021:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2025;
    D.Invoke(D.Target(6),38);
    Exit;
  B2025:
    D.ReturnFrame();
    Exit;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 2035;
    D.Invoke(D.Target(1),28);
    Exit;
  B2035:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2039;
    D.Invoke(D.Target(6),39);
    Exit;
  B2039:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B2040, B2051, B2057, B2061, B2063, B2068, B2069, B2077, B2080, B2084, B2088, B2093, B2096, B2099, B2100, B2104, B2109, B2112;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2040: goto B2040;
      2051: goto B2051;
      2057: goto B2057;
      2061: goto B2061;
      2063: goto B2063;
      2068: goto B2068;
      2069: goto B2069;
      2077: goto B2077;
      2080: goto B2080;
      2084: goto B2084;
      2088: goto B2088;
      2093: goto B2093;
      2096: goto B2096;
      2099: goto B2099;
      2100: goto B2100;
      2104: goto B2104;
      2109: goto B2109;
      2112: goto B2112;
    else D.Trap('invalid continuation') end;
  B2040:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(2069); goto B2069 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2061); goto B2061 end end else begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2063); goto B2063 end;
  B2063:
    D.ResultWord(44);
    PC := 2068;
    D.Invoke(D.Target(5),4);
    Exit;
  B2068:
    D.ReturnFrame();
    Exit;
  B2069:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2080); goto B2080 end;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2084;
    D.Invoke(D.Target(6),9);
    Exit;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2088;
    D.Invoke(D.Target(6),9);
    Exit;
  B2088:
    D.ResultWord(198);
    PC := 2093;
    D.Invoke(D.Target(6),3);
    Exit;
  B2093:
    PC := 2096;
    D.Invoke(D.Target(6),6);
    Exit;
  B2096:
    PC := 2099;
    D.Invoke(D.Target(6),6);
    Exit;
  B2099:
    D.ReturnFrame();
    Exit;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2104;
    D.Invoke(D.Target(6),9);
    Exit;
  B2104:
    D.ResultWord(199);
    PC := 2109;
    D.Invoke(D.Target(6),3);
    Exit;
  B2109:
    PC := 2112;
    D.Invoke(D.Target(6),6);
    Exit;
  B2112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B2113, B2125, B2133, B2138;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2113: goto B2113;
      2125: goto B2125;
      2133: goto B2133;
      2138: goto B2138;
    else D.Trap('invalid continuation') end;
  B2113:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(768) shr (v4 and 31)));
    if v5=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2133;
    D.Invoke(D.Target(1),27);
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2138;
    D.Enter(100,D.Frame^);
    Exit;
  B2138:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2139, B2157, B2162, B2166, B2175, B2178, B2179, B2187, B2190, B2192, B2197, B2200, B2202, B2207, B2208, B2213, B2217, B2224, B2231, B2235, B2246, B2256, B2267, B2269, B2275, B2276;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2139: goto B2139;
      2157: goto B2157;
      2162: goto B2162;
      2166: goto B2166;
      2175: goto B2175;
      2178: goto B2178;
      2179: goto B2179;
      2187: goto B2187;
      2190: goto B2190;
      2192: goto B2192;
      2197: goto B2197;
      2200: goto B2200;
      2202: goto B2202;
      2207: goto B2207;
      2208: goto B2208;
      2213: goto B2213;
      2217: goto B2217;
      2224: goto B2224;
      2231: goto B2231;
      2235: goto B2235;
      2246: goto B2246;
      2256: goto B2256;
      2267: goto B2267;
      2269: goto B2269;
      2275: goto B2275;
      2276: goto B2276;
    else D.Trap('invalid continuation') end;
  B2139:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+38;
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 <> 17);
    if v7=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2157); goto B2157 end;
  B2157:
    D.ResultWord(32);
    PC := 2162;
    D.Invoke(D.Target(5),4);
    Exit;
  B2162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2166:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2207); goto B2207 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2178:
    D.ReturnFrame();
    Exit;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2190;
    D.Enter(91,D.Frame^);
    Exit;
  B2190:
    begin D.Step(2217); goto B2217 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2197;
    D.Invoke(D.Target(1),28);
    Exit;
  B2197:
    PC := 2200;
    D.Invoke(D.Target(6),20);
    Exit;
  B2200:
    begin D.Step(2217); goto B2217 end;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2217); goto B2217 end;
  B2207:
    v1 := D.Argument();
    begin D.Step(2208); goto B2208 end;
  B2208:
    D.ResultWord(27);
    PC := 2213;
    D.Invoke(D.Target(5),4);
    Exit;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2224;
    D.Invoke(D.Target(1),14);
    Exit;
  B2224:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((Cardinal(16)<32) and Odd(Cardinal(v5) shr (16 and 31)));
    if v6=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2246); goto B2246 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 <= 255);
    if v6=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2256); goto B2256 end;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v6);
    PC := 2267;
    D.Invoke(D.Target(1),23);
    Exit;
  B2267:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2275); goto B2275 end else begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 16);
    begin D.Step(2275); goto B2275 end;
  B2275:
    D.ReturnFrame();
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v2)+4)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2286, B2305, B2314, B2319, B2324, B2333, B2338, B2341, B2348, B2351, B2352, B2355, B2357, B2362, B2365, B2367, B2372, B2374, B2378, B2380, B2381, B2386, B2390, B2397, B2400, B2414, B2419;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2286: goto B2286;
      2305: goto B2305;
      2314: goto B2314;
      2319: goto B2319;
      2324: goto B2324;
      2333: goto B2333;
      2338: goto B2338;
      2341: goto B2341;
      2348: goto B2348;
      2351: goto B2351;
      2352: goto B2352;
      2355: goto B2355;
      2357: goto B2357;
      2362: goto B2362;
      2365: goto B2365;
      2367: goto B2367;
      2372: goto B2372;
      2374: goto B2374;
      2378: goto B2378;
      2380: goto B2380;
      2381: goto B2381;
      2386: goto B2386;
      2390: goto B2390;
      2397: goto B2397;
      2400: goto B2400;
      2414: goto B2414;
      2419: goto B2419;
    else D.Trap('invalid continuation') end;
  B2286:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+48;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 18);
    if v6=0 then begin D.Step(2324); goto B2324 end else begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(20)<32) and Odd(Cardinal(v1) shr (20 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2319); goto B2319 end else begin D.Step(2314); goto B2314 end;
  B2314:
    D.ResultWord(57);
    PC := 2319;
    D.Invoke(D.Target(5),4);
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B2324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1216) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2341); goto B2341 end else begin D.Step(2333); goto B2333 end;
  B2333:
    D.ResultWord(21);
    PC := 2338;
    D.Invoke(D.Target(5),4);
    Exit;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2341); goto B2341 end;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=9));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2351:
    D.ReturnFrame();
    Exit;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2355;
    D.Enter(91,D.Frame^);
    Exit;
  B2355:
    begin D.Step(2390); goto B2390 end;
  B2357:
    D.ResultWord(65);
    PC := 2362;
    D.Invoke(D.Target(6),3);
    Exit;
  B2362:
    PC := 2365;
    D.Invoke(D.Target(6),6);
    Exit;
  B2365:
    begin D.Step(2390); goto B2390 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2372;
    D.Invoke(D.Target(6),10);
    Exit;
  B2372:
    begin D.Step(2390); goto B2390 end;
  B2374:
    D.ResultWord(0);
    PC := 2378;
    D.Invoke(D.Target(6),10);
    Exit;
  B2378:
    begin D.Step(2390); goto B2390 end;
  B2380:
    v1 := D.Argument();
    begin D.Step(2381); goto B2381 end;
  B2381:
    D.ResultWord(27);
    PC := 2386;
    D.Invoke(D.Target(5),4);
    Exit;
  B2386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2390:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    if v2=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2397); goto B2397 end;
  B2397:
    PC := 2400;
    D.Invoke(D.Target(6),21);
    Exit;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 10);
    if v7=0 then begin D.Step(2419); goto B2419 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2425, B2444, B2449, B2453, B2469, B2472, B2479, B2484, B2489, B2492, B2497, B2501, B2506, B2511, B2514, B2516, B2517, B2518, B2523, B2526, B2530, B2531, B2539, B2545, B2550, B2552, B2560, B2567, B2571, B2578, B2581, B2585, B2590, B2596, B2600, B2604, B2611, B2614, B2615, B2622, B2625;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2425: goto B2425;
      2444: goto B2444;
      2449: goto B2449;
      2453: goto B2453;
      2469: goto B2469;
      2472: goto B2472;
      2479: goto B2479;
      2484: goto B2484;
      2489: goto B2489;
      2492: goto B2492;
      2497: goto B2497;
      2501: goto B2501;
      2506: goto B2506;
      2511: goto B2511;
      2514: goto B2514;
      2516: goto B2516;
      2517: goto B2517;
      2518: goto B2518;
      2523: goto B2523;
      2526: goto B2526;
      2530: goto B2530;
      2531: goto B2531;
      2539: goto B2539;
      2545: goto B2545;
      2550: goto B2550;
      2552: goto B2552;
      2560: goto B2560;
      2567: goto B2567;
      2571: goto B2571;
      2578: goto B2578;
      2581: goto B2581;
      2585: goto B2585;
      2590: goto B2590;
      2596: goto B2596;
      2600: goto B2600;
      2604: goto B2604;
      2611: goto B2611;
      2614: goto B2614;
      2615: goto B2615;
      2622: goto B2622;
      2625: goto B2625;
    else D.Trap('invalid continuation') end;
  B2425:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(360449) shr (v5 and 31)));
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2444); goto B2444 end;
  B2444:
    D.ResultWord(21);
    PC := 2449;
    D.Invoke(D.Target(5),4);
    Exit;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := Ord((v7>=0) and (v7<=7));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2517); goto B2517 end else begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2479;
    D.Invoke(D.Target(6),33);
    Exit;
  B2479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(2526); goto B2526 end;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2489;
    D.Invoke(D.Target(1),28);
    Exit;
  B2489:
    PC := 2492;
    D.Invoke(D.Target(6),20);
    Exit;
  B2492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(2526); goto B2526 end;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2526); goto B2526 end else begin D.Step(2501); goto B2501 end;
  B2501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2506;
    D.Invoke(D.Target(6),12);
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(2526); goto B2526 end;
  B2511:
    D.Trap('TRAP 72');
    Exit;
  B2514:
    begin D.Step(2526); goto B2526 end;
  B2516:
    D.ReturnFrame();
    Exit;
  B2517:
    v1 := D.Argument();
    begin D.Step(2518); goto B2518 end;
  B2518:
    D.ResultWord(27);
    PC := 2523;
    D.Invoke(D.Target(5),4);
    Exit;
  B2523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2526); goto B2526 end;
  B2526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2530); goto B2530 end;
  B2530:
    D.ReturnFrame();
    Exit;
  B2531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2550); goto B2550 end else begin D.Step(2545); goto B2545 end;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2552); goto B2552 end;
  B2550:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2552); goto B2552 end;
  B2552:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(2600); goto B2600 end else begin D.Step(2560); goto B2560 end;
  B2560:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2567); goto B2567 end;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2571;
    D.Invoke(D.Target(6),12);
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 17);
    D.ReturnFrame();
    Exit;
  B2578:
    PC := 2581;
    D.Invoke(D.Target(6),23);
    Exit;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2585;
    D.Invoke(D.Target(6),10);
    Exit;
  B2585:
    D.ResultWord(240);
    PC := 2590;
    D.Invoke(D.Target(6),3);
    Exit;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2596;
    D.Invoke(D.Target(6),10);
    Exit;
  B2596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    D.ReturnFrame();
    Exit;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2604;
    D.Invoke(D.Target(6),10);
    Exit;
  B2604:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    if v2=0 then begin D.Step(2625); goto B2625 end else begin D.Step(2611); goto B2611 end;
  B2611:
    PC := 2614;
    D.Invoke(D.Target(6),21);
    Exit;
  B2614:
    D.ReturnFrame();
    Exit;
  B2615:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    if v2=0 then begin D.Step(2625); goto B2625 end else begin D.Step(2622); goto B2622 end;
  B2622:
    PC := 2625;
    D.Invoke(D.Target(6),21);
    Exit;
  B2625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B2626, B2635, B2640, B2644, B2647, B2657, B2666, B2667, B2671, B2673, B2683, B2687, B2697, B2699, B2705;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2626: goto B2626;
      2635: goto B2635;
      2640: goto B2640;
      2644: goto B2644;
      2647: goto B2647;
      2657: goto B2657;
      2666: goto B2666;
      2667: goto B2667;
      2671: goto B2671;
      2673: goto B2673;
      2683: goto B2683;
      2687: goto B2687;
      2697: goto B2697;
      2699: goto B2699;
      2705: goto B2705;
    else D.Trap('invalid continuation') end;
  B2626:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=0 then begin D.Step(2640); goto B2640 end else begin D.Step(2635); goto B2635 end;
  B2635:
    D.ResultWord(16);
    PC := 2640;
    D.Invoke(D.Target(5),4);
    Exit;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2644;
    D.Invoke(D.Target(1),23);
    Exit;
  B2644:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2667); goto B2667 end else begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 2657;
    D.Invoke(D.Target(1),28);
    Exit;
  B2657:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    v5 := D.Argument();
    Inc(D.Words[D.Check(v5)],v4);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    PC := 2666;
    D.Invoke(D.Target(6),18);
    Exit;
  B2666:
    D.ReturnFrame();
    Exit;
  B2667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2671;
    D.Invoke(D.Target(1),26);
    Exit;
  B2671:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2673); goto B2673 end;
  B2673:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2683;
    D.Invoke(D.Target(6),46);
    Exit;
  B2683:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(2699); goto B2699 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2697;
    D.Invoke(D.Target(6),45);
    Exit;
  B2697:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2705;
    D.Invoke(D.Target(6),9);
    Exit;
  B2705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B2706, B2720, B2722, B2726, B2730, B2739;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2706: goto B2706;
      2720: goto B2720;
      2722: goto B2722;
      2726: goto B2726;
      2730: goto B2730;
      2739: goto B2739;
    else D.Trap('invalid continuation') end;
  B2706:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.ResultWord(v5);
    PC := 2720;
    D.Invoke(D.Target(1),26);
    Exit;
  B2720:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2722); goto B2722 end;
  B2722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2726;
    D.Invoke(D.Target(6),9);
    Exit;
  B2726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    D.ReturnFrame();
    Exit;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2739;
    D.Invoke(D.Target(1),28);
    Exit;
  B2739:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+4)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B2744, B2760, B2769, B2776, B2783, B2788, B2790, B2795, B2802, B2809, B2812, B2815, B2825, B2826, B2833, B2836, B2846, B2847, B2850, B2855, B2859, B2867, B2871, B2876, B2879;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2744: goto B2744;
      2760: goto B2760;
      2769: goto B2769;
      2776: goto B2776;
      2783: goto B2783;
      2788: goto B2788;
      2790: goto B2790;
      2795: goto B2795;
      2802: goto B2802;
      2809: goto B2809;
      2812: goto B2812;
      2815: goto B2815;
      2825: goto B2825;
      2826: goto B2826;
      2833: goto B2833;
      2836: goto B2836;
      2846: goto B2846;
      2847: goto B2847;
      2850: goto B2850;
      2855: goto B2855;
      2859: goto B2859;
      2867: goto B2867;
      2871: goto B2871;
      2876: goto B2876;
      2879: goto B2879;
    else D.Trap('invalid continuation') end;
  B2744:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2760;
    D.Invoke(D.Target(1),46);
    Exit;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+4);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2769;
    D.Invoke(D.Target(1),27);
    Exit;
  B2769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(2795); goto B2795 end else begin D.Step(2776); goto B2776 end;
  B2776:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2788); goto B2788 end end else begin D.Step(2783); goto B2783 end;
  B2783:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(2788); goto B2788 end;
  B2788:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2795); goto B2795 end else begin D.Step(2790); goto B2790 end;
  B2790:
    D.ResultWord(44);
    PC := 2795;
    D.Invoke(D.Target(5),4);
    Exit;
  B2795:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2809); goto B2809 end;
  B2809:
    PC := 2812;
    D.Invoke(D.Target(6),8);
    Exit;
  B2812:
    PC := 2815;
    D.Invoke(D.Target(6),8);
    Exit;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 2825;
    D.Enter(102,v8);
    Exit;
  B2825:
    D.ReturnFrame();
    Exit;
  B2826:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(2847); goto B2847 end else begin D.Step(2833); goto B2833 end;
  B2833:
    PC := 2836;
    D.Invoke(D.Target(6),8);
    Exit;
  B2836:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 2846;
    D.Enter(103,v8);
    Exit;
  B2846:
    D.ReturnFrame();
    Exit;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2859); goto B2859 end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2855;
    D.Invoke(D.Target(6),12);
    Exit;
  B2855:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(2879); goto B2879 end else begin D.Step(2867); goto B2867 end;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2871;
    D.Invoke(D.Target(6),9);
    Exit;
  B2871:
    D.ResultWord(199);
    PC := 2876;
    D.Invoke(D.Target(6),3);
    Exit;
  B2876:
    PC := 2879;
    D.Invoke(D.Target(6),6);
    Exit;
  B2879:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B2884, B2892, B2896, B2901, B2904, B2915, B2928, B2933, B2936, B2947, B2954, B2957, B2962, B2965, B2969;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2884: goto B2884;
      2892: goto B2892;
      2896: goto B2896;
      2901: goto B2901;
      2904: goto B2904;
      2915: goto B2915;
      2928: goto B2928;
      2933: goto B2933;
      2936: goto B2936;
      2947: goto B2947;
      2954: goto B2954;
      2957: goto B2957;
      2962: goto B2962;
      2965: goto B2965;
      2969: goto B2969;
    else D.Trap('invalid continuation') end;
  B2884:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(2904); goto B2904 end else begin D.Step(2892); goto B2892 end;
  B2892:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2896;
    D.Enter(96,D.Frame^);
    Exit;
  B2896:
    D.ResultWord(199);
    PC := 2901;
    D.Invoke(D.Target(6),3);
    Exit;
  B2901:
    PC := 2904;
    D.Invoke(D.Target(6),6);
    Exit;
  B2904:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((Cardinal(1)<32) and Odd(Cardinal(v5) shr (1 and 31)));
    if v6=0 then begin D.Step(2969); goto B2969 end else begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord((Cardinal(0)<32) and Odd(Cardinal(v7) shr (0 and 31)));
    if v8=0 then begin D.Step(2947); goto B2947 end else begin D.Step(2928); goto B2928 end;
  B2928:
    D.ResultWord(65);
    PC := 2933;
    D.Invoke(D.Target(6),3);
    Exit;
  B2933:
    PC := 2936;
    D.Invoke(D.Target(6),6);
    Exit;
  B2936:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] and not (1 shl 0);
    D.ReturnFrame();
    Exit;
  B2947:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 2954;
    D.Invoke(D.Target(1),23);
    Exit;
  B2954:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2969); goto B2969 end else begin D.Step(2957); goto B2957 end;
  B2957:
    D.ResultWord(65);
    PC := 2962;
    D.Invoke(D.Target(6),3);
    Exit;
  B2962:
    PC := 2965;
    D.Invoke(D.Target(6),6);
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+0)] := 8;
    begin D.Step(2969); goto B2969 end;
  B2969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B2970, B2977, B2982, B2987, B2990, B2992, B3000, B3015, B3026, B3031, B3034, B3036, B3044, B3049, B3056;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2970: goto B2970;
      2977: goto B2977;
      2982: goto B2982;
      2987: goto B2987;
      2990: goto B2990;
      2992: goto B2992;
      3000: goto B3000;
      3015: goto B3015;
      3026: goto B3026;
      3031: goto B3031;
      3034: goto B3034;
      3036: goto B3036;
      3044: goto B3044;
      3049: goto B3049;
      3056: goto B3056;
    else D.Trap('invalid continuation') end;
  B2970:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(2992); goto B2992 end else begin D.Step(2977); goto B2977 end;
  B2977:
    D.ResultWord(240);
    PC := 2982;
    D.Invoke(D.Target(6),3);
    Exit;
  B2982:
    D.ResultWord(199);
    PC := 2987;
    D.Invoke(D.Target(6),3);
    Exit;
  B2987:
    PC := 2990;
    D.Invoke(D.Target(6),6);
    Exit;
  B2990:
    begin D.Step(3056); goto B3056 end;
  B2992:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord((Cardinal(16)<32) and Odd(Cardinal(v3) shr (16 and 31)));
    if v4=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 16);
    v5 := D.ExternalWord(D.Target(5),3);
    v6 := Ord((Cardinal(19)<32) and Odd(Cardinal(v5) shr (19 and 31)));
    if v6=0 then begin D.Step(3056); goto B3056 end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 3026;
    D.Invoke(D.Target(6),33);
    Exit;
  B3026:
    D.ResultWord(199);
    PC := 3031;
    D.Invoke(D.Target(6),3);
    Exit;
  B3031:
    PC := 3034;
    D.Invoke(D.Target(6),6);
    Exit;
  B3034:
    begin D.Step(3056); goto B3056 end;
  B3036:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord((Cardinal(17)<32) and Odd(Cardinal(v3) shr (17 and 31)));
    if v4=0 then begin D.Step(3056); goto B3056 end else begin D.Step(3044); goto B3044 end;
  B3044:
    D.ResultWord(239);
    PC := 3049;
    D.Invoke(D.Target(6),3);
    Exit;
  B3049:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 17);
    begin D.Step(3056); goto B3056 end;
  B3056:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3061, B3070, B3076, B3077, B3084, B3086, B3088, B3096, B3104, B3106, B3108, B3116, B3124, B3126, B3128, B3133, B3136, B3147;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3061: goto B3061;
      3070: goto B3070;
      3076: goto B3076;
      3077: goto B3077;
      3084: goto B3084;
      3086: goto B3086;
      3088: goto B3088;
      3096: goto B3096;
      3104: goto B3104;
      3106: goto B3106;
      3108: goto B3108;
      3116: goto B3116;
      3124: goto B3124;
      3126: goto B3126;
      3128: goto B3128;
      3133: goto B3133;
      3136: goto B3136;
      3147: goto B3147;
    else D.Trap('invalid continuation') end;
  B3061:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3077); goto B3077 end else begin D.Step(3070); goto B3070 end;
  B3070:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3076;
    D.Invoke(D.Target(4),8);
    Exit;
  B3076:
    D.ReturnFrame();
    Exit;
  B3077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(3088); goto B3088 end else begin D.Step(3084); goto B3084 end;
  B3084:
    PC := 3086;
    D.Enter(104,D.Frame^);
    Exit;
  B3086:
    begin D.Step(3136); goto B3136 end;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3096); goto B3096 end;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3104;
    D.Invoke(D.Target(1),46);
    Exit;
  B3104:
    PC := 3106;
    D.Enter(105,D.Frame^);
    Exit;
  B3106:
    begin D.Step(3136); goto B3136 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(3128); goto B3128 end else begin D.Step(3116); goto B3116 end;
  B3116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3124;
    D.Invoke(D.Target(1),46);
    Exit;
  B3124:
    PC := 3126;
    D.Enter(106,D.Frame^);
    Exit;
  B3126:
    begin D.Step(3136); goto B3136 end;
  B3128:
    D.ResultWord(21);
    PC := 3133;
    D.Invoke(D.Target(5),4);
    Exit;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 3147;
    D.Invoke(D.Target(4),8);
    Exit;
  B3147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3148, B3156, B3160, B3165, B3168, B3169, B3177, B3186, B3191, B3197, B3205, B3208, B3210, B3216, B3223, B3228, B3233, B3236, B3243, B3250, B3252, B3259, B3264, B3270, B3278, B3284, B3289, B3291, B3298, B3303, B3308, B3313, B3318, B3321, B3329, B3332, B3334, B3337, B3339, B3345, B3352, B3357, B3360, B3366, B3371;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3148: goto B3148;
      3156: goto B3156;
      3160: goto B3160;
      3165: goto B3165;
      3168: goto B3168;
      3169: goto B3169;
      3177: goto B3177;
      3186: goto B3186;
      3191: goto B3191;
      3197: goto B3197;
      3205: goto B3205;
      3208: goto B3208;
      3210: goto B3210;
      3216: goto B3216;
      3223: goto B3223;
      3228: goto B3228;
      3233: goto B3233;
      3236: goto B3236;
      3243: goto B3243;
      3250: goto B3250;
      3252: goto B3252;
      3259: goto B3259;
      3264: goto B3264;
      3270: goto B3270;
      3278: goto B3278;
      3284: goto B3284;
      3289: goto B3289;
      3291: goto B3291;
      3298: goto B3298;
      3303: goto B3303;
      3308: goto B3308;
      3313: goto B3313;
      3318: goto B3318;
      3321: goto B3321;
      3329: goto B3329;
      3332: goto B3332;
      3334: goto B3334;
      3337: goto B3337;
      3339: goto B3339;
      3345: goto B3345;
      3352: goto B3352;
      3357: goto B3357;
      3360: goto B3360;
      3366: goto B3366;
      3371: goto B3371;
    else D.Trap('invalid continuation') end;
  B3148:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(143) shr (v3 and 31)));
    if v4=0 then begin D.Step(3169); goto B3169 end else begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(3168); goto B3168 end else begin D.Step(3160); goto B3160 end;
  B3160:
    D.ResultWord(27);
    PC := 3165;
    D.Invoke(D.Target(5),4);
    Exit;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(3168); goto B3168 end;
  B3168:
    D.ReturnFrame();
    Exit;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(3191); goto B3191 end else begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3191); goto B3191 end else begin D.Step(3186); goto B3186 end;
  B3186:
    D.ResultWord(80);
    PC := 3191;
    D.Invoke(D.Target(5),4);
    Exit;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(3313); goto B3313 end else begin D.Step(3197); goto B3197 end;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3205); goto B3205 end;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3208;
    D.Enter(93,D.Frame^);
    Exit;
  B3208:
    begin D.Step(3360); goto B3360 end;
  B3210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3228); goto B3228 end else begin D.Step(3216); goto B3216 end;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3223;
    D.Invoke(D.Target(6),33);
    Exit;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(3360); goto B3360 end;
  B3228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3233;
    D.Invoke(D.Target(1),23);
    Exit;
  B3233:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3264); goto B3264 end else begin D.Step(3236); goto B3236 end;
  B3236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(3252); goto B3252 end else begin D.Step(3243); goto B3243 end;
  B3243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3250;
    D.Invoke(D.Target(6),35);
    Exit;
  B3250:
    begin D.Step(3259); goto B3259 end;
  B3252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3259;
    D.Invoke(D.Target(6),33);
    Exit;
  B3259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(3360); goto B3360 end;
  B3264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3289); goto B3289 end end else begin D.Step(3284); goto B3284 end;
  B3284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(3289); goto B3289 end;
  B3289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3303); goto B3303 end else begin D.Step(3291); goto B3291 end;
  B3291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3298;
    D.Invoke(D.Target(6),35);
    Exit;
  B3298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(3360); goto B3360 end;
  B3303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 3308;
    D.Invoke(D.Target(6),19);
    Exit;
  B3308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(3360); goto B3360 end;
  B3313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3318;
    D.Invoke(D.Target(1),23);
    Exit;
  B3318:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3339); goto B3339 end else begin D.Step(3321); goto B3321 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(3334); goto B3334 end else begin D.Step(3329); goto B3329 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3332;
    D.Enter(93,D.Frame^);
    Exit;
  B3332:
    begin D.Step(3360); goto B3360 end;
  B3334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3337;
    D.Enter(92,D.Frame^);
    Exit;
  B3337:
    begin D.Step(3360); goto B3360 end;
  B3339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3345); goto B3345 end;
  B3345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3352); goto B3352 end;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3357;
    D.Invoke(D.Target(6),12);
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    begin D.Step(3360); goto B3360 end;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3371); goto B3371 end else begin D.Step(3366); goto B3366 end;
  B3366:
    D.ResultWord(76);
    PC := 3371;
    D.Invoke(D.Target(5),4);
    Exit;
  B3371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B3372, B3386, B3389, B3390, B3394, B3395, B3402, B3403, B3408, B3409, B3414, B3416, B3421, B3423, B3428, B3431, B3434, B3437, B3438, B3439, B3444, B3447;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3372: goto B3372;
      3386: goto B3386;
      3389: goto B3389;
      3390: goto B3390;
      3394: goto B3394;
      3395: goto B3395;
      3402: goto B3402;
      3403: goto B3403;
      3408: goto B3408;
      3409: goto B3409;
      3414: goto B3414;
      3416: goto B3416;
      3421: goto B3421;
      3423: goto B3423;
      3428: goto B3428;
      3431: goto B3431;
      3434: goto B3434;
      3437: goto B3437;
      3438: goto B3438;
      3439: goto B3439;
      3444: goto B3444;
      3447: goto B3447;
    else D.Trap('invalid continuation') end;
  B3372:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+66;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((v4>=0) and (v4<=9));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3438); goto B3438 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3389:
    D.ReturnFrame();
    Exit;
  B3390:
    D.ResultWord(0);
    PC := 3394;
    D.Invoke(D.Target(6),11);
    Exit;
  B3394:
    D.ReturnFrame();
    Exit;
  B3395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3402;
    D.Invoke(D.Target(6),34);
    Exit;
  B3402:
    D.ReturnFrame();
    Exit;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3408;
    D.Invoke(D.Target(6),11);
    Exit;
  B3408:
    D.ReturnFrame();
    Exit;
  B3409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3414;
    D.Invoke(D.Target(1),26);
    Exit;
  B3414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3423); goto B3423 end else begin D.Step(3416); goto B3416 end;
  B3416:
    D.ResultWord(80);
    PC := 3421;
    D.Invoke(D.Target(6),3);
    Exit;
  B3421:
    begin D.Step(3428); goto B3428 end;
  B3423:
    D.ResultWord(81);
    PC := 3428;
    D.Invoke(D.Target(6),3);
    Exit;
  B3428:
    PC := 3431;
    D.Invoke(D.Target(6),6);
    Exit;
  B3431:
    PC := 3434;
    D.Invoke(D.Target(6),6);
    Exit;
  B3434:
    PC := 3437;
    D.Invoke(D.Target(6),6);
    Exit;
  B3437:
    D.ReturnFrame();
    Exit;
  B3438:
    v1 := D.Argument();
    begin D.Step(3439); goto B3439 end;
  B3439:
    D.ResultWord(27);
    PC := 3444;
    D.Invoke(D.Target(5),4);
    Exit;
  B3444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(3447); goto B3447 end;
  B3447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B3448, B3460, B3466, B3468, B3475, B3483, B3487, B3490, B3492, B3500, B3505, B3509, B3514, B3519, B3522, B3527, B3530, B3534, B3535, B3540;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3448: goto B3448;
      3460: goto B3460;
      3466: goto B3466;
      3468: goto B3468;
      3475: goto B3475;
      3483: goto B3483;
      3487: goto B3487;
      3490: goto B3490;
      3492: goto B3492;
      3500: goto B3500;
      3505: goto B3505;
      3509: goto B3509;
      3514: goto B3514;
      3519: goto B3519;
      3522: goto B3522;
      3527: goto B3527;
      3530: goto B3530;
      3534: goto B3534;
      3535: goto B3535;
      3540: goto B3540;
    else D.Trap('invalid continuation') end;
  B3448:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(360449) shr (v4 and 31)));
    if v5=0 then begin D.Step(3535); goto B3535 end else begin D.Step(3460); goto B3460 end;
  B3460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 3466;
    D.Invoke(D.Target(1),26);
    Exit;
  B3466:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3535); goto B3535 end else begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 15);
    if v4=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3475); goto B3475 end;
  B3475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(3492); goto B3492 end else begin D.Step(3483); goto B3483 end;
  B3483:
    D.ResultWord(0);
    PC := 3487;
    D.Invoke(D.Target(6),9);
    Exit;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3490;
    D.Enter(96,D.Frame^);
    Exit;
  B3490:
    begin D.Step(3514); goto B3514 end;
  B3492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(3514); goto B3514 end else begin D.Step(3500); goto B3500 end;
  B3500:
    D.ResultWord(240);
    PC := 3505;
    D.Invoke(D.Target(6),3);
    Exit;
  B3505:
    D.ResultWord(0);
    PC := 3509;
    D.Invoke(D.Target(6),9);
    Exit;
  B3509:
    D.ResultWord(240);
    PC := 3514;
    D.Invoke(D.Target(6),3);
    Exit;
  B3514:
    D.ResultWord(199);
    PC := 3519;
    D.Invoke(D.Target(6),3);
    Exit;
  B3519:
    PC := 3522;
    D.Invoke(D.Target(6),6);
    Exit;
  B3522:
    D.ResultWord(177);
    PC := 3527;
    D.Invoke(D.Target(6),3);
    Exit;
  B3527:
    PC := 3530;
    D.Invoke(D.Target(6),6);
    Exit;
  B3530:
    D.ResultWord(0);
    PC := 3534;
    D.Invoke(D.Target(6),11);
    Exit;
  B3534:
    D.ReturnFrame();
    Exit;
  B3535:
    D.ResultWord(21);
    PC := 3540;
    D.Invoke(D.Target(5),4);
    Exit;
  B3540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B3541, B3549, B3551, B3554, B3559, B3564, B3567, B3571, B3576, B3577, B3580, B3585, B3588, B3591, B3595, B3599, B3605, B3609;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3541: goto B3541;
      3549: goto B3549;
      3551: goto B3551;
      3554: goto B3554;
      3559: goto B3559;
      3564: goto B3564;
      3567: goto B3567;
      3571: goto B3571;
      3576: goto B3576;
      3577: goto B3577;
      3580: goto B3580;
      3585: goto B3585;
      3588: goto B3588;
      3591: goto B3591;
      3595: goto B3595;
      3599: goto B3599;
      3605: goto B3605;
      3609: goto B3609;
    else D.Trap('invalid continuation') end;
  B3541:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3549;
    D.Invoke(D.Target(1),26);
    Exit;
  B3549:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3577); goto B3577 end else begin D.Step(3551); goto B3551 end;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3559); goto B3559 end else begin D.Step(3554); goto B3554 end;
  B3554:
    D.ResultWord(240);
    PC := 3559;
    D.Invoke(D.Target(6),3);
    Exit;
  B3559:
    D.ResultWord(199);
    PC := 3564;
    D.Invoke(D.Target(6),3);
    Exit;
  B3564:
    PC := 3567;
    D.Invoke(D.Target(6),6);
    Exit;
  B3567:
    D.ResultWord(4);
    PC := 3571;
    D.Invoke(D.Target(6),12);
    Exit;
  B3571:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 3576;
    D.Invoke(D.Target(6),14);
    Exit;
  B3576:
    D.ReturnFrame();
    Exit;
  B3577:
    PC := 3580;
    D.Invoke(D.Target(6),23);
    Exit;
  B3580:
    D.ResultWord(198);
    PC := 3585;
    D.Invoke(D.Target(6),3);
    Exit;
  B3585:
    PC := 3588;
    D.Invoke(D.Target(6),6);
    Exit;
  B3588:
    PC := 3591;
    D.Invoke(D.Target(6),6);
    Exit;
  B3591:
    D.ResultWord(1);
    PC := 3595;
    D.Invoke(D.Target(6),12);
    Exit;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3599;
    D.Invoke(D.Target(1),28);
    Exit;
  B3599:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(3609); goto B3609 end else begin D.Step(3605); goto B3605 end;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3609;
    D.Invoke(D.Target(6),13);
    Exit;
  B3609:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B3610, B3621, B3623, B3627, B3628, B3635, B3640, B3641, B3652, B3661, B3663, B3675, B3678, B3684, B3690, B3693, B3698, B3701, B3706, B3708, B3713, B3717, B3722, B3724, B3730, B3734, B3739, B3741, B3749, B3755, B3757, B3761, B3765, B3770, B3773, B3774, B3779, B3785, B3789, B3793, B3794, B3798, B3801;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3610: goto B3610;
      3621: goto B3621;
      3623: goto B3623;
      3627: goto B3627;
      3628: goto B3628;
      3635: goto B3635;
      3640: goto B3640;
      3641: goto B3641;
      3652: goto B3652;
      3661: goto B3661;
      3663: goto B3663;
      3675: goto B3675;
      3678: goto B3678;
      3684: goto B3684;
      3690: goto B3690;
      3693: goto B3693;
      3698: goto B3698;
      3701: goto B3701;
      3706: goto B3706;
      3708: goto B3708;
      3713: goto B3713;
      3717: goto B3717;
      3722: goto B3722;
      3724: goto B3724;
      3730: goto B3730;
      3734: goto B3734;
      3739: goto B3739;
      3741: goto B3741;
      3749: goto B3749;
      3755: goto B3755;
      3757: goto B3757;
      3761: goto B3761;
      3765: goto B3765;
      3770: goto B3770;
      3773: goto B3773;
      3774: goto B3774;
      3779: goto B3779;
      3785: goto B3785;
      3789: goto B3789;
      3793: goto B3793;
      3794: goto B3794;
      3798: goto B3798;
      3801: goto B3801;
    else D.Trap('invalid continuation') end;
  B3610:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 3621;
    D.Invoke(D.Target(1),26);
    Exit;
  B3621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3628); goto B3628 end else begin D.Step(3623); goto B3623 end;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 3627;
    D.Enter(108,v2);
    Exit;
  B3627:
    D.ReturnFrame();
    Exit;
  B3628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3635;
    D.Invoke(D.Target(1),47);
    Exit;
  B3635:
    v1 := D.ExternalWord(D.Target(5),11);
    if v1=0 then begin D.Step(3641); goto B3641 end else begin D.Step(3640); goto B3640 end;
  B3640:
    D.ReturnFrame();
    Exit;
  B3641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(327680) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3661); goto B3661 end end else begin D.Step(3652); goto B3652 end;
  B3652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(327680) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(3661); goto B3661 end;
  B3661:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3663); goto B3663 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 18);
    if v7=0 then begin D.Step(3678); goto B3678 end else begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3678;
    D.Enter(93,D.Frame^);
    Exit;
  B3678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(3724); goto B3724 end else begin D.Step(3684); goto B3684 end;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(3708); goto B3708 end else begin D.Step(3690); goto B3690 end;
  B3690:
    PC := 3693;
    D.Invoke(D.Target(6),24);
    Exit;
  B3693:
    D.ResultWord(240);
    PC := 3698;
    D.Invoke(D.Target(6),3);
    Exit;
  B3698:
    PC := 3701;
    D.Invoke(D.Target(6),25);
    Exit;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3706;
    D.Enter(109,v2);
    Exit;
  B3706:
    begin D.Step(3770); goto B3770 end;
  B3708:
    D.ResultWord(240);
    PC := 3713;
    D.Invoke(D.Target(6),3);
    Exit;
  B3713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3717;
    D.Enter(97,D.Frame^);
    Exit;
  B3717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3722;
    D.Enter(109,v2);
    Exit;
  B3722:
    begin D.Step(3770); goto B3770 end;
  B3724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(3741); goto B3741 end else begin D.Step(3730); goto B3730 end;
  B3730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3734;
    D.Enter(97,D.Frame^);
    Exit;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3739;
    D.Enter(109,v2);
    Exit;
  B3739:
    begin D.Step(3770); goto B3770 end;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3755); goto B3755 end end else begin D.Step(3749); goto B3749 end;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    D.ResultWord(v4);
    begin D.Step(3755); goto B3755 end;
  B3755:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3770); goto B3770 end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3761;
    D.Enter(97,D.Frame^);
    Exit;
  B3761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3765;
    D.Enter(97,D.Frame^);
    Exit;
  B3765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3770;
    D.Enter(109,v2);
    Exit;
  B3770:
    PC := 3773;
    D.Invoke(D.Target(6),17);
    Exit;
  B3773:
    D.ReturnFrame();
    Exit;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3779;
    D.Invoke(D.Target(1),28);
    Exit;
  B3779:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3794); goto B3794 end else begin D.Step(3785); goto B3785 end;
  B3785:
    D.ResultWord(0);
    PC := 3789;
    D.Invoke(D.Target(6),10);
    Exit;
  B3789:
    D.ResultWord(0);
    PC := 3793;
    D.Invoke(D.Target(6),11);
    Exit;
  B3793:
    D.ReturnFrame();
    Exit;
  B3794:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3798;
    D.Invoke(D.Target(6),9);
    Exit;
  B3798:
    PC := 3801;
    D.Invoke(D.Target(6),17);
    Exit;
  B3801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3802, B3811, B3817, B3823, B3824, B3829, B3831, B3838, B3843, B3846, B3848, B3852, B3855, B3861, B3867, B3873, B3878, B3893, B3898;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3802: goto B3802;
      3811: goto B3811;
      3817: goto B3817;
      3823: goto B3823;
      3824: goto B3824;
      3829: goto B3829;
      3831: goto B3831;
      3838: goto B3838;
      3843: goto B3843;
      3846: goto B3846;
      3848: goto B3848;
      3852: goto B3852;
      3855: goto B3855;
      3861: goto B3861;
      3867: goto B3867;
      3873: goto B3873;
      3878: goto B3878;
      3893: goto B3893;
      3898: goto B3898;
    else D.Trap('invalid continuation') end;
  B3802:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),11);
    if v3=0 then begin D.Step(3824); goto B3824 end else begin D.Step(3811); goto B3811 end;
  B3811:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3817;
    D.Invoke(D.Target(4),8);
    Exit;
  B3817:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3823;
    D.Invoke(D.Target(4),8);
    Exit;
  B3823:
    D.ReturnFrame();
    Exit;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3829;
    D.Invoke(D.Target(1),23);
    Exit;
  B3829:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3848); goto B3848 end else begin D.Step(3831); goto B3831 end;
  B3831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3838;
    D.Invoke(D.Target(1),47);
    Exit;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3843;
    D.Enter(101,D.Frame^);
    Exit;
  B3843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3846;
    D.Enter(107,D.Frame^);
    Exit;
  B3846:
    begin D.Step(3852); goto B3852 end;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3852;
    D.Enter(110,D.Frame^);
    Exit;
  B3852:
    PC := 3855;
    D.Invoke(D.Target(6),51);
    Exit;
  B3855:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3861;
    D.Invoke(D.Target(4),8);
    Exit;
  B3861:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3867;
    D.Invoke(D.Target(4),8);
    Exit;
  B3867:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3898); goto B3898 end else begin D.Step(3873); goto B3873 end;
  B3873:
    v1 := D.ExternalWord(D.Target(6),3);
    if v1=0 then begin D.Step(3898); goto B3898 end else begin D.Step(3878); goto B3878 end;
  B3878:
    v1 := D.Pool()+76;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(6),3);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3893;
    D.Invoke(D.Target(4),1);
    Exit;
  B3893:
    D.Release(1);
    D.Trap('TRAP 72');
    Exit;
  B3898:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B3899, B3908, B3913, B3914, B3921, B3927, B3928, B3934, B3943, B3945, B3950, B3956, B3960, B3962, B3967, B3970;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3899: goto B3899;
      3908: goto B3908;
      3913: goto B3913;
      3914: goto B3914;
      3921: goto B3921;
      3927: goto B3927;
      3928: goto B3928;
      3934: goto B3934;
      3943: goto B3943;
      3945: goto B3945;
      3950: goto B3950;
      3956: goto B3956;
      3960: goto B3960;
      3962: goto B3962;
      3967: goto B3967;
      3970: goto B3970;
    else D.Trap('invalid continuation') end;
  B3899:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3914); goto B3914 end else begin D.Step(3908); goto B3908 end;
  B3908:
    D.ResultWord(52);
    PC := 3913;
    D.Invoke(D.Target(5),4);
    Exit;
  B3913:
    D.ReturnFrame();
    Exit;
  B3914:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3921;
    D.Invoke(D.Target(1),46);
    Exit;
  B3921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(3928); goto B3928 end else begin D.Step(3927); goto B3927 end;
  B3927:
    D.ReturnFrame();
    Exit;
  B3928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 14);
    if v3=0 then begin D.Step(3945); goto B3945 end else begin D.Step(3934); goto B3934 end;
  B3934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3943;
    D.Invoke(D.Target(1),27);
    Exit;
  B3943:
    begin D.Step(3950); goto B3950 end;
  B3945:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(3950); goto B3950 end;
  B3950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3960); goto B3960 end end else begin D.Step(3956); goto B3956 end;
  B3956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    D.ResultWord(v4);
    begin D.Step(3960); goto B3960 end;
  B3960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3970); goto B3970 end else begin D.Step(3962); goto B3962 end;
  B3962:
    D.ResultWord(44);
    PC := 3967;
    D.Invoke(D.Target(5),4);
    Exit;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(3970); goto B3970 end;
  B3970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3971, B3978, B3983, B3988, B3997, B4007, B4017;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3971: goto B3971;
      3978: goto B3978;
      3983: goto B3983;
      3988: goto B3988;
      3997: goto B3997;
      4007: goto B4007;
      4017: goto B4017;
    else D.Trap('invalid continuation') end;
  B3971:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3997); goto B3997 end else begin D.Step(3978); goto B3978 end;
  B3978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3988); goto B3988 end else begin D.Step(3983); goto B3983 end;
  B3983:
    D.ResultWord(19);
    PC := 3988;
    D.Invoke(D.Target(5),4);
    Exit;
  B3988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(16400) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4017); goto B4017 end else begin D.Step(4007); goto B4007 end;
  B4007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(52);
    PC := 4017;
    D.Invoke(D.Target(5),4);
    Exit;
  B4017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B4024, B4033, B4039, B4040, B4045, B4051, B4054, B4064, B4069, B4075, B4080, B4085, B4088, B4094;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4024: goto B4024;
      4033: goto B4033;
      4039: goto B4039;
      4040: goto B4040;
      4045: goto B4045;
      4051: goto B4051;
      4054: goto B4054;
      4064: goto B4064;
      4069: goto B4069;
      4075: goto B4075;
      4080: goto B4080;
      4085: goto B4085;
      4088: goto B4088;
      4094: goto B4094;
    else D.Trap('invalid continuation') end;
  B4024:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),11);
    if v3=0 then begin D.Step(4040); goto B4040 end else begin D.Step(4033); goto B4033 end;
  B4033:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4039;
    D.Invoke(D.Target(4),8);
    Exit;
  B4039:
    D.ReturnFrame();
    Exit;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4045;
    D.Enter(111,D.Frame^);
    Exit;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4064); goto B4064 end else begin D.Step(4051); goto B4051 end;
  B4051:
    PC := 4054;
    D.Invoke(D.Target(6),8);
    Exit;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v2 or (v5);
    D.Words[D.Check(Int64(v1)+4)] := v6;
    begin D.Step(4088); goto B4088 end;
  B4064:
    D.ResultWord(173);
    PC := 4069;
    D.Invoke(D.Target(6),3);
    Exit;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4080); goto B4080 end else begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(4088); goto B4088 end;
  B4080:
    D.ResultWord(168);
    PC := 4085;
    D.Invoke(D.Target(6),3);
    Exit;
  B4085:
    PC := 4088;
    D.Invoke(D.Target(6),6);
    Exit;
  B4088:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4094;
    D.Invoke(D.Target(4),8);
    Exit;
  B4094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B4095, B4105, B4111, B4117, B4118, B4123, B4128, B4134, B4140, B4147, B4151, B4152, B4155, B4158, B4172, B4188, B4193, B4199, B4207, B4212, B4217, B4220, B4223, B4226, B4231, B4237, B4245, B4250, B4255, B4258, B4263, B4266, B4269, B4273, B4278, B4281, B4287, B4292, B4297, B4302, B4307, B4312, B4315, B4317, B4321, B4326, B4329, B4334, B4339, B4342, B4348, B4355, B4363, B4368, B4371, B4373, B4378, B4381, B4386, B4389, B4394, B4397, B4403, B4408, B4413, B4416, B4422, B4428;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4095: goto B4095;
      4105: goto B4105;
      4111: goto B4111;
      4117: goto B4117;
      4118: goto B4118;
      4123: goto B4123;
      4128: goto B4128;
      4134: goto B4134;
      4140: goto B4140;
      4147: goto B4147;
      4151: goto B4151;
      4152: goto B4152;
      4155: goto B4155;
      4158: goto B4158;
      4172: goto B4172;
      4188: goto B4188;
      4193: goto B4193;
      4199: goto B4199;
      4207: goto B4207;
      4212: goto B4212;
      4217: goto B4217;
      4220: goto B4220;
      4223: goto B4223;
      4226: goto B4226;
      4231: goto B4231;
      4237: goto B4237;
      4245: goto B4245;
      4250: goto B4250;
      4255: goto B4255;
      4258: goto B4258;
      4263: goto B4263;
      4266: goto B4266;
      4269: goto B4269;
      4273: goto B4273;
      4278: goto B4278;
      4281: goto B4281;
      4287: goto B4287;
      4292: goto B4292;
      4297: goto B4297;
      4302: goto B4302;
      4307: goto B4307;
      4312: goto B4312;
      4315: goto B4315;
      4317: goto B4317;
      4321: goto B4321;
      4326: goto B4326;
      4329: goto B4329;
      4334: goto B4334;
      4339: goto B4339;
      4342: goto B4342;
      4348: goto B4348;
      4355: goto B4355;
      4363: goto B4363;
      4368: goto B4368;
      4371: goto B4371;
      4373: goto B4373;
      4378: goto B4378;
      4381: goto B4381;
      4386: goto B4386;
      4389: goto B4389;
      4394: goto B4394;
      4397: goto B4397;
      4403: goto B4403;
      4408: goto B4408;
      4413: goto B4413;
      4416: goto B4416;
      4422: goto B4422;
      4428: goto B4428;
    else D.Trap('invalid continuation') end;
  B4095:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(5),11);
    if v4=0 then begin D.Step(4118); goto B4118 end else begin D.Step(4105); goto B4105 end;
  B4105:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4111;
    D.Invoke(D.Target(4),8);
    Exit;
  B4111:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4117;
    D.Invoke(D.Target(4),8);
    Exit;
  B4117:
    D.ReturnFrame();
    Exit;
  B4118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4123;
    D.Enter(111,D.Frame^);
    Exit;
  B4123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4128;
    D.Enter(111,D.Frame^);
    Exit;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4193); goto B4193 end else begin D.Step(4134); goto B4134 end;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4193); goto B4193 end else begin D.Step(4140); goto B4140 end;
  B4140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(4152); goto B4152 end else begin D.Step(4147); goto B4147 end;
  B4147:
    D.ResultWord(9);
    PC := 4151;
    D.Invoke(D.Target(5),4);
    Exit;
  B4151:
    D.ReturnFrame();
    Exit;
  B4152:
    PC := 4155;
    D.Invoke(D.Target(6),8);
    Exit;
  B4155:
    PC := 4158;
    D.Invoke(D.Target(6),8);
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(4188); goto B4188 end else begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4188); goto B4188 end;
  B4188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(4416); goto B4416 end;
  B4193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4226); goto B4226 end else begin D.Step(4199); goto B4199 end;
  B4199:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2=0 then begin D.Step(4220); goto B4220 end else begin D.Step(4207); goto B4207 end;
  B4207:
    D.ResultWord(31);
    PC := 4212;
    D.Invoke(D.Target(6),9);
    Exit;
  B4212:
    D.ResultWord(199);
    PC := 4217;
    D.Invoke(D.Target(6),3);
    Exit;
  B4217:
    PC := 4220;
    D.Invoke(D.Target(6),6);
    Exit;
  B4220:
    PC := 4223;
    D.Invoke(D.Target(6),23);
    Exit;
  B4223:
    PC := 4226;
    D.Invoke(D.Target(6),24);
    Exit;
  B4226:
    D.ResultWord(240);
    PC := 4231;
    D.Invoke(D.Target(6),3);
    Exit;
  B4231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4258); goto B4258 end else begin D.Step(4237); goto B4237 end;
  B4237:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2=0 then begin D.Step(4258); goto B4258 end else begin D.Step(4245); goto B4245 end;
  B4245:
    D.ResultWord(31);
    PC := 4250;
    D.Invoke(D.Target(6),9);
    Exit;
  B4250:
    D.ResultWord(199);
    PC := 4255;
    D.Invoke(D.Target(6),3);
    Exit;
  B4255:
    PC := 4258;
    D.Invoke(D.Target(6),6);
    Exit;
  B4258:
    D.ResultWord(137);
    PC := 4263;
    D.Invoke(D.Target(6),3);
    Exit;
  B4263:
    PC := 4266;
    D.Invoke(D.Target(6),6);
    Exit;
  B4266:
    PC := 4269;
    D.Invoke(D.Target(6),23);
    Exit;
  B4269:
    D.ResultWord(0);
    PC := 4273;
    D.Invoke(D.Target(6),9);
    Exit;
  B4273:
    D.ResultWord(163);
    PC := 4278;
    D.Invoke(D.Target(6),3);
    Exit;
  B4278:
    PC := 4281;
    D.Invoke(D.Target(6),6);
    Exit;
  B4281:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4317); goto B4317 end else begin D.Step(4287); goto B4287 end;
  B4287:
    D.ResultWord(167);
    PC := 4292;
    D.Invoke(D.Target(6),3);
    Exit;
  B4292:
    D.ResultWord(240);
    PC := 4297;
    D.Invoke(D.Target(6),3);
    Exit;
  B4297:
    D.ResultWord(167);
    PC := 4302;
    D.Invoke(D.Target(6),3);
    Exit;
  B4302:
    D.ResultWord(31);
    PC := 4307;
    D.Invoke(D.Target(6),12);
    Exit;
  B4307:
    D.ResultWord(140);
    PC := 4312;
    D.Invoke(D.Target(6),3);
    Exit;
  B4312:
    PC := 4315;
    D.Invoke(D.Target(6),6);
    Exit;
  B4315:
    begin D.Step(4342); goto B4342 end;
  B4317:
    D.ResultWord(1);
    PC := 4321;
    D.Invoke(D.Target(6),9);
    Exit;
  B4321:
    D.ResultWord(143);
    PC := 4326;
    D.Invoke(D.Target(6),3);
    Exit;
  B4326:
    PC := 4329;
    D.Invoke(D.Target(6),6);
    Exit;
  B4329:
    D.ResultWord(240);
    PC := 4334;
    D.Invoke(D.Target(6),3);
    Exit;
  B4334:
    D.ResultWord(141);
    PC := 4339;
    D.Invoke(D.Target(6),3);
    Exit;
  B4339:
    PC := 4342;
    D.Invoke(D.Target(6),6);
    Exit;
  B4342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4373); goto B4373 end else begin D.Step(4348); goto B4348 end;
  B4348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 31);
    if v3=0 then begin D.Step(4397); goto B4397 end else begin D.Step(4355); goto B4355 end;
  B4355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(31) - (v2));
    D.ResultWord(v3);
    PC := 4363;
    D.Invoke(D.Target(6),9);
    Exit;
  B4363:
    D.ResultWord(143);
    PC := 4368;
    D.Invoke(D.Target(6),3);
    Exit;
  B4368:
    PC := 4371;
    D.Invoke(D.Target(6),6);
    Exit;
  B4371:
    begin D.Step(4397); goto B4397 end;
  B4373:
    D.ResultWord(31);
    PC := 4378;
    D.Invoke(D.Target(6),9);
    Exit;
  B4378:
    PC := 4381;
    D.Invoke(D.Target(6),25);
    Exit;
  B4381:
    D.ResultWord(137);
    PC := 4386;
    D.Invoke(D.Target(6),3);
    Exit;
  B4386:
    PC := 4389;
    D.Invoke(D.Target(6),6);
    Exit;
  B4389:
    D.ResultWord(143);
    PC := 4394;
    D.Invoke(D.Target(6),3);
    Exit;
  B4394:
    PC := 4397;
    D.Invoke(D.Target(6),6);
    Exit;
  B4397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4408); goto B4408 end else begin D.Step(4403); goto B4403 end;
  B4403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(4416); goto B4416 end;
  B4408:
    D.ResultWord(168);
    PC := 4413;
    D.Invoke(D.Target(6),3);
    Exit;
  B4413:
    PC := 4416;
    D.Invoke(D.Target(6),6);
    Exit;
  B4416:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4422;
    D.Invoke(D.Target(4),8);
    Exit;
  B4422:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4428;
    D.Invoke(D.Target(4),8);
    Exit;
  B4428:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B4429, B4435, B4436, B4442, B4447, B4448, B4454, B4457, B4461, B4466, B4471, B4474;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4429: goto B4429;
      4435: goto B4435;
      4436: goto B4436;
      4442: goto B4442;
      4447: goto B4447;
      4448: goto B4448;
      4454: goto B4454;
      4457: goto B4457;
      4461: goto B4461;
      4466: goto B4466;
      4471: goto B4471;
      4474: goto B4474;
    else D.Trap('invalid continuation') end;
  B4429:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4435); goto B4435 end;
  B4435:
    D.ReturnFrame();
    Exit;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4448); goto B4448 end else begin D.Step(4442); goto B4442 end;
  B4442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4447;
    D.Invoke(D.Target(6),9);
    Exit;
  B4447:
    D.ReturnFrame();
    Exit;
  B4448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(4457); goto B4457 end else begin D.Step(4454); goto B4454 end;
  B4454:
    D.Trap('TRAP 72');
    Exit;
  B4457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(4474); goto B4474 end else begin D.Step(4461); goto B4461 end;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4466;
    D.Invoke(D.Target(6),9);
    Exit;
  B4466:
    D.ResultWord(168);
    PC := 4471;
    D.Invoke(D.Target(6),3);
    Exit;
  B4471:
    PC := 4474;
    D.Invoke(D.Target(6),6);
    Exit;
  B4474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B4475, B4484, B4488, B4490, B4492, B4498;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4475: goto B4475;
      4484: goto B4484;
      4488: goto B4488;
      4490: goto B4490;
      4492: goto B4492;
      4498: goto B4498;
    else D.Trap('invalid continuation') end;
  B4475:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 4484;
    D.Invoke(D.Target(1),25);
    Exit;
  B4484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4488;
    D.Invoke(D.Target(1),26);
    Exit;
  B4488:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4492); goto B4492 end else begin D.Step(4490); goto B4490 end;
  B4490:
    D.Words[D.Global(11)] := 0;
    begin D.Step(4492); goto B4492 end;
  B4492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(6),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4498;
    D.Enter(2,D.Frame^);
    Exit;
  B4498:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B4499, B4510, B4512, B4515, B4520, B4531, B4538;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4499: goto B4499;
      4510: goto B4510;
      4512: goto B4512;
      4515: goto B4515;
      4520: goto B4520;
      4531: goto B4531;
      4538: goto B4538;
    else D.Trap('invalid continuation') end;
  B4499:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 4510;
    D.Invoke(D.Target(1),26);
    Exit;
  B4510:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4538); goto B4538 end else begin D.Step(4512); goto B4512 end;
  B4512:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(4538); goto B4538 end else begin D.Step(4515); goto B4515 end;
  B4515:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(4531); goto B4531 end else begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Global(11);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(4515); goto B4515 end;
  B4531:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4538;
    D.Invoke(D.Target(6),43);
    Exit;
  B4538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B4542, B4556, B4561, B4562, B4568, B4573, B4575, B4589, B4596, B4599, B4603;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4542: goto B4542;
      4556: goto B4556;
      4561: goto B4561;
      4562: goto B4562;
      4568: goto B4568;
      4573: goto B4573;
      4575: goto B4575;
      4589: goto B4589;
      4596: goto B4596;
      4599: goto B4599;
      4603: goto B4603;
    else D.Trap('invalid continuation') end;
  B4542:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4556;
    D.Enter(14,D.Frame^);
    Exit;
  B4556:
    v1 := D.ExternalWord(D.Target(5),11);
    if v1=0 then begin D.Step(4562); goto B4562 end else begin D.Step(4561); goto B4561 end;
  B4561:
    D.ReturnFrame();
    Exit;
  B4562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4568;
    D.Invoke(D.Target(1),47);
    Exit;
  B4568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4573;
    D.Invoke(D.Target(1),26);
    Exit;
  B4573:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4599); goto B4599 end else begin D.Step(4575); goto B4575 end;
  B4575:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(11)];
    v6 := Ord(v5 > 3);
    if v6=0 then begin D.Step(4603); goto B4603 end else begin D.Step(4589); goto B4589 end;
  B4589:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4596;
    D.Invoke(D.Target(6),43);
    Exit;
  B4596:
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  B4599:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4603;
    D.Invoke(D.Target(6),43);
    Exit;
  B4603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B4604, B4619, B4622, B4626, B4630, B4634, B4638, B4643, B4648, B4653, B4658, B4663, B4668, B4669, B4672, B4675;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4604: goto B4604;
      4619: goto B4619;
      4622: goto B4622;
      4626: goto B4626;
      4630: goto B4630;
      4634: goto B4634;
      4638: goto B4638;
      4643: goto B4643;
      4648: goto B4648;
      4653: goto B4653;
      4658: goto B4658;
      4663: goto B4663;
      4668: goto B4668;
      4669: goto B4669;
      4672: goto B4672;
      4675: goto B4675;
    else D.Trap('invalid continuation') end;
  B4604:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+82;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((v5>=0) and (v5<=12));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4668); goto B4668 end else begin D.Step(4619); goto B4619 end;
  B4619:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4630:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v1) * RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v1) / RealValue(v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <= v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B4643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 >= v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B4648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B4653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B4658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B4663:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B4668:
    v1 := D.Argument();
    begin D.Step(4669); goto B4669 end;
  B4669:
    D.Trap('TRAP 72');
    Exit;
  B4672:
    D.Trap('TRAP 70');
    Exit;
  B4675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B4676, B4691, B4694, B4698, B4702, B4706, B4710, B4714, B4724, B4738, B4742, B4746, B4750, B4754, B4758, B4762, B4766, B4770, B4771, B4774, B4777;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4676: goto B4676;
      4691: goto B4691;
      4694: goto B4694;
      4698: goto B4698;
      4702: goto B4702;
      4706: goto B4706;
      4710: goto B4710;
      4714: goto B4714;
      4724: goto B4724;
      4738: goto B4738;
      4742: goto B4742;
      4746: goto B4746;
      4750: goto B4750;
      4754: goto B4754;
      4758: goto B4758;
      4762: goto B4762;
      4766: goto B4766;
      4770: goto B4770;
      4771: goto B4771;
      4774: goto B4774;
      4777: goto B4777;
    else D.Trap('invalid continuation') end;
  B4676:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+95;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((v5>=0) and (v5<=15));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4770); goto B4770 end else begin D.Step(4691); goto B4691 end;
  B4691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4694:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4710:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4714:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := RealBits(v1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(v3);
    if RealValue(v4)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v2) / RealValue(v4));
    v6 := Trunc(RealValue(v5));
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B4724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := RealBits(v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := RealBits(v5);
    if RealValue(v6)=0 then D.Trap('real division by zero');
    v7 := RealBits(RealValue(v4) / RealValue(v6));
    v8 := Trunc(RealValue(v7));
    v9 := LongInt(Int64(v2) * (v8));
    v10 := LongInt(Int64(v1) - (v9));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  B4738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4762:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(RolDWord(Cardinal(v1),v2 and 31));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(RorDWord(Cardinal(v1),v2 and 31));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4770:
    v1 := D.Argument();
    begin D.Step(4771); goto B4771 end;
  B4771:
    D.Trap('TRAP 72');
    Exit;
  B4774:
    D.Trap('TRAP 70');
    Exit;
  B4777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B4778, B4793, B4796, B4800, B4804, B4808, B4812, B4816, B4821, B4827, B4831, B4835, B4836, B4839, B4842;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4778: goto B4778;
      4793: goto B4793;
      4796: goto B4796;
      4800: goto B4800;
      4804: goto B4804;
      4808: goto B4808;
      4812: goto B4812;
      4816: goto B4816;
      4821: goto B4821;
      4827: goto B4827;
      4831: goto B4831;
      4835: goto B4835;
      4836: goto B4836;
      4839: goto B4839;
      4842: goto B4842;
    else D.Trap('invalid continuation') end;
  B4778:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+111;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((v5>=0) and (v5<=12));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4793); goto B4793 end;
  B4793:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 or (v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4804:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and (v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 xor (v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B4821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 and not (v1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B4827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4835:
    v1 := D.Argument();
    begin D.Step(4836); goto B4836 end;
  B4836:
    D.Trap('TRAP 72');
    Exit;
  B4839:
    D.Trap('TRAP 70');
    Exit;
  B4842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B4843, B4858, B4861, B4864, B4871, B4880, B4884, B4891, B4900, B4904, B4909, B4918, B4922, B4927, B4930, B4932, B4937, B4940;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4843: goto B4843;
      4858: goto B4858;
      4861: goto B4861;
      4864: goto B4864;
      4871: goto B4871;
      4880: goto B4880;
      4884: goto B4884;
      4891: goto B4891;
      4900: goto B4900;
      4904: goto B4904;
      4909: goto B4909;
      4918: goto B4918;
      4922: goto B4922;
      4927: goto B4927;
      4930: goto B4930;
      4932: goto B4932;
      4937: goto B4937;
      4940: goto B4940;
    else D.Trap('invalid continuation') end;
  B4843:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v6<0) or (v6>18) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v6;
    PC := 4858;
    D.Invoke(D.Target(6),8);
    Exit;
  B4858:
    PC := 4861;
    D.Invoke(D.Target(6),8);
    Exit;
  B4861:
    PC := 4864;
    D.Invoke(D.Target(6),89);
    Exit;
  B4864:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(12622) shr (v1 and 31)));
    if v2=0 then begin D.Step(4884); goto B4884 end else begin D.Step(4871); goto B4871 end;
  B4871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4880;
    D.Enter(114,D.Frame^);
    Exit;
  B4880:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(4927); goto B4927 end;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(16400) shr (v1 and 31)));
    if v2=0 then begin D.Step(4904); goto B4904 end else begin D.Step(4891); goto B4891 end;
  B4891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4900;
    D.Enter(115,D.Frame^);
    Exit;
  B4900:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(4927); goto B4927 end;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(4922); goto B4922 end else begin D.Step(4909); goto B4909 end;
  B4909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4918;
    D.Enter(113,D.Frame^);
    Exit;
  B4918:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(4927); goto B4927 end;
  B4922:
    D.ResultWord(16);
    PC := 4927;
    D.Invoke(D.Target(5),4);
    Exit;
  B4927:
    PC := 4930;
    D.Invoke(D.Target(6),90);
    Exit;
  B4930:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4937); goto B4937 end else begin D.Step(4932); goto B4932 end;
  B4932:
    D.ResultWord(54);
    PC := 4937;
    D.Invoke(D.Target(5),4);
    Exit;
  B4937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4940;
    D.Enter(90,D.Frame^);
    Exit;
  B4940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B4941, B4952, B4957, B4962, B4965, B4969, B4970, B4975;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4941: goto B4941;
      4952: goto B4952;
      4957: goto B4957;
      4962: goto B4962;
      4965: goto B4965;
      4969: goto B4969;
      4970: goto B4970;
      4975: goto B4975;
    else D.Trap('invalid continuation') end;
  B4941:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(4970); goto B4970 end else begin D.Step(4952); goto B4952 end;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4970); goto B4970 end else begin D.Step(4957); goto B4957 end;
  B4957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    if v2=0 then begin D.Step(4970); goto B4970 end else begin D.Step(4962); goto B4962 end;
  B4962:
    PC := 4965;
    D.Invoke(D.Target(6),8);
    Exit;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4969;
    D.Invoke(D.Target(6),31);
    Exit;
  B4969:
    D.ReturnFrame();
    Exit;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4975;
    D.Invoke(D.Target(6),30);
    Exit;
  B4975:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B4976, B4981, B4988, B4991;
  var v1, v2: LongInt;
  begin
    case PC of
      4976: goto B4976;
      4981: goto B4981;
      4988: goto B4988;
      4991: goto B4991;
    else D.Trap('invalid continuation') end;
  B4976:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4981;
    D.Enter(94,D.Frame^);
    Exit;
  B4981:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord((Cardinal(13)<32) and Odd(Cardinal(v1) shr (13 and 31)));
    if v2=0 then begin D.Step(4991); goto B4991 end else begin D.Step(4988); goto B4988 end;
  B4988:
    PC := 4991;
    D.Invoke(D.Target(6),21);
    Exit;
  B4991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B4992, B5005, B5013, B5019, B5022, B5028, B5033, B5036, B5038, B5045, B5048, B5051, B5053, B5056, B5061, B5064, B5074, B5080, B5085, B5088, B5098, B5106, B5109, B5113;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4992: goto B4992;
      5005: goto B5005;
      5013: goto B5013;
      5019: goto B5019;
      5022: goto B5022;
      5028: goto B5028;
      5033: goto B5033;
      5036: goto B5036;
      5038: goto B5038;
      5045: goto B5045;
      5048: goto B5048;
      5051: goto B5051;
      5053: goto B5053;
      5056: goto B5056;
      5061: goto B5061;
      5064: goto B5064;
      5074: goto B5074;
      5080: goto B5080;
      5085: goto B5085;
      5088: goto B5088;
      5098: goto B5098;
      5106: goto B5106;
      5109: goto B5109;
      5113: goto B5113;
    else D.Trap('invalid continuation') end;
  B4992:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 18);
    if v7=0 then begin D.Step(5098); goto B5098 end else begin D.Step(5005); goto B5005 end;
  B5005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(5074); goto B5074 end else begin D.Step(5013); goto B5013 end;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5038); goto B5038 end else begin D.Step(5019); goto B5019 end;
  B5019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5022;
    D.Enter(118,D.Frame^);
    Exit;
  B5022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(5033); goto B5033 end else begin D.Step(5028); goto B5028 end;
  B5028:
    D.ResultWord(240);
    PC := 5033;
    D.Invoke(D.Target(6),3);
    Exit;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5036;
    D.Enter(118,D.Frame^);
    Exit;
  B5036:
    begin D.Step(5109); goto B5109 end;
  B5038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(5053); goto B5053 end else begin D.Step(5045); goto B5045 end;
  B5045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5048;
    D.Enter(118,D.Frame^);
    Exit;
  B5048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5051;
    D.Enter(118,D.Frame^);
    Exit;
  B5051:
    begin D.Step(5109); goto B5109 end;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5056;
    D.Enter(118,D.Frame^);
    Exit;
  B5056:
    D.ResultWord(240);
    PC := 5061;
    D.Invoke(D.Target(6),3);
    Exit;
  B5061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5064;
    D.Enter(118,D.Frame^);
    Exit;
  B5064:
    v1 := D.Pool()+124;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(5109); goto B5109 end;
  B5074:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(5085); goto B5085 end else begin D.Step(5080); goto B5080 end;
  B5080:
    D.ResultWord(240);
    PC := 5085;
    D.Invoke(D.Target(6),3);
    Exit;
  B5085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5088;
    D.Enter(118,D.Frame^);
    Exit;
  B5088:
    v1 := D.Pool()+124;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(5109); goto B5109 end;
  B5098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(5109); goto B5109 end else begin D.Step(5106); goto B5106 end;
  B5106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5109;
    D.Enter(118,D.Frame^);
    Exit;
  B5109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5113;
    D.Invoke(D.Target(6),32);
    Exit;
  B5113:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B5114, B5124, B5127, B5132, B5134, B5139, B5146, B5151;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5114: goto B5114;
      5124: goto B5124;
      5127: goto B5127;
      5132: goto B5132;
      5134: goto B5134;
      5139: goto B5139;
      5146: goto B5146;
      5151: goto B5151;
    else D.Trap('invalid continuation') end;
  B5114:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(5134); goto B5134 end else begin D.Step(5124); goto B5124 end;
  B5124:
    PC := 5127;
    D.Invoke(D.Target(6),8);
    Exit;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5132;
    D.Invoke(D.Target(6),12);
    Exit;
  B5132:
    begin D.Step(5139); goto B5139 end;
  B5134:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 5139;
    D.Invoke(D.Target(6),30);
    Exit;
  B5139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 6);
    if v4=0 then begin D.Step(5151); goto B5151 end else begin D.Step(5146); goto B5146 end;
  B5146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(5151); goto B5151 end;
  B5151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B5152, B5163, B5166, B5171, B5176, B5177, B5182, B5188, B5189, B5194, B5200, B5201, B5206, B5212, B5213, B5218, B5224, B5225, B5228, B5229, B5234;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5152: goto B5152;
      5163: goto B5163;
      5166: goto B5166;
      5171: goto B5171;
      5176: goto B5176;
      5177: goto B5177;
      5182: goto B5182;
      5188: goto B5188;
      5189: goto B5189;
      5194: goto B5194;
      5200: goto B5200;
      5201: goto B5201;
      5206: goto B5206;
      5212: goto B5212;
      5213: goto B5213;
      5218: goto B5218;
      5224: goto B5224;
      5225: goto B5225;
      5228: goto B5228;
      5229: goto B5229;
      5234: goto B5234;
    else D.Trap('invalid continuation') end;
  B5152:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5163); goto B5163 end;
  B5163:
    PC := 5166;
    D.Invoke(D.Target(6),8);
    Exit;
  B5166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(5177); goto B5177 end else begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5176;
    D.Invoke(D.Target(6),13);
    Exit;
  B5176:
    D.ReturnFrame();
    Exit;
  B5177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(5189); goto B5189 end else begin D.Step(5182); goto B5182 end;
  B5182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5188;
    D.Invoke(D.Target(6),14);
    Exit;
  B5188:
    D.ReturnFrame();
    Exit;
  B5189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(5201); goto B5201 end else begin D.Step(5194); goto B5194 end;
  B5194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5200;
    D.Invoke(D.Target(6),14);
    Exit;
  B5200:
    D.ReturnFrame();
    Exit;
  B5201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(5213); goto B5213 end else begin D.Step(5206); goto B5206 end;
  B5206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5212;
    D.Invoke(D.Target(6),15);
    Exit;
  B5212:
    D.ReturnFrame();
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 15);
    if v2=0 then begin D.Step(5225); goto B5225 end else begin D.Step(5218); goto B5218 end;
  B5218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5224;
    D.Invoke(D.Target(6),15);
    Exit;
  B5224:
    D.ReturnFrame();
    Exit;
  B5225:
    D.Trap('TRAP 72');
    Exit;
  B5228:
    D.ReturnFrame();
    Exit;
  B5229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5234;
    D.Invoke(D.Target(6),30);
    Exit;
  B5234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B5235, B5253, B5256, B5258, B5272, B5273, B5282, B5288, B5297, B5303, B5309, B5313, B5334, B5337, B5343, B5346, B5351, B5353, B5358, B5366, B5371, B5374, B5379, B5381, B5386, B5395, B5403, B5410, B5415, B5417, B5422, B5425, B5430, B5432, B5437, B5445, B5455, B5463, B5471, B5474, B5479, B5481, B5486, B5493, B5498, B5503, B5508, B5511, B5516, B5518, B5523, B5525, B5530, B5533, B5538, B5540, B5544, B5546, B5551, B5554, B5559, B5561, B5566, B5573, B5578, B5581, B5586, B5588, B5593, B5595, B5600, B5603, B5608, B5610, B5615, B5617, B5622, B5625, B5630, B5632, B5637, B5639, B5644, B5647, B5652, B5654, B5659, B5666, B5671, B5674, B5679, B5681, B5686, B5693, B5698, B5703;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5235: goto B5235;
      5253: goto B5253;
      5256: goto B5256;
      5258: goto B5258;
      5272: goto B5272;
      5273: goto B5273;
      5282: goto B5282;
      5288: goto B5288;
      5297: goto B5297;
      5303: goto B5303;
      5309: goto B5309;
      5313: goto B5313;
      5334: goto B5334;
      5337: goto B5337;
      5343: goto B5343;
      5346: goto B5346;
      5351: goto B5351;
      5353: goto B5353;
      5358: goto B5358;
      5366: goto B5366;
      5371: goto B5371;
      5374: goto B5374;
      5379: goto B5379;
      5381: goto B5381;
      5386: goto B5386;
      5395: goto B5395;
      5403: goto B5403;
      5410: goto B5410;
      5415: goto B5415;
      5417: goto B5417;
      5422: goto B5422;
      5425: goto B5425;
      5430: goto B5430;
      5432: goto B5432;
      5437: goto B5437;
      5445: goto B5445;
      5455: goto B5455;
      5463: goto B5463;
      5471: goto B5471;
      5474: goto B5474;
      5479: goto B5479;
      5481: goto B5481;
      5486: goto B5486;
      5493: goto B5493;
      5498: goto B5498;
      5503: goto B5503;
      5508: goto B5508;
      5511: goto B5511;
      5516: goto B5516;
      5518: goto B5518;
      5523: goto B5523;
      5525: goto B5525;
      5530: goto B5530;
      5533: goto B5533;
      5538: goto B5538;
      5540: goto B5540;
      5544: goto B5544;
      5546: goto B5546;
      5551: goto B5551;
      5554: goto B5554;
      5559: goto B5559;
      5561: goto B5561;
      5566: goto B5566;
      5573: goto B5573;
      5578: goto B5578;
      5581: goto B5581;
      5586: goto B5586;
      5588: goto B5588;
      5593: goto B5593;
      5595: goto B5595;
      5600: goto B5600;
      5603: goto B5603;
      5608: goto B5608;
      5610: goto B5610;
      5615: goto B5615;
      5617: goto B5617;
      5622: goto B5622;
      5625: goto B5625;
      5630: goto B5630;
      5632: goto B5632;
      5637: goto B5637;
      5639: goto B5639;
      5644: goto B5644;
      5647: goto B5647;
      5652: goto B5652;
      5654: goto B5654;
      5659: goto B5659;
      5666: goto B5666;
      5671: goto B5671;
      5674: goto B5674;
      5679: goto B5679;
      5681: goto B5681;
      5686: goto B5686;
      5693: goto B5693;
      5698: goto B5698;
      5703: goto B5703;
    else D.Trap('invalid continuation') end;
  B5235:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+207;
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5256); goto B5256 end end else begin D.Step(5253); goto B5253 end;
  B5253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5273); goto B5273 end else begin D.Step(5258); goto B5258 end;
  B5258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 5272;
    D.Invoke(D.Target(4),8);
    Exit;
  B5272:
    D.ReturnFrame();
    Exit;
  B5273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(5288); goto B5288 end else begin D.Step(5282); goto B5282 end;
  B5282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(5288); goto B5288 end;
  B5288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(5303); goto B5303 end else begin D.Step(5297); goto B5297 end;
  B5297:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(5303); goto B5303 end;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5313); goto B5313 end end else begin D.Step(5309); goto B5309 end;
  B5309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Pool()+131;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    if (v7<0) or (v7>303) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v2,v7)];
    v9 := Ord((v8>=0) and (v8<=13));
    D.ResultWord(v8);
    if v9=0 then begin PC := 5732; Exit end else begin D.Step(5334); goto B5334 end;
  B5334:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5343;
    D.Invoke(D.Target(1),46);
    Exit;
  B5343:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5353); goto B5353 end else begin D.Step(5346); goto B5346 end;
  B5346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5351;
    D.Enter(112,D.Frame^);
    Exit;
  B5351:
    begin D.Step(5358); goto B5358 end;
  B5353:
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 5358;
    D.Invoke(D.Target(6),30);
    Exit;
  B5358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5366:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5371;
    D.Invoke(D.Target(1),25);
    Exit;
  B5371:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5381); goto B5381 end else begin D.Step(5374); goto B5374 end;
  B5374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5379;
    D.Enter(112,D.Frame^);
    Exit;
  B5379:
    begin D.Step(5386); goto B5386 end;
  B5381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5386;
    D.Invoke(D.Target(6),30);
    Exit;
  B5386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(18) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin PC := 5741; Exit end else begin D.Step(5395); goto B5395 end;
  B5395:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(1),15);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5417); goto B5417 end else begin D.Step(5410); goto B5410 end;
  B5410:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5415;
    D.Invoke(D.Target(1),25);
    Exit;
  B5415:
    begin D.Step(5422); goto B5422 end;
  B5417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5422;
    D.Invoke(D.Target(1),46);
    Exit;
  B5422:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5432); goto B5432 end else begin D.Step(5425); goto B5425 end;
  B5425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5430;
    D.Enter(112,D.Frame^);
    Exit;
  B5430:
    begin D.Step(5437); goto B5437 end;
  B5432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5437;
    D.Enter(116,D.Frame^);
    Exit;
  B5437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(360449) shr (v2 and 31)));
    if v3=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5463;
    D.Invoke(D.Target(1),46);
    Exit;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5471;
    D.Invoke(D.Target(1),46);
    Exit;
  B5471:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5481); goto B5481 end else begin D.Step(5474); goto B5474 end;
  B5474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5479;
    D.Enter(112,D.Frame^);
    Exit;
  B5479:
    begin D.Step(5486); goto B5486 end;
  B5481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5486;
    D.Enter(117,D.Frame^);
    Exit;
  B5486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5493:
    D.ResultWord(21);
    PC := 5498;
    D.Invoke(D.Target(5),4);
    Exit;
  B5498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin PC := 5741; Exit end;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5508;
    D.Invoke(D.Target(1),46);
    Exit;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5518); goto B5518 end else begin D.Step(5511); goto B5511 end;
  B5511:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5516;
    D.Enter(112,D.Frame^);
    Exit;
  B5516:
    begin PC := 5741; Exit end;
  B5518:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5523;
    D.Enter(120,D.Frame^);
    Exit;
  B5523:
    begin PC := 5741; Exit end;
  B5525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5530;
    D.Invoke(D.Target(1),46);
    Exit;
  B5530:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5540); goto B5540 end else begin D.Step(5533); goto B5533 end;
  B5533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5538;
    D.Enter(112,D.Frame^);
    Exit;
  B5538:
    begin PC := 5741; Exit end;
  B5540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5544;
    D.Enter(119,D.Frame^);
    Exit;
  B5544:
    begin PC := 5741; Exit end;
  B5546:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5551;
    D.Invoke(D.Target(1),48);
    Exit;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5561); goto B5561 end else begin D.Step(5554); goto B5554 end;
  B5554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5559;
    D.Enter(112,D.Frame^);
    Exit;
  B5559:
    begin D.Step(5566); goto B5566 end;
  B5561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5566;
    D.Enter(116,D.Frame^);
    Exit;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5578;
    D.Invoke(D.Target(1),46);
    Exit;
  B5578:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5588); goto B5588 end else begin D.Step(5581); goto B5581 end;
  B5581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5586;
    D.Enter(112,D.Frame^);
    Exit;
  B5586:
    begin PC := 5741; Exit end;
  B5588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5593;
    D.Invoke(D.Target(6),30);
    Exit;
  B5593:
    begin PC := 5741; Exit end;
  B5595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5600;
    D.Invoke(D.Target(1),46);
    Exit;
  B5600:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5603); goto B5603 end;
  B5603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5608;
    D.Enter(112,D.Frame^);
    Exit;
  B5608:
    begin PC := 5741; Exit end;
  B5610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5615;
    D.Invoke(D.Target(6),30);
    Exit;
  B5615:
    begin PC := 5741; Exit end;
  B5617:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5622;
    D.Invoke(D.Target(1),46);
    Exit;
  B5622:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5632); goto B5632 end else begin D.Step(5625); goto B5625 end;
  B5625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5630;
    D.Enter(112,D.Frame^);
    Exit;
  B5630:
    begin PC := 5741; Exit end;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5637;
    D.Invoke(D.Target(6),30);
    Exit;
  B5637:
    begin PC := 5741; Exit end;
  B5639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5644;
    D.Invoke(D.Target(1),46);
    Exit;
  B5644:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5654); goto B5654 end else begin D.Step(5647); goto B5647 end;
  B5647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5652;
    D.Enter(112,D.Frame^);
    Exit;
  B5652:
    begin D.Step(5659); goto B5659 end;
  B5654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5659;
    D.Invoke(D.Target(6),30);
    Exit;
  B5659:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5671;
    D.Invoke(D.Target(1),46);
    Exit;
  B5671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5681); goto B5681 end else begin D.Step(5674); goto B5674 end;
  B5674:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5679;
    D.Enter(112,D.Frame^);
    Exit;
  B5679:
    begin D.Step(5686); goto B5686 end;
  B5681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5686;
    D.Invoke(D.Target(6),30);
    Exit;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin PC := 5741; Exit end;
  B5693:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5698;
    D.Invoke(D.Target(1),25);
    Exit;
  B5698:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5703;
    D.Invoke(D.Target(1),25);
    Exit;
  B5703:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin PC := 5713; Exit end else begin PC := 5706; Exit end;
  end;
  procedure Routine10_1;
  label B5706, B5711, B5713, B5718, B5725, B5732, B5738, B5741, B5745, B5749, B5752, B5758;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5706: goto B5706;
      5711: goto B5711;
      5713: goto B5713;
      5718: goto B5718;
      5725: goto B5725;
      5732: goto B5732;
      5738: goto B5738;
      5741: goto B5741;
      5745: goto B5745;
      5749: goto B5749;
      5752: goto B5752;
      5758: goto B5758;
    else D.Trap('invalid continuation') end;
  B5706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5711;
    D.Enter(112,D.Frame^);
    Exit;
  B5711:
    begin D.Step(5718); goto B5718 end;
  B5713:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5718;
    D.Enter(116,D.Frame^);
    Exit;
  B5718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(5741); goto B5741 end;
  B5725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(5741); goto B5741 end;
  B5732:
    v1 := D.Argument();
    D.ResultWord(21);
    PC := 5738;
    D.Invoke(D.Target(5),4);
    Exit;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5741); goto B5741 end;
  B5741:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5752); goto B5752 end else begin D.Step(5745); goto B5745 end;
  B5745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(5752); goto B5752 end else begin D.Step(5749); goto B5749 end;
  B5749:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(5752); goto B5752 end;
  B5752:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 5758;
    D.Invoke(D.Target(4),8);
    Exit;
  B5758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B5759, B5765, B5766, B5774, B5780, B5783, B5793, B5794, B5798;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5759: goto B5759;
      5765: goto B5765;
      5766: goto B5766;
      5774: goto B5774;
      5780: goto B5780;
      5783: goto B5783;
      5793: goto B5793;
      5794: goto B5794;
      5798: goto B5798;
    else D.Trap('invalid continuation') end;
  B5759:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5766); goto B5766 end else begin D.Step(5765); goto B5765 end;
  B5765:
    D.ReturnFrame();
    Exit;
  B5766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5774;
    D.Invoke(D.Target(1),46);
    Exit;
  B5774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5794); goto B5794 end else begin D.Step(5780); goto B5780 end;
  B5780:
    PC := 5783;
    D.Invoke(D.Target(6),8);
    Exit;
  B5783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5793;
    D.Invoke(D.Target(6),9);
    Exit;
  B5793:
    D.ReturnFrame();
    Exit;
  B5794:
    D.ResultWord(0);
    PC := 5798;
    D.Invoke(D.Target(6),16);
    Exit;
  B5798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B5799, B5809, B5814, B5825, B5827, B5832, B5844, B5851, B5854, B5868, B5869, B5873, B5878, B5883, B5886;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5799: goto B5799;
      5809: goto B5809;
      5814: goto B5814;
      5825: goto B5825;
      5827: goto B5827;
      5832: goto B5832;
      5844: goto B5844;
      5851: goto B5851;
      5854: goto B5854;
      5868: goto B5868;
      5869: goto B5869;
      5873: goto B5873;
      5878: goto B5878;
      5883: goto B5883;
      5886: goto B5886;
    else D.Trap('invalid continuation') end;
  B5799:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(5814); goto B5814 end else begin D.Step(5809); goto B5809 end;
  B5809:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5844); goto B5844 end;
  B5814:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Check(D.Frame^+4);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5825;
    D.Invoke(D.Target(1),27);
    Exit;
  B5825:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(5827); goto B5827 end;
  B5827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5844); goto B5844 end else begin D.Step(5832); goto B5832 end;
  B5832:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(5827); goto B5827 end;
  B5844:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(5869); goto B5869 end else begin D.Step(5851); goto B5851 end;
  B5851:
    PC := 5854;
    D.Invoke(D.Target(6),8);
    Exit;
  B5854:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := v3 and not (v6);
    D.Words[D.Check(Int64(v2)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(v10);
    PC := 5868;
    D.Invoke(D.Target(6),9);
    Exit;
  B5868:
    D.ReturnFrame();
    Exit;
  B5869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5873;
    D.Invoke(D.Target(6),9);
    Exit;
  B5873:
    D.ResultWord(240);
    PC := 5878;
    D.Invoke(D.Target(6),3);
    Exit;
  B5878:
    D.ResultWord(171);
    PC := 5883;
    D.Invoke(D.Target(6),3);
    Exit;
  B5883:
    PC := 5886;
    D.Invoke(D.Target(6),6);
    Exit;
  B5886:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B5887, B5893, B5894, B5902, B5908, B5911, B5914, B5922, B5924, B5929, B5934, B5935, B5940, B5941, B5948, B5954, B5957, B5967, B5968, B5973, B5974, B5983, B5985, B5986, B5991;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5887: goto B5887;
      5893: goto B5893;
      5894: goto B5894;
      5902: goto B5902;
      5908: goto B5908;
      5911: goto B5911;
      5914: goto B5914;
      5922: goto B5922;
      5924: goto B5924;
      5929: goto B5929;
      5934: goto B5934;
      5935: goto B5935;
      5940: goto B5940;
      5941: goto B5941;
      5948: goto B5948;
      5954: goto B5954;
      5957: goto B5957;
      5967: goto B5967;
      5968: goto B5968;
      5973: goto B5973;
      5974: goto B5974;
      5983: goto B5983;
      5985: goto B5985;
      5986: goto B5986;
      5991: goto B5991;
    else D.Trap('invalid continuation') end;
  B5887:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5894); goto B5894 end else begin D.Step(5893); goto B5893 end;
  B5893:
    D.ReturnFrame();
    Exit;
  B5894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(66) shr (v3 and 31)));
    if v4=0 then begin D.Step(5941); goto B5941 end else begin D.Step(5902); goto B5902 end;
  B5902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5935); goto B5935 end else begin D.Step(5908); goto B5908 end;
  B5908:
    PC := 5911;
    D.Invoke(D.Target(6),8);
    Exit;
  B5911:
    PC := 5914;
    D.Invoke(D.Target(6),89);
    Exit;
  B5914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    PC := 5922;
    D.Invoke(D.Target(6),90);
    Exit;
  B5922:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5929); goto B5929 end else begin D.Step(5924); goto B5924 end;
  B5924:
    D.ResultWord(54);
    PC := 5929;
    D.Invoke(D.Target(5),4);
    Exit;
  B5929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5934;
    D.Invoke(D.Target(6),9);
    Exit;
  B5934:
    D.ReturnFrame();
    Exit;
  B5935:
    D.ResultWord(167);
    PC := 5940;
    D.Invoke(D.Target(6),3);
    Exit;
  B5940:
    D.ReturnFrame();
    Exit;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(5974); goto B5974 end else begin D.Step(5948); goto B5948 end;
  B5948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5968); goto B5968 end else begin D.Step(5954); goto B5954 end;
  B5954:
    PC := 5957;
    D.Invoke(D.Target(6),8);
    Exit;
  B5957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := RealBits(-RealValue(v2));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5967;
    D.Invoke(D.Target(6),9);
    Exit;
  B5967:
    D.ReturnFrame();
    Exit;
  B5968:
    D.ResultWord(158);
    PC := 5973;
    D.Invoke(D.Target(6),3);
    Exit;
  B5973:
    D.ReturnFrame();
    Exit;
  B5974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(16400) shr (v3 and 31)));
    if v4=0 then begin D.Step(5986); goto B5986 end else begin D.Step(5983); goto B5983 end;
  B5983:
    PC := 5985;
    D.Enter(121,D.Frame^);
    Exit;
  B5985:
    D.ReturnFrame();
    Exit;
  B5986:
    D.ResultWord(21);
    PC := 5991;
    D.Invoke(D.Target(5),4);
    Exit;
  B5991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B5992, B6001, B6004, B6006, B6015, B6016, B6024, B6029, B6035, B6037, B6039, B6044, B6058;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5992: goto B5992;
      6001: goto B6001;
      6004: goto B6004;
      6006: goto B6006;
      6015: goto B6015;
      6016: goto B6016;
      6024: goto B6024;
      6029: goto B6029;
      6035: goto B6035;
      6037: goto B6037;
      6039: goto B6039;
      6044: goto B6044;
      6058: goto B6058;
    else D.Trap('invalid continuation') end;
  B5992:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6004); goto B6004 end end else begin D.Step(6001); goto B6001 end;
  B6001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(6004); goto B6004 end;
  B6004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6016); goto B6016 end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 6015;
    D.Invoke(D.Target(4),8);
    Exit;
  B6015:
    D.ReturnFrame();
    Exit;
  B6016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6037); goto B6037 end end else begin D.Step(6024); goto B6024 end;
  B6024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6029;
    D.Invoke(D.Target(1),28);
    Exit;
  B6029:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6035;
    D.Invoke(D.Target(1),28);
    Exit;
  B6035:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    D.ResultWord(v4);
    begin D.Step(6037); goto B6037 end;
  B6037:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6044); goto B6044 end else begin D.Step(6039); goto B6039 end;
  B6039:
    D.ResultWord(20);
    PC := 6044;
    D.Invoke(D.Target(5),4);
    Exit;
  B6044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v4,v5,6);
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v6);
    D.ResultWord(6);
    PC := 6058;
    D.Invoke(D.Target(4),8);
    Exit;
  B6058:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B6059, B6071, B6078, B6083, B6085, B6088, B6094, B6099;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6059: goto B6059;
      6071: goto B6071;
      6078: goto B6078;
      6083: goto B6083;
      6085: goto B6085;
      6088: goto B6088;
      6094: goto B6094;
      6099: goto B6099;
    else D.Trap('invalid continuation') end;
  B6059:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6071;
    D.Invoke(D.Target(1),46);
    Exit;
  B6071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(6085); goto B6085 end else begin D.Step(6078); goto B6078 end;
  B6078:
    D.Words[D.Check(D.Frame^+5)] := 2;
    PC := 6083;
    D.Invoke(D.Target(6),6);
    Exit;
  B6083:
    begin D.Step(6094); goto B6094 end;
  B6085:
    PC := 6088;
    D.Invoke(D.Target(6),8);
    Exit;
  B6088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(6094); goto B6094 end;
  B6094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6099;
    D.Invoke(D.Target(4),8);
    Exit;
  B6099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B6101, B6104;
  begin
    case PC of
      6101: goto B6101;
      6104: goto B6104;
    else D.Trap('invalid continuation') end;
  B6101:
    PC := 6104;
    D.Invoke(D.Target(6),80);
    Exit;
  B6104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B6105, B6112, B6115, B6121, B6125, B6128, B6134;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6105: goto B6105;
      6112: goto B6112;
      6115: goto B6115;
      6121: goto B6121;
      6125: goto B6125;
      6128: goto B6128;
      6134: goto B6134;
    else D.Trap('invalid continuation') end;
  B6105:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 6112;
    D.Invoke(D.Target(6),51);
    Exit;
  B6112:
    PC := 6115;
    D.Invoke(D.Target(6),6);
    Exit;
  B6115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6121;
    D.Invoke(D.Target(1),47);
    Exit;
  B6121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6125;
    D.Enter(101,D.Frame^);
    Exit;
  B6125:
    PC := 6128;
    D.Invoke(D.Target(6),80);
    Exit;
  B6128:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6134;
    D.Invoke(D.Target(4),8);
    Exit;
  B6134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B6135, B6138;
  begin
    case PC of
      6135: goto B6135;
      6138: goto B6138;
    else D.Trap('invalid continuation') end;
  B6135:
    PC := 6138;
    D.Invoke(D.Target(6),57);
    Exit;
  B6138:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B6139, B6142;
  begin
    case PC of
      6139: goto B6139;
      6142: goto B6142;
    else D.Trap('invalid continuation') end;
  B6139:
    PC := 6142;
    D.Invoke(D.Target(6),59);
    Exit;
  B6142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B6143, B6146;
  begin
    case PC of
      6143: goto B6143;
      6146: goto B6146;
    else D.Trap('invalid continuation') end;
  B6143:
    PC := 6146;
    D.Invoke(D.Target(6),58);
    Exit;
  B6146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B6147, B6150;
  begin
    case PC of
      6147: goto B6147;
      6150: goto B6150;
    else D.Trap('invalid continuation') end;
  B6147:
    PC := 6150;
    D.Invoke(D.Target(6),60);
    Exit;
  B6150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B6151, B6155, B6159, B6162;
  var v1: LongInt;
  begin
    case PC of
      6151: goto B6151;
      6155: goto B6155;
      6159: goto B6159;
      6162: goto B6162;
    else D.Trap('invalid continuation') end;
  B6151:
    v1 := D.Argument();
    D.Store(v1);
    PC := 6155;
    D.Invoke(D.Target(6),51);
    Exit;
  B6155:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6159;
    D.Enter(122,D.Frame^);
    Exit;
  B6159:
    PC := 6162;
    D.Invoke(D.Target(6),61);
    Exit;
  B6162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B6163, B6166;
  begin
    case PC of
      6163: goto B6163;
      6166: goto B6166;
    else D.Trap('invalid continuation') end;
  B6163:
    PC := 6166;
    D.Invoke(D.Target(6),62);
    Exit;
  B6166:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B6167, B6170;
  begin
    case PC of
      6167: goto B6167;
      6170: goto B6170;
    else D.Trap('invalid continuation') end;
  B6167:
    PC := 6170;
    D.Invoke(D.Target(6),63);
    Exit;
  B6170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B6171, B6175, B6179, B6182;
  var v1: LongInt;
  begin
    case PC of
      6171: goto B6171;
      6175: goto B6175;
      6179: goto B6179;
      6182: goto B6182;
    else D.Trap('invalid continuation') end;
  B6171:
    v1 := D.Argument();
    D.Store(v1);
    PC := 6175;
    D.Invoke(D.Target(6),51);
    Exit;
  B6175:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6179;
    D.Enter(122,D.Frame^);
    Exit;
  B6179:
    PC := 6182;
    D.Invoke(D.Target(6),64);
    Exit;
  B6182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6183, B6187, B6191, B6194;
  var v1: LongInt;
  begin
    case PC of
      6183: goto B6183;
      6187: goto B6187;
      6191: goto B6191;
      6194: goto B6194;
    else D.Trap('invalid continuation') end;
  B6183:
    v1 := D.Argument();
    D.Store(v1);
    PC := 6187;
    D.Invoke(D.Target(6),51);
    Exit;
  B6187:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6191;
    D.Enter(122,D.Frame^);
    Exit;
  B6191:
    PC := 6194;
    D.Invoke(D.Target(6),71);
    Exit;
  B6194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6195, B6198;
  begin
    case PC of
      6195: goto B6195;
      6198: goto B6198;
    else D.Trap('invalid continuation') end;
  B6195:
    PC := 6198;
    D.Invoke(D.Target(6),72);
    Exit;
  B6198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6199, B6202;
  begin
    case PC of
      6199: goto B6199;
      6202: goto B6202;
    else D.Trap('invalid continuation') end;
  B6199:
    PC := 6202;
    D.Invoke(D.Target(6),73);
    Exit;
  B6202:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B6203, B6211, B6215;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6203: goto B6203;
      6211: goto B6211;
      6215: goto B6215;
    else D.Trap('invalid continuation') end;
  B6203:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 6211;
    D.Enter(122,D.Frame^);
    Exit;
  B6211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6215;
    D.Invoke(D.Target(6),83);
    Exit;
  B6215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6216, B6225, B6230, B6236, B6249, B6255;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6216: goto B6216;
      6225: goto B6225;
      6230: goto B6230;
      6236: goto B6236;
      6249: goto B6249;
      6255: goto B6255;
    else D.Trap('invalid continuation') end;
  B6216:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 6225;
    D.Enter(122,D.Frame^);
    Exit;
  B6225:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 6230;
    D.Invoke(D.Target(6),84);
    Exit;
  B6230:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6236;
    D.Invoke(D.Target(4),7);
    Exit;
  B6236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(6255); goto B6255 end else begin D.Step(6249); goto B6249 end;
  B6249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(6255); goto B6255 end;
  B6255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B6257, B6262;
  var v1, v2: LongInt;
  begin
    case PC of
      6257: goto B6257;
      6262: goto B6262;
    else D.Trap('invalid continuation') end;
  B6257:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 6262;
    D.Invoke(D.Target(6),81);
    Exit;
  B6262:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B6263, B6268;
  var v1, v2: LongInt;
  begin
    case PC of
      6263: goto B6263;
      6268: goto B6268;
    else D.Trap('invalid continuation') end;
  B6263:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 6268;
    D.Invoke(D.Target(6),82);
    Exit;
  B6268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6269, B6277, B6288, B6296, B6301, B6303, B6309, B6312, B6316, B6321;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6269: goto B6269;
      6277: goto B6277;
      6288: goto B6288;
      6296: goto B6296;
      6301: goto B6301;
      6303: goto B6303;
      6309: goto B6309;
      6312: goto B6312;
      6316: goto B6316;
      6321: goto B6321;
    else D.Trap('invalid continuation') end;
  B6269:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6277;
    D.Invoke(D.Target(4),13);
    Exit;
  B6277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6312); goto B6312 end else begin D.Step(6288); goto B6288 end;
  B6288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6303); goto B6303 end else begin D.Step(6296); goto B6296 end;
  B6296:
    D.ResultWord(40);
    PC := 6301;
    D.Invoke(D.Target(5),4);
    Exit;
  B6301:
    begin D.Step(6312); goto B6312 end;
  B6303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 6309;
    D.Invoke(D.Target(1),24);
    Exit;
  B6309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6312); goto B6312 end;
  B6312:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 6316;
    D.Enter(87,D.Frame^);
    Exit;
  B6316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6321;
    D.Invoke(D.Target(6),65);
    Exit;
  B6321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6322, B6329, B6338, B6344;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6322: goto B6322;
      6329: goto B6329;
      6338: goto B6338;
      6344: goto B6344;
    else D.Trap('invalid continuation') end;
  B6322:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6329;
    D.Invoke(D.Target(1),46);
    Exit;
  B6329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6338;
    D.Invoke(D.Target(6),66);
    Exit;
  B6338:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6344;
    D.Invoke(D.Target(4),8);
    Exit;
  B6344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6345, B6352, B6361, B6367;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6345: goto B6345;
      6352: goto B6352;
      6361: goto B6361;
      6367: goto B6367;
    else D.Trap('invalid continuation') end;
  B6345:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6352;
    D.Invoke(D.Target(1),46);
    Exit;
  B6352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6361;
    D.Invoke(D.Target(6),67);
    Exit;
  B6361:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6367;
    D.Invoke(D.Target(4),8);
    Exit;
  B6367:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6368, B6374, B6380, B6381, B6387, B6392, B6393, B6400, B6405, B6410, B6416;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6368: goto B6368;
      6374: goto B6374;
      6380: goto B6380;
      6381: goto B6381;
      6387: goto B6387;
      6392: goto B6392;
      6393: goto B6393;
      6400: goto B6400;
      6405: goto B6405;
      6410: goto B6410;
      6416: goto B6416;
    else D.Trap('invalid continuation') end;
  B6368:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6381); goto B6381 end else begin D.Step(6374); goto B6374 end;
  B6374:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6380;
    D.Invoke(D.Target(4),8);
    Exit;
  B6380:
    D.ReturnFrame();
    Exit;
  B6381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(6393); goto B6393 end else begin D.Step(6387); goto B6387 end;
  B6387:
    D.ResultWord(34);
    PC := 6392;
    D.Invoke(D.Target(5),4);
    Exit;
  B6392:
    D.ReturnFrame();
    Exit;
  B6393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(6405); goto B6405 end else begin D.Step(6400); goto B6400 end;
  B6400:
    D.ResultWord(21);
    PC := 6405;
    D.Invoke(D.Target(5),4);
    Exit;
  B6405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6410;
    D.Invoke(D.Target(6),68);
    Exit;
  B6410:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6416;
    D.Invoke(D.Target(4),8);
    Exit;
  B6416:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B6417, B6420, B6423;
  begin
    case PC of
      6417: goto B6417;
      6420: goto B6420;
      6423: goto B6423;
    else D.Trap('invalid continuation') end;
  B6417:
    PC := 6420;
    D.Invoke(D.Target(6),51);
    Exit;
  B6420:
    PC := 6423;
    D.Invoke(D.Target(6),69);
    Exit;
  B6423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B6424, B6431, B6434, B6440, B6443, B6446;
  var v1, v2: LongInt;
  begin
    case PC of
      6424: goto B6424;
      6431: goto B6431;
      6434: goto B6434;
      6440: goto B6440;
      6443: goto B6443;
      6446: goto B6446;
    else D.Trap('invalid continuation') end;
  B6424:
    D.Reserve(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6431;
    D.Invoke(D.Target(6),70);
    Exit;
  B6431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6434;
    D.Enter(88,D.Frame^);
    Exit;
  B6434:
    v1 := D.Words[D.Global(13)];
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6440;
    D.Invoke(D.Target(4),14);
    Exit;
  B6440:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6446); goto B6446 end else begin D.Step(6443); goto B6443 end;
  B6443:
    D.Trap('TRAP 72');
    Exit;
  B6446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B6447, B6456, B6461, B6471, B6476, B6482, B6491;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6447: goto B6447;
      6456: goto B6456;
      6461: goto B6461;
      6471: goto B6471;
      6476: goto B6476;
      6482: goto B6482;
      6491: goto B6491;
    else D.Trap('invalid continuation') end;
  B6447:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(6461); goto B6461 end else begin D.Step(6456); goto B6456 end;
  B6456:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 6461;
    D.Enter(86,D.Frame^);
    Exit;
  B6461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6471;
    D.Invoke(D.Target(6),74);
    Exit;
  B6471:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6476;
    D.Invoke(D.Target(4),13);
    Exit;
  B6476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6482;
    D.Invoke(D.Target(1),24);
    Exit;
  B6482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 6491;
    D.Invoke(D.Target(4),8);
    Exit;
  B6491:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B6492, B6499, B6503, B6509, B6514, B6516, B6521, B6527;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6492: goto B6492;
      6499: goto B6499;
      6503: goto B6503;
      6509: goto B6509;
      6514: goto B6514;
      6516: goto B6516;
      6521: goto B6521;
      6527: goto B6527;
    else D.Trap('invalid continuation') end;
  B6492:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6499;
    D.Invoke(D.Target(1),46);
    Exit;
  B6499:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6503;
    D.Enter(101,D.Frame^);
    Exit;
  B6503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(6516); goto B6516 end else begin D.Step(6509); goto B6509 end;
  B6509:
    D.ResultWord(34);
    PC := 6514;
    D.Invoke(D.Target(5),4);
    Exit;
  B6514:
    begin D.Step(6521); goto B6521 end;
  B6516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6521;
    D.Invoke(D.Target(6),75);
    Exit;
  B6521:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6527;
    D.Invoke(D.Target(4),8);
    Exit;
  B6527:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B6528, B6538, B6542, B6548, B6552, B6558, B6564, B6569, B6571, B6575, B6577, B6584, B6590, B6596;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6528: goto B6528;
      6538: goto B6538;
      6542: goto B6542;
      6548: goto B6548;
      6552: goto B6552;
      6558: goto B6558;
      6564: goto B6564;
      6569: goto B6569;
      6571: goto B6571;
      6575: goto B6575;
      6577: goto B6577;
      6584: goto B6584;
      6590: goto B6590;
      6596: goto B6596;
    else D.Trap('invalid continuation') end;
  B6528:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6538;
    D.Invoke(D.Target(1),46);
    Exit;
  B6538:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6542;
    D.Enter(101,D.Frame^);
    Exit;
  B6542:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6548;
    D.Invoke(D.Target(1),46);
    Exit;
  B6548:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6552;
    D.Enter(101,D.Frame^);
    Exit;
  B6552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6569); goto B6569 end end else begin D.Step(6558); goto B6558 end;
  B6558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6569); goto B6569 end end else begin D.Step(6564); goto B6564 end;
  B6564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(6569); goto B6569 end;
  B6569:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6577); goto B6577 end else begin D.Step(6571); goto B6571 end;
  B6571:
    D.ResultWord(9);
    PC := 6575;
    D.Invoke(D.Target(5),4);
    Exit;
  B6575:
    begin D.Step(6584); goto B6584 end;
  B6577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6584;
    D.Invoke(D.Target(6),76);
    Exit;
  B6584:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6590;
    D.Invoke(D.Target(4),8);
    Exit;
  B6590:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6596;
    D.Invoke(D.Target(4),8);
    Exit;
  B6596:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B6597, B6600;
  begin
    case PC of
      6597: goto B6597;
      6600: goto B6600;
    else D.Trap('invalid continuation') end;
  B6597:
    PC := 6600;
    D.Invoke(D.Target(6),77);
    Exit;
  B6600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B6601, B6604;
  begin
    case PC of
      6601: goto B6601;
      6604: goto B6604;
    else D.Trap('invalid continuation') end;
  B6601:
    PC := 6604;
    D.Invoke(D.Target(6),78);
    Exit;
  B6604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B6605, B6608, B6614, B6617, B6620;
  var v1, v2: LongInt;
  begin
    case PC of
      6605: goto B6605;
      6608: goto B6608;
      6614: goto B6614;
      6617: goto B6617;
      6620: goto B6620;
    else D.Trap('invalid continuation') end;
  B6605:
    PC := 6608;
    D.Invoke(D.Target(6),79);
    Exit;
  B6608:
    v1 := D.Words[D.Global(15)];
    v2 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6614;
    D.Invoke(D.Target(4),14);
    Exit;
  B6614:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6620); goto B6620 end else begin D.Step(6617); goto B6617 end;
  B6617:
    D.Trap('TRAP 72');
    Exit;
  B6620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B6621, B6624;
  begin
    case PC of
      6621: goto B6621;
      6624: goto B6624;
    else D.Trap('invalid continuation') end;
  B6621:
    PC := 6624;
    D.Invoke(D.Target(6),51);
    Exit;
  B6624:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B6625, B6630, B6637;
  var v1: LongInt;
  begin
    case PC of
      6625: goto B6625;
      6630: goto B6630;
      6637: goto B6637;
    else D.Trap('invalid continuation') end;
  B6625:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 6630;
    D.Invoke(D.Target(4),10);
    Exit;
  B6630:
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Global(15);
    D.ResultWord(v1);
    PC := 6637;
    D.Invoke(D.Target(4),10);
    Exit;
  B6637:
    D.Words[D.Global(14)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B6640, B6645, B6650;
  var v1: LongInt;
  begin
    case PC of
      6640: goto B6640;
      6645: goto B6645;
      6650: goto B6650;
    else D.Trap('invalid continuation') end;
  B6640:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 6645;
    D.Invoke(D.Target(4),12);
    Exit;
  B6645:
    v1 := D.Global(15);
    D.ResultWord(v1);
    PC := 6650;
    D.Invoke(D.Target(4),12);
    Exit;
  B6650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6651, B6664, B6675, B6680, B6688, B6693, B6700, B6703, B6710, B6713, B6719;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6651: goto B6651;
      6664: goto B6664;
      6675: goto B6675;
      6680: goto B6680;
      6688: goto B6688;
      6693: goto B6693;
      6700: goto B6700;
      6703: goto B6703;
      6710: goto B6710;
      6713: goto B6713;
      6719: goto B6719;
    else D.Trap('invalid continuation') end;
  B6651:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    D.ResultWord(v7);
    PC := 6664;
    D.Enter(87,D.Frame^);
    Exit;
  B6664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(2)<32) and Odd(Cardinal(v4) shr (2 and 31)));
    if v5=0 then begin D.Step(6680); goto B6680 end else begin D.Step(6675); goto B6675 end;
  B6675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(6680); goto B6680 end;
  B6680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 17);
    if v4=0 then begin D.Step(6700); goto B6700 end else begin D.Step(6688); goto B6688 end;
  B6688:
    D.ResultWord(32);
    PC := 6693;
    D.Invoke(D.Target(5),4);
    Exit;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(6710); goto B6710 end;
  B6700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6703;
    D.Enter(24,D.Frame^);
    Exit;
  B6703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6710;
    D.Invoke(D.Target(6),34);
    Exit;
  B6710:
    PC := 6713;
    D.Invoke(D.Target(6),51);
    Exit;
  B6713:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6719;
    D.Invoke(D.Target(4),8);
    Exit;
  B6719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B6720, B6725;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6720: goto B6720;
      6725: goto B6725;
    else D.Trap('invalid continuation') end;
  B6720:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 6725;
    D.Enter(88,D.Frame^);
    Exit;
  B6725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine126;
  label B6726, B6753, B6754, B6760, B6765, B6771, B6779, B6786, B6790, B6795, B6801, B6806, B6812, B6823, B6825, B6830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6726: goto B6726;
      6753: goto B6753;
      6754: goto B6754;
      6760: goto B6760;
      6765: goto B6765;
      6771: goto B6771;
      6779: goto B6779;
      6786: goto B6786;
      6790: goto B6790;
      6795: goto B6795;
      6801: goto B6801;
      6806: goto B6806;
      6812: goto B6812;
      6823: goto B6823;
      6825: goto B6825;
      6830: goto B6830;
    else D.Trap('invalid continuation') end;
  B6726:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+8)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := Ord(v10 = 2147483520);
    if v11=0 then begin D.Step(6754); goto B6754 end else begin D.Step(6753); goto B6753 end;
  B6753:
    D.ReturnFrame();
    Exit;
  B6754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(6795); goto B6795 end else begin D.Step(6760); goto B6760 end;
  B6760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(6765); goto B6765 end;
  B6765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(6795); goto B6795 end else begin D.Step(6771); goto B6771 end;
  B6771:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(6786); goto B6786 end else begin D.Step(6779); goto B6779 end;
  B6779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],2);
    begin D.Step(6790); goto B6790 end;
  B6786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(6790); goto B6790 end;
  B6790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6765); goto B6765 end;
  B6795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6806); goto B6806 end else begin D.Step(6801); goto B6801 end;
  B6801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6795); goto B6795 end;
  B6806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(6830); goto B6830 end else begin D.Step(6812); goto B6812 end;
  B6812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v6);
    PC := 6823;
    D.Invoke(D.Target(1),26);
    Exit;
  B6823:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6830); goto B6830 end else begin D.Step(6825); goto B6825 end;
  B6825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 5);
    begin D.Step(6830); goto B6830 end;
  B6830:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B6831, B6841, B6848, B6860, B6869, B6874, B6886, B6897, B6900, B6901, B6905, B6918, B6921, B6922, B6925;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6831: goto B6831;
      6841: goto B6841;
      6848: goto B6848;
      6860: goto B6860;
      6869: goto B6869;
      6874: goto B6874;
      6886: goto B6886;
      6897: goto B6897;
      6900: goto B6900;
      6901: goto B6901;
      6905: goto B6905;
      6918: goto B6918;
      6921: goto B6921;
      6922: goto B6922;
      6925: goto B6925;
    else D.Trap('invalid continuation') end;
  B6831:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := 3 and (v4);
    if v5=0 then begin D.Step(6901); goto B6901 end else begin D.Step(6841); goto B6841 end;
  B6841:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(6860); goto B6860 end else begin D.Step(6848); goto B6848 end;
  B6848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    begin D.Step(6886); goto B6886 end;
  B6860:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 4);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 6869;
    D.Enter(24,D.Frame^);
    Exit;
  B6869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 6874;
    D.Enter(87,D.Frame^);
    Exit;
  B6874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6886;
    D.Invoke(D.Target(6),34);
    Exit;
  B6886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(6925); goto B6925 end else begin D.Step(6897); goto B6897 end;
  B6897:
    PC := 6900;
    D.Invoke(D.Target(6),26);
    Exit;
  B6900:
    D.ReturnFrame();
    Exit;
  B6901:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6905;
    D.Enter(24,D.Frame^);
    Exit;
  B6905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),3);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(6922); goto B6922 end else begin D.Step(6918); goto B6918 end;
  B6918:
    PC := 6921;
    D.Invoke(D.Target(6),27);
    Exit;
  B6921:
    D.ReturnFrame();
    Exit;
  B6922:
    PC := 6925;
    D.Invoke(D.Target(6),24);
    Exit;
  B6925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B6926, B6936, B6937, B6943, B6947, B6958, B6964, B6966, B6973, B6980, B6983, B6990, B6996, B7002, B7008, B7013, B7016;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6926: goto B6926;
      6936: goto B6936;
      6937: goto B6937;
      6943: goto B6943;
      6947: goto B6947;
      6958: goto B6958;
      6964: goto B6964;
      6966: goto B6966;
      6973: goto B6973;
      6980: goto B6980;
      6983: goto B6983;
      6990: goto B6990;
      6996: goto B6996;
      7002: goto B7002;
      7008: goto B7008;
      7013: goto B7013;
      7016: goto B7016;
    else D.Trap('invalid continuation') end;
  B6926:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(5),11);
    if v2=0 then begin D.Step(6937); goto B6937 end else begin D.Step(6936); goto B6936 end;
  B6936:
    D.ReturnFrame();
    Exit;
  B6937:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 6943;
    D.Invoke(D.Target(4),7);
    Exit;
  B6943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6947;
    D.Enter(126,D.Frame^);
    Exit;
  B6947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(6966); goto B6966 end else begin D.Step(6958); goto B6958 end;
  B6958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6964;
    D.Enter(127,D.Frame^);
    Exit;
  B6964:
    begin D.Step(6983); goto B6983 end;
  B6966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6983); goto B6983 end else begin D.Step(6973); goto B6973 end;
  B6973:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6983); goto B6983 end else begin D.Step(6980); goto B6980 end;
  B6980:
    PC := 6983;
    D.Invoke(D.Target(6),26);
    Exit;
  B6983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := 3 and not (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6996); goto B6996 end else begin D.Step(6990); goto B6990 end;
  B6990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6996;
    D.Invoke(D.Target(6),52);
    Exit;
  B6996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(7016); goto B7016 end else begin D.Step(7002); goto B7002 end;
  B7002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(7016); goto B7016 end else begin D.Step(7008); goto B7008 end;
  B7008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 7013;
    D.Invoke(D.Target(6),29);
    Exit;
  B7013:
    PC := 7016;
    D.Invoke(D.Target(6),23);
    Exit;
  B7016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B7024, B7036, B7041, B7042, B7050, B7058, B7063, B7065, B7071, B7078, B7080, B7087, B7096, B7099, B7104, B7111, B7116, B7118, B7123, B7136, B7140, B7145, B7148, B7155, B7161, B7166, B7170, B7173, B7176, B7181, B7197, B7200, B7205, B7208, B7211, B7217, B7231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7024: goto B7024;
      7036: goto B7036;
      7041: goto B7041;
      7042: goto B7042;
      7050: goto B7050;
      7058: goto B7058;
      7063: goto B7063;
      7065: goto B7065;
      7071: goto B7071;
      7078: goto B7078;
      7080: goto B7080;
      7087: goto B7087;
      7096: goto B7096;
      7099: goto B7099;
      7104: goto B7104;
      7111: goto B7111;
      7116: goto B7116;
      7118: goto B7118;
      7123: goto B7123;
      7136: goto B7136;
      7140: goto B7140;
      7145: goto B7145;
      7148: goto B7148;
      7155: goto B7155;
      7161: goto B7161;
      7166: goto B7166;
      7170: goto B7170;
      7173: goto B7173;
      7176: goto B7176;
      7181: goto B7181;
      7197: goto B7197;
      7200: goto B7200;
      7205: goto B7205;
      7208: goto B7208;
      7211: goto B7211;
      7217: goto B7217;
      7231: goto B7231;
    else D.Trap('invalid continuation') end;
  B7024:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(5),11);
    if v2=0 then begin D.Step(7042); goto B7042 end else begin D.Step(7036); goto B7036 end;
  B7036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7041;
    D.Enter(1,D.Frame^);
    Exit;
  B7041:
    D.ReturnFrame();
    Exit;
  B7042:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.ResultWord(0);
    PC := 7050;
    D.Invoke(D.Target(6),7);
    Exit;
  B7050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=0 then begin D.Step(7065); goto B7065 end else begin D.Step(7058); goto B7058 end;
  B7058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7063;
    D.Invoke(D.Target(6),42);
    Exit;
  B7063:
    begin D.Step(7123); goto B7123 end;
  B7065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(7080); goto B7080 end else begin D.Step(7071); goto B7071 end;
  B7071:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7078;
    D.Invoke(D.Target(6),37);
    Exit;
  B7078:
    begin D.Step(7123); goto B7123 end;
  B7080:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := 3 and (v2);
    if v3=0 then begin D.Step(7118); goto B7118 end else begin D.Step(7087); goto B7087 end;
  B7087:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7096;
    D.Invoke(D.Target(6),33);
    Exit;
  B7096:
    PC := 7099;
    D.Invoke(D.Target(6),24);
    Exit;
  B7099:
    D.ResultWord(206);
    PC := 7104;
    D.Invoke(D.Target(6),3);
    Exit;
  B7104:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(7123); goto B7123 end else begin D.Step(7111); goto B7111 end;
  B7111:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7116;
    D.Enter(88,D.Frame^);
    Exit;
  B7116:
    begin D.Step(7123); goto B7123 end;
  B7118:
    D.ResultWord(206);
    PC := 7123;
    D.Invoke(D.Target(6),3);
    Exit;
  B7123:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(7148); goto B7148 end else begin D.Step(7136); goto B7136 end;
  B7136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7140;
    D.Invoke(D.Target(6),9);
    Exit;
  B7140:
    D.ResultWord(176);
    PC := 7145;
    D.Invoke(D.Target(6),3);
    Exit;
  B7145:
    PC := 7148;
    D.Invoke(D.Target(6),6);
    Exit;
  B7148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(7197); goto B7197 end else begin D.Step(7155); goto B7155 end;
  B7155:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7161;
    D.Invoke(D.Target(6),7);
    Exit;
  B7161:
    v1 := D.ExternalWord(D.Target(6),3);
    if v1=0 then begin D.Step(7173); goto B7173 end else begin D.Step(7166); goto B7166 end;
  B7166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7173); goto B7173 end else begin D.Step(7170); goto B7170 end;
  B7170:
    PC := 7173;
    D.Invoke(D.Target(6),28);
    Exit;
  B7173:
    PC := 7176;
    D.Invoke(D.Target(6),5);
    Exit;
  B7176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7181;
    D.Invoke(D.Target(4),7);
    Exit;
  B7181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(Int64(v6)+1)] := v9;
    begin D.Step(7211); goto B7211 end;
  B7197:
    PC := 7200;
    D.Invoke(D.Target(6),51);
    Exit;
  B7200:
    v1 := D.ExternalWord(D.Target(6),3);
    if v1=0 then begin D.Step(7208); goto B7208 end else begin D.Step(7205); goto B7205 end;
  B7205:
    D.Trap('TRAP 72');
    Exit;
  B7208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(7211); goto B7211 end;
  B7211:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7217;
    D.Invoke(D.Target(4),8);
    Exit;
  B7217:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Global(16)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 7231;
    D.Invoke(D.Target(4),8);
    Exit;
  B7231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B7232, B7242, B7247, B7248, B7250, B7252, B7258, B7263, B7264, B7266, B7268, B7275, B7280;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7232: goto B7232;
      7242: goto B7242;
      7247: goto B7247;
      7248: goto B7248;
      7250: goto B7250;
      7252: goto B7252;
      7258: goto B7258;
      7263: goto B7263;
      7264: goto B7264;
      7266: goto B7266;
      7268: goto B7268;
      7275: goto B7275;
      7280: goto B7280;
    else D.Trap('invalid continuation') end;
  B7232:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 15);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7248); goto B7248 end end else begin D.Step(7242); goto B7242 end;
  B7242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7247;
    D.Invoke(D.Target(1),26);
    Exit;
  B7247:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7248); goto B7248 end;
  B7248:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7252); goto B7252 end else begin D.Step(7250); goto B7250 end;
  B7250:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 15);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7264); goto B7264 end end else begin D.Step(7258); goto B7258 end;
  B7258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7263;
    D.Invoke(D.Target(1),26);
    Exit;
  B7263:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7264); goto B7264 end;
  B7264:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7268); goto B7268 end else begin D.Step(7266); goto B7266 end;
  B7266:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7280); goto B7280 end else begin D.Step(7275); goto B7275 end;
  B7275:
    D.ResultWord(21);
    PC := 7280;
    D.Invoke(D.Target(5),4);
    Exit;
  B7280:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B7282, B7289, B7290, B7297, B7300, B7301, B7311, B7317, B7320;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7282: goto B7282;
      7289: goto B7289;
      7290: goto B7290;
      7297: goto B7297;
      7300: goto B7300;
      7301: goto B7301;
      7311: goto B7311;
      7317: goto B7317;
      7320: goto B7320;
    else D.Trap('invalid continuation') end;
  B7282:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7290); goto B7290 end else begin D.Step(7289); goto B7289 end;
  B7289:
    D.ReturnFrame();
    Exit;
  B7290:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7301); goto B7301 end else begin D.Step(7297); goto B7297 end;
  B7297:
    PC := 7300;
    D.Invoke(D.Target(6),24);
    Exit;
  B7300:
    D.ReturnFrame();
    Exit;
  B7301:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 7311;
    D.Invoke(D.Target(6),11);
    Exit;
  B7311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7320); goto B7320 end else begin D.Step(7317); goto B7317 end;
  B7317:
    PC := 7320;
    D.Invoke(D.Target(6),23);
    Exit;
  B7320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine130;
  label B7321, B7327, B7331, B7333, B7334, B7344, B7350, B7353;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7321: goto B7321;
      7327: goto B7327;
      7331: goto B7331;
      7333: goto B7333;
      7334: goto B7334;
      7344: goto B7344;
      7350: goto B7350;
      7353: goto B7353;
    else D.Trap('invalid continuation') end;
  B7321:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7331); goto B7331 end end else begin D.Step(7327); goto B7327 end;
  B7327:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(7331); goto B7331 end;
  B7331:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7334); goto B7334 end else begin D.Step(7333); goto B7333 end;
  B7333:
    D.ReturnFrame();
    Exit;
  B7334:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.ResultWord(v5);
    PC := 7344;
    D.Invoke(D.Target(6),11);
    Exit;
  B7344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7353); goto B7353 end else begin D.Step(7350); goto B7350 end;
  B7350:
    PC := 7353;
    D.Invoke(D.Target(6),23);
    Exit;
  B7353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine131;
  label B7354, B7360, B7364, B7366, B7367, B7377, B7382, B7385;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7354: goto B7354;
      7360: goto B7360;
      7364: goto B7364;
      7366: goto B7366;
      7367: goto B7367;
      7377: goto B7377;
      7382: goto B7382;
      7385: goto B7385;
    else D.Trap('invalid continuation') end;
  B7354:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7364); goto B7364 end end else begin D.Step(7360); goto B7360 end;
  B7360:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(7364); goto B7364 end;
  B7364:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7367); goto B7367 end else begin D.Step(7366); goto B7366 end;
  B7366:
    D.ReturnFrame();
    Exit;
  B7367:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 7377;
    D.Invoke(D.Target(6),11);
    Exit;
  B7377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7385); goto B7385 end else begin D.Step(7382); goto B7382 end;
  B7382:
    PC := 7385;
    D.Invoke(D.Target(6),23);
    Exit;
  B7385:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine132;
  label B7386, B7393, B7399, B7408, B7412, B7416, B7420, B7421, B7426, B7430;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7386: goto B7386;
      7393: goto B7393;
      7399: goto B7399;
      7408: goto B7408;
      7412: goto B7412;
      7416: goto B7416;
      7420: goto B7420;
      7421: goto B7421;
      7426: goto B7426;
      7430: goto B7430;
    else D.Trap('invalid continuation') end;
  B7386:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),7);
    D.ResultWord(v2);
    PC := 7393;
    D.Invoke(D.Target(6),18);
    Exit;
  B7393:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 7399;
    D.Invoke(D.Target(6),43);
    Exit;
  B7399:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 16);
    if v5=0 then begin D.Step(7421); goto B7421 end else begin D.Step(7408); goto B7408 end;
  B7408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7412;
    D.Enter(131,v2);
    Exit;
  B7412:
    D.ResultWord(1);
    PC := 7416;
    D.Invoke(D.Target(6),9);
    Exit;
  B7416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7420;
    D.Enter(130,v2);
    Exit;
  B7420:
    D.ReturnFrame();
    Exit;
  B7421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7430); goto B7430 end else begin D.Step(7426); goto B7426 end;
  B7426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7430;
    D.Enter(129,v2);
    Exit;
  B7430:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine133;
  label B7431, B7438, B7440, B7444, B7449, B7454, B7455, B7459, B7465, B7469, B7473, B7478;
  var v1, v2: LongInt;
  begin
    case PC of
      7431: goto B7431;
      7438: goto B7438;
      7440: goto B7440;
      7444: goto B7444;
      7449: goto B7449;
      7454: goto B7454;
      7455: goto B7455;
      7459: goto B7459;
      7465: goto B7465;
      7469: goto B7469;
      7473: goto B7473;
      7478: goto B7478;
    else D.Trap('invalid continuation') end;
  B7431:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 7438;
    D.Invoke(D.Target(1),26);
    Exit;
  B7438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7455); goto B7455 end else begin D.Step(7440); goto B7440 end;
  B7440:
    D.ResultWord(4);
    PC := 7444;
    D.Invoke(D.Target(6),12);
    Exit;
  B7444:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 7449;
    D.Invoke(D.Target(6),14);
    Exit;
  B7449:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 7454;
    D.Invoke(D.Target(6),12);
    Exit;
  B7454:
    D.ReturnFrame();
    Exit;
  B7455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7459;
    D.Invoke(D.Target(1),28);
    Exit;
  B7459:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(7478); goto B7478 end else begin D.Step(7465); goto B7465 end;
  B7465:
    D.ResultWord(1);
    PC := 7469;
    D.Invoke(D.Target(6),12);
    Exit;
  B7469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7473;
    D.Invoke(D.Target(6),13);
    Exit;
  B7473:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 7478;
    D.Invoke(D.Target(6),12);
    Exit;
  B7478:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine134;
  label B7479, B7491, B7499, B7502, B7508, B7509, B7514, B7517, B7522, B7527, B7528, B7533, B7534, B7545, B7553, B7557, B7558, B7563;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7479: goto B7479;
      7491: goto B7491;
      7499: goto B7499;
      7502: goto B7502;
      7508: goto B7508;
      7509: goto B7509;
      7514: goto B7514;
      7517: goto B7517;
      7522: goto B7522;
      7527: goto B7527;
      7528: goto B7528;
      7533: goto B7533;
      7534: goto B7534;
      7545: goto B7545;
      7553: goto B7553;
      7557: goto B7557;
      7558: goto B7558;
      7563: goto B7563;
    else D.Trap('invalid continuation') end;
  B7479:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.ExternalWord(D.Target(1),15);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(7534); goto B7534 end else begin D.Step(7491); goto B7491 end;
  B7491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7499); goto B7499 end;
  B7499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7502;
    D.Enter(96,D.Frame^);
    Exit;
  B7502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 7508;
    D.Enter(133,v4);
    Exit;
  B7508:
    D.ReturnFrame();
    Exit;
  B7509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 7514;
    D.Invoke(D.Target(1),23);
    Exit;
  B7514:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7528); goto B7528 end else begin D.Step(7517); goto B7517 end;
  B7517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 7522;
    D.Invoke(D.Target(1),28);
    Exit;
  B7522:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 7527;
    D.Invoke(D.Target(6),9);
    Exit;
  B7527:
    D.ReturnFrame();
    Exit;
  B7528:
    D.ResultWord(21);
    PC := 7533;
    D.Invoke(D.Target(5),4);
    Exit;
  B7533:
    D.ReturnFrame();
    Exit;
  B7534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(98304) shr (v3 and 31)));
    if v4=0 then begin D.Step(7558); goto B7558 end else begin D.Step(7545); goto B7545 end;
  B7545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 7553;
    D.Invoke(D.Target(1),46);
    Exit;
  B7553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7557;
    D.Enter(97,D.Frame^);
    Exit;
  B7557:
    D.ReturnFrame();
    Exit;
  B7558:
    D.ResultWord(21);
    PC := 7563;
    D.Invoke(D.Target(5),4);
    Exit;
  B7563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine135;
  label B7564, B7577, B7585, B7592, B7599, B7603, B7612, B7614, B7617, B7622, B7625, B7629, B7632, B7640, B7646, B7650;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7564: goto B7564;
      7577: goto B7577;
      7585: goto B7585;
      7592: goto B7592;
      7599: goto B7599;
      7603: goto B7603;
      7612: goto B7612;
      7614: goto B7614;
      7617: goto B7617;
      7622: goto B7622;
      7625: goto B7625;
      7629: goto B7629;
      7632: goto B7632;
      7640: goto B7640;
      7646: goto B7646;
      7650: goto B7650;
    else D.Trap('invalid continuation') end;
  B7564:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.ExternalWord(D.Target(1),15);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(7585); goto B7585 end else begin D.Step(7577); goto B7577 end;
  B7577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 7585;
    D.Invoke(D.Target(1),46);
    Exit;
  B7585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(7614); goto B7614 end else begin D.Step(7592); goto B7592 end;
  B7592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7599;
    D.Invoke(D.Target(6),33);
    Exit;
  B7599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7603;
    D.Enter(131,v2);
    Exit;
  B7603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 7612;
    D.Invoke(D.Target(6),33);
    Exit;
  B7612:
    begin D.Step(7632); goto B7632 end;
  B7614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7617;
    D.Enter(93,D.Frame^);
    Exit;
  B7617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7632); goto B7632 end else begin D.Step(7622); goto B7622 end;
  B7622:
    PC := 7625;
    D.Invoke(D.Target(6),24);
    Exit;
  B7625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7629;
    D.Enter(131,v2);
    Exit;
  B7629:
    PC := 7632;
    D.Invoke(D.Target(6),25);
    Exit;
  B7632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(1),15);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7646); goto B7646 end else begin D.Step(7640); goto B7640 end;
  B7640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 7646;
    D.Enter(133,v4);
    Exit;
  B7646:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 7650;
    D.Enter(130,v2);
    Exit;
  B7650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B7651, B7676, B7682, B7687, B7693, B7694, B7700, B7705, B7711, B7712, B7716, B7719, B7721, B7727, B7732, B7734, B7744, B7749, B7751, B7754, B7757, B7763, B7764, B7771, B7774, B7779, B7781, B7784, B7788, B7791, B7793, B7796, B7799, B7806, B7812, B7814, B7822, B7827, B7829, B7835, B7843, B7851, B7855, B7861, B7863, B7865, B7870, B7872, B7880, B7886, B7888, B7894, B7900, B7902, B7908, B7913, B7916, B7922, B7927, B7930, B7936;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7651: goto B7651;
      7676: goto B7676;
      7682: goto B7682;
      7687: goto B7687;
      7693: goto B7693;
      7694: goto B7694;
      7700: goto B7700;
      7705: goto B7705;
      7711: goto B7711;
      7712: goto B7712;
      7716: goto B7716;
      7719: goto B7719;
      7721: goto B7721;
      7727: goto B7727;
      7732: goto B7732;
      7734: goto B7734;
      7744: goto B7744;
      7749: goto B7749;
      7751: goto B7751;
      7754: goto B7754;
      7757: goto B7757;
      7763: goto B7763;
      7764: goto B7764;
      7771: goto B7771;
      7774: goto B7774;
      7779: goto B7779;
      7781: goto B7781;
      7784: goto B7784;
      7788: goto B7788;
      7791: goto B7791;
      7793: goto B7793;
      7796: goto B7796;
      7799: goto B7799;
      7806: goto B7806;
      7812: goto B7812;
      7814: goto B7814;
      7822: goto B7822;
      7827: goto B7827;
      7829: goto B7829;
      7835: goto B7835;
      7843: goto B7843;
      7851: goto B7851;
      7855: goto B7855;
      7861: goto B7861;
      7863: goto B7863;
      7865: goto B7865;
      7870: goto B7870;
      7872: goto B7872;
      7880: goto B7880;
      7886: goto B7886;
      7888: goto B7888;
      7894: goto B7894;
      7900: goto B7900;
      7902: goto B7902;
      7908: goto B7908;
      7913: goto B7913;
      7916: goto B7916;
      7922: goto B7922;
      7927: goto B7927;
      7930: goto B7930;
      7936: goto B7936;
    else D.Trap('invalid continuation') end;
  B7651:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v9 = 18);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord((Cardinal(0)<32) and Odd(Cardinal(v12) shr (0 and 31)));
    if v13=0 then begin D.Step(7721); goto B7721 end else begin D.Step(7676); goto B7676 end;
  B7676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(7694); goto B7694 end else begin D.Step(7682); goto B7682 end;
  B7682:
    D.ResultWord(29);
    PC := 7687;
    D.Invoke(D.Target(5),4);
    Exit;
  B7687:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7693;
    D.Invoke(D.Target(4),8);
    Exit;
  B7693:
    D.ReturnFrame();
    Exit;
  B7694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(7712); goto B7712 end else begin D.Step(7700); goto B7700 end;
  B7700:
    D.ResultWord(27);
    PC := 7705;
    D.Invoke(D.Target(5),4);
    Exit;
  B7705:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7711;
    D.Invoke(D.Target(4),8);
    Exit;
  B7711:
    D.ReturnFrame();
    Exit;
  B7712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7764); goto B7764 end else begin D.Step(7716); goto B7716 end;
  B7716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7719;
    D.Enter(92,D.Frame^);
    Exit;
  B7719:
    begin D.Step(7764); goto B7764 end;
  B7721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(7764); goto B7764 end else begin D.Step(7727); goto B7727 end;
  B7727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 7732;
    D.Invoke(D.Target(1),26);
    Exit;
  B7732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7764); goto B7764 end else begin D.Step(7734); goto B7734 end;
  B7734:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(98304) shr (v2 and 31)));
    if v3=0 then begin D.Step(7764); goto B7764 end else begin D.Step(7744); goto B7744 end;
  B7744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 7749;
    D.Invoke(D.Target(1),26);
    Exit;
  B7749:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7764); goto B7764 end else begin D.Step(7751); goto B7751 end;
  B7751:
    PC := 7754;
    D.Invoke(D.Target(6),8);
    Exit;
  B7754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7757;
    D.Enter(132,D.Frame^);
    Exit;
  B7757:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7763;
    D.Invoke(D.Target(4),8);
    Exit;
  B7763:
    D.ReturnFrame();
    Exit;
  B7764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 16);
    if v3=0 then begin D.Step(7793); goto B7793 end else begin D.Step(7771); goto B7771 end;
  B7771:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(7781); goto B7781 end else begin D.Step(7774); goto B7774 end;
  B7774:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7779;
    D.Enter(135,D.Frame^);
    Exit;
  B7779:
    begin D.Step(7930); goto B7930 end;
  B7781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7784;
    D.Enter(131,D.Frame^);
    Exit;
  B7784:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7788;
    D.Enter(134,D.Frame^);
    Exit;
  B7788:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7791;
    D.Enter(130,D.Frame^);
    Exit;
  B7791:
    begin D.Step(7930); goto B7930 end;
  B7793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(7799); goto B7799 end else begin D.Step(7796); goto B7796 end;
  B7796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7799;
    D.Enter(95,D.Frame^);
    Exit;
  B7799:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(1),15);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7814); goto B7814 end else begin D.Step(7806); goto B7806 end;
  B7806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 7812;
    D.Invoke(D.Target(1),25);
    Exit;
  B7812:
    begin D.Step(7922); goto B7922 end;
  B7814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),15);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7829); goto B7829 end else begin D.Step(7822); goto B7822 end;
  B7822:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 7827;
    D.Invoke(D.Target(1),25);
    Exit;
  B7827:
    begin D.Step(7922); goto B7922 end;
  B7829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(7872); goto B7872 end else begin D.Step(7835); goto B7835 end;
  B7835:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.ExternalWord(D.Target(1),15);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7872); goto B7872 end else begin D.Step(7843); goto B7843 end;
  B7843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7863); goto B7863 end end else begin D.Step(7851); goto B7851 end;
  B7851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7855;
    D.Invoke(D.Target(1),28);
    Exit;
  B7855:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 7861;
    D.Invoke(D.Target(1),28);
    Exit;
  B7861:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    D.ResultWord(v4);
    begin D.Step(7863); goto B7863 end;
  B7863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7922); goto B7922 end else begin D.Step(7865); goto B7865 end;
  B7865:
    D.ResultWord(21);
    PC := 7870;
    D.Invoke(D.Target(5),4);
    Exit;
  B7870:
    begin D.Step(7922); goto B7922 end;
  B7872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    if v3=0 then begin D.Step(7888); goto B7888 end else begin D.Step(7880); goto B7880 end;
  B7880:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7886;
    D.Invoke(D.Target(1),48);
    Exit;
  B7886:
    begin D.Step(7922); goto B7922 end;
  B7888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(7902); goto B7902 end else begin D.Step(7894); goto B7894 end;
  B7894:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7900;
    D.Invoke(D.Target(1),46);
    Exit;
  B7900:
    begin D.Step(7922); goto B7922 end;
  B7902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(7916); goto B7916 end else begin D.Step(7908); goto B7908 end;
  B7908:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7913;
    D.Enter(128,D.Frame^);
    Exit;
  B7913:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7922); goto B7922 end else begin D.Step(7916); goto B7916 end;
  B7916:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7922;
    D.Invoke(D.Target(1),46);
    Exit;
  B7922:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(7930); goto B7930 end else begin D.Step(7927); goto B7927 end;
  B7927:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7930;
    D.Enter(129,D.Frame^);
    Exit;
  B7930:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 7936;
    D.Invoke(D.Target(4),8);
    Exit;
  B7936:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B7937, B7942, B7943, B7950, B7963, B7972, B7981, B7982, B7989, B7993, B7996, B7999;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7937: goto B7937;
      7942: goto B7942;
      7943: goto B7943;
      7950: goto B7950;
      7963: goto B7963;
      7972: goto B7972;
      7981: goto B7981;
      7982: goto B7982;
      7989: goto B7989;
      7993: goto B7993;
      7996: goto B7996;
      7999: goto B7999;
    else D.Trap('invalid continuation') end;
  B7937:
    v1 := D.ExternalWord(D.Target(5),11);
    if v1=0 then begin D.Step(7943); goto B7943 end else begin D.Step(7942); goto B7942 end;
  B7942:
    D.ReturnFrame();
    Exit;
  B7943:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 7950;
    D.Invoke(D.Target(6),52);
    Exit;
  B7950:
    v1 := D.Words[D.Global(16)];
    v2 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.ExternalWord(D.Target(6),3);
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(7982); goto B7982 end else begin D.Step(7963); goto B7963 end;
  B7963:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (33);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7982); goto B7982 end else begin D.Step(7972); goto B7972 end;
  B7972:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    PC := 7981;
    D.Invoke(D.Target(6),5);
    Exit;
  B7981:
    D.ReturnFrame();
    Exit;
  B7982:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(7993); goto B7993 end else begin D.Step(7989); goto B7989 end;
  B7989:
    D.ResultWord(0);
    PC := 7993;
    D.Invoke(D.Target(6),7);
    Exit;
  B7993:
    PC := 7996;
    D.Invoke(D.Target(6),5);
    Exit;
  B7996:
    PC := 7999;
    D.Invoke(D.Target(6),5);
    Exit;
  B7999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B8000, B8011, B8017, B8018, B8028, B8034, B8043, B8046, B8054, B8061, B8063, B8070, B8076, B8082, B8085, B8087, B8092, B8095, B8097, B8104, B8109, B8111, B8117, B8123, B8128, B8134, B8135, B8141, B8146, B8152, B8153, B8161, B8164, B8171, B8177, B8180, B8188, B8192, B8194, B8202, B8205, B8213, B8219, B8221, B8227, B8232, B8233, B8235, B8241, B8248, B8251, B8253, B8260, B8266, B8271, B8276, B8279, B8282, B8285, B8288, B8290, B8296, B8299, B8304, B8310;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8000: goto B8000;
      8011: goto B8011;
      8017: goto B8017;
      8018: goto B8018;
      8028: goto B8028;
      8034: goto B8034;
      8043: goto B8043;
      8046: goto B8046;
      8054: goto B8054;
      8061: goto B8061;
      8063: goto B8063;
      8070: goto B8070;
      8076: goto B8076;
      8082: goto B8082;
      8085: goto B8085;
      8087: goto B8087;
      8092: goto B8092;
      8095: goto B8095;
      8097: goto B8097;
      8104: goto B8104;
      8109: goto B8109;
      8111: goto B8111;
      8117: goto B8117;
      8123: goto B8123;
      8128: goto B8128;
      8134: goto B8134;
      8135: goto B8135;
      8141: goto B8141;
      8146: goto B8146;
      8152: goto B8152;
      8153: goto B8153;
      8161: goto B8161;
      8164: goto B8164;
      8171: goto B8171;
      8177: goto B8177;
      8180: goto B8180;
      8188: goto B8188;
      8192: goto B8192;
      8194: goto B8194;
      8202: goto B8202;
      8205: goto B8205;
      8213: goto B8213;
      8219: goto B8219;
      8221: goto B8221;
      8227: goto B8227;
      8232: goto B8232;
      8233: goto B8233;
      8235: goto B8235;
      8241: goto B8241;
      8248: goto B8248;
      8251: goto B8251;
      8253: goto B8253;
      8260: goto B8260;
      8266: goto B8266;
      8271: goto B8271;
      8276: goto B8276;
      8279: goto B8279;
      8282: goto B8282;
      8285: goto B8285;
      8288: goto B8288;
      8290: goto B8290;
      8296: goto B8296;
      8299: goto B8299;
      8304: goto B8304;
      8310: goto B8310;
    else D.Trap('invalid continuation') end;
  B8000:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(5),11);
    if v3=0 then begin D.Step(8018); goto B8018 end else begin D.Step(8011); goto B8011 end;
  B8011:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8017;
    D.Invoke(D.Target(4),8);
    Exit;
  B8017:
    D.ReturnFrame();
    Exit;
  B8018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((Cardinal(1)<32) and Odd(Cardinal(v5) shr (1 and 31)));
    if v6=0 then begin D.Step(8097); goto B8097 end else begin D.Step(8028); goto B8028 end;
  B8028:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8097); goto B8097 end else begin D.Step(8034); goto B8034 end;
  B8034:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    PC := 8043;
    D.Invoke(D.Target(6),6);
    Exit;
  B8043:
    PC := 8046;
    D.Invoke(D.Target(6),6);
    Exit;
  B8046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    if v3=0 then begin D.Step(8063); goto B8063 end else begin D.Step(8054); goto B8054 end;
  B8054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8061;
    D.Invoke(D.Target(1),48);
    Exit;
  B8061:
    begin D.Step(8070); goto B8070 end;
  B8063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8070;
    D.Invoke(D.Target(1),46);
    Exit;
  B8070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(8092); goto B8092 end else begin D.Step(8076); goto B8076 end;
  B8076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(8087); goto B8087 end else begin D.Step(8082); goto B8082 end;
  B8082:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8085;
    D.Enter(92,D.Frame^);
    Exit;
  B8085:
    begin D.Step(8092); goto B8092 end;
  B8087:
    D.ResultWord(21);
    PC := 8092;
    D.Invoke(D.Target(5),4);
    Exit;
  B8092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8095;
    D.Enter(96,D.Frame^);
    Exit;
  B8095:
    begin D.Step(8304); goto B8304 end;
  B8097:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(8111); goto B8111 end else begin D.Step(8104); goto B8104 end;
  B8104:
    D.ResultWord(49);
    PC := 8109;
    D.Invoke(D.Target(5),4);
    Exit;
  B8109:
    begin D.Step(8304); goto B8304 end;
  B8111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(8164); goto B8164 end else begin D.Step(8117); goto B8117 end;
  B8117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(8135); goto B8135 end else begin D.Step(8123); goto B8123 end;
  B8123:
    D.ResultWord(29);
    PC := 8128;
    D.Invoke(D.Target(5),4);
    Exit;
  B8128:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8134;
    D.Invoke(D.Target(4),8);
    Exit;
  B8134:
    D.ReturnFrame();
    Exit;
  B8135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(8153); goto B8153 end else begin D.Step(8141); goto B8141 end;
  B8141:
    D.ResultWord(27);
    PC := 8146;
    D.Invoke(D.Target(5),4);
    Exit;
  B8146:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8152;
    D.Invoke(D.Target(4),8);
    Exit;
  B8152:
    D.ReturnFrame();
    Exit;
  B8153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(8164); goto B8164 end else begin D.Step(8161); goto B8161 end;
  B8161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8164;
    D.Enter(92,D.Frame^);
    Exit;
  B8164:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),15);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8194); goto B8194 end else begin D.Step(8171); goto B8171 end;
  B8171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(8180); goto B8180 end else begin D.Step(8177); goto B8177 end;
  B8177:
    D.Trap('TRAP 72');
    Exit;
  B8180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(8241); goto B8241 end else begin D.Step(8188); goto B8188 end;
  B8188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8192;
    D.Enter(94,D.Frame^);
    Exit;
  B8192:
    begin D.Step(8241); goto B8241 end;
  B8194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(8205); goto B8205 end else begin D.Step(8202); goto B8202 end;
  B8202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8205;
    D.Enter(95,D.Frame^);
    Exit;
  B8205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(12288) shr (v2 and 31)));
    if v3=0 then begin D.Step(8221); goto B8221 end else begin D.Step(8213); goto B8213 end;
  B8213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8219;
    D.Invoke(D.Target(1),48);
    Exit;
  B8219:
    begin D.Step(8241); goto B8241 end;
  B8221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8233); goto B8233 end end else begin D.Step(8227); goto B8227 end;
  B8227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8232;
    D.Enter(128,D.Frame^);
    Exit;
  B8232:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(8233); goto B8233 end;
  B8233:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8241); goto B8241 end else begin D.Step(8235); goto B8235 end;
  B8235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8241;
    D.Invoke(D.Target(1),46);
    Exit;
  B8241:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(8253); goto B8253 end else begin D.Step(8248); goto B8248 end;
  B8248:
    PC := 8251;
    D.Invoke(D.Target(6),24);
    Exit;
  B8251:
    begin D.Step(8299); goto B8299 end;
  B8253:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(8290); goto B8290 end else begin D.Step(8260); goto B8260 end;
  B8260:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 8266;
    D.Invoke(D.Target(6),9);
    Exit;
  B8266:
    D.ResultWord(240);
    PC := 8271;
    D.Invoke(D.Target(6),3);
    Exit;
  B8271:
    D.ResultWord(80);
    PC := 8276;
    D.Invoke(D.Target(6),3);
    Exit;
  B8276:
    PC := 8279;
    D.Invoke(D.Target(6),6);
    Exit;
  B8279:
    PC := 8282;
    D.Invoke(D.Target(6),6);
    Exit;
  B8282:
    PC := 8285;
    D.Invoke(D.Target(6),6);
    Exit;
  B8285:
    PC := 8288;
    D.Invoke(D.Target(6),23);
    Exit;
  B8288:
    begin D.Step(8299); goto B8299 end;
  B8290:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 8296;
    D.Invoke(D.Target(6),11);
    Exit;
  B8296:
    PC := 8299;
    D.Invoke(D.Target(6),23);
    Exit;
  B8299:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(8304); goto B8304 end;
  B8304:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8310;
    D.Invoke(D.Target(4),8);
    Exit;
  B8310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B8311, B8318, B8323, B8325, B8326, B8332, B8336, B8341, B8342, B8352, B8355, B8358, B8361, B8369, B8380, B8386, B8393, B8397, B8401, B8408, B8414, B8418, B8425, B8430, B8433, B8440, B8443, B8446, B8448, B8451, B8455, B8457, B8461, B8466, B8469, B8472, B8475, B8481, B8485, B8490, B8493, B8499, B8507;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8311: goto B8311;
      8318: goto B8318;
      8323: goto B8323;
      8325: goto B8325;
      8326: goto B8326;
      8332: goto B8332;
      8336: goto B8336;
      8341: goto B8341;
      8342: goto B8342;
      8352: goto B8352;
      8355: goto B8355;
      8358: goto B8358;
      8361: goto B8361;
      8369: goto B8369;
      8380: goto B8380;
      8386: goto B8386;
      8393: goto B8393;
      8397: goto B8397;
      8401: goto B8401;
      8408: goto B8408;
      8414: goto B8414;
      8418: goto B8418;
      8425: goto B8425;
      8430: goto B8430;
      8433: goto B8433;
      8440: goto B8440;
      8443: goto B8443;
      8446: goto B8446;
      8448: goto B8448;
      8451: goto B8451;
      8455: goto B8455;
      8457: goto B8457;
      8461: goto B8461;
      8466: goto B8466;
      8469: goto B8469;
      8472: goto B8472;
      8475: goto B8475;
      8481: goto B8481;
      8485: goto B8485;
      8490: goto B8490;
      8493: goto B8493;
      8499: goto B8499;
      8507: goto B8507;
    else D.Trap('invalid continuation') end;
  B8311:
    D.Reserve(4);
    v1 := D.ExternalWord(D.Target(5),11);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8323); goto B8323 end end else begin D.Step(8318); goto B8318 end;
  B8318:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    D.ResultWord(v3);
    begin D.Step(8323); goto B8323 end;
  B8323:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8326); goto B8326 end else begin D.Step(8325); goto B8325 end;
  B8325:
    D.ReturnFrame();
    Exit;
  B8326:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8342); goto B8342 end else begin D.Step(8332); goto B8332 end;
  B8332:
    D.ResultWord(2147483520);
    PC := 8336;
    D.Invoke(D.Target(6),9);
    Exit;
  B8336:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8341;
    D.Invoke(D.Target(6),9);
    Exit;
  B8341:
    D.ReturnFrame();
    Exit;
  B8342:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8358); goto B8358 end else begin D.Step(8352); goto B8352 end;
  B8352:
    PC := 8355;
    D.Invoke(D.Target(6),4);
    Exit;
  B8355:
    PC := 8358;
    D.Invoke(D.Target(6),6);
    Exit;
  B8358:
    PC := 8361;
    D.Invoke(D.Target(6),49);
    Exit;
  B8361:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    PC := 8369;
    D.Invoke(D.Target(6),7);
    Exit;
  B8369:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord((Cardinal(5)<32) and Odd(Cardinal(v4) shr (5 and 31)));
    if v5=0 then begin D.Step(8386); goto B8386 end else begin D.Step(8380); goto B8380 end;
  B8380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(8386); goto B8386 end;
  B8386:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(8414); goto B8414 end else begin D.Step(8393); goto B8393 end;
  B8393:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 8397;
    D.Enter(87,D.Frame^);
    Exit;
  B8397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8401;
    D.Invoke(D.Target(6),29);
    Exit;
  B8401:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8408;
    D.Invoke(D.Target(6),34);
    Exit;
  B8408:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 8414;
    D.Invoke(D.Target(6),53);
    Exit;
  B8414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8418;
    D.Invoke(D.Target(6),7);
    Exit;
  B8418:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(8448); goto B8448 end else begin D.Step(8425); goto B8425 end;
  B8425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8433); goto B8433 end else begin D.Step(8430); goto B8430 end;
  B8430:
    PC := 8433;
    D.Invoke(D.Target(6),26);
    Exit;
  B8433:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8440;
    D.Invoke(D.Target(6),33);
    Exit;
  B8440:
    PC := 8443;
    D.Invoke(D.Target(6),23);
    Exit;
  B8443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8446;
    D.Enter(88,D.Frame^);
    Exit;
  B8446:
    begin D.Step(8475); goto B8475 end;
  B8448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8457); goto B8457 end else begin D.Step(8451); goto B8451 end;
  B8451:
    D.ResultWord(0);
    PC := 8455;
    D.Invoke(D.Target(6),29);
    Exit;
  B8455:
    begin D.Step(8475); goto B8475 end;
  B8457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8461;
    D.Invoke(D.Target(6),29);
    Exit;
  B8461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8472); goto B8472 end else begin D.Step(8466); goto B8466 end;
  B8466:
    PC := 8469;
    D.Invoke(D.Target(6),27);
    Exit;
  B8469:
    PC := 8472;
    D.Invoke(D.Target(6),25);
    Exit;
  B8472:
    PC := 8475;
    D.Invoke(D.Target(6),23);
    Exit;
  B8475:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 8481;
    D.Invoke(D.Target(6),53);
    Exit;
  B8481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8493); goto B8493 end else begin D.Step(8485); goto B8485 end;
  B8485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(8493); goto B8493 end else begin D.Step(8490); goto B8490 end;
  B8490:
    PC := 8493;
    D.Invoke(D.Target(6),28);
    Exit;
  B8493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 8499;
    D.Invoke(D.Target(6),7);
    Exit;
  B8499:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 8507;
    D.Invoke(D.Target(6),9);
    Exit;
  B8507:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B8512, B8523, B8526, B8532, B8557, B8560, B8567, B8571, B8573, B8579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8512: goto B8512;
      8523: goto B8523;
      8526: goto B8526;
      8532: goto B8532;
      8557: goto B8557;
      8560: goto B8560;
      8567: goto B8567;
      8571: goto B8571;
      8573: goto B8573;
      8579: goto B8579;
    else D.Trap('invalid continuation') end;
  B8512:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(8526); goto B8526 end else begin D.Step(8523); goto B8523 end;
  B8523:
    D.Trap('TRAP 72');
    Exit;
  B8526:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8532;
    D.Invoke(D.Target(4),7);
    Exit;
  B8532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+2)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := -(6);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(8560); goto B8560 end else begin D.Step(8557); goto B8557 end;
  B8557:
    PC := 8560;
    D.Invoke(D.Target(6),49);
    Exit;
  B8560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(40448) shr (v1 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8571); goto B8571 end end else begin D.Step(8567); goto B8567 end;
  B8567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(6);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(8571); goto B8571 end;
  B8571:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8579); goto B8579 end else begin D.Step(8573); goto B8573 end;
  B8573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 8579;
    D.Invoke(D.Target(6),54);
    Exit;
  B8579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B8580, B8599, B8607, B8610, B8613, B8615, B8623, B8630, B8637, B8646, B8648, B8651, B8654, B8658, B8664, B8667, B8672, B8676, B8678, B8681, B8683, B8689, B8692, B8694, B8698, B8701, B8704, B8706, B8714, B8719, B8721, B8729, B8732, B8735, B8737, B8745, B8750, B8753, B8755, B8756, B8761, B8767, B8774, B8782, B8791, B8802, B8804, B8808;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8580: goto B8580;
      8599: goto B8599;
      8607: goto B8607;
      8610: goto B8610;
      8613: goto B8613;
      8615: goto B8615;
      8623: goto B8623;
      8630: goto B8630;
      8637: goto B8637;
      8646: goto B8646;
      8648: goto B8648;
      8651: goto B8651;
      8654: goto B8654;
      8658: goto B8658;
      8664: goto B8664;
      8667: goto B8667;
      8672: goto B8672;
      8676: goto B8676;
      8678: goto B8678;
      8681: goto B8681;
      8683: goto B8683;
      8689: goto B8689;
      8692: goto B8692;
      8694: goto B8694;
      8698: goto B8698;
      8701: goto B8701;
      8704: goto B8704;
      8706: goto B8706;
      8714: goto B8714;
      8719: goto B8719;
      8721: goto B8721;
      8729: goto B8729;
      8732: goto B8732;
      8735: goto B8735;
      8737: goto B8737;
      8745: goto B8745;
      8750: goto B8750;
      8753: goto B8753;
      8755: goto B8755;
      8756: goto B8756;
      8761: goto B8761;
      8767: goto B8767;
      8774: goto B8774;
      8782: goto B8782;
      8791: goto B8791;
      8802: goto B8802;
      8804: goto B8804;
      8808: goto B8808;
    else D.Trap('invalid continuation') end;
  B8580:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+221;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(17)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(8761); goto B8761 end else begin D.Step(8599); goto B8599 end;
  B8599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := Ord((v2>=0) and (v2<=10));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8755); goto B8755 end else begin D.Step(8607); goto B8607 end;
  B8607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8613;
    D.Enter(92,D.Frame^);
    Exit;
  B8613:
    begin D.Step(8756); goto B8756 end;
  B8615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(8678); goto B8678 end else begin D.Step(8623); goto B8623 end;
  B8623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(8648); goto B8648 end else begin D.Step(8630); goto B8630 end;
  B8630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8637;
    D.Invoke(D.Target(6),35);
    Exit;
  B8637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 8646;
    D.Invoke(D.Target(6),35);
    Exit;
  B8646:
    begin D.Step(8658); goto B8658 end;
  B8648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8651;
    D.Enter(95,D.Frame^);
    Exit;
  B8651:
    PC := 8654;
    D.Invoke(D.Target(6),23);
    Exit;
  B8654:
    D.ResultWord(1);
    PC := 8658;
    D.Invoke(D.Target(6),12);
    Exit;
  B8658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(7);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8756); goto B8756 end else begin D.Step(8664); goto B8664 end;
  B8664:
    PC := 8667;
    D.Invoke(D.Target(6),23);
    Exit;
  B8667:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8672;
    D.Invoke(D.Target(6),9);
    Exit;
  B8672:
    D.ResultWord(0);
    PC := 8676;
    D.Invoke(D.Target(6),11);
    Exit;
  B8676:
    begin D.Step(8756); goto B8756 end;
  B8678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8681;
    D.Enter(92,D.Frame^);
    Exit;
  B8681:
    begin D.Step(8756); goto B8756 end;
  B8683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8689); goto B8689 end;
  B8689:
    PC := 8692;
    D.Invoke(D.Target(6),8);
    Exit;
  B8692:
    begin D.Step(8756); goto B8756 end;
  B8694:
    D.ResultWord(1);
    PC := 8698;
    D.Invoke(D.Target(6),16);
    Exit;
  B8698:
    PC := 8701;
    D.Invoke(D.Target(6),51);
    Exit;
  B8701:
    PC := 8704;
    D.Invoke(D.Target(6),49);
    Exit;
  B8704:
    begin D.Step(8756); goto B8756 end;
  B8706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(8721); goto B8721 end else begin D.Step(8714); goto B8714 end;
  B8714:
    D.ResultWord(21);
    PC := 8719;
    D.Invoke(D.Target(5),4);
    Exit;
  B8719:
    begin D.Step(8756); goto B8756 end;
  B8721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8756); goto B8756 end else begin D.Step(8729); goto B8729 end;
  B8729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8732;
    D.Enter(95,D.Frame^);
    Exit;
  B8732:
    PC := 8735;
    D.Invoke(D.Target(6),23);
    Exit;
  B8735:
    begin D.Step(8756); goto B8756 end;
  B8737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(8750); goto B8750 end else begin D.Step(8745); goto B8745 end;
  B8745:
    D.ResultWord(21);
    PC := 8750;
    D.Invoke(D.Target(5),4);
    Exit;
  B8750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8753;
    D.Enter(95,D.Frame^);
    Exit;
  B8753:
    begin D.Step(8756); goto B8756 end;
  B8755:
    v1 := D.Argument();
    begin D.Step(8756); goto B8756 end;
  B8756:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B8761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(10);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8808); goto B8808 end else begin D.Step(8767); goto B8767 end;
  B8767:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8808); goto B8808 end else begin D.Step(8774); goto B8774 end;
  B8774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8782;
    D.Invoke(D.Target(1),46);
    Exit;
  B8782:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord((Cardinal(16)<32) and Odd(Cardinal(v3) shr (16 and 31)));
    if v4=0 then begin D.Step(8804); goto B8804 end else begin D.Step(8791); goto B8791 end;
  B8791:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 8802;
    D.Invoke(D.Target(6),34);
    Exit;
  B8802:
    begin D.Step(8808); goto B8808 end;
  B8804:
    D.ResultWord(0);
    PC := 8808;
    D.Invoke(D.Target(6),11);
    Exit;
  B8808:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine137;
  label B8813, B8825, B8830, B8838, B8844, B8848, B8853, B8858, B8863, B8867, B8869, B8875, B8882, B8888;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8813: goto B8813;
      8825: goto B8825;
      8830: goto B8830;
      8838: goto B8838;
      8844: goto B8844;
      8848: goto B8848;
      8853: goto B8853;
      8858: goto B8858;
      8863: goto B8863;
      8867: goto B8867;
      8869: goto B8869;
      8875: goto B8875;
      8882: goto B8882;
      8888: goto B8888;
    else D.Trap('invalid continuation') end;
  B8813:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8825;
    D.Invoke(D.Target(1),46);
    Exit;
  B8825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8838); goto B8838 end else begin D.Step(8830); goto B8830 end;
  B8830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8838;
    D.Invoke(D.Target(1),46);
    Exit;
  B8838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(8848); goto B8848 end else begin D.Step(8844); goto B8844 end;
  B8844:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(8853); goto B8853 end;
  B8848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(8853); goto B8853 end;
  B8853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8875); goto B8875 end else begin D.Step(8858); goto B8858 end;
  B8858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8867); goto B8867 end end else begin D.Step(8863); goto B8863 end;
  B8863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    D.ResultWord(v3);
    begin D.Step(8867); goto B8867 end;
  B8867:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8875); goto B8875 end else begin D.Step(8869); goto B8869 end;
  B8869:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 8875;
    D.Invoke(D.Target(6),55);
    Exit;
  B8875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8882;
    D.Invoke(D.Target(6),85);
    Exit;
  B8882:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 8888;
    D.Invoke(D.Target(6),56);
    Exit;
  B8888:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine138;
  label B8889, B8894, B8896, B8900, B8905, B8906, B8910, B8914, B8917;
  var v1, v2: LongInt;
  begin
    case PC of
      8889: goto B8889;
      8894: goto B8894;
      8896: goto B8896;
      8900: goto B8900;
      8905: goto B8905;
      8906: goto B8906;
      8910: goto B8910;
      8914: goto B8914;
      8917: goto B8917;
    else D.Trap('invalid continuation') end;
  B8889:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 8894;
    D.Invoke(D.Target(1),26);
    Exit;
  B8894:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8906); goto B8906 end else begin D.Step(8896); goto B8896 end;
  B8896:
    D.ResultWord(4);
    PC := 8900;
    D.Invoke(D.Target(6),12);
    Exit;
  B8900:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 8905;
    D.Invoke(D.Target(6),14);
    Exit;
  B8905:
    D.ReturnFrame();
    Exit;
  B8906:
    D.ResultWord(1);
    PC := 8910;
    D.Invoke(D.Target(6),12);
    Exit;
  B8910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8914;
    D.Invoke(D.Target(1),28);
    Exit;
  B8914:
    PC := 8917;
    D.Invoke(D.Target(6),13);
    Exit;
  B8917:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine139;
  label B8918, B8934, B8940, B8943, B8946, B8952, B8956;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8918: goto B8918;
      8934: goto B8934;
      8940: goto B8940;
      8943: goto B8943;
      8946: goto B8946;
      8952: goto B8952;
      8956: goto B8956;
    else D.Trap('invalid continuation') end;
  B8918:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Pool()+232;
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 8934;
    D.Invoke(D.Target(5),1);
    Exit;
  B8934:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 8940;
    D.Invoke(D.Target(1),13);
    Exit;
  B8940:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8946); goto B8946 end else begin D.Step(8943); goto B8943 end;
  B8943:
    D.Trap('TRAP 72');
    Exit;
  B8946:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 8952;
    D.Invoke(D.Target(4),8);
    Exit;
  B8952:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8956;
    D.Enter(1,D.Frame^);
    Exit;
  B8956:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine140;
  label B8957, B8965, B8970, B8971, B8979, B8990, B8993, B8998, B8999, B9010;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8957: goto B8957;
      8965: goto B8965;
      8970: goto B8970;
      8971: goto B8971;
      8979: goto B8979;
      8990: goto B8990;
      8993: goto B8993;
      8998: goto B8998;
      8999: goto B8999;
      9010: goto B9010;
    else D.Trap('invalid continuation') end;
  B8957:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(3)<32) and Odd(Cardinal(v4) shr (3 and 31)));
    if v5=0 then begin D.Step(8971); goto B8971 end else begin D.Step(8965); goto B8965 end;
  B8965:
    D.ResultWord(69);
    PC := 8970;
    D.Invoke(D.Target(5),4);
    Exit;
  B8970:
    D.ReturnFrame();
    Exit;
  B8971:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord((Cardinal(0)<32) and Odd(Cardinal(v4) shr (0 and 31)));
    if v5=0 then begin D.Step(8999); goto B8999 end else begin D.Step(8979); goto B8979 end;
  B8979:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 8990;
    D.Invoke(D.Target(6),33);
    Exit;
  B8990:
    PC := 8993;
    D.Invoke(D.Target(6),24);
    Exit;
  B8993:
    D.ResultWord(206);
    PC := 8998;
    D.Invoke(D.Target(6),3);
    Exit;
  B8998:
    D.ReturnFrame();
    Exit;
  B8999:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 9010;
    D.Invoke(D.Target(6),37);
    Exit;
  B9010:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine141;
  label B9011, B9020, B9025, B9028, B9032, B9036, B9037, B9043, B9048, B9056, B9059, B9064, B9067, B9071, B9075, B9076, B9084, B9090, B9092, B9096, B9098, B9104, B9109, B9112, B9115, B9118, B9121, B9124, B9127;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9011: goto B9011;
      9020: goto B9020;
      9025: goto B9025;
      9028: goto B9028;
      9032: goto B9032;
      9036: goto B9036;
      9037: goto B9037;
      9043: goto B9043;
      9048: goto B9048;
      9056: goto B9056;
      9059: goto B9059;
      9064: goto B9064;
      9067: goto B9067;
      9071: goto B9071;
      9075: goto B9075;
      9076: goto B9076;
      9084: goto B9084;
      9090: goto B9090;
      9092: goto B9092;
      9096: goto B9096;
      9098: goto B9098;
      9104: goto B9104;
      9109: goto B9109;
      9112: goto B9112;
      9115: goto B9115;
      9118: goto B9118;
      9121: goto B9121;
      9124: goto B9124;
      9127: goto B9127;
    else D.Trap('invalid continuation') end;
  B9011:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(9037); goto B9037 end else begin D.Step(9020); goto B9020 end;
  B9020:
    D.ResultWord(177);
    PC := 9025;
    D.Invoke(D.Target(6),3);
    Exit;
  B9025:
    PC := 9028;
    D.Invoke(D.Target(6),6);
    Exit;
  B9028:
    D.ResultWord(2147483520);
    PC := 9032;
    D.Invoke(D.Target(6),9);
    Exit;
  B9032:
    D.ResultWord(0);
    PC := 9036;
    D.Invoke(D.Target(6),11);
    Exit;
  B9036:
    D.ReturnFrame();
    Exit;
  B9037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(9076); goto B9076 end else begin D.Step(9043); goto B9043 end;
  B9043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9076); goto B9076 end else begin D.Step(9048); goto B9048 end;
  B9048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9056;
    D.Invoke(D.Target(1),46);
    Exit;
  B9056:
    PC := 9059;
    D.Invoke(D.Target(6),8);
    Exit;
  B9059:
    D.ResultWord(177);
    PC := 9064;
    D.Invoke(D.Target(6),3);
    Exit;
  B9064:
    PC := 9067;
    D.Invoke(D.Target(6),6);
    Exit;
  B9067:
    D.ResultWord(2147483520);
    PC := 9071;
    D.Invoke(D.Target(6),9);
    Exit;
  B9071:
    D.ResultWord(0);
    PC := 9075;
    D.Invoke(D.Target(6),11);
    Exit;
  B9075:
    D.ReturnFrame();
    Exit;
  B9076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9084;
    D.Invoke(D.Target(1),46);
    Exit;
  B9084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9090;
    D.Invoke(D.Target(1),26);
    Exit;
  B9090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9098); goto B9098 end else begin D.Step(9092); goto B9092 end;
  B9092:
    D.ResultWord(1);
    PC := 9096;
    D.Invoke(D.Target(6),9);
    Exit;
  B9096:
    begin D.Step(9109); goto B9109 end;
  B9098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9104;
    D.Invoke(D.Target(1),28);
    Exit;
  B9104:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 9109;
    D.Invoke(D.Target(6),9);
    Exit;
  B9109:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9112;
    D.Enter(139,v1);
    Exit;
  B9112:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9115;
    D.Enter(140,v1);
    Exit;
  B9115:
    PC := 9118;
    D.Invoke(D.Target(6),6);
    Exit;
  B9118:
    PC := 9121;
    D.Invoke(D.Target(6),6);
    Exit;
  B9121:
    PC := 9124;
    D.Invoke(D.Target(6),6);
    Exit;
  B9124:
    PC := 9127;
    D.Invoke(D.Target(6),6);
    Exit;
  B9127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine142;
  label B9128, B9133, B9140, B9142, B9146, B9148, B9155, B9160, B9163, B9166, B9169, B9172, B9175, B9178;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9128: goto B9128;
      9133: goto B9133;
      9140: goto B9140;
      9142: goto B9142;
      9146: goto B9146;
      9148: goto B9148;
      9155: goto B9155;
      9160: goto B9160;
      9163: goto B9163;
      9166: goto B9166;
      9169: goto B9169;
      9172: goto B9172;
      9175: goto B9175;
      9178: goto B9178;
    else D.Trap('invalid continuation') end;
  B9128:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(0);
    PC := 9133;
    D.Invoke(D.Target(6),9);
    Exit;
  B9133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 9140;
    D.Invoke(D.Target(1),26);
    Exit;
  B9140:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9148); goto B9148 end else begin D.Step(9142); goto B9142 end;
  B9142:
    D.ResultWord(1);
    PC := 9146;
    D.Invoke(D.Target(6),9);
    Exit;
  B9146:
    begin D.Step(9160); goto B9160 end;
  B9148:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 9155;
    D.Invoke(D.Target(1),28);
    Exit;
  B9155:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 9160;
    D.Invoke(D.Target(6),9);
    Exit;
  B9160:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9163;
    D.Enter(139,v1);
    Exit;
  B9163:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9166;
    D.Enter(140,v1);
    Exit;
  B9166:
    PC := 9169;
    D.Invoke(D.Target(6),6);
    Exit;
  B9169:
    PC := 9172;
    D.Invoke(D.Target(6),6);
    Exit;
  B9172:
    PC := 9175;
    D.Invoke(D.Target(6),6);
    Exit;
  B9175:
    PC := 9178;
    D.Invoke(D.Target(6),6);
    Exit;
  B9178:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine143;
  label B9179, B9190, B9197, B9206, B9211;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9179: goto B9179;
      9190: goto B9190;
      9197: goto B9197;
      9206: goto B9206;
      9211: goto B9211;
    else D.Trap('invalid continuation') end;
  B9179:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(1),12);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(9197); goto B9197 end else begin D.Step(9190); goto B9190 end;
  B9190:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(9206); goto B9206 end;
  B9197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9206;
    D.Invoke(D.Target(1),27);
    Exit;
  B9206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9211;
    D.Enter(100,D.Frame^);
    Exit;
  B9211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine136;
  label B9212, B9226, B9231, B9232, B9243, B9246, B9252, B9257, B9265, B9268, B9276, B9281, B9286, B9288, B9293, B9295, B9300, B9305, B9307, B9312, B9315, B9318, B9328, B9333, B9335, B9343, B9350, B9355, B9363, B9368, B9370, B9375, B9378, B9381, B9384, B9389, B9394, B9397, B9400, B9405, B9408, B9412, B9415, B9422, B9428, B9431, B9433, B9436, B9439, B9441, B9449, B9453, B9455, B9460, B9462, B9470, B9473, B9475, B9482, B9488, B9491, B9493, B9496, B9499, B9501, B9506, B9508, B9516, B9524, B9530, B9532, B9536, B9538, B9544, B9549, B9551, B9554, B9557, B9560, B9563, B9565, B9570, B9572, B9580, B9586, B9588, B9592, B9594, B9600, B9604, B9609, B9616, B9625, B9627, B9631, B9633;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9212: goto B9212;
      9226: goto B9226;
      9231: goto B9231;
      9232: goto B9232;
      9243: goto B9243;
      9246: goto B9246;
      9252: goto B9252;
      9257: goto B9257;
      9265: goto B9265;
      9268: goto B9268;
      9276: goto B9276;
      9281: goto B9281;
      9286: goto B9286;
      9288: goto B9288;
      9293: goto B9293;
      9295: goto B9295;
      9300: goto B9300;
      9305: goto B9305;
      9307: goto B9307;
      9312: goto B9312;
      9315: goto B9315;
      9318: goto B9318;
      9328: goto B9328;
      9333: goto B9333;
      9335: goto B9335;
      9343: goto B9343;
      9350: goto B9350;
      9355: goto B9355;
      9363: goto B9363;
      9368: goto B9368;
      9370: goto B9370;
      9375: goto B9375;
      9378: goto B9378;
      9381: goto B9381;
      9384: goto B9384;
      9389: goto B9389;
      9394: goto B9394;
      9397: goto B9397;
      9400: goto B9400;
      9405: goto B9405;
      9408: goto B9408;
      9412: goto B9412;
      9415: goto B9415;
      9422: goto B9422;
      9428: goto B9428;
      9431: goto B9431;
      9433: goto B9433;
      9436: goto B9436;
      9439: goto B9439;
      9441: goto B9441;
      9449: goto B9449;
      9453: goto B9453;
      9455: goto B9455;
      9460: goto B9460;
      9462: goto B9462;
      9470: goto B9470;
      9473: goto B9473;
      9475: goto B9475;
      9482: goto B9482;
      9488: goto B9488;
      9491: goto B9491;
      9493: goto B9493;
      9496: goto B9496;
      9499: goto B9499;
      9501: goto B9501;
      9506: goto B9506;
      9508: goto B9508;
      9516: goto B9516;
      9524: goto B9524;
      9530: goto B9530;
      9532: goto B9532;
      9536: goto B9536;
      9538: goto B9538;
      9544: goto B9544;
      9549: goto B9549;
      9551: goto B9551;
      9554: goto B9554;
      9557: goto B9557;
      9560: goto B9560;
      9563: goto B9563;
      9565: goto B9565;
      9570: goto B9570;
      9572: goto B9572;
      9580: goto B9580;
      9586: goto B9586;
      9588: goto B9588;
      9592: goto B9592;
      9594: goto B9594;
      9600: goto B9600;
      9604: goto B9604;
      9609: goto B9609;
      9616: goto B9616;
      9625: goto B9625;
      9627: goto B9627;
      9631: goto B9631;
      9633: goto B9633;
    else D.Trap('invalid continuation') end;
  B9212:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+234;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(9232); goto B9232 end else begin D.Step(9226); goto B9226 end;
  B9226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9232); goto B9232 end else begin D.Step(9231); goto B9231 end;
  B9231:
    D.ReturnFrame();
    Exit;
  B9232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := Ord((v4>=0) and (v4<=10));
    D.ResultWord(v4);
    if v5=0 then begin PC := 9657; Exit end else begin D.Step(9243); goto B9243 end;
  B9243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 9252;
    D.Invoke(D.Target(1),24);
    Exit;
  B9252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(9268); goto B9268 end else begin D.Step(9257); goto B9257 end;
  B9257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9265;
    D.Invoke(D.Target(1),46);
    Exit;
  B9265:
    PC := 9268;
    D.Invoke(D.Target(6),6);
    Exit;
  B9268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := -(1);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(9295); goto B9295 end else begin D.Step(9276); goto B9276 end;
  B9276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9288); goto B9288 end else begin D.Step(9281); goto B9281 end;
  B9281:
    D.ResultWord(228);
    PC := 9286;
    D.Invoke(D.Target(6),3);
    Exit;
  B9286:
    begin D.Step(9312); goto B9312 end;
  B9288:
    D.ResultWord(230);
    PC := 9293;
    D.Invoke(D.Target(6),3);
    Exit;
  B9293:
    begin D.Step(9312); goto B9312 end;
  B9295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9307); goto B9307 end else begin D.Step(9300); goto B9300 end;
  B9300:
    D.ResultWord(229);
    PC := 9305;
    D.Invoke(D.Target(6),3);
    Exit;
  B9305:
    begin D.Step(9312); goto B9312 end;
  B9307:
    D.ResultWord(231);
    PC := 9312;
    D.Invoke(D.Target(6),3);
    Exit;
  B9312:
    PC := 9315;
    D.Invoke(D.Target(6),6);
    Exit;
  B9315:
    begin PC := 9673; Exit end;
  B9318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(16400) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(9335); goto B9335 end else begin D.Step(9328); goto B9328 end;
  B9328:
    D.ResultWord(21);
    PC := 9333;
    D.Invoke(D.Target(5),4);
    Exit;
  B9333:
    begin D.Step(9375); goto B9375 end;
  B9335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9343;
    D.Invoke(D.Target(1),46);
    Exit;
  B9343:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(9355); goto B9355 end else begin D.Step(9350); goto B9350 end;
  B9350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9355;
    D.Enter(143,D.Frame^);
    Exit;
  B9355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := -(2);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(9370); goto B9370 end else begin D.Step(9363); goto B9363 end;
  B9363:
    D.ResultWord(224);
    PC := 9368;
    D.Invoke(D.Target(6),3);
    Exit;
  B9368:
    begin D.Step(9375); goto B9375 end;
  B9370:
    D.ResultWord(225);
    PC := 9375;
    D.Invoke(D.Target(6),3);
    Exit;
  B9375:
    PC := 9378;
    D.Invoke(D.Target(6),6);
    Exit;
  B9378:
    PC := 9381;
    D.Invoke(D.Target(6),6);
    Exit;
  B9381:
    begin PC := 9673; Exit end;
  B9384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9397); goto B9397 end else begin D.Step(9389); goto B9389 end;
  B9389:
    D.ResultWord(71);
    PC := 9394;
    D.Invoke(D.Target(6),22);
    Exit;
  B9394:
    begin PC := 9673; Exit end;
  B9397:
    PC := 9400;
    D.Invoke(D.Target(6),6);
    Exit;
  B9400:
    D.ResultWord(77);
    PC := 9405;
    D.Invoke(D.Target(6),22);
    Exit;
  B9405:
    begin PC := 9673; Exit end;
  B9408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9412;
    D.Enter(137,D.Frame^);
    Exit;
  B9412:
    begin PC := 9673; Exit end;
  B9415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(9441); goto B9441 end else begin D.Step(9422); goto B9422 end;
  B9422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9428;
    D.Invoke(D.Target(1),28);
    Exit;
  B9428:
    PC := 9431;
    D.Invoke(D.Target(6),9);
    Exit;
  B9431:
    PC := 9433;
    D.Enter(140,D.Frame^);
    Exit;
  B9433:
    PC := 9436;
    D.Invoke(D.Target(6),6);
    Exit;
  B9436:
    PC := 9439;
    D.Invoke(D.Target(6),6);
    Exit;
  B9439:
    begin PC := 9673; Exit end;
  B9441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(9455); goto B9455 end else begin D.Step(9449); goto B9449 end;
  B9449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9453;
    D.Enter(141,D.Frame^);
    Exit;
  B9453:
    begin PC := 9673; Exit end;
  B9455:
    D.ResultWord(21);
    PC := 9460;
    D.Invoke(D.Target(5),4);
    Exit;
  B9460:
    begin PC := 9673; Exit end;
  B9462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(9475); goto B9475 end else begin D.Step(9470); goto B9470 end;
  B9470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9473;
    D.Enter(142,D.Frame^);
    Exit;
  B9473:
    begin PC := 9673; Exit end;
  B9475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(9501); goto B9501 end else begin D.Step(9482); goto B9482 end;
  B9482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9488;
    D.Invoke(D.Target(1),28);
    Exit;
  B9488:
    PC := 9491;
    D.Invoke(D.Target(6),9);
    Exit;
  B9491:
    PC := 9493;
    D.Enter(140,D.Frame^);
    Exit;
  B9493:
    PC := 9496;
    D.Invoke(D.Target(6),6);
    Exit;
  B9496:
    PC := 9499;
    D.Invoke(D.Target(6),6);
    Exit;
  B9499:
    begin PC := 9673; Exit end;
  B9501:
    D.ResultWord(21);
    PC := 9506;
    D.Invoke(D.Target(5),4);
    Exit;
  B9506:
    begin PC := 9673; Exit end;
  B9508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(9565); goto B9565 end else begin D.Step(9516); goto B9516 end;
  B9516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9524;
    D.Invoke(D.Target(1),46);
    Exit;
  B9524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9530;
    D.Invoke(D.Target(1),26);
    Exit;
  B9530:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9538); goto B9538 end else begin D.Step(9532); goto B9532 end;
  B9532:
    D.ResultWord(1);
    PC := 9536;
    D.Invoke(D.Target(6),9);
    Exit;
  B9536:
    begin D.Step(9549); goto B9549 end;
  B9538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9544;
    D.Invoke(D.Target(1),28);
    Exit;
  B9544:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 9549;
    D.Invoke(D.Target(6),9);
    Exit;
  B9549:
    PC := 9551;
    D.Enter(140,D.Frame^);
    Exit;
  B9551:
    PC := 9554;
    D.Invoke(D.Target(6),6);
    Exit;
  B9554:
    PC := 9557;
    D.Invoke(D.Target(6),6);
    Exit;
  B9557:
    PC := 9560;
    D.Invoke(D.Target(6),6);
    Exit;
  B9560:
    PC := 9563;
    D.Invoke(D.Target(6),6);
    Exit;
  B9563:
    begin PC := 9673; Exit end;
  B9565:
    D.ResultWord(21);
    PC := 9570;
    D.Invoke(D.Target(5),4);
    Exit;
  B9570:
    begin PC := 9673; Exit end;
  B9572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9580;
    D.Invoke(D.Target(1),46);
    Exit;
  B9580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9586;
    D.Invoke(D.Target(1),26);
    Exit;
  B9586:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9594); goto B9594 end else begin D.Step(9588); goto B9588 end;
  B9588:
    D.ResultWord(4);
    PC := 9592;
    D.Invoke(D.Target(6),13);
    Exit;
  B9592:
    begin D.Step(9604); goto B9604 end;
  B9594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    PC := 9600;
    D.Invoke(D.Target(1),28);
    Exit;
  B9600:
    D.ResultWord(0);
    PC := 9604;
    D.Invoke(D.Target(6),14);
    Exit;
  B9604:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 9609;
    D.Invoke(D.Target(6),12);
    Exit;
  B9609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(16)<32) and Odd(Cardinal(v2) shr (16 and 31)));
    if v3=0 then begin D.Step(9627); goto B9627 end else begin D.Step(9616); goto B9616 end;
  B9616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 9625;
    D.Invoke(D.Target(6),34);
    Exit;
  B9625:
    begin PC := 9673; Exit end;
  B9627:
    D.ResultWord(1);
    PC := 9631;
    D.Invoke(D.Target(6),11);
    Exit;
  B9631:
    begin PC := 9673; Exit end;
  B9633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9640;
    D.Invoke(D.Target(1),46);
    Exit;
  end;
  procedure Routine136_1;
  label B9640, B9643, B9648, B9652, B9655, B9657, B9665, B9673, B9678, B9684, B9689, B9695, B9698;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9640: goto B9640;
      9643: goto B9643;
      9648: goto B9648;
      9652: goto B9652;
      9655: goto B9655;
      9657: goto B9657;
      9665: goto B9665;
      9673: goto B9673;
      9678: goto B9678;
      9684: goto B9684;
      9689: goto B9689;
      9695: goto B9695;
      9698: goto B9698;
    else D.Trap('invalid continuation') end;
  B9640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9643;
    D.Enter(95,D.Frame^);
    Exit;
  B9643:
    D.ResultWord(240);
    PC := 9648;
    D.Invoke(D.Target(6),3);
    Exit;
  B9648:
    D.ResultWord(2);
    PC := 9652;
    D.Invoke(D.Target(6),9);
    Exit;
  B9652:
    PC := 9655;
    D.Invoke(D.Target(6),17);
    Exit;
  B9655:
    begin D.Step(9673); goto B9673 end;
  B9657:
    v1 := D.Argument();
    v2 := D.ExternalWord(D.Target(5),11);
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(9673); goto B9673 end else begin D.Step(9665); goto B9665 end;
  B9665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(256) + (v3));
    if v4=71 then D.Finished^ := True
    else if v4=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v4));
    Exit;
  B9673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(9684); goto B9684 end else begin D.Step(9678); goto B9678 end;
  B9678:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 9684;
    D.Invoke(D.Target(4),8);
    Exit;
  B9684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(9695); goto B9695 end else begin D.Step(9689); goto B9689 end;
  B9689:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 9695;
    D.Invoke(D.Target(4),8);
    Exit;
  B9695:
    PC := 9698;
    D.Invoke(D.Target(6),51);
    Exit;
  B9698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine145;
  label B9699, B9709, B9710, B9717, B9727, B9733, B9736, B9738, B9744, B9747, B9750, B9754, B9760, B9769, B9772, B9782, B9784, B9792, B9795, B9798, B9802, B9818, B9826, B9830, B9833, B9837, B9839, B9844, B9847, B9851;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9699: goto B9699;
      9709: goto B9709;
      9710: goto B9710;
      9717: goto B9717;
      9727: goto B9727;
      9733: goto B9733;
      9736: goto B9736;
      9738: goto B9738;
      9744: goto B9744;
      9747: goto B9747;
      9750: goto B9750;
      9754: goto B9754;
      9760: goto B9760;
      9769: goto B9769;
      9772: goto B9772;
      9782: goto B9782;
      9784: goto B9784;
      9792: goto B9792;
      9795: goto B9795;
      9798: goto B9798;
      9802: goto B9802;
      9818: goto B9818;
      9826: goto B9826;
      9830: goto B9830;
      9833: goto B9833;
      9837: goto B9837;
      9839: goto B9839;
      9844: goto B9844;
      9847: goto B9847;
      9851: goto B9851;
    else D.Trap('invalid continuation') end;
  B9699:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(9710); goto B9710 end else begin D.Step(9709); goto B9709 end;
  B9709:
    D.ReturnFrame();
    Exit;
  B9710:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(9784); goto B9784 end else begin D.Step(9717); goto B9717 end;
  B9717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9727;
    D.Invoke(D.Target(1),27);
    Exit;
  B9727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(9738); goto B9738 end else begin D.Step(9733); goto B9733 end;
  B9733:
    PC := 9736;
    D.Invoke(D.Target(6),8);
    Exit;
  B9736:
    begin D.Step(9754); goto B9754 end;
  B9738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(9754); goto B9754 end else begin D.Step(9744); goto B9744 end;
  B9744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9747;
    D.Enter(24,D.Frame^);
    Exit;
  B9747:
    PC := 9750;
    D.Invoke(D.Target(6),6);
    Exit;
  B9750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9754;
    D.Invoke(D.Target(6),55);
    Exit;
  B9754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9760); goto B9760 end;
  B9760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    begin D.Step(9772); goto B9772 end;
  B9769:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(9772); goto B9772 end;
  B9772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 9782;
    D.Invoke(D.Target(6),9);
    Exit;
  B9782:
    begin D.Step(9847); goto B9847 end;
  B9784:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(9818); goto B9818 end else begin D.Step(9792); goto B9792 end;
  B9792:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9795;
    D.Enter(96,D.Frame^);
    Exit;
  B9795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(9802); goto B9802 end else begin D.Step(9798); goto B9798 end;
  B9798:
    D.ResultWord(1);
    PC := 9802;
    D.Invoke(D.Target(6),12);
    Exit;
  B9802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := v5 and not (3);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    begin D.Step(9847); goto B9847 end;
  B9818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 18);
    if v4=0 then begin D.Step(9839); goto B9839 end else begin D.Step(9826); goto B9826 end;
  B9826:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9830;
    D.Enter(94,D.Frame^);
    Exit;
  B9830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(9847); goto B9847 end else begin D.Step(9833); goto B9833 end;
  B9833:
    D.ResultWord(1);
    PC := 9837;
    D.Invoke(D.Target(6),12);
    Exit;
  B9837:
    begin D.Step(9847); goto B9847 end;
  B9839:
    D.ResultWord(28);
    PC := 9844;
    D.Invoke(D.Target(5),4);
    Exit;
  B9844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(9847); goto B9847 end;
  B9847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9851;
    D.Invoke(D.Target(6),56);
    Exit;
  B9851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine146;
  label B9852, B9864, B9868, B9869, B9881, B9887, B9890, B9892, B9898, B9901, B9904, B9908, B9918, B9932, B9934, B9940, B9945, B9950, B9958, B9962, B9964, B9970, B9974, B9978, B9980, B9985, B9989, B9991, B9996, B10000, B10005, B10007, B10010, B10012, B10016, B10020, B10025, B10029;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9852: goto B9852;
      9864: goto B9864;
      9868: goto B9868;
      9869: goto B9869;
      9881: goto B9881;
      9887: goto B9887;
      9890: goto B9890;
      9892: goto B9892;
      9898: goto B9898;
      9901: goto B9901;
      9904: goto B9904;
      9908: goto B9908;
      9918: goto B9918;
      9932: goto B9932;
      9934: goto B9934;
      9940: goto B9940;
      9945: goto B9945;
      9950: goto B9950;
      9958: goto B9958;
      9962: goto B9962;
      9964: goto B9964;
      9970: goto B9970;
      9974: goto B9974;
      9978: goto B9978;
      9980: goto B9980;
      9985: goto B9985;
      9989: goto B9989;
      9991: goto B9991;
      9996: goto B9996;
      10000: goto B10000;
      10005: goto B10005;
      10007: goto B10007;
      10010: goto B10010;
      10012: goto B10012;
      10016: goto B10016;
      10020: goto B10020;
      10025: goto B10025;
      10029: goto B10029;
    else D.Trap('invalid continuation') end;
  B9852:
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
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(9869); goto B9869 end else begin D.Step(9864); goto B9864 end;
  B9864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9868;
    D.Invoke(D.Target(6),56);
    Exit;
  B9868:
    D.ReturnFrame();
    Exit;
  B9869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(327680) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(9934); goto B9934 end else begin D.Step(9881); goto B9881 end;
  B9881:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(9892); goto B9892 end else begin D.Step(9887); goto B9887 end;
  B9887:
    PC := 9890;
    D.Invoke(D.Target(6),8);
    Exit;
  B9890:
    begin D.Step(9908); goto B9908 end;
  B9892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(9908); goto B9908 end else begin D.Step(9898); goto B9898 end;
  B9898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9901;
    D.Enter(24,D.Frame^);
    Exit;
  B9901:
    PC := 9904;
    D.Invoke(D.Target(6),6);
    Exit;
  B9904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9908;
    D.Invoke(D.Target(6),55);
    Exit;
  B9908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 9918;
    D.Invoke(D.Target(1),28);
    Exit;
  B9918:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+4)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 9932;
    D.Invoke(D.Target(6),9);
    Exit;
  B9932:
    begin D.Step(10025); goto B10025 end;
  B9934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(9950); goto B9950 end else begin D.Step(9940); goto B9940 end;
  B9940:
    D.ResultWord(38);
    PC := 9945;
    D.Invoke(D.Target(5),4);
    Exit;
  B9945:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(10025); goto B10025 end;
  B9950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 9958;
    D.Enter(97,D.Frame^);
    Exit;
  B9958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 9962;
    D.Invoke(D.Target(1),26);
    Exit;
  B9962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10012); goto B10012 end else begin D.Step(9964); goto B9964 end;
  B9964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(9980); goto B9980 end else begin D.Step(9970); goto B9970 end;
  B9970:
    D.ResultWord(1);
    PC := 9974;
    D.Invoke(D.Target(6),12);
    Exit;
  B9974:
    D.ResultWord(8);
    PC := 9978;
    D.Invoke(D.Target(6),13);
    Exit;
  B9978:
    begin D.Step(10025); goto B10025 end;
  B9980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(9991); goto B9991 end else begin D.Step(9985); goto B9985 end;
  B9985:
    D.ResultWord(1);
    PC := 9989;
    D.Invoke(D.Target(6),12);
    Exit;
  B9989:
    begin D.Step(10025); goto B10025 end;
  B9991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(10007); goto B10007 end else begin D.Step(9996); goto B9996 end;
  B9996:
    D.ResultWord(4);
    PC := 10000;
    D.Invoke(D.Target(6),12);
    Exit;
  B10000:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 10005;
    D.Invoke(D.Target(6),14);
    Exit;
  B10005:
    begin D.Step(10025); goto B10025 end;
  B10007:
    D.Trap('TRAP 72');
    Exit;
  B10010:
    begin D.Step(10025); goto B10025 end;
  B10012:
    D.ResultWord(1);
    PC := 10016;
    D.Invoke(D.Target(6),12);
    Exit;
  B10016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 10020;
    D.Invoke(D.Target(1),28);
    Exit;
  B10020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) * (v1));
    D.ResultWord(v3);
    PC := 10025;
    D.Invoke(D.Target(6),13);
    Exit;
  B10025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10029;
    D.Invoke(D.Target(6),56);
    Exit;
  B10029:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine144;
  label B10030, B10049, B10052, B10065, B10069, B10071, B10074, B10083, B10089, B10094, B10098, B10105, B10110, B10114, B10122, B10125, B10130, B10138, B10146, B10152, B10158, B10163, B10165, B10168, B10174, B10179, B10181, B10184, B10188, B10193, B10196, B10201, B10205, B10208, B10213, B10218, B10223, B10227, B10232, B10235, B10236, B10243, B10249, B10252, B10262, B10264, B10269, B10271, B10279, B10285, B10288, B10298, B10300, B10305, B10313, B10319, B10327, B10338, B10341, B10352, B10353, B10357, B10362, B10365, B10366, B10372, B10378, B10384, B10395, B10401, B10406, B10409, B10414, B10415, B10420, B10425, B10428, B10429, B10437, B10448, B10451, B10463, B10464, B10469, B10474, B10477, B10478, B10486, B10497, B10500, B10511, B10512, B10517, B10521, B10522, B10530;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      10030: goto B10030;
      10049: goto B10049;
      10052: goto B10052;
      10065: goto B10065;
      10069: goto B10069;
      10071: goto B10071;
      10074: goto B10074;
      10083: goto B10083;
      10089: goto B10089;
      10094: goto B10094;
      10098: goto B10098;
      10105: goto B10105;
      10110: goto B10110;
      10114: goto B10114;
      10122: goto B10122;
      10125: goto B10125;
      10130: goto B10130;
      10138: goto B10138;
      10146: goto B10146;
      10152: goto B10152;
      10158: goto B10158;
      10163: goto B10163;
      10165: goto B10165;
      10168: goto B10168;
      10174: goto B10174;
      10179: goto B10179;
      10181: goto B10181;
      10184: goto B10184;
      10188: goto B10188;
      10193: goto B10193;
      10196: goto B10196;
      10201: goto B10201;
      10205: goto B10205;
      10208: goto B10208;
      10213: goto B10213;
      10218: goto B10218;
      10223: goto B10223;
      10227: goto B10227;
      10232: goto B10232;
      10235: goto B10235;
      10236: goto B10236;
      10243: goto B10243;
      10249: goto B10249;
      10252: goto B10252;
      10262: goto B10262;
      10264: goto B10264;
      10269: goto B10269;
      10271: goto B10271;
      10279: goto B10279;
      10285: goto B10285;
      10288: goto B10288;
      10298: goto B10298;
      10300: goto B10300;
      10305: goto B10305;
      10313: goto B10313;
      10319: goto B10319;
      10327: goto B10327;
      10338: goto B10338;
      10341: goto B10341;
      10352: goto B10352;
      10353: goto B10353;
      10357: goto B10357;
      10362: goto B10362;
      10365: goto B10365;
      10366: goto B10366;
      10372: goto B10372;
      10378: goto B10378;
      10384: goto B10384;
      10395: goto B10395;
      10401: goto B10401;
      10406: goto B10406;
      10409: goto B10409;
      10414: goto B10414;
      10415: goto B10415;
      10420: goto B10420;
      10425: goto B10425;
      10428: goto B10428;
      10429: goto B10429;
      10437: goto B10437;
      10448: goto B10448;
      10451: goto B10451;
      10463: goto B10463;
      10464: goto B10464;
      10469: goto B10469;
      10474: goto B10474;
      10477: goto B10477;
      10478: goto B10478;
      10486: goto B10486;
      10497: goto B10497;
      10500: goto B10500;
      10511: goto B10511;
      10512: goto B10512;
      10517: goto B10517;
      10521: goto B10521;
      10522: goto B10522;
      10530: goto B10530;
    else D.Trap('invalid continuation') end;
  B10030:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+245;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord((v7>=0) and (v7<=16));
    D.ResultWord(v7);
    if v8=0 then begin PC := 10706; Exit end else begin D.Step(10049); goto B10049 end;
  B10049:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 18);
    if v7=0 then begin D.Step(10071); goto B10071 end else begin D.Step(10065); goto B10065 end;
  B10065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 10069;
    D.Enter(94,D.Frame^);
    Exit;
  B10069:
    begin D.Step(10074); goto B10074 end;
  B10071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10074;
    D.Enter(92,D.Frame^);
    Exit;
  B10074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),14);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B10083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(10098); goto B10098 end else begin D.Step(10089); goto B10089 end;
  B10089:
    D.ResultWord(19);
    PC := 10094;
    D.Invoke(D.Target(5),4);
    Exit;
  B10094:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B10098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 10);
    if v4=0 then begin D.Step(10114); goto B10114 end else begin D.Step(10105); goto B10105 end;
  B10105:
    D.ResultWord(51);
    PC := 10110;
    D.Invoke(D.Target(5),4);
    Exit;
  B10110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B10114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 10122;
    D.Invoke(D.Target(1),46);
    Exit;
  B10122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10125;
    D.Enter(92,D.Frame^);
    Exit;
  B10125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B10130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10138;
    D.Invoke(D.Target(1),46);
    Exit;
  B10138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10146;
    D.Invoke(D.Target(1),46);
    Exit;
  B10146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(10181); goto B10181 end else begin D.Step(10152); goto B10152 end;
  B10152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(10165); goto B10165 end else begin D.Step(10158); goto B10158 end;
  B10158:
    D.ResultWord(140);
    PC := 10163;
    D.Invoke(D.Target(6),3);
    Exit;
  B10163:
    begin D.Step(10232); goto B10232 end;
  B10165:
    PC := 10168;
    D.Invoke(D.Target(6),8);
    Exit;
  B10168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 10174;
    D.Invoke(D.Target(6),9);
    Exit;
  B10174:
    D.ResultWord(141);
    PC := 10179;
    D.Invoke(D.Target(6),3);
    Exit;
  B10179:
    begin D.Step(10232); goto B10232 end;
  B10181:
    PC := 10184;
    D.Invoke(D.Target(6),23);
    Exit;
  B10184:
    D.ResultWord(0);
    PC := 10188;
    D.Invoke(D.Target(6),9);
    Exit;
  B10188:
    D.ResultWord(160);
    PC := 10193;
    D.Invoke(D.Target(6),3);
    Exit;
  B10193:
    PC := 10196;
    D.Invoke(D.Target(6),6);
    Exit;
  B10196:
    D.ResultWord(26);
    PC := 10201;
    D.Invoke(D.Target(6),3);
    Exit;
  B10201:
    D.ResultWord(4);
    PC := 10205;
    D.Invoke(D.Target(6),2);
    Exit;
  B10205:
    PC := 10208;
    D.Invoke(D.Target(6),6);
    Exit;
  B10208:
    D.ResultWord(167);
    PC := 10213;
    D.Invoke(D.Target(6),3);
    Exit;
  B10213:
    D.ResultWord(141);
    PC := 10218;
    D.Invoke(D.Target(6),3);
    Exit;
  B10218:
    D.ResultWord(27);
    PC := 10223;
    D.Invoke(D.Target(6),3);
    Exit;
  B10223:
    D.ResultWord(1);
    PC := 10227;
    D.Invoke(D.Target(6),2);
    Exit;
  B10227:
    D.ResultWord(140);
    PC := 10232;
    D.Invoke(D.Target(6),3);
    Exit;
  B10232:
    PC := 10235;
    D.Invoke(D.Target(6),6);
    Exit;
  B10235:
    D.ReturnFrame();
    Exit;
  B10236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(10271); goto B10271 end else begin D.Step(10243); goto B10243 end;
  B10243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(10264); goto B10264 end else begin D.Step(10249); goto B10249 end;
  B10249:
    PC := 10252;
    D.Invoke(D.Target(6),8);
    Exit;
  B10252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := RealBits(Abs(RealValue(v2)));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 10262;
    D.Invoke(D.Target(6),9);
    Exit;
  B10262:
    begin D.Step(10305); goto B10305 end;
  B10264:
    D.ResultWord(157);
    PC := 10269;
    D.Invoke(D.Target(6),3);
    Exit;
  B10269:
    begin D.Step(10305); goto B10305 end;
  B10271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10279;
    D.Invoke(D.Target(1),46);
    Exit;
  B10279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(10300); goto B10300 end else begin D.Step(10285); goto B10285 end;
  B10285:
    PC := 10288;
    D.Invoke(D.Target(6),8);
    Exit;
  B10288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Abs(v2);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 10298;
    D.Invoke(D.Target(6),9);
    Exit;
  B10298:
    begin D.Step(10305); goto B10305 end;
  B10300:
    D.ResultWord(166);
    PC := 10305;
    D.Invoke(D.Target(6),3);
    Exit;
  B10305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin PC := 10722; Exit end else begin D.Step(10313); goto B10313 end;
  B10313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B10319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10327;
    D.Invoke(D.Target(1),46);
    Exit;
  B10327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(10353); goto B10353 end else begin D.Step(10338); goto B10338 end;
  B10338:
    PC := 10341;
    D.Invoke(D.Target(6),8);
    Exit;
  B10341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (1);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 10352;
    D.Invoke(D.Target(6),9);
    Exit;
  B10352:
    D.ReturnFrame();
    Exit;
  B10353:
    D.ResultWord(1);
    PC := 10357;
    D.Invoke(D.Target(6),9);
    Exit;
  B10357:
    D.ResultWord(169);
    PC := 10362;
    D.Invoke(D.Target(6),3);
    Exit;
  B10362:
    PC := 10365;
    D.Invoke(D.Target(6),6);
    Exit;
  B10365:
    D.ReturnFrame();
    Exit;
  B10366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 10372;
    D.Invoke(D.Target(1),24);
    Exit;
  B10372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B10378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 10384;
    D.Invoke(D.Target(1),24);
    Exit;
  B10384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(10415); goto B10415 end else begin D.Step(10395); goto B10395 end;
  B10395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10406); goto B10406 end end else begin D.Step(10401); goto B10401 end;
  B10401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(10406); goto B10406 end;
  B10406:
    v1 := D.Argument();
    if v1=0 then begin PC := 10722; Exit end else begin D.Step(10409); goto B10409 end;
  B10409:
    D.ResultWord(44);
    PC := 10414;
    D.Invoke(D.Target(5),4);
    Exit;
  B10414:
    D.ReturnFrame();
    Exit;
  B10415:
    D.ResultWord(255);
    PC := 10420;
    D.Invoke(D.Target(6),9);
    Exit;
  B10420:
    D.ResultWord(199);
    PC := 10425;
    D.Invoke(D.Target(6),3);
    Exit;
  B10425:
    PC := 10428;
    D.Invoke(D.Target(6),6);
    Exit;
  B10428:
    D.ReturnFrame();
    Exit;
  B10429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10437;
    D.Invoke(D.Target(1),46);
    Exit;
  B10437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(10464); goto B10464 end else begin D.Step(10448); goto B10448 end;
  B10448:
    PC := 10451;
    D.Invoke(D.Target(6),8);
    Exit;
  B10451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and not (32);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 10463;
    D.Invoke(D.Target(6),9);
    Exit;
  B10463:
    D.ReturnFrame();
    Exit;
  B10464:
    D.ResultWord(32);
    PC := 10469;
    D.Invoke(D.Target(6),9);
    Exit;
  B10469:
    D.ResultWord(171);
    PC := 10474;
    D.Invoke(D.Target(6),3);
    Exit;
  B10474:
    PC := 10477;
    D.Invoke(D.Target(6),6);
    Exit;
  B10477:
    D.ReturnFrame();
    Exit;
  B10478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10486;
    D.Invoke(D.Target(1),46);
    Exit;
  B10486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(10512); goto B10512 end else begin D.Step(10497); goto B10497 end;
  B10497:
    PC := 10500;
    D.Invoke(D.Target(6),8);
    Exit;
  B10500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := RealBits(v2);
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 10511;
    D.Invoke(D.Target(6),9);
    Exit;
  B10511:
    D.ReturnFrame();
    Exit;
  B10512:
    D.ResultWord(159);
    PC := 10517;
    D.Invoke(D.Target(6),3);
    Exit;
  B10517:
    D.ResultWord(0);
    PC := 10521;
    D.Invoke(D.Target(6),2);
    Exit;
  B10521:
    D.ReturnFrame();
    Exit;
  B10522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10530;
    D.Invoke(D.Target(1),46);
    Exit;
  B10530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2);
    if v5=0 then begin PC := 10556; Exit end else begin PC := 10541; Exit end;
  end;
  procedure Routine144_1;
  label B10541, B10544, B10555, B10556, B10561, B10565, B10566, B10572, B10577, B10581, B10588, B10595, B10602, B10612, B10614, B10621, B10631, B10637, B10646, B10653, B10658, B10661, B10669, B10670, B10676, B10677, B10683, B10684, B10690, B10691, B10697, B10698, B10705, B10706, B10714, B10722;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10541: goto B10541;
      10544: goto B10544;
      10555: goto B10555;
      10556: goto B10556;
      10561: goto B10561;
      10565: goto B10565;
      10566: goto B10566;
      10572: goto B10572;
      10577: goto B10577;
      10581: goto B10581;
      10588: goto B10588;
      10595: goto B10595;
      10602: goto B10602;
      10612: goto B10612;
      10614: goto B10614;
      10621: goto B10621;
      10631: goto B10631;
      10637: goto B10637;
      10646: goto B10646;
      10653: goto B10653;
      10658: goto B10658;
      10661: goto B10661;
      10669: goto B10669;
      10670: goto B10670;
      10676: goto B10676;
      10677: goto B10677;
      10683: goto B10683;
      10684: goto B10684;
      10690: goto B10690;
      10691: goto B10691;
      10697: goto B10697;
      10698: goto B10698;
      10705: goto B10705;
      10706: goto B10706;
      10714: goto B10714;
      10722: goto B10722;
    else D.Trap('invalid continuation') end;
  B10541:
    PC := 10544;
    D.Invoke(D.Target(6),8);
    Exit;
  B10544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 10555;
    D.Invoke(D.Target(6),9);
    Exit;
  B10555:
    D.ReturnFrame();
    Exit;
  B10556:
    D.ResultWord(159);
    PC := 10561;
    D.Invoke(D.Target(6),3);
    Exit;
  B10561:
    D.ResultWord(1);
    PC := 10565;
    D.Invoke(D.Target(6),2);
    Exit;
  B10565:
    D.ReturnFrame();
    Exit;
  B10566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(10581); goto B10581 end else begin D.Step(10572); goto B10572 end;
  B10572:
    D.ResultWord(22);
    PC := 10577;
    D.Invoke(D.Target(5),4);
    Exit;
  B10577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B10581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(10595); goto B10595 end else begin D.Step(10588); goto B10588 end;
  B10588:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(10646); goto B10646 end;
  B10595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 14);
    if v4=0 then begin D.Step(10614); goto B10614 end else begin D.Step(10602); goto B10602 end;
  B10602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10612;
    D.Invoke(D.Target(1),27);
    Exit;
  B10612:
    begin D.Step(10646); goto B10646 end;
  B10614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(10631); goto B10631 end else begin D.Step(10621); goto B10621 end;
  B10621:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(10646); goto B10646 end;
  B10631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 10637;
    D.Invoke(D.Target(1),24);
    Exit;
  B10637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10646;
    D.Invoke(D.Target(1),27);
    Exit;
  B10646:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(10658); goto B10658 end else begin D.Step(10653); goto B10653 end;
  B10653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(10661); goto B10661 end;
  B10658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(10661); goto B10661 end;
  B10661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 10669;
    D.Invoke(D.Target(6),9);
    Exit;
  B10669:
    D.ReturnFrame();
    Exit;
  B10670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 10676;
    D.Enter(145,D.Frame^);
    Exit;
  B10676:
    D.ReturnFrame();
    Exit;
  B10677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 10683;
    D.Enter(145,D.Frame^);
    Exit;
  B10683:
    D.ReturnFrame();
    Exit;
  B10684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 10690;
    D.Enter(146,D.Frame^);
    Exit;
  B10690:
    D.ReturnFrame();
    Exit;
  B10691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 10697;
    D.Enter(146,D.Frame^);
    Exit;
  B10697:
    D.ReturnFrame();
    Exit;
  B10698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v3);
    PC := 10705;
    D.Enter(146,D.Frame^);
    Exit;
  B10705:
    D.ReturnFrame();
    Exit;
  B10706:
    v1 := D.Argument();
    v2 := D.ExternalWord(D.Target(5),11);
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(10722); goto B10722 end else begin D.Step(10714); goto B10714 end;
  B10714:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(256) + (v3));
    if v4=71 then D.Finished^ := True
    else if v4=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v4));
    Exit;
  B10722:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B10723, B10743, B10750, B10760, B10767, B10769, B10776, B10779, B10784, B10790;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      10723: goto B10723;
      10743: goto B10743;
      10750: goto B10750;
      10760: goto B10760;
      10767: goto B10767;
      10769: goto B10769;
      10776: goto B10776;
      10779: goto B10779;
      10784: goto B10784;
      10790: goto B10790;
    else D.Trap('invalid continuation') end;
  B10723:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Global(17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(10769); goto B10769 end else begin D.Step(10743); goto B10743 end;
  B10743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10750;
    D.Enter(144,D.Frame^);
    Exit;
  B10750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(10779); goto B10779 end else begin D.Step(10760); goto B10760 end;
  B10760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 10767;
    D.Invoke(D.Target(4),8);
    Exit;
  B10767:
    begin D.Step(10779); goto B10779 end;
  B10769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10776;
    D.Enter(136,D.Frame^);
    Exit;
  B10776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(10779); goto B10779 end;
  B10779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 10784;
    D.Invoke(D.Target(4),8);
    Exit;
  B10784:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10790;
    D.Invoke(D.Target(4),8);
    Exit;
  B10790:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B10791, B10802, B10836;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      10791: goto B10791;
      10802: goto B10802;
      10836: goto B10836;
    else D.Trap('invalid continuation') end;
  B10791:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 10802;
    D.Invoke(D.Target(4),7);
    Exit;
  B10802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Global(3)] := 4;
    D.Words[D.Global(4)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Global(19)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    D.Words[D.Global(5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    D.Words[D.Global(6)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(18)] := v11;
    PC := 10836;
    D.Invoke(D.Target(6),86);
    Exit;
  B10836:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine147;
  label B10837, B10849, B10854, B10857, B10860, B10862, B10868, B10871, B10881, B10886, B10891, B10895, B10897, B10903, B10906, B10913, B10921, B10924;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10837: goto B10837;
      10849: goto B10849;
      10854: goto B10854;
      10857: goto B10857;
      10860: goto B10860;
      10862: goto B10862;
      10868: goto B10868;
      10871: goto B10871;
      10881: goto B10881;
      10886: goto B10886;
      10891: goto B10891;
      10895: goto B10895;
      10897: goto B10897;
      10903: goto B10903;
      10906: goto B10906;
      10913: goto B10913;
      10921: goto B10921;
      10924: goto B10924;
    else D.Trap('invalid continuation') end;
  B10837:
    D.Reserve(2);
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(10862); goto B10862 end else begin D.Step(10849); goto B10849 end;
  B10849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(10862); goto B10862 end else begin D.Step(10854); goto B10854 end;
  B10854:
    PC := 10857;
    D.Invoke(D.Target(6),5);
    Exit;
  B10857:
    PC := 10860;
    D.Invoke(D.Target(6),24);
    Exit;
  B10860:
    begin D.Step(10921); goto B10921 end;
  B10862:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(10881); goto B10881 end else begin D.Step(10868); goto B10868 end;
  B10868:
    PC := 10871;
    D.Invoke(D.Target(6),26);
    Exit;
  B10871:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v2) + (1));
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Global(19)] := 0;
    begin D.Step(10881); goto B10881 end;
  B10881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10895); goto B10895 end else begin D.Step(10886); goto B10886 end;
  B10886:
    D.ResultWord(201);
    PC := 10891;
    D.Invoke(D.Target(6),3);
    Exit;
  B10891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10895;
    D.Invoke(D.Target(6),2);
    Exit;
  B10895:
    D.Words[D.Check(D.Frame^+5)] := 4;
    begin D.Step(10897); goto B10897 end;
  B10897:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10921); goto B10921 end else begin D.Step(10903); goto B10903 end;
  B10903:
    PC := 10906;
    D.Invoke(D.Target(6),5);
    Exit;
  B10906:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10913;
    D.Invoke(D.Target(6),34);
    Exit;
  B10913:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(19);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(10897); goto B10897 end;
  B10921:
    PC := 10924;
    D.Invoke(D.Target(6),50);
    Exit;
  B10924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine148;
  label B10925, B10951, B10955, B10972;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10925: goto B10925;
      10951: goto B10951;
      10955: goto B10955;
      10972: goto B10972;
    else D.Trap('invalid continuation') end;
  B10925:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(3)] := v2;
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(19)] := v4;
    v5 := D.Global(6);
    v6 := D.Words[D.Global(5)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v7 < v9);
    if v10=0 then begin D.Step(10955); goto B10955 end else begin D.Step(10951); goto B10951 end;
  B10951:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(6)] := v2;
    begin D.Step(10955); goto B10955 end;
  B10955:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(18)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Global(18)] := v4;
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v5);
    D.ResultWord(5);
    PC := 10972;
    D.Invoke(D.Target(4),8);
    Exit;
  B10972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B10973, B10984, B10989, B10991, B11001, B11005, B11018, B11020, B11026, B11029, B11032, B11040;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10973: goto B10973;
      10984: goto B10984;
      10989: goto B10989;
      10991: goto B10991;
      11001: goto B11001;
      11005: goto B11005;
      11018: goto B11018;
      11020: goto B11020;
      11026: goto B11026;
      11029: goto B11029;
      11032: goto B11032;
      11040: goto B11040;
    else D.Trap('invalid continuation') end;
  B10973:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 13);
    if v6=0 then begin D.Step(10989); goto B10989 end else begin D.Step(10984); goto B10984 end;
  B10984:
    D.ResultWord(70);
    PC := 10989;
    D.Invoke(D.Target(6),22);
    Exit;
  B10989:
    PC := 10991;
    D.Enter(59,D.Frame^);
    Exit;
  B10991:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 11001;
    D.Invoke(D.Target(6),1);
    Exit;
  B11001:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    PC := 11005;
    D.Enter(147,D.Frame^);
    Exit;
  B11005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 11018;
    D.Invoke(D.Target(6),87);
    Exit;
  B11018:
    PC := 11020;
    D.Enter(148,D.Frame^);
    Exit;
  B11020:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(11029); goto B11029 end end else begin D.Step(11026); goto B11026 end;
  B11026:
    v1 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v1);
    begin D.Step(11029); goto B11029 end;
  B11029:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11040); goto B11040 end else begin D.Step(11032); goto B11032 end;
  B11032:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B11040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B11041;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11041: goto B11041;
    else D.Trap('invalid continuation') end;
  B11041:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(Int64(v3)+(v5))] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B11060, B11072, B11075, B11081, B11086, B11094, B11100, B11103, B11108, B11113, B11121, B11127;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11060: goto B11060;
      11072: goto B11072;
      11075: goto B11075;
      11081: goto B11081;
      11086: goto B11086;
      11094: goto B11094;
      11100: goto B11100;
      11103: goto B11103;
      11108: goto B11108;
      11113: goto B11113;
      11121: goto B11121;
      11127: goto B11127;
    else D.Trap('invalid continuation') end;
  B11060:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(5)<32) and Odd(Cardinal(v3) shr (5 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11075); goto B11075 end else begin D.Step(11072); goto B11072 end;
  B11072:
    D.Trap('TRAP 72');
    Exit;
  B11075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(11081); goto B11081 end;
  B11081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11121); goto B11121 end else begin D.Step(11086); goto B11086 end;
  B11086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(11100); goto B11100 end else begin D.Step(11094); goto B11094 end;
  B11094:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(11103); goto B11103 end;
  B11100:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(11103); goto B11103 end;
  B11103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(11113); goto B11113 end else begin D.Step(11108); goto B11108 end;
  B11108:
    D.ResultWord(71);
    PC := 11113;
    D.Invoke(D.Target(5),4);
    Exit;
  B11113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(11081); goto B11081 end;
  B11121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 11127;
    D.Invoke(D.Target(6),40);
    Exit;
  B11127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B11128, B11136, B11139;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11128: goto B11128;
      11136: goto B11136;
      11139: goto B11139;
    else D.Trap('invalid continuation') end;
  B11128:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(5)<32) and Odd(Cardinal(v3) shr (5 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11139); goto B11139 end else begin D.Step(11136); goto B11136 end;
  B11136:
    D.Trap('TRAP 72');
    Exit;
  B11139:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B11140, B11152, B11159, B11164, B11168, B11170, B11175, B11176, B11183;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11140: goto B11140;
      11152: goto B11152;
      11159: goto B11159;
      11164: goto B11164;
      11168: goto B11168;
      11170: goto B11170;
      11175: goto B11175;
      11176: goto B11176;
      11183: goto B11183;
    else D.Trap('invalid continuation') end;
  B11140:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11152;
    D.Enter(14,D.Frame^);
    Exit;
  B11152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11159;
    D.Invoke(D.Target(1),46);
    Exit;
  B11159:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(11168); goto B11168 end end else begin D.Step(11164); goto B11164 end;
  B11164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 255);
    D.ResultWord(v2);
    begin D.Step(11168); goto B11168 end;
  B11168:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11176); goto B11176 end else begin D.Step(11170); goto B11170 end;
  B11170:
    D.ResultWord(48);
    PC := 11175;
    D.Invoke(D.Target(5),4);
    Exit;
  B11175:
    D.ReturnFrame();
    Exit;
  B11176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11183;
    D.Invoke(D.Target(6),41);
    Exit;
  B11183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B11184, B11191, B11203, B11205;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11184: goto B11184;
      11191: goto B11191;
      11203: goto B11203;
      11205: goto B11205;
    else D.Trap('invalid continuation') end;
  B11184:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(11205); goto B11205 end else begin D.Step(11191); goto B11191 end;
  B11191:
    v1 := D.Pool()+262;
    v2 := -(1);
    D.ResultWord(79);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11203;
    D.Invoke(D.Target(5),7);
    Exit;
  B11203:
    D.Words[D.Global(2)] := 0;
    begin D.Step(11205); goto B11205 end;
  B11205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Global(2);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B11217, B11232, B11239, B11243, B11245, B11252, B11260, B11266, B11274;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11217: goto B11217;
      11232: goto B11232;
      11239: goto B11239;
      11243: goto B11243;
      11245: goto B11245;
      11252: goto B11252;
      11260: goto B11260;
      11266: goto B11266;
      11274: goto B11274;
    else D.Trap('invalid continuation') end;
  B11217:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 18);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(11243); goto B11243 end end else begin D.Step(11232); goto B11232 end;
  B11232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 17);
    if v3=0 then begin D.Step(11260); goto B11260 end else begin D.Step(11239); goto B11239 end;
  B11239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 2);
    D.ResultWord(v3);
    begin D.Step(11243); goto B11243 end;
  B11243:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11260); goto B11260 end else begin D.Step(11245); goto B11245 end;
  B11245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 11252;
    D.Enter(86,D.Frame^);
    Exit;
  B11252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 16);
    begin D.Step(11266); goto B11266 end;
  B11260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 11266;
    D.Enter(86,D.Frame^);
    Exit;
  B11266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 11274;
    D.Enter(98,D.Frame^);
    Exit;
  B11274:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine149;
  label B11275, B11284, B11286;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11275: goto B11275;
      11284: goto B11284;
      11286: goto B11286;
    else D.Trap('invalid continuation') end;
  B11275:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 16);
    if v5=0 then begin D.Step(11286); goto B11286 end else begin D.Step(11284); goto B11284 end;
  B11284:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B11286:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B11288, B11298, B11303, B11308, B11313, B11317, B11323, B11326, B11331, B11332, B11335, B11346, B11360, B11365, B11368, B11370, B11385, B11397, B11399, B11405, B11409, B11412, B11415, B11420;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11288: goto B11288;
      11298: goto B11298;
      11303: goto B11303;
      11308: goto B11308;
      11313: goto B11313;
      11317: goto B11317;
      11323: goto B11323;
      11326: goto B11326;
      11331: goto B11331;
      11332: goto B11332;
      11335: goto B11335;
      11346: goto B11346;
      11360: goto B11360;
      11365: goto B11365;
      11368: goto B11368;
      11370: goto B11370;
      11385: goto B11385;
      11397: goto B11397;
      11399: goto B11399;
      11405: goto B11405;
      11409: goto B11409;
      11412: goto B11412;
      11415: goto B11415;
      11420: goto B11420;
    else D.Trap('invalid continuation') end;
  B11288:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 11298;
    D.Invoke(D.Target(4),10);
    Exit;
  B11298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11313); goto B11313 end else begin D.Step(11303); goto B11303 end;
  B11303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11308;
    D.Invoke(D.Target(4),13);
    Exit;
  B11308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(11298); goto B11298 end;
  B11313:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(11317); goto B11317 end;
  B11317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11323;
    D.Invoke(D.Target(4),14);
    Exit;
  B11323:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11332); goto B11332 end else begin D.Step(11326); goto B11326 end;
  B11326:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11331;
    D.Invoke(D.Target(4),12);
    Exit;
  B11331:
    D.ReturnFrame();
    Exit;
  B11332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11335;
    D.Enter(149,D.Frame^);
    Exit;
  B11335:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 > 5);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(11360); goto B11360 end else begin D.Step(11346); goto B11346 end;
  B11346:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(11317); goto B11317 end;
  B11360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(11368); goto B11368 end else begin D.Step(11365); goto B11365 end;
  B11365:
    D.Trap('TRAP 72');
    Exit;
  B11368:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(11370); goto B11370 end;
  B11370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6 > 256);
    if v7=0 then begin D.Step(11399); goto B11399 end else begin D.Step(11385); goto B11385 end;
  B11385:
    v1 := D.Pool()+265;
    v2 := -(1);
    D.ResultWord(79);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11397;
    D.Invoke(D.Target(5),7);
    Exit;
  B11397:
    begin D.Step(11415); goto B11415 end;
  B11399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11405;
    D.Invoke(D.Target(4),14);
    Exit;
  B11405:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11415); goto B11415 end else begin D.Step(11409); goto B11409 end;
  B11409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11412;
    D.Enter(149,D.Frame^);
    Exit;
  B11412:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(11370); goto B11370 end;
  B11415:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11420;
    D.Invoke(D.Target(4),12);
    Exit;
  B11420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B11421, B11431, B11434, B11445, B11459, B11464, B11467, B11470;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11421: goto B11421;
      11431: goto B11431;
      11434: goto B11434;
      11445: goto B11445;
      11459: goto B11459;
      11464: goto B11464;
      11467: goto B11467;
      11470: goto B11470;
    else D.Trap('invalid continuation') end;
  B11421:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(11445); goto B11445 end else begin D.Step(11431); goto B11431 end;
  B11431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11434;
    D.Enter(149,D.Frame^);
    Exit;
  B11434:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Global(4)] := v4;
    v5 := D.Global(19);
    v6 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v5)],v6);
    begin D.Step(11445); goto B11445 end;
  B11445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(11470); goto B11470 end else begin D.Step(11459); goto B11459 end;
  B11459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 11464;
    D.Invoke(D.Target(1),23);
    Exit;
  B11464:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11470); goto B11470 end else begin D.Step(11467); goto B11467 end;
  B11467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11470;
    D.Enter(99,D.Frame^);
    Exit;
  B11470:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B11471;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11471: goto B11471;
    else D.Trap('invalid continuation') end;
  B11471:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v4;
    D.Words[D.Global(4)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B11482, B11493, B11496;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11482: goto B11482;
      11493: goto B11493;
      11496: goto B11496;
    else D.Trap('invalid continuation') end;
  B11482:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 <> 5);
    if v6=0 then begin D.Step(11496); goto B11496 end else begin D.Step(11493); goto B11493 end;
  B11493:
    D.Trap('TRAP 72');
    Exit;
  B11496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B11504, B11515, B11518, B11529, B11532;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11504: goto B11504;
      11515: goto B11515;
      11518: goto B11518;
      11529: goto B11529;
      11532: goto B11532;
    else D.Trap('invalid continuation') end;
  B11504:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(11518); goto B11518 end else begin D.Step(11515); goto B11515 end;
  B11515:
    D.Trap('TRAP 72');
    Exit;
  B11518:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(11532); goto B11532 end else begin D.Step(11529); goto B11529 end;
  B11529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11532;
    D.Enter(98,D.Frame^);
    Exit;
  B11532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B11533, B11548, B11554, B11559, B11562, B11571, B11574, B11578, B11584, B11585, B11589, B11594, B11597, B11603;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11533: goto B11533;
      11548: goto B11548;
      11554: goto B11554;
      11559: goto B11559;
      11562: goto B11562;
      11571: goto B11571;
      11574: goto B11574;
      11578: goto B11578;
      11584: goto B11584;
      11585: goto B11585;
      11589: goto B11589;
      11594: goto B11594;
      11597: goto B11597;
      11603: goto B11603;
    else D.Trap('invalid continuation') end;
  B11533:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v7);
    PC := 11548;
    D.Invoke(D.Target(1),28);
    Exit;
  B11548:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(11574); goto B11574 end else begin D.Step(11554); goto B11554 end;
  B11554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(11562); goto B11562 end else begin D.Step(11559); goto B11559 end;
  B11559:
    D.Trap('TRAP 72');
    Exit;
  B11562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11574); goto B11574 end else begin D.Step(11571); goto B11571 end;
  B11571:
    D.Trap('TRAP 72');
    Exit;
  B11574:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11585); goto B11585 end else begin D.Step(11578); goto B11578 end;
  B11578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11584;
    D.Invoke(D.Target(6),48);
    Exit;
  B11584:
    D.ReturnFrame();
    Exit;
  B11585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11589); goto B11589 end;
  B11589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11603); goto B11603 end else begin D.Step(11594); goto B11594 end;
  B11594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 11597;
    D.IndirectCall();
    Exit;
  B11597:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(11589); goto B11589 end;
  B11603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B11604, B11614, B11617, B11621, B11624, B11632, B11637;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11604: goto B11604;
      11614: goto B11614;
      11617: goto B11617;
      11621: goto B11621;
      11624: goto B11624;
      11632: goto B11632;
      11637: goto B11637;
    else D.Trap('invalid continuation') end;
  B11604:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(11617); goto B11617 end else begin D.Step(11614); goto B11614 end;
  B11614:
    D.Trap('TRAP 72');
    Exit;
  B11617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(11624); goto B11624 end else begin D.Step(11621); goto B11621 end;
  B11621:
    D.Trap('TRAP 72');
    Exit;
  B11624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 11632;
    D.Invoke(D.Target(1),28);
    Exit;
  B11632:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 11637;
    D.Invoke(D.Target(6),47);
    Exit;
  B11637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine150;
  label B11638, B11645;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      11638: goto B11638;
      11645: goto B11645;
    else D.Trap('invalid continuation') end;
  B11638:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11645;
    D.Invoke(D.Target(4),13);
    Exit;
  B11645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine151;
  label B11646, B11678;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      11646: goto B11646;
      11678: goto B11678;
    else D.Trap('invalid continuation') end;
  B11646:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(Int64(v6)+5)] := v10;
    v11 := D.Words[D.Global(20)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    D.Words[D.Check(Int64(v11)+6)] := v13;
    v14 := D.Words[D.Global(20)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Store(v15);
    v16 := D.Words[D.Global(20)];
    D.ResultWord(v16);
    PC := 11678;
    D.IndirectCall();
    Exit;
  B11678:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine152;
  label B11679, B11685, B11687, B11692, B11702, B11706;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11679: goto B11679;
      11685: goto B11685;
      11687: goto B11687;
      11692: goto B11692;
      11702: goto B11702;
      11706: goto B11706;
    else D.Trap('invalid continuation') end;
  B11679:
    D.Reserve(2);
    D.ResultWord(0);
    PC := 11685;
    D.Invoke(D.Target(6),9);
    Exit;
  B11685:
    PC := 11687;
    D.Enter(59,D.Frame^);
    Exit;
  B11687:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 11692;
    D.Invoke(D.Target(6),1);
    Exit;
  B11692:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 11702;
    D.Invoke(D.Target(6),87);
    Exit;
  B11702:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 11706;
    D.Invoke(D.Target(6),88);
    Exit;
  B11706:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine153;
  label B11707, B11799;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      11707: goto B11707;
      11799: goto B11799;
    else D.Trap('invalid continuation') end;
  B11707:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := 258 or (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(Int64(v8)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(3)];
    v13 := D.ExternalWord(D.Target(1),6);
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(Int64(v11)+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+5)] := 0;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Global(6)];
    v18 := D.ExternalWord(D.Target(5),12);
    v19 := LongInt(Int64(v17) + (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v20)+9)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.ExternalWord(D.Target(1),6);
    D.Words[D.Check(Int64(v22)+8)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.ExternalWord(D.Target(6),7);
    D.Words[D.Check(Int64(v24)+3)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+4)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Global(2)];
    v31 := LongInt(Int64(v29) + (v30));
    D.Words[D.Check(Int64(v26)+4)] := v31;
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v32)+10)] := v33;
    v34 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v34)+11)] := 0;
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := LongInt(Int64(v35) + (12));
    v37 := D.Pool()+268;
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(Int64(v36)+0)] := v38;
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := D.Words[D.Check(D.Frame^)];
    v41 := D.Words[D.Check(Int64(v40)+5)];
    D.Words[D.Check(Int64(v39)+13)] := v41;
    v42 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v42)+14)] := 0;
    v43 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v43)+15)] := 0;
    v44 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v44);
    D.ResultWord(15);
    D.ResultWord(16);
    PC := 11799;
    D.Enter(151,D.Frame^);
    Exit;
  B11799:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine154;
  label B11800, B11804, B11809, B11824;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11800: goto B11800;
      11804: goto B11804;
      11809: goto B11809;
      11824: goto B11824;
    else D.Trap('invalid continuation') end;
  B11800:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(11804); goto B11804 end;
  B11804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(11824); goto B11824 end else begin D.Step(11809); goto B11809 end;
  B11809:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(11804); goto B11804 end;
  B11824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine155;
  label B11825, B11842, B11844, B11850, B11858, B11863, B11879, B11889, B11896;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11825: goto B11825;
      11842: goto B11842;
      11844: goto B11844;
      11850: goto B11850;
      11858: goto B11858;
      11863: goto B11863;
      11879: goto B11879;
      11889: goto B11889;
      11896: goto B11896;
    else D.Trap('invalid continuation') end;
  B11825:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 11842;
    D.Invoke(D.Target(5),2);
    Exit;
  B11842:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(11844); goto B11844 end;
  B11844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(11863); goto B11863 end else begin D.Step(11850); goto B11850 end;
  B11850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(11863); goto B11863 end else begin D.Step(11858); goto B11858 end;
  B11858:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(11844); goto B11844 end;
  B11863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(11863); goto B11863 end else begin D.Step(11879); goto B11879 end;
  B11879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 11889;
    D.Enter(151,D.Frame^);
    Exit;
  B11889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 11896;
    D.Enter(151,D.Frame^);
    Exit;
  B11896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine156;
  label B11897, B11906, B11912, B11919, B11921, B11925, B11927, B11932;
  var v1, v2: LongInt;
  begin
    case PC of
      11897: goto B11897;
      11906: goto B11906;
      11912: goto B11912;
      11919: goto B11919;
      11921: goto B11921;
      11925: goto B11925;
      11927: goto B11927;
      11932: goto B11932;
    else D.Trap('invalid continuation') end;
  B11897:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Global(21);
    D.ResultWord(v1);
    PC := 11906;
    D.Invoke(D.Target(4),10);
    Exit;
  B11906:
    v1 := D.Token(0,150);
    D.ResultWord(v1);
    PC := 11912;
    D.Invoke(D.Target(1),20);
    Exit;
  B11912:
    v1 := D.Words[D.Global(21)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11919;
    D.Invoke(D.Target(4),14);
    Exit;
  B11919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11927); goto B11927 end else begin D.Step(11921); goto B11921 end;
  B11921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11925;
    D.Enter(155,v2);
    Exit;
  B11925:
    begin D.Step(11912); goto B11912 end;
  B11927:
    v1 := D.Global(21);
    D.ResultWord(v1);
    PC := 11932;
    D.Invoke(D.Target(4),12);
    Exit;
  B11932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B11933, B11943, B11945, B11950, B11961, B11965, B11967, B11982, B11988, B11989, B11991, B11997, B12003, B12009, B12014, B12032, B12034, B12036, B12043;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11933: goto B11933;
      11943: goto B11943;
      11945: goto B11945;
      11950: goto B11950;
      11961: goto B11961;
      11965: goto B11965;
      11967: goto B11967;
      11982: goto B11982;
      11988: goto B11988;
      11989: goto B11989;
      11991: goto B11991;
      11997: goto B11997;
      12003: goto B12003;
      12009: goto B12009;
      12014: goto B12014;
      12032: goto B12032;
      12034: goto B12034;
      12036: goto B12036;
      12043: goto B12043;
    else D.Trap('invalid continuation') end;
  B11933:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    PC := 11943;
    D.Enter(152,D.Frame^);
    Exit;
  B11943:
    PC := 11945;
    D.Enter(154,D.Frame^);
    Exit;
  B11945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 11950;
    D.Invoke(D.Target(6),1);
    Exit;
  B11950:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(11965); goto B11965 end else begin D.Step(11961); goto B11961 end;
  B11961:
    D.Words[D.Check(D.Frame^+11)] := 8;
    begin D.Step(11967); goto B11967 end;
  B11965:
    D.Words[D.Check(D.Frame^+11)] := 7;
    begin D.Step(11967); goto B11967 end;
  B11967:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.Global(20);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Token(5,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11982;
    D.IndirectCall();
    Exit;
  B11982:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11989); goto B11989 end else begin D.Step(11988); goto B11988 end;
  B11988:
    D.ReturnFrame();
    Exit;
  B11989:
    PC := 11991;
    D.Enter(153,D.Frame^);
    Exit;
  B11991:
    v1 := D.Token(0,151);
    D.ResultWord(v1);
    PC := 11997;
    D.Invoke(D.Target(6),92);
    Exit;
  B11997:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 12003;
    D.Enter(151,D.Frame^);
    Exit;
  B12003:
    v1 := D.Token(0,151);
    D.ResultWord(v1);
    PC := 12009;
    D.Invoke(D.Target(6),91);
    Exit;
  B12009:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12034); goto B12034 end else begin D.Step(12014); goto B12014 end;
  B12014:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 12032;
    D.Enter(151,D.Frame^);
    Exit;
  B12032:
    begin D.Step(12009); goto B12009 end;
  B12034:
    PC := 12036;
    D.Enter(156,D.Frame^);
    Exit;
  B12036:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Store(v1);
    v2 := D.Global(20);
    D.ResultWord(v2);
    PC := 12043;
    D.IndirectCall();
    Exit;
  B12043:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B12044, B12060, B12072, B12090, B12095, B12102, B12107, B12110, B12115, B12120, B12131, B12137, B12139, B12142;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12044: goto B12044;
      12060: goto B12060;
      12072: goto B12072;
      12090: goto B12090;
      12095: goto B12095;
      12102: goto B12102;
      12107: goto B12107;
      12110: goto B12110;
      12115: goto B12115;
      12120: goto B12120;
      12131: goto B12131;
      12137: goto B12137;
      12139: goto B12139;
      12142: goto B12142;
    else D.Trap('invalid continuation') end;
  B12044:
    D.Reserve(4);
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
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(6),2)] := v8;
    PC := 12060;
    D.Invoke(D.Target(6),93);
    Exit;
  B12060:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 0;
    PC := 12072;
    D.Enter(124,D.Frame^);
    Exit;
  B12072:
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 0;
    D.Words[D.Global(3)] := 2;
    D.Words[D.Global(4)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(12090); goto B12090 end;
  B12090:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(12107); goto B12107 end else begin D.Step(12095); goto B12095 end;
  B12095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(12107); goto B12107 end else begin D.Step(12102); goto B12102 end;
  B12102:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(12090); goto B12090 end;
  B12107:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(12110); goto B12110 end;
  B12110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(12131); goto B12131 end else begin D.Step(12115); goto B12115 end;
  B12115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(12131); goto B12131 end else begin D.Step(12120); goto B12120 end;
  B12120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(12110); goto B12110 end;
  B12131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12137;
    D.Invoke(D.Target(6),44);
    Exit;
  B12137:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12142); goto B12142 end else begin D.Step(12139); goto B12139 end;
  B12139:
    D.Trap('TRAP 72');
    Exit;
  B12142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B12143, B12145, B12148;
  begin
    case PC of
      12143: goto B12143;
      12145: goto B12145;
      12148: goto B12148;
    else D.Trap('invalid continuation') end;
  B12143:
    PC := 12145;
    D.Enter(125,D.Frame^);
    Exit;
  B12145:
    PC := 12148;
    D.Invoke(D.Target(6),94);
    Exit;
  B12148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B12149;
  var v1: LongInt;
  begin
    case PC of
      12149: goto B12149;
    else D.Trap('invalid continuation') end;
  B12149:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B12153;
  begin
    case PC of
      12153: goto B12153;
    else D.Trap('invalid continuation') end;
  B12153:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    628..661: Routine86;
    671..689: Routine87;
    696..707: Routine88;
    708..723: Routine89;
    735..756: Routine90;
    757..791: Routine2;
    792..804: Routine3;
    805..852: Routine14;
    853..869: Routine15;
    870..885: Routine7;
    890..890: Routine8;
    896..896: Routine9;
    909..1044: Routine1;
    1045..1086: Routine91;
    1090..1254: Routine92;
    1255..1367: Routine93;
    1371..1474: Routine94;
    1480..1535: Routine95;
    1536..1735: Routine24;
    1736..1757: Routine96;
    1758..1855: Routine97;
    1859..1980: Routine98;
    1985..2039: Routine99;
    2040..2112: Routine100;
    2113..2138: Routine101;
    2139..2276: Routine23;
    2286..2419: Routine20;
    2425..2625: Routine21;
    2626..2705: Routine102;
    2706..2739: Routine103;
    2744..2879: Routine104;
    2884..2969: Routine105;
    2970..3056: Routine106;
    3061..3147: Routine22;
    3148..3371: Routine34;
    3372..3447: Routine107;
    3448..3540: Routine108;
    3541..3609: Routine109;
    3610..3801: Routine110;
    3802..3898: Routine35;
    3899..3970: Routine111;
    3971..4017: Routine16;
    4024..4094: Routine17;
    4095..4428: Routine18;
    4429..4474: Routine19;
    4475..4498: Routine4;
    4499..4538: Routine5;
    4542..4603: Routine6;
    4604..4675: Routine113;
    4676..4777: Routine114;
    4778..4842: Routine115;
    4843..4940: Routine112;
    4941..4975: Routine116;
    4976..4991: Routine118;
    4992..5113: Routine117;
    5114..5151: Routine119;
    5152..5234: Routine120;
    5235..5703: Routine10;
    5706..5758: Routine10_1;
    5759..5798: Routine11;
    5799..5886: Routine121;
    5887..5991: Routine12;
    5992..6058: Routine13;
    6059..6099: Routine122;
    6101..6104: Routine59;
    6105..6134: Routine60;
    6135..6138: Routine36;
    6139..6142: Routine38;
    6143..6146: Routine37;
    6147..6150: Routine39;
    6151..6162: Routine40;
    6163..6166: Routine41;
    6167..6170: Routine42;
    6171..6182: Routine43;
    6183..6194: Routine50;
    6195..6198: Routine51;
    6199..6202: Routine52;
    6203..6215: Routine61;
    6216..6255: Routine62;
    6257..6262: Routine63;
    6263..6268: Routine64;
    6269..6321: Routine44;
    6322..6344: Routine45;
    6345..6367: Routine46;
    6368..6416: Routine47;
    6417..6423: Routine48;
    6424..6446: Routine49;
    6447..6491: Routine53;
    6492..6527: Routine54;
    6528..6596: Routine55;
    6597..6600: Routine56;
    6601..6604: Routine57;
    6605..6620: Routine58;
    6621..6624: Routine123;
    6625..6637: Routine124;
    6640..6650: Routine125;
    6651..6719: Routine65;
    6720..6725: Routine66;
    6726..6830: Routine126;
    6831..6925: Routine127;
    6926..7016: Routine25;
    7024..7231: Routine26;
    7232..7280: Routine128;
    7282..7320: Routine129;
    7321..7353: Routine130;
    7354..7385: Routine131;
    7386..7430: Routine132;
    7431..7478: Routine133;
    7479..7563: Routine134;
    7564..7650: Routine135;
    7651..7936: Routine27;
    7937..7999: Routine28;
    8000..8310: Routine29;
    8311..8507: Routine30;
    8512..8579: Routine31;
    8580..8808: Routine33;
    8813..8888: Routine137;
    8889..8917: Routine138;
    8918..8956: Routine139;
    8957..9010: Routine140;
    9011..9127: Routine141;
    9128..9178: Routine142;
    9179..9211: Routine143;
    9212..9633: Routine136;
    9640..9698: Routine136_1;
    9699..9851: Routine145;
    9852..10029: Routine146;
    10030..10530: Routine144;
    10541..10722: Routine144_1;
    10723..10790: Routine32;
    10791..10836: Routine70;
    10837..10924: Routine147;
    10925..10972: Routine148;
    10973..11040: Routine71;
    11041..11041: Routine72;
    11060..11127: Routine73;
    11128..11139: Routine74;
    11140..11183: Routine75;
    11184..11205: Routine67;
    11217..11274: Routine68;
    11275..11286: Routine149;
    11288..11420: Routine76;
    11421..11470: Routine69;
    11471..11471: Routine77;
    11482..11496: Routine78;
    11504..11532: Routine79;
    11533..11603: Routine80;
    11604..11637: Routine81;
    11638..11645: Routine150;
    11646..11678: Routine151;
    11679..11706: Routine152;
    11707..11799: Routine153;
    11800..11824: Routine154;
    11825..11896: Routine155;
    11897..11932: Routine156;
    11933..12043: Routine82;
    12044..12142: Routine83;
    12143..12148: Routine84;
    12149..12149: Routine85;
    12153..12153: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

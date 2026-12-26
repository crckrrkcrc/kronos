unit ExAot0_osKernel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from os/osKernel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init0(var Image: TCodeModule);
procedure Run0(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init0(var Image: TCodeModule);
  const DataBytes: array[0..991] of Byte = (
    111,115,75,101,114,110,101,108,0,0,0,0,105,108,108,101,103,97,108,32,103,108,111,98,97,108,32,108,105,110,107,115,
    92,110,0,0,35,112,114,111,99,101,115,115,58,32,37,36,56,104,32,99,97,117,115,101,58,32,91,37,36,35,50,104,
    93,92,110,0,35,37,115,58,0,0,0,0,92,110,105,108,108,101,103,97,108,32,114,101,103,105,115,116,101,114,32,76,
    61,37,56,104,0,0,0,0,92,110,105,110,118,97,108,105,100,32,80,45,116,97,98,33,32,0,0,0,32,37,48,35,
    104,32,91,37,48,35,104,93,0,0,0,0,32,123,32,92,110,37,115,58,0,0,0,0,92,110,0,0,35,73,76,76,
    69,71,65,76,32,112,114,111,99,101,115,115,58,32,37,56,104,92,110,0,67,6,0,0,113,6,0,0,67,6,0,0,
    90,6,0,0,72,6,0,0,147,6,0,0,92,110,83,99,104,101,100,117,108,101,114,58,32,112,114,111,99,101,115,115,
    111,114,32,102,105,120,32,105,110,116,101,114,114,117,112,116,32,101,114,114,111,114,92,110,0,0,0,0,92,110,111,115,
    83,99,104,101,100,117,108,101,114,58,32,105,108,108,101,103,97,108,32,112,114,111,99,101,115,115,32,37,48,56,104,92,
    110,0,0,0,92,110,37,115,92,110,0,0,92,110,111,115,83,99,104,101,100,117,108,101,114,58,32,117,110,101,120,112,
    101,99,116,101,100,32,105,110,116,101,114,114,117,112,116,32,37,48,50,104,92,110,0,0,32,32,32,32,37,48,56,104,
    32,37,48,53,104,32,40,37,53,100,41,92,110,0,0,0,32,32,37,99,32,37,48,56,104,32,115,105,122,101,61,37,
    48,53,104,32,40,37,53,100,41,32,102,114,101,101,61,37,48,53,104,32,40,37,53,100,41,92,110,0,77,69,77,32,
    0,0,0,0,109,101,109,111,114,121,32,115,101,103,109,101,110,116,32,111,118,101,114,108,97,112,115,32,37,48,56,104,
    46,46,37,48,56,104,92,110,0,0,0,0,109,101,109,111,114,121,32,101,114,114,111,114,32,97,116,32,97,100,100,114,
    101,115,115,32,37,48,56,104,92,110,0,0,78,65,77,69,0,0,0,0,69,120,99,101,108,115,105,111,114,32,105,86,
    32,49,46,51,49,0,0,0,98,36,0,0,96,4,0,0,106,4,0,0,34,6,0,0,42,31,0,0,65,9,0,0,
    229,8,0,0,241,8,0,0,245,6,0,0,214,7,0,0,81,8,0,0,71,12,0,0,162,11,0,0,224,11,0,0,
    35,12,0,0,136,9,0,0,210,9,0,0,103,10,0,0,162,13,0,0,96,12,0,0,61,13,0,0,182,12,0,0,
    177,14,0,0,219,14,0,0,156,1,0,0,250,3,0,0,225,19,0,0,20,20,0,0,114,18,0,0,218,18,0,0,
    8,17,0,0,164,32,0,0,48,33,0,0,227,28,0,0,27,28,0,0,130,28,0,0,160,28,0,0,238,28,0,0,
    33,29,0,0,92,29,0,0,130,27,0,0,38,30,0,0,125,30,0,0,203,24,0,0,62,25,0,0,194,25,0,0,
    41,26,0,0,170,26,0,0,10,27,0,0,178,35,0,0,237,35,0,0,241,35,0,0,246,35,0,0,96,17,0,0,
    157,17,0,0,144,1,0,0,63,2,0,0,130,2,0,0,140,2,0,0,190,2,0,0,53,4,0,0,125,4,0,0,
    219,4,0,0,120,5,0,0,253,5,0,0,163,6,0,0,133,7,0,0,180,13,0,0,41,15,0,0,25,16,0,0,
    43,16,0,0,152,16,0,0,244,16,0,0,63,17,0,0,109,17,0,0,194,17,0,0,245,19,0,0,151,21,0,0,
    96,20,0,0,126,21,0,0,1,22,0,0,233,21,0,0,238,23,0,0,200,27,0,0,151,29,0,0,230,29,0,0,
    23,30,0,0,241,34,0,0,148,31,0,0,169,31,0,0,193,31,0,0,234,32,0,0,97,33,0,0,128,33,0,0,
    217,33,0,0,251,33,0,0,69,34,0,0,180,34,0,0,231,35,0,0,57,36,0,0,43,0,0,0,4,0,0,0,
    40,0,0,0,5,0,0,0,35,0,0,0,5,0,0,0,33,0,0,0,32,0,0,0,32,0,0,0,64,0,0,0,
    29,0,0,0,32,0,0,0,25,0,0,0,5,0,0,0,24,0,0,0,6,0,0,0,23,0,0,0,18,0,0,0);

  begin with Image do begin
    Name := 'osKernel'; Path := Name+'.pas';
    Pool := 130; Procs := 100; Code := Procs;
    Multi := 9; Extra := 171;
    Globals := 51; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 49;
    Imports[1].Target := 35;
    Imports[2].Target := 34;
    Imports[3].Target := 56;
    Imports[4].Target := 59;
    Imports[5].Target := 55;
  end end;

procedure Run0(var PC: Integer; const D: TDirectContext);
  procedure Routine55;
  label B400, B404, B408, B411;
  var v1: LongInt;
  begin
    case PC of
      400: goto B400;
      404: goto B404;
      408: goto B408;
      411: goto B411;
    else D.Trap('invalid continuation') end;
  B400:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(408); goto B408 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Mask^ := v1;
    begin D.Step(408); goto B408 end;
  B408:
    D.Finished^ := True;
    Exit;
  B411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B412, B427, B431, B433, B437, B563, B574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75: LongInt;
  begin
    case PC of
      412: goto B412;
      427: goto B427;
      431: goto B431;
      433: goto B433;
      437: goto B437;
      563: goto B563;
      574: goto B574;
    else D.Trap('invalid continuation') end;
  B412:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(431); goto B431 end end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 30);
    D.ResultWord(v2);
    begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Argument();
    if v1=0 then begin D.Step(437); goto B437 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(255),8 and 31));
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (9));
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(RolDWord(Cardinal(v16),8 and 31));
    v18 := v17 and (255);
    v19 := LongInt(Int64(v15) + (v18));
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v21)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Mask^;
    D.Words[D.Check(Int64(v25)+3)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(Int64(v30)+1)];
    v32 := LongInt(Int64(v31) + (5));
    D.Words[D.Check(Int64(v28)+4)] := v32;
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := D.Words[D.Check(Int64(v34)+1)];
    v36 := LongInt(Int64(v35) + (4));
    D.Words[D.Check(D.Frame^+9)] := v36;
    D.Words[D.Check(Int64(v36)+0)] := 0;
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    v39 := D.Words[D.Check(D.Frame^+6)];
    v40 := D.Words[D.Check(D.Frame^+5)];
    v41 := LongInt(Int64(v39) + (v40));
    v42 := LongInt(Int64(v41) - (1));
    D.Words[D.Check(Int64(v38)+5)] := v42;
    v43 := D.Words[D.Check(D.Frame^+4)];
    v44 := D.Words[D.Check(Int64(v43)+0)];
    D.Words[D.Check(Int64(v44)+6)] := 0;
    v45 := D.Words[D.Check(D.Frame^+4)];
    v46 := D.Words[D.Check(Int64(v45)+0)];
    D.Words[D.Check(Int64(v46)+7)] := 2147483520;
    v47 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(D.Frame^+8)] := v47;
    v48 := D.Words[D.Check(D.Frame^+4)];
    v49 := D.Words[D.Check(Int64(v48)+0)];
    v50 := D.Words[D.Check(D.Frame^+8)];
    v51 := D.Words[D.Check(Int64(v50)+8)];
    D.Words[D.Check(Int64(v49)+8)] := v51;
    v52 := D.Words[D.Check(D.Frame^+4)];
    v53 := D.Words[D.Check(Int64(v52)+0)];
    v54 := D.Words[D.Check(Int64(v53)+1)];
    D.Words[D.Check(D.Frame^+10)] := v54;
    v55 := D.Token(0,55);
    v56 := LongInt(RorDWord(Cardinal(255),8 and 31));
    v57 := v55 and not (v56);
    D.Words[D.Check(D.Frame^+9)] := v57;
    v58 := D.Words[D.Check(D.Frame^+10)];
    v59 := D.Words[D.Check(D.Frame^+9)];
    v60 := D.Words[D.Check(Int64(v59)+0)];
    D.Words[D.Check(Int64(v58)+0)] := v60;
    v61 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v61)+1)] := 2147483520;
    v62 := D.Words[D.Check(D.Frame^+10)];
    v63 := D.Words[D.Check(Int64(v62)+0)];
    v64 := D.Words[D.Check(Int64(v63)+0)];
    v65 := D.Token(0,55);
    v66 := LongInt(RolDWord(Cardinal(v65),8 and 31));
    v67 := v66 and (255);
    v68 := LongInt(Int64(v64) + (v67));
    D.Words[D.Check(D.Frame^+9)] := v68;
    v69 := D.Words[D.Check(D.Frame^+10)];
    v70 := D.Words[D.Check(D.Frame^+9)];
    v71 := D.Words[D.Check(Int64(v70)+0)];
    v72 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v73 := v71 or (v72);
    D.Words[D.Check(Int64(v69)+2)] := v73;
    v74 := D.Words[D.Global(18)];
    v75 := Ord(v74=0);
    if v75=0 then begin D.Step(574); goto B574 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 30);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v4)+3)] := v5;
    begin D.Step(574); goto B574 end;
  B574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B575, B592, B599, B602, B613, B615, B620, B625, B629, B640;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      575: goto B575;
      592: goto B592;
      599: goto B599;
      602: goto B602;
      613: goto B613;
      615: goto B615;
      620: goto B620;
      625: goto B625;
      629: goto B629;
      640: goto B640;
    else D.Trap('invalid continuation') end;
  B575:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(0))];
    D.Words[D.Check(D.Frame^+11)] := v6;
    begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 256);
    if v2=0 then begin D.Step(602); goto B602 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(615); goto B615 end else begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(629); goto B629 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(629); goto B629 end else begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(592); goto B592 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B642, B648, B651;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      642: goto B642;
      648: goto B648;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B642:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 2147483520);
    D.ResultWord(v2);
    begin D.Step(651); goto B651 end;
  B651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B652, B657, B659, B664, B666, B671, B673, B696, B700;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      652: goto B652;
      657: goto B657;
      659: goto B659;
      664: goto B664;
      666: goto B666;
      671: goto B671;
      673: goto B673;
      696: goto B696;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B652:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 657;
    D.Enter(57,v3);
    Exit;
  B657:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(671); goto B671 end end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 664;
    D.Enter(57,v3);
    Exit;
  B664:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(671); goto B671 end end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 671;
    D.Enter(57,v3);
    Exit;
  B671:
    v1 := D.Argument();
    if v1=0 then begin D.Step(700); goto B700 end else begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Pool()+3;
    v9 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 696;
    D.Invoke(D.Target(4),6);
    Exit;
  B696:
    D.Release(2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B700:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B702, B756, B763, B767, B769, B770, B800, B802, B806, B808, B838, B842, B850, B856, B879, B883, B923, B932, B939, B946, B949, B979, B981, B993, B1015;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      702: goto B702;
      756: goto B756;
      763: goto B763;
      767: goto B767;
      769: goto B769;
      770: goto B770;
      800: goto B800;
      802: goto B802;
      806: goto B806;
      808: goto B808;
      838: goto B838;
      842: goto B842;
      850: goto B850;
      856: goto B856;
      879: goto B879;
      883: goto B883;
      923: goto B923;
      932: goto B932;
      939: goto B939;
      946: goto B946;
      949: goto B949;
      979: goto B979;
      981: goto B981;
      993: goto B993;
      1015: goto B1015;
    else D.Trap('invalid continuation') end;
  B702:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Reserve(2);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v11)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := LongInt(Int64(v16) + (7));
    v18 := D.Pool()+9;
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(31);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+4)];
    D.Words[D.Check(Int64(v19)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+4)];
    v24 := D.Words[D.Check(Int64(v23)+6)];
    D.Words[D.Check(Int64(v19)+1)] := v24;
    D.RestoreValues(v19);
    D.ResultWord(1);
    PC := 756;
    D.Invoke(D.Target(4),6);
    Exit;
  B756:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(767); goto B767 end end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 767;
    D.Enter(58,v2);
    Exit;
  B767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(770); goto B770 end else begin D.Step(769); goto B769 end;
  B769:
    D.ReturnFrame();
    Exit;
  B770:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Pool()+17;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 800;
    D.Invoke(D.Target(4),6);
    Exit;
  B800:
    D.Release(3);
    begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 806;
    D.Enter(57,v2);
    Exit;
  B806:
    v1 := D.Argument();
    if v1=0 then begin D.Step(842); goto B842 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Pool()+19;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(24);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 838;
    D.Invoke(D.Target(4),6);
    Exit;
  B838:
    D.Release(3);
    begin D.Step(993); goto B993 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 850;
    D.Enter(56,v4);
    Exit;
  B850:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(883); goto B883 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Pool()+26;
    v9 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 879;
    D.Invoke(D.Target(4),6);
    Exit;
  B879:
    D.Release(2);
    begin D.Step(993); goto B993 end;
  B883:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Pool()+31;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(12);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(v15))];
    v17 := LongInt(Int64(v12) - (v16));
    D.Words[D.Check(Int64(v10)+1)] := v17;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 923;
    D.Invoke(D.Target(4),6);
    Exit;
  B923:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(993); goto B993 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    if v3=0 then begin D.Step(981); goto B981 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 946;
    D.Enter(58,v3);
    Exit;
  B946:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(993); goto B993 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Pool()+35;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(8);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 979;
    D.Invoke(D.Target(4),6);
    Exit;
  B979:
    D.Release(3);
    begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (65535);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(802); goto B802 end;
  B993:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Pool()+38;
    v9 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 1015;
    D.Invoke(D.Target(4),6);
    Exit;
  B1015:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1018, B1030, B1032, B1059, B1062, B1063, B1071, B1073, B1076;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1018: goto B1018;
      1030: goto B1030;
      1032: goto B1032;
      1059: goto B1059;
      1062: goto B1062;
      1063: goto B1063;
      1071: goto B1071;
      1073: goto B1073;
      1076: goto B1076;
    else D.Trap('invalid continuation') end;
  B1018:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1030;
    D.Enter(57,D.Frame^);
    Exit;
  B1030:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Check(D.Frame^+7);
    v6 := D.Pool()+39;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(23);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1059;
    D.Invoke(D.Target(4),6);
    Exit;
  B1059:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1062:
    PC := 1063;
    D.Enter(1,D.Frame^);
    Exit;
  B1063:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1071;
    D.Enter(5,D.Frame^);
    Exit;
  B1071:
    PC := 1073;
    D.Enter(59,D.Frame^);
    Exit;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1076;
    D.Enter(5,D.Frame^);
    Exit;
  B1076:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B1077, B1086, B1090, B1092, B1104, B1110, B1118;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1077: goto B1077;
      1086: goto B1086;
      1090: goto B1090;
      1092: goto B1092;
      1104: goto B1104;
      1110: goto B1110;
      1118: goto B1118;
    else D.Trap('invalid continuation') end;
  B1077:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1090); goto B1090 end else begin D.Step(1086); goto B1086 end;
  B1086:
    D.Words[D.Check(D.Frame^+4)] := 2;
    begin D.Step(1092); goto B1092 end;
  B1090:
    D.Words[D.Check(D.Frame^+4)] := 3;
    begin D.Step(1092); goto B1092 end;
  B1092:
    D.Words[D.Global(20)] := 1;
    v1 := D.Words[D.Global(19)];
    if (v1<2147483520) or (v1>2147483520) then D.Trap('range');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    PC := 1104;
    D.Idle();
    Exit;
  B1104:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Global(21);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1118;
    D.TransferProcess();
    Exit;
  B1118:
    begin D.Step(1092); goto B1092 end;
  end;
  procedure Routine1;
  label B1120;
  var v1, v2: LongInt;
  begin
    case PC of
      1120: goto B1120;
    else D.Trap('invalid continuation') end;
  B1120:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1130, B1143, B1145;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1130: goto B1130;
      1143: goto B1143;
      1145: goto B1145;
    else D.Trap('invalid continuation') end;
  B1130:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1145;
    D.Enter(10,D.Frame^);
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B1149, B1175, B1180, B1195, B1201, B1216, B1233;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1149: goto B1149;
      1175: goto B1175;
      1180: goto B1180;
      1195: goto B1195;
      1201: goto B1201;
      1216: goto B1216;
      1233: goto B1233;
    else D.Trap('invalid continuation') end;
  B1149:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Global(19)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(19)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1175); goto B1175 end;
  B1175:
    D.Words[D.Global(19)] := 2147483520;
    begin D.Step(1195); goto B1195 end;
  B1180:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    begin D.Step(1233); goto B1233 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B1243, B1266, B1272, B1278, B1285, B1290, B1300, B1308, B1319, B1324, B1336, B1347, B1350, B1354, B1356, B1375, B1392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1243: goto B1243;
      1266: goto B1266;
      1272: goto B1272;
      1278: goto B1278;
      1285: goto B1285;
      1290: goto B1290;
      1300: goto B1300;
      1308: goto B1308;
      1319: goto B1319;
      1324: goto B1324;
      1336: goto B1336;
      1347: goto B1347;
      1350: goto B1350;
      1354: goto B1354;
      1356: goto B1356;
      1375: goto B1375;
      1392: goto B1392;
    else D.Trap('invalid continuation') end;
  B1243:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Check(Int64(v4)+18);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1278); goto B1278 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(1300); goto B1300 end;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1290); goto B1290 end else begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Global(20);
    v2 := D.Check(v1);
    v3 := D.Words[v2];
    D.Words[v2] := 0;
    if v3=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and not (3);
    D.Words[D.Check(Int64(v3)+3)] := v5;
    begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v3;
    begin D.Step(1392); goto B1392 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1354); goto B1354 end end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    begin D.Step(1392); goto B1392 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(19);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B1400, B1417, B1422, B1428, B1439, B1458, B1463, B1476, B1478, B1484, B1490, B1497, B1502, B1512, B1520, B1523, B1529, B1532;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1400: goto B1400;
      1417: goto B1417;
      1422: goto B1422;
      1428: goto B1428;
      1439: goto B1439;
      1458: goto B1458;
      1463: goto B1463;
      1476: goto B1476;
      1478: goto B1478;
      1484: goto B1484;
      1490: goto B1490;
      1497: goto B1497;
      1502: goto B1502;
      1512: goto B1512;
      1520: goto B1520;
      1523: goto B1523;
      1529: goto B1529;
      1532: goto B1532;
    else D.Trap('invalid continuation') end;
  B1400:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 5;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := 2147483520;
    begin D.Step(1458); goto B1458 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 1458;
    D.Enter(62,D.Frame^);
    Exit;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1417); goto B1417 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+18);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(1512); goto B1512 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(1502); goto B1502 end;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1532;
    D.Enter(12,D.Frame^);
    Exit;
  B1532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B1533, B1548, B1553, B1567, B1569;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1533: goto B1533;
      1548: goto B1548;
      1553: goto B1553;
      1567: goto B1567;
      1569: goto B1569;
    else D.Trap('invalid continuation') end;
  B1533:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1548;
    D.Enter(11,D.Frame^);
    Exit;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1553;
    D.Enter(15,D.Frame^);
    Exit;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if (v2<5) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1569;
    D.Enter(12,D.Frame^);
    Exit;
  B1569:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1570, B1600, B1603, B1606, B1608, B1624, B1626, B1632, B1639, B1647, B1649, B1655, B1660, B1662, B1669, B1677, B1679, B1683, B1686, B1692, B1695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1570: goto B1570;
      1600: goto B1600;
      1603: goto B1603;
      1606: goto B1606;
      1608: goto B1608;
      1624: goto B1624;
      1626: goto B1626;
      1632: goto B1632;
      1639: goto B1639;
      1647: goto B1647;
      1649: goto B1649;
      1655: goto B1655;
      1660: goto B1660;
      1662: goto B1662;
      1669: goto B1669;
      1677: goto B1677;
      1679: goto B1679;
      1683: goto B1683;
      1686: goto B1686;
      1692: goto B1692;
      1695: goto B1695;
    else D.Trap('invalid continuation') end;
  B1570:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+45;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Reserve(26);
    D.Release(26);
    v5 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v5;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord((v8>=0) and (v8<=5));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1606;
    D.Enter(63,D.Frame^);
    Exit;
  B1606:
    begin D.Step(1683); goto B1683 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+18);
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(Int64(v5)+5)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1624;
    D.Enter(62,D.Frame^);
    Exit;
  B1624:
    begin D.Step(1683); goto B1683 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(1683); goto B1683 end;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v2)+6)] := 80;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1647;
    D.Enter(63,D.Frame^);
    Exit;
  B1647:
    begin D.Step(1683); goto B1683 end;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1660); goto B1660 end end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1669); goto B1669 end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(1683); goto B1683 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v2)+6)] := 80;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1677;
    D.Enter(63,D.Frame^);
    Exit;
  B1677:
    begin D.Step(1683); goto B1683 end;
  B1679:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1692); goto B1692 end;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1695;
    D.Enter(64,D.Frame^);
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B1699, B1714, B1726, B1735, B1738, B1744, B1749, B1758, B1768, B1776;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1699: goto B1699;
      1714: goto B1714;
      1726: goto B1726;
      1735: goto B1735;
      1738: goto B1738;
      1744: goto B1744;
      1749: goto B1749;
      1758: goto B1758;
      1768: goto B1768;
      1776: goto B1776;
    else D.Trap('invalid continuation') end;
  B1699:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Global(26)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(26)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(1776); goto B1776 end;
  B1726:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1749); goto B1749 end else begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1738); goto B1738 end;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(1768); goto B1768 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(26)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    begin D.Step(1776); goto B1776 end;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Global(26);
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1781, B1791, B1802, B1808, B1816, B1835, B1839, B1871, B1876, B1891, B1897, B1906, B1911, B1913, B1921;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1781: goto B1781;
      1791: goto B1791;
      1802: goto B1802;
      1808: goto B1808;
      1816: goto B1816;
      1835: goto B1835;
      1839: goto B1839;
      1871: goto B1871;
      1876: goto B1876;
      1891: goto B1891;
      1897: goto B1897;
      1906: goto B1906;
      1911: goto B1911;
      1913: goto B1913;
      1921: goto B1921;
    else D.Trap('invalid continuation') end;
  B1781:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1839); goto B1839 end else begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1808); goto B1808 end;
  B1808:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(19)] := v5;
    v6 := D.Global(22);
    v7 := D.Words[D.Global(19)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1835;
    D.TransferProcess();
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B1839:
    v1 := D.Reserve(15);
    D.Release(15);
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v8)+2)] := 2;
    v9 := D.Words[D.Global(19)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(19)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(1876); goto B1876 end else begin D.Step(1871); goto B1871 end;
  B1871:
    D.Words[D.Global(19)] := 2147483520;
    begin D.Step(1891); goto B1891 end;
  B1876:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1897;
    D.Enter(65,D.Frame^);
    Exit;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v1;
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1906); goto B1906 end;
  B1906:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1911;
    D.TransferProcess();
    Exit;
  B1911:
    begin D.Step(1921); goto B1921 end;
  B1913:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1921;
    D.TransferProcess();
    Exit;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B1925, B1936, B1942, B1943, B1961, B1966, B1972, B1977, B1987, B1993, B1997, B2002;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1925: goto B1925;
      1936: goto B1936;
      1942: goto B1942;
      1943: goto B1943;
      1961: goto B1961;
      1966: goto B1966;
      1972: goto B1972;
      1977: goto B1977;
      1987: goto B1987;
      1993: goto B1993;
      1997: goto B1997;
      2002: goto B2002;
    else D.Trap('invalid continuation') end;
  B1925:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1936); goto B1936 end;
  B1936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1942); goto B1942 end;
  B1942:
    D.ReturnFrame();
    Exit;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+18);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1961); goto B1961 end;
  B1961:
    D.Words[D.Global(19)] := 2147483520;
    begin D.Step(1987); goto B1987 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(19)] := v2;
    begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2002;
    D.Enter(65,D.Frame^);
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2006, B2030, B2037, B2041, B2052, B2055, B2057, B2058, B2060, B2063, B2066, B2076, B2081, B2083, B2091, B2093, B2098, B2103, B2115, B2120, B2125;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2006: goto B2006;
      2030: goto B2030;
      2037: goto B2037;
      2041: goto B2041;
      2052: goto B2052;
      2055: goto B2055;
      2057: goto B2057;
      2058: goto B2058;
      2060: goto B2060;
      2063: goto B2063;
      2066: goto B2066;
      2076: goto B2076;
      2081: goto B2081;
      2083: goto B2083;
      2091: goto B2091;
      2093: goto B2093;
      2098: goto B2098;
      2103: goto B2103;
      2115: goto B2115;
      2120: goto B2120;
      2125: goto B2125;
    else D.Trap('invalid continuation') end;
  B2006:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(21);
    D.Release(21);
    v4 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v4;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(2041); goto B2041 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ProcessBase^;
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 = v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.ResultWord(0); begin D.Step(2055); goto B2055 end end else begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2058); goto B2058 end end else begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2093); goto B2093 end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2063;
    D.Enter(66,D.Frame^);
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2081;
    D.TransferProcess();
    Exit;
  B2081:
    begin D.Step(2125); goto B2125 end;
  B2083:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2091;
    D.TransferProcess();
    Exit;
  B2091:
    begin D.Step(2125); goto B2125 end;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2120); goto B2120 end else begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+18);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2115;
    D.Enter(65,D.Frame^);
    Exit;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v1;
    begin D.Step(2125); goto B2125 end;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2129, B2156, B2169, B2182, B2188, B2195, B2200, B2210, B2216, B2221, B2233, B2246, B2263, B2273;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2129: goto B2129;
      2156: goto B2156;
      2169: goto B2169;
      2182: goto B2182;
      2188: goto B2188;
      2195: goto B2195;
      2200: goto B2200;
      2210: goto B2210;
      2216: goto B2216;
      2221: goto B2221;
      2233: goto B2233;
      2246: goto B2246;
      2263: goto B2263;
      2273: goto B2273;
    else D.Trap('invalid continuation') end;
  B2129:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Check(v5);
    D.Words[v6] := D.Words[v6] and not (1 shl 1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord((Cardinal(v10)<32) and Odd(Cardinal(5) shr (v10 and 31)));
    if v11=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2156); goto B2156 end;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+18);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2210); goto B2210 end else begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Global(26);
    if (v2<v3) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2182); goto B2182 end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(2210); goto B2210 end;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2195); goto B2195 end;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2216); goto B2216 end;
  B2216:
    v1 := D.Global(20);
    v2 := D.Check(v1);
    v3 := D.Words[v2];
    D.Words[v2] := 0;
    if v3=0 then begin D.Step(2233); goto B2233 end else begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and not (3);
    D.Words[D.Check(Int64(v3)+3)] := v5;
    begin D.Step(2233); goto B2233 end;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    begin D.Step(2263); goto B2263 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    begin D.Step(2263); goto B2263 end;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Global(19);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2277;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2277: goto B2277;
    else D.Trap('invalid continuation') end;
  B2277:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ProcessBase^;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := LongInt(Int64(v2) + (4));
    Inc(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2289, B2302, B2303, B2312, B2318, B2324, B2327, B2328, B2344, B2350, B2355, B2357, B2365, B2368;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2289: goto B2289;
      2302: goto B2302;
      2303: goto B2303;
      2312: goto B2312;
      2318: goto B2318;
      2324: goto B2324;
      2327: goto B2327;
      2328: goto B2328;
      2344: goto B2344;
      2350: goto B2350;
      2355: goto B2355;
      2357: goto B2357;
      2365: goto B2365;
      2368: goto B2368;
    else D.Trap('invalid continuation') end;
  B2289:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ProcessBase^;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2303); goto B2303 end else begin D.Step(2302); goto B2302 end;
  B2302:
    D.ReturnFrame();
    Exit;
  B2303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (3);
    if v3=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2318); goto B2318 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(2328); goto B2328 end else begin D.Step(2324); goto B2324 end;
  B2324:
    D.Trap('TRAP 80');
    Exit;
  B2327:
    D.ReturnFrame();
    Exit;
  B2328:
    v1 := D.Reserve(21);
    D.Release(21);
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 2344;
    D.Enter(66,D.Frame^);
    Exit;
  B2344:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2357); goto B2357 end else begin D.Step(2350); goto B2350 end;
  B2350:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2355;
    D.TransferProcess();
    Exit;
  B2355:
    begin D.Step(2365); goto B2365 end;
  B2357:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2365;
    D.TransferProcess();
    Exit;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    begin D.Step(2368); goto B2368 end;
  B2368:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2369, B2391, B2396, B2402, B2409, B2417, B2436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2369: goto B2369;
      2391: goto B2391;
      2396: goto B2396;
      2402: goto B2402;
      2409: goto B2409;
      2417: goto B2417;
      2436: goto B2436;
    else D.Trap('invalid continuation') end;
  B2369:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v3;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2391); goto B2391 end;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2396); goto B2396 end;
  B2396:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2402); goto B2402 end;
  B2402:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(19)] := v5;
    v6 := D.Global(22);
    v7 := D.Words[D.Global(19)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2436;
    D.TransferProcess();
    Exit;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2440, B2465, B2471, B2477, B2483, B2488, B2490, B2498, B2504, B2510;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2440: goto B2440;
      2465: goto B2465;
      2471: goto B2471;
      2477: goto B2477;
      2483: goto B2483;
      2488: goto B2488;
      2490: goto B2490;
      2498: goto B2498;
      2504: goto B2504;
      2510: goto B2510;
    else D.Trap('invalid continuation') end;
  B2440:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(15)];
    if (v3<v4) or (v3>v4) then D.Trap('range');
    v5 := D.Reserve(15);
    D.Release(15);
    v6 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v6;
    v7 := v6 and not (3);
    D.Mask^ := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v9 > 0);
    if v10=0 then begin D.Step(2471); goto B2471 end else begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2498); goto B2498 end;
  B2471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2477;
    D.Enter(61,D.Frame^);
    Exit;
  B2477:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2490); goto B2490 end else begin D.Step(2483); goto B2483 end;
  B2483:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2488;
    D.TransferProcess();
    Exit;
  B2488:
    begin D.Step(2498); goto B2498 end;
  B2490:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2498;
    D.TransferProcess();
    Exit;
  B2498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2510); goto B2510 end else begin D.Step(2504); goto B2504 end;
  B2504:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(2510); goto B2510 end;
  B2510:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2514, B2551, B2557, B2562, B2568, B2576, B2582, B2588, B2590, B2596, B2601, B2607, B2617, B2623, B2628, B2630, B2638, B2642, B2646, B2652, B2658;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2514: goto B2514;
      2551: goto B2551;
      2557: goto B2557;
      2562: goto B2562;
      2568: goto B2568;
      2576: goto B2576;
      2582: goto B2582;
      2588: goto B2588;
      2590: goto B2590;
      2596: goto B2596;
      2601: goto B2601;
      2607: goto B2607;
      2617: goto B2617;
      2623: goto B2623;
      2628: goto B2628;
      2630: goto B2630;
      2638: goto B2638;
      2642: goto B2642;
      2646: goto B2646;
      2652: goto B2652;
      2658: goto B2658;
    else D.Trap('invalid continuation') end;
  B2514:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(15)];
    if (v5<v6) or (v5>v6) then D.Trap('range');
    v7 := D.Reserve(15);
    D.Release(15);
    v8 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v8;
    v9 := v8 and not (3);
    D.Mask^ := v9;
    v10 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := Ord((Cardinal(0)<32) and Odd(Cardinal(v13) shr (0 and 31)));
    if v14=0 then begin D.Step(2562); goto B2562 end else begin D.Step(2551); goto B2551 end;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(2562); goto B2562 end else begin D.Step(2557); goto B2557 end;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2576); goto B2576 end else begin D.Step(2568); goto B2568 end;
  B2568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2642); goto B2642 end;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2582); goto B2582 end;
  B2582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2588;
    D.Enter(61,D.Frame^);
    Exit;
  B2588:
    begin D.Step(2596); goto B2596 end;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2596;
    D.Enter(61,D.Frame^);
    Exit;
  B2596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2617); goto B2617 end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2607;
    D.Enter(65,D.Frame^);
    Exit;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    begin D.Step(2617); goto B2617 end;
  B2617:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2630); goto B2630 end else begin D.Step(2623); goto B2623 end;
  B2623:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2628;
    D.TransferProcess();
    Exit;
  B2628:
    begin D.Step(2638); goto B2638 end;
  B2630:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2638;
    D.TransferProcess();
    Exit;
  B2638:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2642); goto B2642 end;
  B2642:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2652); goto B2652 end;
  B2652:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(2658); goto B2658 end;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2663, B2699, B2710, B2725, B2734, B2743, B2755, B2760, B2766, B2771, B2777, B2779, B2784, B2793, B2795, B2798, B2803, B2816, B2834, B2839, B2854, B2861, B2867, B2870, B2872, B2877, B2888, B2900, B2915, B2932, B2943, B2948, B2954, B2959, B2961, B2969;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2663: goto B2663;
      2699: goto B2699;
      2710: goto B2710;
      2725: goto B2725;
      2734: goto B2734;
      2743: goto B2743;
      2755: goto B2755;
      2760: goto B2760;
      2766: goto B2766;
      2771: goto B2771;
      2777: goto B2777;
      2779: goto B2779;
      2784: goto B2784;
      2793: goto B2793;
      2795: goto B2795;
      2798: goto B2798;
      2803: goto B2803;
      2816: goto B2816;
      2834: goto B2834;
      2839: goto B2839;
      2854: goto B2854;
      2861: goto B2861;
      2867: goto B2867;
      2870: goto B2870;
      2872: goto B2872;
      2877: goto B2877;
      2888: goto B2888;
      2900: goto B2900;
      2915: goto B2915;
      2932: goto B2932;
      2943: goto B2943;
      2948: goto B2948;
      2954: goto B2954;
      2959: goto B2959;
      2961: goto B2961;
      2969: goto B2969;
    else D.Trap('invalid continuation') end;
  B2663:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Reserve(15);
    D.Release(15);
    v5 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v5;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(2743); goto B2743 end else begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2734); goto B2734 end else begin D.Step(2710); goto B2710 end;
  B2710:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(15)];
    if (v3<v4) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(2734); goto B2734 end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2699); goto B2699 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Check(Int64(v2)+18);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2766); goto B2766 end else begin D.Step(2755); goto B2755 end;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2766); goto B2766 end else begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    v2 := -(1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2777); goto B2777 end else begin D.Step(2771); goto B2771 end;
  B2771:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2779); goto B2779 end;
  B2777:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2793); goto B2793 end else begin D.Step(2784); goto B2784 end;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(6) * (v1));
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(2795); goto B2795 end;
  B2793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2798); goto B2798 end;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2816); goto B2816 end else begin D.Step(2803); goto B2803 end;
  B2803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v5)],1);
    begin D.Step(2798); goto B2798 end;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+2)] := 3;
    v6 := D.Words[D.Global(19)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(19)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2834); goto B2834 end;
  B2834:
    D.Words[D.Global(19)] := 2147483520;
    begin D.Step(2854); goto B2854 end;
  B2839:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2867;
    D.Enter(65,D.Frame^);
    Exit;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2870); goto B2870 end;
  B2870:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2948); goto B2948 end else begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2943); goto B2943 end else begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2900); goto B2900 end;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    begin D.Step(2932); goto B2932 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    begin D.Step(2932); goto B2932 end;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(2943); goto B2943 end;
  B2943:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2872); goto B2872 end;
  B2948:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2961); goto B2961 end else begin D.Step(2954); goto B2954 end;
  B2954:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2959;
    D.TransferProcess();
    Exit;
  B2959:
    begin D.Step(2969); goto B2969 end;
  B2961:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2969;
    D.TransferProcess();
    Exit;
  B2969:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2978, B3004, B3014, B3016, B3022, B3025, B3029, B3035, B3036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2978: goto B2978;
      3004: goto B3004;
      3014: goto B3014;
      3016: goto B3016;
      3022: goto B3022;
      3025: goto B3025;
      3029: goto B3029;
      3035: goto B3035;
      3036: goto B3036;
    else D.Trap('invalid continuation') end;
  B2978:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(15)];
    if (v3<v4) or (v3>v4) then D.Trap('range');
    v5 := D.Reserve(16);
    D.Release(16);
    v6 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v6;
    v7 := v6 and not (3);
    D.Mask^ := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v9 <> 2147483520);
    if v10=0 then begin D.Step(3016); goto B3016 end else begin D.Step(3004); goto B3004 end;
  B3004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and (4);
    v6 := Ord(v5 <> 0);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 3014;
    D.Enter(62,D.Frame^);
    Exit;
  B3014:
    begin D.Step(3029); goto B3029 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3025); goto B3025 end else begin D.Step(3022); goto B3022 end;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(3025); goto B3025 end;
  B3025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3035); goto B3035 end;
  B3035:
    PC := 3036;
    D.Enter(7,D.Frame^);
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3040, B3049, B3050, B3063, B3068, B3074, B3084, B3089, B3095, B3098;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3040: goto B3040;
      3049: goto B3049;
      3050: goto B3050;
      3063: goto B3063;
      3068: goto B3068;
      3074: goto B3074;
      3084: goto B3084;
      3089: goto B3089;
      3095: goto B3095;
      3098: goto B3098;
    else D.Trap('invalid continuation') end;
  B3040:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(3050); goto B3050 end else begin D.Step(3049); goto B3049 end;
  B3049:
    D.ReturnFrame();
    Exit;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(15)];
    if (v2<v3) or (v2>v3) then D.Trap('range');
    v4 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v4;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    begin D.Step(3063); goto B3063 end;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3089); goto B3089 end else begin D.Step(3068); goto B3068 end;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3089); goto B3089 end else begin D.Step(3074); goto B3074 end;
  B3074:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and (4);
    v6 := Ord(v5 <> 0);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 3084;
    D.Enter(62,D.Frame^);
    Exit;
  B3084:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3063); goto B3063 end;
  B3089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3098); goto B3098 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(3098); goto B3098 end;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3107, B3121, B3127, B3137, B3139;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3107: goto B3107;
      3121: goto B3121;
      3127: goto B3127;
      3137: goto B3137;
      3139: goto B3139;
    else D.Trap('invalid continuation') end;
  B3107:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(15)];
    if (v3<v4) or (v3>v4) then D.Trap('range');
    v5 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v5;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    begin D.Step(3121); goto B3121 end;
  B3121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3139); goto B3139 end else begin D.Step(3127); goto B3127 end;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 and (4);
    v6 := Ord(v5 <> 0);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 3137;
    D.Enter(62,D.Frame^);
    Exit;
  B3137:
    begin D.Step(3121); goto B3121 end;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B3143, B3153, B3155;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3143: goto B3143;
      3153: goto B3153;
      3155: goto B3155;
    else D.Trap('invalid continuation') end;
  B3143:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(3155); goto B3155 end else begin D.Step(3153); goto B3153 end;
  B3153:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(3155); goto B3155 end;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B3168, B3196, B3202, B3208, B3223, B3229, B3235, B3240, B3242, B3250;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3168: goto B3168;
      3196: goto B3196;
      3202: goto B3202;
      3208: goto B3208;
      3223: goto B3223;
      3229: goto B3229;
      3235: goto B3235;
      3240: goto B3240;
      3242: goto B3242;
      3250: goto B3250;
    else D.Trap('invalid continuation') end;
  B3168:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(16)];
    if (v3<v4) or (v3>v4) then D.Trap('range');
    v5 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v5;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    v7 := D.ProcessBase^;
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(3202); goto B3202 end else begin D.Step(3196); goto B3196 end;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3250); goto B3250 end;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3223); goto B3223 end else begin D.Step(3208); goto B3208 end;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+9)] := v8;
    begin D.Step(3250); goto B3250 end;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 3229;
    D.Enter(61,D.Frame^);
    Exit;
  B3229:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3242); goto B3242 end else begin D.Step(3235); goto B3235 end;
  B3235:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3240;
    D.TransferProcess();
    Exit;
  B3240:
    begin D.Step(3250); goto B3250 end;
  B3242:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 3250;
    D.TransferProcess();
    Exit;
  B3250:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3254, B3288, B3296, B3302, B3319, B3323, B3327, B3336, B3341, B3347, B3357, B3363, B3368, B3370, B3378, B3384;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3254: goto B3254;
      3288: goto B3288;
      3296: goto B3296;
      3302: goto B3302;
      3319: goto B3319;
      3323: goto B3323;
      3327: goto B3327;
      3336: goto B3336;
      3341: goto B3341;
      3347: goto B3347;
      3357: goto B3357;
      3363: goto B3363;
      3368: goto B3368;
      3370: goto B3370;
      3378: goto B3378;
      3384: goto B3384;
    else D.Trap('invalid continuation') end;
  B3254:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(16)];
    if (v5<v6) or (v5>v6) then D.Trap('range');
    v7 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v7;
    v8 := v7 and not (3);
    D.Mask^ := v8;
    v9 := D.ProcessBase^;
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(3296); goto B3296 end else begin D.Step(3288); goto B3288 end;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(3384); goto B3384 end;
  B3296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3319); goto B3319 end else begin D.Step(3302); goto B3302 end;
  B3302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+9)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(3384); goto B3384 end;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3327); goto B3327 end else begin D.Step(3323); goto B3323 end;
  B3323:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3384); goto B3384 end;
  B3327:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3336;
    D.Enter(61,D.Frame^);
    Exit;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3357); goto B3357 end else begin D.Step(3341); goto B3341 end;
  B3341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3347;
    D.Enter(65,D.Frame^);
    Exit;
  B3347:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3370); goto B3370 end else begin D.Step(3363); goto B3363 end;
  B3363:
    v1 := D.Global(22);
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3368;
    D.TransferProcess();
    Exit;
  B3368:
    begin D.Step(3378); goto B3378 end;
  B3370:
    v1 := D.Global(22);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 3378;
    D.TransferProcess();
    Exit;
  B3378:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 >= 0);
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(3384); goto B3384 end;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3389, B3423, B3442, B3450, B3469, B3471, B3477, B3483, B3486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3389: goto B3389;
      3423: goto B3423;
      3442: goto B3442;
      3450: goto B3450;
      3469: goto B3469;
      3471: goto B3471;
      3477: goto B3477;
      3483: goto B3483;
      3486: goto B3486;
    else D.Trap('invalid continuation') end;
  B3389:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(16)];
    if (v3<v4) or (v3>v4) then D.Trap('range');
    v5 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v5;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    v7 := D.ProcessBase^;
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v10<v11) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := Ord(v13 = 1);
    if v14=0 then begin D.Step(3471); goto B3471 end else begin D.Step(3423); goto B3423 end;
  B3423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<v3) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    begin D.Step(3486); goto B3486 end;
  B3450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 3469;
    D.Enter(62,D.Frame^);
    Exit;
  B3469:
    begin D.Step(3486); goto B3486 end;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(3483); goto B3483 end else begin D.Step(3477); goto B3477 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(3486); goto B3486 end;
  B3483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(3486); goto B3486 end;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3490;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3490: goto B3490;
    else D.Trap('invalid continuation') end;
  B3490:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B3508, B3521, B3531, B3537, B3539, B3552, B3561, B3580, B3585, B3597, B3600, B3605, B3617, B3619, B3625, B3632, B3642, B3644, B3652, B3664, B3670, B3677, B3683, B3685, B3692, B3701, B3707, B3713, B3716, B3718, B3721, B3725, B3729, B3738, B3744, B3749, B3754, B3759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3508: goto B3508;
      3521: goto B3521;
      3531: goto B3531;
      3537: goto B3537;
      3539: goto B3539;
      3552: goto B3552;
      3561: goto B3561;
      3580: goto B3580;
      3585: goto B3585;
      3597: goto B3597;
      3600: goto B3600;
      3605: goto B3605;
      3617: goto B3617;
      3619: goto B3619;
      3625: goto B3625;
      3632: goto B3632;
      3642: goto B3642;
      3644: goto B3644;
      3652: goto B3652;
      3664: goto B3664;
      3670: goto B3670;
      3677: goto B3677;
      3683: goto B3683;
      3685: goto B3685;
      3692: goto B3692;
      3701: goto B3701;
      3707: goto B3707;
      3713: goto B3713;
      3716: goto B3716;
      3718: goto B3718;
      3721: goto B3721;
      3725: goto B3725;
      3729: goto B3729;
      3738: goto B3738;
      3744: goto B3744;
      3749: goto B3749;
      3754: goto B3754;
      3759: goto B3759;
    else D.Trap('invalid continuation') end;
  B3508:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(3537); goto B3537 end else begin D.Step(3521); goto B3521 end;
  B3521:
    v1 := D.Mask^;
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+2)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3537); goto B3537 end else begin D.Step(3531); goto B3531 end;
  B3531:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    begin D.Step(3539); goto B3539 end;
  B3537:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3539); goto B3539 end;
  B3539:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Check(Int64(v3)+50);
    D.Words[D.Global(31)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(3552); goto B3552 end;
  B3552:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3580); goto B3580 end else begin D.Step(3561); goto B3561 end;
  B3561:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(Int64(v2)+50);
    D.Words[D.Global(31)] := v3;
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := v5 or (v6);
    D.Words[D.Check(Int64(v4)+3)] := v7;
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Check(D.Frame^+10)] := v9;
    begin D.Step(3580); goto B3580 end;
  B3580:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3597); goto B3597 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := v2 and not (v3);
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(31)];
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(3597); goto B3597 end;
  B3597:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3600); goto B3600 end;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3619); goto B3619 end else begin D.Step(3605); goto B3605 end;
  B3605:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Store(v4);
    PC := 3617;
    D.IndirectCall();
    Exit;
  B3617:
    begin D.Step(3600); goto B3600 end;
  B3619:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3644); goto B3644 end else begin D.Step(3625); goto B3625 end;
  B3625:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3644); goto B3644 end else begin D.Step(3632); goto B3632 end;
  B3632:
    v1 := D.Words[D.Global(26)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Global(26)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3642;
    D.Enter(62,D.Frame^);
    Exit;
  B3642:
    begin D.Step(3619); goto B3619 end;
  B3644:
    v1 := D.Words[D.Global(28)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3652); goto B3652 end;
  B3652:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3670); goto B3670 end;
  B3670:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(21)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3683); goto B3683 end else begin D.Step(3677); goto B3677 end;
  B3677:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3683); goto B3683 end;
  B3683:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3685); goto B3685 end;
  B3685:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3725); goto B3725 end else begin D.Step(3701); goto B3701 end;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (3);
    if v3=0 then begin D.Step(3725); goto B3725 end else begin D.Step(3707); goto B3707 end;
  B3707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3718); goto B3718 end else begin D.Step(3713); goto B3713 end;
  B3713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3716;
    D.Enter(63,D.Frame^);
    Exit;
  B3716:
    begin D.Step(3721); goto B3721 end;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3721;
    D.Enter(66,D.Frame^);
    Exit;
  B3721:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(3685); goto B3685 end;
  B3725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3729); goto B3729 end;
  B3729:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(19)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(3685); goto B3685 end;
  B3738:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3749); goto B3749 end else begin D.Step(3744); goto B3744 end;
  B3744:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3754); goto B3754 end;
  B3749:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3754); goto B3754 end;
  B3754:
    v1 := D.Global(27);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3759;
    D.TransferProcess();
    Exit;
  B3759:
    begin D.Step(3552); goto B3552 end;
  end;
  procedure Routine22;
  label B3761, B3780, B3792, B3798, B3800;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3761: goto B3761;
      3780: goto B3780;
      3792: goto B3792;
      3798: goto B3798;
      3800: goto B3800;
    else D.Trap('invalid continuation') end;
  B3761:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Global(30)];
    v5 := Ord(v4 <= 31);
    D.Words[D.Check(D.Frame^+5)] := v5;
    if v5=0 then begin D.Step(3792); goto B3792 end else begin D.Step(3780); goto B3780 end;
  B3780:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Global(30)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(30);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(3792); goto B3792 end;
  B3792:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(3800); goto B3800 end else begin D.Step(3798); goto B3798 end;
  B3798:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3800:
    D.ResultWord(129);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3803, B3815, B3821, B3832, B3847, B3872, B3877;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3803: goto B3803;
      3815: goto B3815;
      3821: goto B3821;
      3832: goto B3832;
      3847: goto B3847;
      3872: goto B3872;
      3877: goto B3877;
    else D.Trap('invalid continuation') end;
  B3803:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3815); goto B3815 end;
  B3815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(30)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3877); goto B3877 end else begin D.Step(3821); goto B3821 end;
  B3821:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3872); goto B3872 end else begin D.Step(3832); goto B3832 end;
  B3832:
    v1 := D.Global(30);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(30)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(3872); goto B3872 end else begin D.Step(3847); goto B3847 end;
  B3847:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(3847); goto B3847 end else begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3815); goto B3815 end;
  B3877:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B3881, B3888, B3894, B3905, B3910, B3916, B3925, B3927, B3938, B3940, B3955, B3959, B3961, B3969, B3975, B3980, B3982, B3995, B4004, B4017, B4023, B4024, B4034, B4041, B4048, B4053, B4056, B4066, B4075, B4077, B4080, B4085, B4089, B4090, B4096, B4099, B4104, B4117;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3881: goto B3881;
      3888: goto B3888;
      3894: goto B3894;
      3905: goto B3905;
      3910: goto B3910;
      3916: goto B3916;
      3925: goto B3925;
      3927: goto B3927;
      3938: goto B3938;
      3940: goto B3940;
      3955: goto B3955;
      3959: goto B3959;
      3961: goto B3961;
      3969: goto B3969;
      3975: goto B3975;
      3980: goto B3980;
      3982: goto B3982;
      3995: goto B3995;
      4004: goto B4004;
      4017: goto B4017;
      4023: goto B4023;
      4024: goto B4024;
      4034: goto B4034;
      4041: goto B4041;
      4048: goto B4048;
      4053: goto B4053;
      4056: goto B4056;
      4066: goto B4066;
      4075: goto B4075;
      4077: goto B4077;
      4080: goto B4080;
      4085: goto B4085;
      4089: goto B4089;
      4090: goto B4090;
      4096: goto B4096;
      4099: goto B4099;
      4104: goto B4104;
      4117: goto B4117;
    else D.Trap('invalid continuation') end;
  B3881:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(3888); goto B3888 end;
  B3888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 63);
    if v2=0 then begin D.Step(3910); goto B3910 end else begin D.Step(3894); goto B3894 end;
  B3894:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3910); goto B3910 end else begin D.Step(3905); goto B3905 end;
  B3905:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3888); goto B3888 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 63);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3925); goto B3925 end end else begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(3925); goto B3925 end;
  B3925:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3940); goto B3940 end else begin D.Step(3927); goto B3927 end;
  B3927:
    v1 := D.Pool()+51;
    v2 := -(1);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3938;
    D.IndirectCall();
    Exit;
  B3938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3940:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(2188) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3959); goto B3959 end end else begin D.Step(3955); goto B3955 end;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 63);
    D.ResultWord(v2);
    begin D.Step(3959); goto B3959 end;
  B3959:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4104); goto B4104 end else begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3980); goto B3980 end end else begin D.Step(3969); goto B3969 end;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4024); goto B4024 end else begin D.Step(3975); goto B3975 end;
  B3975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 71);
    D.ResultWord(v3);
    begin D.Step(3980); goto B3980 end;
  B3980:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4024); goto B4024 end else begin D.Step(3982); goto B3982 end;
  B3982:
    v1 := D.Pool()+63;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3995;
    D.IndirectCall();
    Exit;
  B3995:
    D.Release(1);
    v1 := D.Words[D.Global(33)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 4004;
    D.Enter(25,D.Frame^);
    Exit;
  B4004:
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(33)];
    D.Store(v3);
    v4 := D.Words[D.Global(14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4017;
    D.IndirectCall();
    Exit;
  B4017:
    D.Release(1);
    D.ResultWord(61456);
    D.Finished^ := True;
    Exit;
  B4023:
    v1 := D.Argument();
    begin D.Step(4024); goto B4024 end;
  B4024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4034); goto B4034 end;
  B4034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4041); goto B4041 end;
  B4041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 71);
    if v3=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4048); goto B4048 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4056); goto B4056 end else begin D.Step(4053); goto B4053 end;
  B4053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(4056); goto B4056 end;
  B4056:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Global(34);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4066;
    D.TransferProcess();
    Exit;
  B4066:
    v1 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v1)+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4080;
    D.Enter(63,D.Frame^);
    Exit;
  B4080:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4085); goto B4085 end;
  B4085:
    D.ResultWord(61457);
    D.Finished^ := True;
    Exit;
  B4089:
    v1 := D.Argument();
    begin D.Step(4090); goto B4090 end;
  B4090:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4099); goto B4099 end else begin D.Step(4096); goto B4096 end;
  B4096:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4099:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B4104:
    v1 := D.Pool()+75;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Global(14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4117;
    D.IndirectCall();
    Exit;
  B4117:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B4121, B4127, B4131, B4137;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4121: goto B4121;
      4127: goto B4127;
      4131: goto B4131;
      4137: goto B4137;
    else D.Trap('invalid continuation') end;
  B4121:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(4127); goto B4127 end;
  B4127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4131;
    D.Enter(68,D.Frame^);
    Exit;
  B4131:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(34);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4137;
    D.TransferProcess();
    Exit;
  B4137:
    begin D.Step(4127); goto B4127 end;
  end;
  procedure Routine70;
  label B4139, B4153, B4158, B4165, B4172, B4177, B4181, B4190, B4199, B4205, B4211, B4232, B4237, B4240, B4244;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4139: goto B4139;
      4153: goto B4153;
      4158: goto B4158;
      4165: goto B4165;
      4172: goto B4172;
      4177: goto B4177;
      4181: goto B4181;
      4190: goto B4190;
      4199: goto B4199;
      4205: goto B4205;
      4211: goto B4211;
      4232: goto B4232;
      4237: goto B4237;
      4240: goto B4240;
      4244: goto B4244;
    else D.Trap('invalid continuation') end;
  B4139:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(4153); goto B4153 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4158); goto B4158 end;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4165); goto B4165 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(4153); goto B4153 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4181); goto B4181 end else begin D.Step(4177); goto B4177 end;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B4181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(4211); goto B4211 end else begin D.Step(4190); goto B4190 end;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4205); goto B4205 end else begin D.Step(4199); goto B4199 end;
  B4199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4244); goto B4244 end;
  B4205:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(4244); goto B4244 end;
  B4211:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v9) - (v11));
    D.Words[D.Check(Int64(v7)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v13 = 2147483520);
    if v14=0 then begin D.Step(4237); goto B4237 end else begin D.Step(4232); goto B4232 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(4240); goto B4240 end;
  B4237:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(4240); goto B4240 end;
  B4240:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B4248, B4269, B4274, B4279, B4286, B4294, B4299, B4307, B4314, B4317, B4322, B4323, B4331, B4339;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4248: goto B4248;
      4269: goto B4269;
      4274: goto B4274;
      4279: goto B4279;
      4286: goto B4286;
      4294: goto B4294;
      4299: goto B4299;
      4307: goto B4307;
      4314: goto B4314;
      4317: goto B4317;
      4322: goto B4322;
      4323: goto B4323;
      4331: goto B4331;
      4339: goto B4339;
    else D.Trap('invalid continuation') end;
  B4248:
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
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(4269); goto B4269 end;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4286); goto B4286 end else begin D.Step(4274); goto B4274 end;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4286); goto B4286 end else begin D.Step(4279); goto B4279 end;
  B4279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(4269); goto B4269 end;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4299); goto B4299 end else begin D.Step(4294); goto B4294 end;
  B4294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(4317); goto B4317 end;
  B4299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4314); goto B4314 end else begin D.Step(4307); goto B4307 end;
  B4307:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(4317); goto B4317 end;
  B4314:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(4317); goto B4317 end;
  B4317:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4323); goto B4323 end else begin D.Step(4322); goto B4322 end;
  B4322:
    D.ReturnFrame();
    Exit;
  B4323:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4339); goto B4339 end else begin D.Step(4331); goto B4331 end;
  B4331:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    Inc(D.Words[D.Check(v4)],v6);
    begin D.Step(4339); goto B4339 end;
  B4339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B4340, B4350;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4340: goto B4340;
      4350: goto B4350;
    else D.Trap('invalid continuation') end;
  B4340:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 4350;
    D.Enter(18,D.Frame^);
    Exit;
  B4350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4360, B4372, B4377, B4379, B4380, B4385, B4395, B4400, B4409, B4414;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4360: goto B4360;
      4372: goto B4372;
      4377: goto B4377;
      4379: goto B4379;
      4380: goto B4380;
      4385: goto B4385;
      4395: goto B4395;
      4400: goto B4400;
      4409: goto B4409;
      4414: goto B4414;
    else D.Trap('invalid continuation') end;
  B4360:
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
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4377); goto B4377 end end else begin D.Step(4372); goto B4372 end;
  B4372:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4377); goto B4377 end;
  B4377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4380); goto B4380 end else begin D.Step(4379); goto B4379 end;
  B4379:
    D.ReturnFrame();
    Exit;
  B4380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4385;
    D.Enter(19,D.Frame^);
    Exit;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    begin D.Step(4395); goto B4395 end;
  B4395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4409); goto B4409 end else begin D.Step(4400); goto B4400 end;
  B4400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(4395); goto B4395 end;
  B4409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4414;
    D.Enter(20,D.Frame^);
    Exit;
  B4414:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B4415, B4416, B4421, B4440, B4447;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4415: goto B4415;
      4416: goto B4416;
      4421: goto B4421;
      4440: goto B4440;
      4447: goto B4447;
    else D.Trap('invalid continuation') end;
  B4415:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(4416); goto B4416 end;
  B4416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4447); goto B4447 end else begin D.Step(4421); goto B4421 end;
  B4421:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    v8 := D.Words[D.Global(14)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4440;
    D.IndirectCall();
    Exit;
  B4440:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4416); goto B4416 end;
  B4447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4448, B4452, B4456, B4460;
  var v1: LongInt;
  begin
    case PC of
      4448: goto B4448;
      4452: goto B4452;
      4456: goto B4456;
      4460: goto B4460;
    else D.Trap('invalid continuation') end;
  B4448:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    PC := 4452;
    D.Enter(19,D.Frame^);
    Exit;
  B4452:
    v1 := D.Words[D.Global(36)];
    D.ResultWord(v1);
    PC := 4456;
    D.Enter(73,D.Frame^);
    Exit;
  B4456:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    PC := 4460;
    D.Enter(20,D.Frame^);
    Exit;
  B4460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B4461, B4465, B4470, B4497, B4503, B4508;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4461: goto B4461;
      4465: goto B4465;
      4470: goto B4470;
      4497: goto B4497;
      4503: goto B4503;
      4508: goto B4508;
    else D.Trap('invalid continuation') end;
  B4461:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4465); goto B4465 end;
  B4465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4508); goto B4508 end else begin D.Step(4470); goto B4470 end;
  B4470:
    v1 := D.Pool()+92;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.Store(v12);
    v13 := D.Words[D.Global(14)];
    D.Store(v13);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4497;
    D.IndirectCall();
    Exit;
  B4497:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 4503;
    D.Enter(73,D.Frame^);
    Exit;
  B4503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4465); goto B4465 end;
  B4508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B4509, B4515, B4520, B4522, B4523, B4528, B4534, B4540, B4545;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4509: goto B4509;
      4515: goto B4515;
      4520: goto B4520;
      4522: goto B4522;
      4523: goto B4523;
      4528: goto B4528;
      4534: goto B4534;
      4540: goto B4540;
      4545: goto B4545;
    else D.Trap('invalid continuation') end;
  B4509:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4520); goto B4520 end end else begin D.Step(4515); goto B4515 end;
  B4515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4523); goto B4523 end else begin D.Step(4522); goto B4522 end;
  B4522:
    D.ReturnFrame();
    Exit;
  B4523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4528;
    D.Enter(19,D.Frame^);
    Exit;
  B4528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(66);
    PC := 4534;
    D.Enter(74,D.Frame^);
    Exit;
  B4534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ResultWord(87);
    PC := 4540;
    D.Enter(74,D.Frame^);
    Exit;
  B4540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4545;
    D.Enter(20,D.Frame^);
    Exit;
  B4545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B4546, B4560, B4565, B4569, B4577, B4588, B4592, B4599, B4600, B4644, B4651, B4667, B4673, B4677, B4683, B4688, B4691, B4701, B4718;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      4546: goto B4546;
      4560: goto B4560;
      4565: goto B4565;
      4569: goto B4569;
      4577: goto B4577;
      4588: goto B4588;
      4592: goto B4592;
      4599: goto B4599;
      4600: goto B4600;
      4644: goto B4644;
      4651: goto B4651;
      4667: goto B4667;
      4673: goto B4673;
      4677: goto B4677;
      4683: goto B4683;
      4688: goto B4688;
      4691: goto B4691;
      4701: goto B4701;
      4718: goto B4718;
    else D.Trap('invalid continuation') end;
  B4546:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 256);
    if v3=0 then begin D.Step(4565); goto B4565 end else begin D.Step(4560); goto B4560 end;
  B4560:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4569); goto B4569 end;
  B4565:
    D.Words[D.Check(D.Frame^+4)] := 256;
    begin D.Step(4569); goto B4569 end;
  B4569:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],4);
    v2 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    PC := 4577;
    D.Enter(19,D.Frame^);
    Exit;
  B4577:
    v1 := D.Global(36);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(260);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4588;
    D.Enter(70,D.Frame^);
    Exit;
  B4588:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    PC := 4592;
    D.Enter(20,D.Frame^);
    Exit;
  B4592:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4600); goto B4600 end else begin D.Step(4599); goto B4599 end;
  B4599:
    D.ReturnFrame();
    Exit;
  B4600:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    Inc(D.Words[D.Check(v11)],4);
    v12 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v12)],4);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+3)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v17)+2)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v18) - (v20));
    D.Words[D.Check(D.Frame^+5)] := v21;
    v22 := Ord(v21 >= 2);
    if v22=0 then begin D.Step(4701); goto B4701 end else begin D.Step(4644); goto B4644 end;
  B4644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4651;
    D.Enter(71,D.Frame^);
    Exit;
  B4651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(4673); goto B4673 end else begin D.Step(4667); goto B4667 end;
  B4667:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+8)] := v3;
    begin D.Step(4691); goto B4691 end;
  B4673:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(4677); goto B4677 end;
  B4677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4688); goto B4688 end else begin D.Step(4683); goto B4683 end;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4677); goto B4677 end;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(4691); goto B4691 end;
  B4691:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    begin D.Step(4718); goto B4718 end;
  B4701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) - (1));
    v13 := -(v12);
    D.Words[D.Check(Int64(v10)+0)] := v13;
    begin D.Step(4718); goto B4718 end;
  B4718:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4722, B4734, B4741, B4744, B4746, B4750, B4758, B4759, B4766, B4769, B4774, B4776, B4778, B4784, B4791, B4797, B4812, B4817, B4819, B4820, B4825;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4722: goto B4722;
      4734: goto B4734;
      4741: goto B4741;
      4744: goto B4744;
      4746: goto B4746;
      4750: goto B4750;
      4758: goto B4758;
      4759: goto B4759;
      4766: goto B4766;
      4769: goto B4769;
      4774: goto B4774;
      4776: goto B4776;
      4778: goto B4778;
      4784: goto B4784;
      4791: goto B4791;
      4797: goto B4797;
      4812: goto B4812;
      4817: goto B4817;
      4819: goto B4819;
      4820: goto B4820;
      4825: goto B4825;
    else D.Trap('invalid continuation') end;
  B4722:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4744); goto B4744 end end else begin D.Step(4734); goto B4734 end;
  B4734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4744); goto B4744 end end else begin D.Step(4741); goto B4741 end;
  B4741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(4744); goto B4744 end;
  B4744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4750); goto B4750 end else begin D.Step(4746); goto B4746 end;
  B4746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B4750:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 4758;
    D.Enter(19,D.Frame^);
    Exit;
  B4758:
    PC := 4759;
    D.Enter(6,D.Frame^);
    Exit;
  B4759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(4817); goto B4817 end else begin D.Step(4766); goto B4766 end;
  B4766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4769); goto B4769 end;
  B4769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4778); goto B4778 end else begin D.Step(4774); goto B4774 end;
  B4774:
    PC := 4776;
    D.Enter(75,D.Frame^);
    Exit;
  B4776:
    begin D.Step(4819); goto B4819 end;
  B4778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(4812); goto B4812 end else begin D.Step(4784); goto B4784 end;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4791;
    D.Enter(70,D.Frame^);
    Exit;
  B4791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4812); goto B4812 end else begin D.Step(4797); goto B4797 end;
  B4797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v7)],v8);
    begin D.Step(4819); goto B4819 end;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4769); goto B4769 end;
  B4817:
    PC := 4819;
    D.Enter(75,D.Frame^);
    Exit;
  B4819:
    PC := 4820;
    D.Enter(7,D.Frame^);
    Exit;
  B4820:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4825;
    D.Enter(20,D.Frame^);
    Exit;
  B4825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4826, B4844, B4849, B4851, B4855, B4861, B4864, B4866, B4870, B4889, B4893, B4894, B4899, B4904, B4916, B4921, B4926, B4933, B4938, B4943, B4949, B4953, B4963, B4968, B4973, B4979, B4988, B4990, B4997, B5002, B5016, B5021, B5027, B5031, B5043, B5050, B5055, B5060, B5064, B5080, B5084, B5085;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4826: goto B4826;
      4844: goto B4844;
      4849: goto B4849;
      4851: goto B4851;
      4855: goto B4855;
      4861: goto B4861;
      4864: goto B4864;
      4866: goto B4866;
      4870: goto B4870;
      4889: goto B4889;
      4893: goto B4893;
      4894: goto B4894;
      4899: goto B4899;
      4904: goto B4904;
      4916: goto B4916;
      4921: goto B4921;
      4926: goto B4926;
      4933: goto B4933;
      4938: goto B4938;
      4943: goto B4943;
      4949: goto B4949;
      4953: goto B4953;
      4963: goto B4963;
      4968: goto B4968;
      4973: goto B4973;
      4979: goto B4979;
      4988: goto B4988;
      4990: goto B4990;
      4997: goto B4997;
      5002: goto B5002;
      5016: goto B5016;
      5021: goto B5021;
      5027: goto B5027;
      5031: goto B5031;
      5043: goto B5043;
      5050: goto B5050;
      5055: goto B5055;
      5060: goto B5060;
      5064: goto B5064;
      5080: goto B5080;
      5084: goto B5084;
      5085: goto B5085;
    else D.Trap('invalid continuation') end;
  B4826:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4849); goto B4849 end end else begin D.Step(4844); goto B4844 end;
  B4844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4849); goto B4849 end;
  B4849:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4855); goto B4855 end else begin D.Step(4851); goto B4851 end;
  B4851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B4855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4864); goto B4864 end end else begin D.Step(4861); goto B4861 end;
  B4861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(4864); goto B4864 end;
  B4864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4870); goto B4870 end else begin D.Step(4866); goto B4866 end;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B4870:
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Abs(v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := Ord((Cardinal(v7)<32) and Odd(Cardinal(3) shr (v7 and 31)));
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(4893); goto B4893 end else begin D.Step(4889); goto B4889 end;
  B4889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B4893:
    PC := 4894;
    D.Enter(6,D.Frame^);
    Exit;
  B4894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4899;
    D.Enter(19,D.Frame^);
    Exit;
  B4899:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4963); goto B4963 end else begin D.Step(4904); goto B4904 end;
  B4904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Int64(v3) - (4));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(4916); goto B4916 end;
  B4916:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4933); goto B4933 end else begin D.Step(4921); goto B4921 end;
  B4921:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4933); goto B4933 end else begin D.Step(4926); goto B4926 end;
  B4926:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(4916); goto B4916 end;
  B4933:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4953); goto B4953 end else begin D.Step(4938); goto B4938 end;
  B4938:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4949); goto B4949 end else begin D.Step(4943); goto B4943 end;
  B4943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(4953); goto B4953 end;
  B4949:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (4));
    Dec(D.Words[D.Check(v2)],v5);
    begin D.Step(5050); goto B5050 end;
  B4963:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(4968); goto B4968 end;
  B4968:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4997); goto B4997 end else begin D.Step(4973); goto B4973 end;
  B4973:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4988); goto B4988 end end else begin D.Step(4979); goto B4979 end;
  B4979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    D.ResultWord(v8);
    begin D.Step(4988); goto B4988 end;
  B4988:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4997); goto B4997 end else begin D.Step(4990); goto B4990 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(4968); goto B4968 end;
  B4997:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5050); goto B5050 end else begin D.Step(5002); goto B5002 end;
  B5002:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v6 >= v8);
    if v9=0 then begin D.Step(5043); goto B5043 end else begin D.Step(5016); goto B5016 end;
  B5016:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5027); goto B5027 end else begin D.Step(5021); goto B5021 end;
  B5021:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    begin D.Step(5031); goto B5031 end;
  B5027:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(5031); goto B5031 end;
  B5031:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    Dec(D.Words[D.Check(v3)],v6);
    begin D.Step(5050); goto B5050 end;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5050;
    D.Enter(71,D.Frame^);
    Exit;
  B5050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5055;
    D.Enter(20,D.Frame^);
    Exit;
  B5055:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5084); goto B5084 end else begin D.Step(5060); goto B5060 end;
  B5060:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    PC := 5064;
    D.Enter(19,D.Frame^);
    Exit;
  B5064:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Global(36);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (4));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 5080;
    D.Enter(71,D.Frame^);
    Exit;
  B5080:
    v1 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    PC := 5084;
    D.Enter(20,D.Frame^);
    Exit;
  B5084:
    PC := 5085;
    D.Enter(7,D.Frame^);
    Exit;
  B5085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B5089, B5095, B5101, B5103, B5107;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5089: goto B5089;
      5095: goto B5095;
      5101: goto B5101;
      5103: goto B5103;
      5107: goto B5107;
    else D.Trap('invalid continuation') end;
  B5089:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    PC := 5095;
    D.Enter(28,D.Frame^);
    Exit;
  B5095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5103); goto B5103 end else begin D.Step(5101); goto B5101 end;
  B5101:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5107;
    D.Enter(72,D.Frame^);
    Exit;
  B5107:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B5109, B5112, B5117, B5133, B5139;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5109: goto B5109;
      5112: goto B5112;
      5117: goto B5117;
      5133: goto B5133;
      5139: goto B5139;
    else D.Trap('invalid continuation') end;
  B5109:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(5112); goto B5112 end;
  B5112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5139); goto B5139 end else begin D.Step(5117); goto B5117 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Global(36);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5133;
    D.Enter(71,D.Frame^);
    Exit;
  B5133:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(5112); goto B5112 end;
  B5139:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B5140, B5147, B5153, B5155, B5159, B5165, B5166, B5167, B5173, B5181, B5186, B5195, B5203, B5209, B5214, B5215;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5140: goto B5140;
      5147: goto B5147;
      5153: goto B5153;
      5155: goto B5155;
      5159: goto B5159;
      5165: goto B5165;
      5166: goto B5166;
      5167: goto B5167;
      5173: goto B5173;
      5181: goto B5181;
      5186: goto B5186;
      5195: goto B5195;
      5203: goto B5203;
      5209: goto B5209;
      5214: goto B5214;
      5215: goto B5215;
    else D.Trap('invalid continuation') end;
  B5140:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5153); goto B5153 end end else begin D.Step(5147); goto B5147 end;
  B5147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(17)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(5153); goto B5153 end;
  B5153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5159); goto B5159 end else begin D.Step(5155); goto B5155 end;
  B5155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B5159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5166); goto B5166 end else begin D.Step(5165); goto B5165 end;
  B5165:
    D.ReturnFrame();
    Exit;
  B5166:
    PC := 5167;
    D.Enter(6,D.Frame^);
    Exit;
  B5167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 5173;
    D.Enter(19,D.Frame^);
    Exit;
  B5173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v3);
    PC := 5181;
    D.Enter(19,D.Frame^);
    Exit;
  B5181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 5186;
    D.Enter(76,D.Frame^);
    Exit;
  B5186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v5);
    PC := 5195;
    D.Enter(76,D.Frame^);
    Exit;
  B5195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+8)] := 2147483520;
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v3);
    PC := 5203;
    D.Enter(20,D.Frame^);
    Exit;
  B5203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 5209;
    D.Enter(20,D.Frame^);
    Exit;
  B5209:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 5214;
    D.Enter(29,D.Frame^);
    Exit;
  B5214:
    PC := 5215;
    D.Enter(7,D.Frame^);
    Exit;
  B5215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B5216, B5232, B5250, B5256, B5258, B5267, B5277, B5281, B5283, B5292, B5302, B5306, B5308, B5313, B5323, B5329, B5335, B5337, B5340, B5345, B5351, B5358, B5360, B5366, B5373, B5375, B5397, B5401, B5406, B5418, B5443, B5455, B5472, B5485, B5489, B5500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5216: goto B5216;
      5232: goto B5232;
      5250: goto B5250;
      5256: goto B5256;
      5258: goto B5258;
      5267: goto B5267;
      5277: goto B5277;
      5281: goto B5281;
      5283: goto B5283;
      5292: goto B5292;
      5302: goto B5302;
      5306: goto B5306;
      5308: goto B5308;
      5313: goto B5313;
      5323: goto B5323;
      5329: goto B5329;
      5335: goto B5335;
      5337: goto B5337;
      5340: goto B5340;
      5345: goto B5345;
      5351: goto B5351;
      5358: goto B5358;
      5360: goto B5360;
      5366: goto B5366;
      5373: goto B5373;
      5375: goto B5375;
      5397: goto B5397;
      5401: goto B5401;
      5406: goto B5406;
      5418: goto B5418;
      5443: goto B5443;
      5455: goto B5455;
      5472: goto B5472;
      5485: goto B5485;
      5489: goto B5489;
      5500: goto B5500;
    else D.Trap('invalid continuation') end;
  B5216:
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
    PC := 5232;
    D.Invoke(D.Target(4),12);
    Exit;
  B5232:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Pool()+103;
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    PC := 5250;
    D.Invoke(D.Target(4),14);
    Exit;
  B5250:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5258); goto B5258 end else begin D.Step(5256); goto B5256 end;
  B5256:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 5267;
    D.Invoke(D.Target(4),12);
    Exit;
  B5267:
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
    PC := 5277;
    D.Invoke(D.Target(4),15);
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5281); goto B5281 end;
  B5281:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 5292;
    D.Invoke(D.Target(4),12);
    Exit;
  B5292:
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
    PC := 5302;
    D.Invoke(D.Target(4),15);
    Exit;
  B5302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5308); goto B5308 end else begin D.Step(5306); goto B5306 end;
  B5306:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5308:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 75);
    if v5=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5323); goto B5323 end;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(5329); goto B5329 end;
  B5329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(5337); goto B5337 end else begin D.Step(5335); goto B5335 end;
  B5335:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5337:
    v1 := D.Words[D.Global(36)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(5340); goto B5340 end;
  B5340:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5406); goto B5406 end else begin D.Step(5345); goto B5345 end;
  B5345:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(5358); goto B5358 end end else begin D.Step(5351); goto B5351 end;
  B5351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    D.ResultWord(v6);
    begin D.Step(5358); goto B5358 end;
  B5358:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5373); goto B5373 end end else begin D.Step(5360); goto B5360 end;
  B5360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5401); goto B5401 end else begin D.Step(5366); goto B5366 end;
  B5366:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    D.ResultWord(v7);
    begin D.Step(5373); goto B5373 end;
  B5373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5401); goto B5401 end else begin D.Step(5375); goto B5375 end;
  B5375:
    v1 := D.Pool()+105;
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
    v11 := D.Words[D.Global(14)];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5397;
    D.IndirectCall();
    Exit;
  B5397:
    D.Release(2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(5340); goto B5340 end;
  B5406:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5443); goto B5443 end else begin D.Step(5418); goto B5418 end;
  B5418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := 305419896 xor (v5);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (256));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(5418); goto B5418 end else begin D.Step(5443); goto B5443 end;
  B5443:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5500); goto B5500 end else begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := 305419896 xor (v6);
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(5489); goto B5489 end else begin D.Step(5472); goto B5472 end;
  B5472:
    v1 := D.Pool()+115;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Global(14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5485;
    D.IndirectCall();
    Exit;
  B5485:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5489:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (256));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5455); goto B5455 end else begin D.Step(5500); goto B5500 end;
  B5500:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B5502, B5511, B5512, B5518;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5502: goto B5502;
      5511: goto B5511;
      5512: goto B5512;
      5518: goto B5518;
    else D.Trap('invalid continuation') end;
  B5502:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 2);
    if v4=0 then begin D.Step(5512); goto B5512 end else begin D.Step(5511); goto B5511 end;
  B5511:
    D.ReturnFrame();
    Exit;
  B5512:
    v1 := D.Global(36);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5518;
    D.Enter(71,D.Frame^);
    Exit;
  B5518:
    v1 := D.Global(11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(12);
    v4 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B5527, B5556, B5572, B5580, B5584, B5590, B5592, B5600, B5602, B5606, B5608;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5527: goto B5527;
      5556: goto B5556;
      5572: goto B5572;
      5580: goto B5580;
      5584: goto B5584;
      5590: goto B5590;
      5592: goto B5592;
      5600: goto B5600;
      5602: goto B5602;
      5606: goto B5606;
      5608: goto B5608;
    else D.Trap('invalid continuation') end;
  B5527:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 136;
    v2 := D.Words[D.Check(Int64(136)+0)];
    D.Words[D.Global(13)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 133;
    v3 := D.Words[D.Check(Int64(133)+0)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Global(35)];
    D.ResultWord(v8);
    PC := 5556;
    D.Enter(18,D.Frame^);
    Exit;
  B5556:
    D.Words[D.Global(36)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],9);
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],9);
    v4 := D.Words[D.Global(9)];
    D.ResultWord(v4);
    PC := 5572;
    D.Enter(72,D.Frame^);
    Exit;
  B5572:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5580;
    D.Enter(79,D.Frame^);
    Exit;
  B5580:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5584); goto B5584 end;
  B5584:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5590;
    D.Enter(52,D.Frame^);
    Exit;
  B5590:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5608); goto B5608 end else begin D.Step(5592); goto B5592 end;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+4);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5600;
    D.Enter(78,D.Frame^);
    Exit;
  B5600:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5584); goto B5584 end else begin D.Step(5602); goto B5602 end;
  B5602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5606;
    D.Enter(79,D.Frame^);
    Exit;
  B5606:
    begin D.Step(5584); goto B5584 end;
  B5608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B5609, B5621, B5627, B5631, B5632;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5609: goto B5609;
      5621: goto B5621;
      5627: goto B5627;
      5631: goto B5631;
      5632: goto B5632;
    else D.Trap('invalid continuation') end;
  B5609:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(36);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5621;
    D.Enter(70,D.Frame^);
    Exit;
  B5621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5632); goto B5632 end else begin D.Step(5627); goto B5627 end;
  B5627:
    D.ResultWord(61445);
    D.Finished^ := True;
    Exit;
  B5631:
    v1 := D.Argument();
    begin D.Step(5632); goto B5632 end;
  B5632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B5633, B5655, B5659, B5660, B5781, B5792, B5802, B5812, B5866, B5926, B5943, B5953, B5963, B5973, B5983, B5992, B6001, B6012, B6039, B6051, B6070, B6082, B6087, B6125;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      5633: goto B5633;
      5655: goto B5655;
      5659: goto B5659;
      5660: goto B5660;
      5781: goto B5781;
      5792: goto B5792;
      5802: goto B5802;
      5812: goto B5812;
      5866: goto B5866;
      5926: goto B5926;
      5943: goto B5943;
      5953: goto B5953;
      5963: goto B5963;
      5973: goto B5973;
      5983: goto B5983;
      5992: goto B5992;
      6001: goto B6001;
      6012: goto B6012;
      6039: goto B6039;
      6051: goto B6051;
      6070: goto B6070;
      6082: goto B6082;
      6087: goto B6087;
      6125: goto B6125;
    else D.Trap('invalid continuation') end;
  B5633:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := Ord(v5 <> 8);
    if v6=0 then begin D.Step(5660); goto B5660 end else begin D.Step(5655); goto B5655 end;
  B5655:
    D.ResultWord(61442);
    D.Finished^ := True;
    Exit;
  B5659:
    v1 := D.Argument();
    begin D.Step(5660); goto B5660 end;
  B5660:
    v1 := D.Mask^;
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+2)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    v4 := Ord(v3=0);
    D.Words[D.Global(18)] := v4;
    D.Mask^ := 0;
    v5 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 16724;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+1)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (10));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v13)+14)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v14)+15)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v15)+2)] := 0;
    v16 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v16)+3)] := 0;
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v17)+4)] := 0;
    v18 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v18)+9)] := 2147483520;
    v19 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v19)+16)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v20)+17)] := 2147483520;
    v21 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v21)+8)] := 2147483520;
    v22 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v22)+5)] := 0;
    v23 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v23)+6)] := 0;
    v24 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+11)] := v24;
    D.Words[D.Check(Int64(v24)+0)] := 2147483520;
    v25 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v25)+1)] := 2147483520;
    v26 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v26)+2)] := 2147483520;
    v27 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v27)+3)] := 2147483520;
    v28 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v28)+4)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^+11)];
    v30 := -(1);
    D.Words[D.Check(Int64(v29)+5)] := v30;
    v31 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+11)] := v31;
    D.Words[D.Check(Int64(v31)+0)] := 2147483520;
    v32 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v32)+1)] := 2147483520;
    v33 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v33)+2)] := 2147483520;
    v34 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v34)+3)] := 2147483520;
    v35 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v35)+4)] := 2147483520;
    v36 := D.Check(D.Frame^+4);
    D.ResultWord(v36);
    D.ResultWord(18);
    PC := 5781;
    D.Enter(81,D.Frame^);
    Exit;
  B5781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(23)];
    D.ForwardWords(v1,v2,18);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 5792;
    D.Enter(81,D.Frame^);
    Exit;
  B5792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(24)];
    D.ForwardWords(v1,v2,6);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 5802;
    D.Enter(81,D.Frame^);
    Exit;
  B5802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(25)];
    D.ForwardWords(v1,v2,5);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 5812;
    D.Enter(81,D.Frame^);
    Exit;
  B5812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(25)];
    D.ForwardWords(v1,v2,5);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+15)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (4));
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+2)] := 1;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(19)] := v17;
    D.Words[D.Check(Int64(v17)+0)] := v17;
    v18 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v18)+1)] := v18;
    v19 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v19)+2)] := v19;
    v20 := D.Words[D.Global(19)];
    v21 := D.Global(19);
    D.Words[D.Check(Int64(v20)+3)] := v21;
    v22 := D.Global(8);
    D.ResultWord(v22);
    D.ResultWord(38);
    PC := 5866;
    D.Enter(81,D.Frame^);
    Exit;
  B5866:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 16724;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v8)+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v12)+4)] := 999999;
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v13)+5)] := 5;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v14)+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v16)+12)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v17)+14)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v18)+15)] := 2147483520;
    v19 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v19)+16)] := 0;
    v20 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v20)+17)] := 0;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := LongInt(Int64(v21) + (6));
    D.ResultWord(v22);
    PC := 5926;
    D.Enter(18,D.Frame^);
    Exit;
  B5926:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+35);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 7;
    begin D.Step(5943); goto B5943 end;
  B5943:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5953;
    D.Enter(81,D.Frame^);
    Exit;
  B5953:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5963;
    D.Enter(11,D.Frame^);
    Exit;
  B5963:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5973;
    D.Enter(81,D.Frame^);
    Exit;
  B5973:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5983;
    D.Enter(11,D.Frame^);
    Exit;
  B5983:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5943); goto B5943 end else begin D.Step(5992); goto B5992 end;
  B5992:
    D.Words[D.Global(20)] := 0;
    v1 := D.Global(37);
    D.ResultWord(v1);
    D.ResultWord(64);
    PC := 6001;
    D.Enter(81,D.Frame^);
    Exit;
  B6001:
    v1 := D.Token(0,60);
    v2 := D.Words[D.Global(37)];
    v3 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(v3);
    PC := 6012;
    D.Enter(24,D.Frame^);
    Exit;
  B6012:
    D.Words[D.Global(30)] := 0;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(5)] := 20;
    v1 := D.Words[D.Global(4)];
    v2 := D.Check(Int64(v1)+50);
    D.Words[D.Global(31)] := v2;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    v3 := D.Global(39);
    D.ResultWord(v3);
    D.ResultWord(256);
    PC := 6039;
    D.Enter(81,D.Frame^);
    Exit;
  B6039:
    v1 := D.Token(0,67);
    v2 := D.Words[D.Global(39)];
    v3 := D.Global(27);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(v3);
    PC := 6051;
    D.Enter(24,D.Frame^);
    Exit;
  B6051:
    D.Words[D.Check(D.Frame^+10)] := 2;
    v1 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(2)+0)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 3;
    v2 := D.Global(28);
    D.Words[D.Check(Int64(3)+0)] := v2;
    v3 := D.Global(38);
    D.ResultWord(v3);
    D.ResultWord(256);
    PC := 6070;
    D.Enter(81,D.Frame^);
    Exit;
  B6070:
    v1 := D.Token(0,69);
    v2 := D.Words[D.Global(38)];
    v3 := D.Global(34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(v3);
    PC := 6082;
    D.Enter(24,D.Frame^);
    Exit;
  B6082:
    D.Words[D.Check(D.Frame^+9)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 63;
    begin D.Step(6087); goto B6087 end;
  B6087:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(32)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>63) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Global(32)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    if (v10<0) or (v10>63) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v10))] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(6087); goto B6087 end else begin D.Step(6125); goto B6125 end;
  B6125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B6126, B6138, B6144, B6153, B6160, B6166, B6172, B6178, B6181, B6197, B6212, B6219, B6222, B6233, B6247, B6256, B6263, B6266, B6272, B6283, B6292, B6302, B6309, B6314, B6320, B6324, B6337, B6345;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6126: goto B6126;
      6138: goto B6138;
      6144: goto B6144;
      6153: goto B6153;
      6160: goto B6160;
      6166: goto B6166;
      6172: goto B6172;
      6178: goto B6178;
      6181: goto B6181;
      6197: goto B6197;
      6212: goto B6212;
      6219: goto B6219;
      6222: goto B6222;
      6233: goto B6233;
      6247: goto B6247;
      6256: goto B6256;
      6263: goto B6263;
      6266: goto B6266;
      6272: goto B6272;
      6283: goto B6283;
      6292: goto B6292;
      6302: goto B6302;
      6309: goto B6309;
      6314: goto B6314;
      6320: goto B6320;
      6324: goto B6324;
      6337: goto B6337;
      6345: goto B6345;
    else D.Trap('invalid continuation') end;
  B6126:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(6138); goto B6138 end;
  B6138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6160); goto B6160 end else begin D.Step(6144); goto B6144 end;
  B6144:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+0)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(6160); goto B6160 end else begin D.Step(6153); goto B6153 end;
  B6153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(6138); goto B6138 end;
  B6160:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(6283); goto B6283 end else begin D.Step(6166); goto B6166 end;
  B6166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 6172;
    D.Enter(28,D.Frame^);
    Exit;
  B6172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(6181); goto B6181 end else begin D.Step(6178); goto B6178 end;
  B6178:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B6181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6197;
    D.Invoke(D.Target(4),1);
    Exit;
  B6197:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v12);
    PC := 6212;
    D.Enter(28,D.Frame^);
    Exit;
  B6212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6222); goto B6222 end else begin D.Step(6219); goto B6219 end;
  B6219:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B6222:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6233;
    D.Invoke(D.Target(4),3);
    Exit;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(6272); goto B6272 end else begin D.Step(6247); goto B6247 end;
  B6247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6256;
    D.Enter(28,D.Frame^);
    Exit;
  B6256:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(6266); goto B6266 end else begin D.Step(6263); goto B6263 end;
  B6263:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B6266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(6272); goto B6272 end;
  B6272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+12)] := v7;
    begin D.Step(6345); goto B6345 end;
  B6283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v1 <> v5);
    if v6=0 then begin D.Step(6345); goto B6345 end else begin D.Step(6292); goto B6292 end;
  B6292:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(6324); goto B6324 end else begin D.Step(6302); goto B6302 end;
  B6302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6309;
    D.Enter(28,D.Frame^);
    Exit;
  B6309:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6320); goto B6320 end else begin D.Step(6314); goto B6314 end;
  B6314:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B6320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(6324); goto B6324 end;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 6337;
    D.Enter(29,D.Frame^);
    Exit;
  B6337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(D.Frame^+9);
    D.ForwardWords(v3,v4,2);
    begin D.Step(6345); goto B6345 end;
  B6345:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B6347, B6358, B6365, B6367, B6370, B6379, B6382, B6388, B6399, B6404, B6414, B6429, B6434, B6446, B6454, B6460;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6347: goto B6347;
      6358: goto B6358;
      6365: goto B6365;
      6367: goto B6367;
      6370: goto B6370;
      6379: goto B6379;
      6382: goto B6382;
      6388: goto B6388;
      6399: goto B6399;
      6404: goto B6404;
      6414: goto B6414;
      6429: goto B6429;
      6434: goto B6434;
      6446: goto B6446;
      6454: goto B6454;
      6460: goto B6460;
    else D.Trap('invalid continuation') end;
  B6347:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6365); goto B6365 end end else begin D.Step(6358); goto B6358 end;
  B6358:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(6365); goto B6365 end;
  B6365:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6370); goto B6370 end else begin D.Step(6367); goto B6367 end;
  B6367:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6370:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(118) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6382); goto B6382 end else begin D.Step(6379); goto B6379 end;
  B6379:
    D.ResultWord(136);
    D.ReturnFrame();
    Exit;
  B6382:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6388;
    D.Enter(19,D.Frame^);
    Exit;
  B6388:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6399;
    D.Enter(82,D.Frame^);
    Exit;
  B6399:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6429); goto B6429 end else begin D.Step(6404); goto B6404 end;
  B6404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(6454); goto B6454 end else begin D.Step(6414); goto B6414 end;
  B6414:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v3<v5) or (v3>v5) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (1));
    D.ForwardWords(v2,v4,v6);
    begin D.Step(6454); goto B6454 end;
  B6429:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6454); goto B6454 end else begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 6446;
    D.Enter(29,D.Frame^);
    Exit;
  B6446:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 6454;
    D.Enter(29,D.Frame^);
    Exit;
  B6454:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6460;
    D.Enter(20,D.Frame^);
    Exit;
  B6460:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6462, B6478, B6485, B6487, B6490, B6499, B6502, B6508, B6513, B6527, B6532, B6540, B6559, B6561, B6566, B6578, B6586, B6592;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6462: goto B6462;
      6478: goto B6478;
      6485: goto B6485;
      6487: goto B6487;
      6490: goto B6490;
      6499: goto B6499;
      6502: goto B6502;
      6508: goto B6508;
      6513: goto B6513;
      6527: goto B6527;
      6532: goto B6532;
      6540: goto B6540;
      6559: goto B6559;
      6561: goto B6561;
      6566: goto B6566;
      6578: goto B6578;
      6586: goto B6586;
      6592: goto B6592;
    else D.Trap('invalid continuation') end;
  B6462:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6485); goto B6485 end end else begin D.Step(6478); goto B6478 end;
  B6478:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(6485); goto B6485 end;
  B6485:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6490); goto B6490 end else begin D.Step(6487); goto B6487 end;
  B6487:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6490:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(118) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6502); goto B6502 end else begin D.Step(6499); goto B6499 end;
  B6499:
    D.ResultWord(136);
    D.ReturnFrame();
    Exit;
  B6502:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6508;
    D.Enter(19,D.Frame^);
    Exit;
  B6508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6513;
    D.Invoke(D.Target(4),1);
    Exit;
  B6513:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6527;
    D.Enter(82,D.Frame^);
    Exit;
  B6527:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6561); goto B6561 end else begin D.Step(6532); goto B6532 end;
  B6532:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(6586); goto B6586 end else begin D.Step(6540); goto B6540 end;
  B6540:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 6559;
    D.Invoke(D.Target(4),3);
    Exit;
  B6559:
    begin D.Step(6586); goto B6586 end;
  B6561:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6586); goto B6586 end else begin D.Step(6566); goto B6566 end;
  B6566:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 6578;
    D.Enter(29,D.Frame^);
    Exit;
  B6578:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 6586;
    D.Enter(29,D.Frame^);
    Exit;
  B6586:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6592;
    D.Enter(20,D.Frame^);
    Exit;
  B6592:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6594, B6605, B6612, B6614, B6617, B6624, B6627, B6630, B6634, B6639, B6647, B6652, B6657, B6679, B6689, B6695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6594: goto B6594;
      6605: goto B6605;
      6612: goto B6612;
      6614: goto B6614;
      6617: goto B6617;
      6624: goto B6624;
      6627: goto B6627;
      6630: goto B6630;
      6634: goto B6634;
      6639: goto B6639;
      6647: goto B6647;
      6652: goto B6652;
      6657: goto B6657;
      6679: goto B6679;
      6689: goto B6689;
      6695: goto B6695;
    else D.Trap('invalid continuation') end;
  B6594:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6612); goto B6612 end end else begin D.Step(6605); goto B6605 end;
  B6605:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(6612); goto B6612 end;
  B6612:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6617); goto B6617 end else begin D.Step(6614); goto B6614 end;
  B6614:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6617:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6624;
    D.Enter(21,D.Frame^);
    Exit;
  B6624:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6630); goto B6630 end else begin D.Step(6627); goto B6627 end;
  B6627:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B6630:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6634); goto B6634 end;
  B6634:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6652); goto B6652 end else begin D.Step(6639); goto B6639 end;
  B6639:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+0)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(6652); goto B6652 end else begin D.Step(6647); goto B6647 end;
  B6647:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6634); goto B6634 end;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6679); goto B6679 end else begin D.Step(6657); goto B6657 end;
  B6657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v4)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(6689); goto B6689 end;
  B6679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 143;
    begin D.Step(6689); goto B6689 end;
  B6689:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6695;
    D.Enter(20,D.Frame^);
    Exit;
  B6695:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6697, B6711, B6717, B6719, B6722, B6730, B6733, B6738, B6743, B6748, B6756, B6763, B6768, B6773, B6778, B6784, B6788, B6799, B6810, B6817, B6819, B6824;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6697: goto B6697;
      6711: goto B6711;
      6717: goto B6717;
      6719: goto B6719;
      6722: goto B6722;
      6730: goto B6730;
      6733: goto B6733;
      6738: goto B6738;
      6743: goto B6743;
      6748: goto B6748;
      6756: goto B6756;
      6763: goto B6763;
      6768: goto B6768;
      6773: goto B6773;
      6778: goto B6778;
      6784: goto B6784;
      6788: goto B6788;
      6799: goto B6799;
      6810: goto B6810;
      6817: goto B6817;
      6819: goto B6819;
      6824: goto B6824;
    else D.Trap('invalid continuation') end;
  B6697:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6717); goto B6717 end end else begin D.Step(6711); goto B6711 end;
  B6711:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(6717); goto B6717 end;
  B6717:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6722); goto B6722 end else begin D.Step(6719); goto B6719 end;
  B6719:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(118) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6730); goto B6730 end;
  B6730:
    D.ResultWord(136);
    D.ReturnFrame();
    Exit;
  B6733:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6738;
    D.Enter(19,D.Frame^);
    Exit;
  B6738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(6743); goto B6743 end;
  B6743:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6763); goto B6763 end else begin D.Step(6748); goto B6748 end;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+0)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(6763); goto B6763 end else begin D.Step(6756); goto B6756 end;
  B6756:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(6743); goto B6743 end;
  B6763:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6773); goto B6773 end else begin D.Step(6768); goto B6768 end;
  B6768:
    D.Words[D.Check(D.Frame^+9)] := 143;
    begin D.Step(6819); goto B6819 end;
  B6773:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6784); goto B6784 end else begin D.Step(6778); goto B6778 end;
  B6778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+12)] := v3;
    begin D.Step(6788); goto B6788 end;
  B6784:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(6788); goto B6788 end;
  B6788:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 6799;
    D.Enter(29,D.Frame^);
    Exit;
  B6799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 6810;
    D.Enter(29,D.Frame^);
    Exit;
  B6810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 6817;
    D.Enter(29,D.Frame^);
    Exit;
  B6817:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(6819); goto B6819 end;
  B6819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6824;
    D.Enter(20,D.Frame^);
    Exit;
  B6824:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6826, B6837, B6843, B6845, B6848, B6856, B6859, B6864, B6867, B6872, B6877, B6883, B6888, B6903, B6910, B6915, B6920;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6826: goto B6826;
      6837: goto B6837;
      6843: goto B6843;
      6845: goto B6845;
      6848: goto B6848;
      6856: goto B6856;
      6859: goto B6859;
      6864: goto B6864;
      6867: goto B6867;
      6872: goto B6872;
      6877: goto B6877;
      6883: goto B6883;
      6888: goto B6888;
      6903: goto B6903;
      6910: goto B6910;
      6915: goto B6915;
      6920: goto B6920;
    else D.Trap('invalid continuation') end;
  B6826:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6843); goto B6843 end end else begin D.Step(6837); goto B6837 end;
  B6837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(6843); goto B6843 end;
  B6843:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6848); goto B6848 end else begin D.Step(6845); goto B6845 end;
  B6845:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(118) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6859); goto B6859 end else begin D.Step(6856); goto B6856 end;
  B6856:
    D.ResultWord(136);
    D.ReturnFrame();
    Exit;
  B6859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6867); goto B6867 end else begin D.Step(6864); goto B6864 end;
  B6864:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B6867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6872;
    D.Enter(19,D.Frame^);
    Exit;
  B6872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6877); goto B6877 end;
  B6877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6915); goto B6915 end else begin D.Step(6883); goto B6883 end;
  B6883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6910); goto B6910 end else begin D.Step(6888); goto B6888 end;
  B6888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 6903;
    D.Enter(43,D.Frame^);
    Exit;
  B6903:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6915); goto B6915 end else begin D.Step(6910); goto B6910 end;
  B6910:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6877); goto B6877 end;
  B6915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6920;
    D.Enter(20,D.Frame^);
    Exit;
  B6920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B6922, B6931, B6938, B6940, B6943, B6952, B6955, B6975, B6979, B6984, B6989, B6998, B7003, B7009, B7012, B7040;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6922: goto B6922;
      6931: goto B6931;
      6938: goto B6938;
      6940: goto B6940;
      6943: goto B6943;
      6952: goto B6952;
      6955: goto B6955;
      6975: goto B6975;
      6979: goto B6979;
      6984: goto B6984;
      6989: goto B6989;
      6998: goto B6998;
      7003: goto B7003;
      7009: goto B7009;
      7012: goto B7012;
      7040: goto B7040;
    else D.Trap('invalid continuation') end;
  B6922:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6938); goto B6938 end end else begin D.Step(6931); goto B6931 end;
  B6931:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(6938); goto B6938 end;
  B6938:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6943); goto B6943 end else begin D.Step(6940); goto B6940 end;
  B6940:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B6943:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(118) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6955); goto B6955 end else begin D.Step(6952); goto B6952 end;
  B6952:
    D.ResultWord(136);
    D.ReturnFrame();
    Exit;
  B6955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := LongInt(Int64(v7) + (6));
    D.ResultWord(v8);
    PC := 6975;
    D.Enter(19,D.Frame^);
    Exit;
  B6975:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6979); goto B6979 end;
  B6979:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6998); goto B6998 end else begin D.Step(6984); goto B6984 end;
  B6984:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6998); goto B6998 end else begin D.Step(6989); goto B6989 end;
  B6989:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(6979); goto B6979 end;
  B6998:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7012); goto B7012 end else begin D.Step(7003); goto B7003 end;
  B7003:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 7009;
    D.Enter(20,D.Frame^);
    Exit;
  B7009:
    D.ResultWord(143);
    D.ReturnFrame();
    Exit;
  B7012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := LongInt(Int64(v13) - (1));
    D.Words[D.Check(Int64(v9)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^-1)];
    v16 := LongInt(Int64(v15) + (6));
    D.ResultWord(v16);
    PC := 7040;
    D.Enter(20,D.Frame^);
    Exit;
  B7040:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B7042, B7053, B7059, B7061, B7064, B7072, B7075, B7082, B7087, B7090, B7095, B7110;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7042: goto B7042;
      7053: goto B7053;
      7059: goto B7059;
      7061: goto B7061;
      7064: goto B7064;
      7072: goto B7072;
      7075: goto B7075;
      7082: goto B7082;
      7087: goto B7087;
      7090: goto B7090;
      7095: goto B7095;
      7110: goto B7110;
    else D.Trap('invalid continuation') end;
  B7042:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7059); goto B7059 end end else begin D.Step(7053); goto B7053 end;
  B7053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7059); goto B7059 end;
  B7059:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7064); goto B7064 end else begin D.Step(7061); goto B7061 end;
  B7061:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B7064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(54) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7075); goto B7075 end else begin D.Step(7072); goto B7072 end;
  B7072:
    D.ResultWord(136);
    D.ReturnFrame();
    Exit;
  B7075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 7082;
    D.Enter(28,D.Frame^);
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7090); goto B7090 end else begin D.Step(7087); goto B7087 end;
  B7087:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B7090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 7095;
    D.Enter(19,D.Frame^);
    Exit;
  B7095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (6));
    D.ResultWord(v9);
    PC := 7110;
    D.Enter(20,D.Frame^);
    Exit;
  B7110:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B7112, B7131, B7136, B7146, B7150, B7155, B7159, B7164, B7167, B7172, B7182, B7187, B7191;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7112: goto B7112;
      7131: goto B7131;
      7136: goto B7136;
      7146: goto B7146;
      7150: goto B7150;
      7155: goto B7155;
      7159: goto B7159;
      7164: goto B7164;
      7167: goto B7167;
      7172: goto B7172;
      7182: goto B7182;
      7187: goto B7187;
      7191: goto B7191;
    else D.Trap('invalid continuation') end;
  B7112:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(7131); goto B7131 end;
  B7131:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7146); goto B7146 end else begin D.Step(7136); goto B7136 end;
  B7136:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(7131); goto B7131 end;
  B7146:
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(7150); goto B7150 end;
  B7150:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7191); goto B7191 end else begin D.Step(7155); goto B7155 end;
  B7155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(7159); goto B7159 end;
  B7159:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7187); goto B7187 end else begin D.Step(7164); goto B7164 end;
  B7164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(7167); goto B7167 end;
  B7167:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7182); goto B7182 end else begin D.Step(7172); goto B7172 end;
  B7172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(7167); goto B7167 end;
  B7182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(7159); goto B7159 end;
  B7187:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(7150); goto B7150 end;
  B7191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B7195, B7212, B7218, B7220, B7223, B7224, B7228, B7237, B7242, B7247, B7252, B7259, B7264, B7269, B7273, B7279, B7288, B7291, B7295, B7296;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7195: goto B7195;
      7212: goto B7212;
      7218: goto B7218;
      7220: goto B7220;
      7223: goto B7223;
      7224: goto B7224;
      7228: goto B7228;
      7237: goto B7237;
      7242: goto B7242;
      7247: goto B7247;
      7252: goto B7252;
      7259: goto B7259;
      7264: goto B7264;
      7269: goto B7269;
      7273: goto B7273;
      7279: goto B7279;
      7288: goto B7288;
      7291: goto B7291;
      7295: goto B7295;
      7296: goto B7296;
    else D.Trap('invalid continuation') end;
  B7195:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(7218); goto B7218 end end else begin D.Step(7212); goto B7212 end;
  B7212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7218); goto B7218 end;
  B7218:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7223); goto B7223 end else begin D.Step(7220); goto B7220 end;
  B7220:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B7223:
    PC := 7224;
    D.Enter(6,D.Frame^);
    Exit;
  B7224:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7228;
    D.Enter(19,D.Frame^);
    Exit;
  B7228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(7242); goto B7242 end else begin D.Step(7237); goto B7237 end;
  B7237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(7273); goto B7273 end;
  B7242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7247;
    D.Enter(83,D.Frame^);
    Exit;
  B7247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7264); goto B7264 end else begin D.Step(7252); goto B7252 end;
  B7252:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(7264); goto B7264 end else begin D.Step(7259); goto B7259 end;
  B7259:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(7247); goto B7247 end;
  B7264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7273); goto B7273 end else begin D.Step(7269); goto B7269 end;
  B7269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(7273); goto B7273 end;
  B7273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(7288); goto B7288 end else begin D.Step(7279); goto B7279 end;
  B7279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    Inc(D.Words[D.Check(v3)],1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7291); goto B7291 end;
  B7288:
    D.Words[D.Check(D.Frame^+9)] := 143;
    begin D.Step(7291); goto B7291 end;
  B7291:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7295;
    D.Enter(20,D.Frame^);
    Exit;
  B7295:
    PC := 7296;
    D.Enter(7,D.Frame^);
    Exit;
  B7296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B7298, B7304, B7310, B7312, B7313, B7314, B7318, B7326, B7327;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7298: goto B7298;
      7304: goto B7304;
      7310: goto B7310;
      7312: goto B7312;
      7313: goto B7313;
      7314: goto B7314;
      7318: goto B7318;
      7326: goto B7326;
      7327: goto B7327;
    else D.Trap('invalid continuation') end;
  B7298:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7310); goto B7310 end end else begin D.Step(7304); goto B7304 end;
  B7304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7310); goto B7310 end;
  B7310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7313); goto B7313 end else begin D.Step(7312); goto B7312 end;
  B7312:
    D.ReturnFrame();
    Exit;
  B7313:
    PC := 7314;
    D.Enter(6,D.Frame^);
    Exit;
  B7314:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7318;
    D.Enter(19,D.Frame^);
    Exit;
  B7318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(40)];
    D.ResultWord(v3);
    PC := 7326;
    D.Enter(20,D.Frame^);
    Exit;
  B7326:
    PC := 7327;
    D.Enter(7,D.Frame^);
    Exit;
  B7327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B7328, B7335, B7344, B7349, B7351, B7352, B7353, B7357, B7368, B7375, B7389, B7393, B7394;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7328: goto B7328;
      7335: goto B7335;
      7344: goto B7344;
      7349: goto B7349;
      7351: goto B7351;
      7352: goto B7352;
      7353: goto B7353;
      7357: goto B7357;
      7368: goto B7368;
      7375: goto B7375;
      7389: goto B7389;
      7393: goto B7393;
      7394: goto B7394;
    else D.Trap('invalid continuation') end;
  B7328:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7349); goto B7349 end end else begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 16724);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7349); goto B7349 end end else begin D.Step(7344); goto B7344 end;
  B7344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <= 0);
    D.ResultWord(v4);
    begin D.Step(7349); goto B7349 end;
  B7349:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7352); goto B7352 end else begin D.Step(7351); goto B7351 end;
  B7351:
    D.ReturnFrame();
    Exit;
  B7352:
    PC := 7353;
    D.Enter(6,D.Frame^);
    Exit;
  B7353:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7357;
    D.Enter(19,D.Frame^);
    Exit;
  B7357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(7389); goto B7389 end else begin D.Step(7368); goto B7368 end;
  B7368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(7389); goto B7389 end else begin D.Step(7375); goto B7375 end;
  B7375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(42)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Global(42)] := v7;
    v8 := D.Words[D.Global(43)];
    D.ResultWord(v8);
    PC := 7389;
    D.Enter(12,D.Frame^);
    Exit;
  B7389:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7393;
    D.Enter(20,D.Frame^);
    Exit;
  B7393:
    PC := 7394;
    D.Enter(7,D.Frame^);
    Exit;
  B7394:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B7395;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7395: goto B7395;
    else D.Trap('invalid continuation') end;
  B7395:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B7406, B7415, B7421, B7423, B7428, B7432, B7439, B7445, B7452, B7456;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7406: goto B7406;
      7415: goto B7415;
      7421: goto B7421;
      7423: goto B7423;
      7428: goto B7428;
      7432: goto B7432;
      7439: goto B7439;
      7445: goto B7445;
      7452: goto B7452;
      7456: goto B7456;
    else D.Trap('invalid continuation') end;
  B7406:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7421); goto B7421 end end else begin D.Step(7415); goto B7415 end;
  B7415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7421); goto B7421 end;
  B7421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7428); goto B7428 end else begin D.Step(7423); goto B7423 end;
  B7423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7428:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7432;
    D.Enter(19,D.Frame^);
    Exit;
  B7432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7445); goto B7445 end else begin D.Step(7439); goto B7439 end;
  B7439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(7452); goto B7452 end;
  B7445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(7452); goto B7452 end;
  B7452:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7456;
    D.Enter(20,D.Frame^);
    Exit;
  B7456:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B7457, B7468, B7474, B7476, B7481, B7485, B7494, B7498, B7500, B7506, B7511, B7515;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7457: goto B7457;
      7468: goto B7468;
      7474: goto B7474;
      7476: goto B7476;
      7481: goto B7481;
      7485: goto B7485;
      7494: goto B7494;
      7498: goto B7498;
      7500: goto B7500;
      7506: goto B7506;
      7511: goto B7511;
      7515: goto B7515;
    else D.Trap('invalid continuation') end;
  B7457:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7474); goto B7474 end end else begin D.Step(7468); goto B7468 end;
  B7468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7474); goto B7474 end;
  B7474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7481); goto B7481 end else begin D.Step(7476); goto B7476 end;
  B7476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7481:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7485;
    D.Enter(19,D.Frame^);
    Exit;
  B7485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7498); goto B7498 end end else begin D.Step(7494); goto B7494 end;
  B7494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(7498); goto B7498 end;
  B7498:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7506); goto B7506 end else begin D.Step(7500); goto B7500 end;
  B7500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(7511); goto B7511 end;
  B7506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(7511); goto B7511 end;
  B7511:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7515;
    D.Enter(20,D.Frame^);
    Exit;
  B7515:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B7516, B7527, B7533, B7535, B7540, B7544, B7553, B7557, B7559, B7565, B7570, B7574;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7516: goto B7516;
      7527: goto B7527;
      7533: goto B7533;
      7535: goto B7535;
      7540: goto B7540;
      7544: goto B7544;
      7553: goto B7553;
      7557: goto B7557;
      7559: goto B7559;
      7565: goto B7565;
      7570: goto B7570;
      7574: goto B7574;
    else D.Trap('invalid continuation') end;
  B7516:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7533); goto B7533 end end else begin D.Step(7527); goto B7527 end;
  B7527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7533); goto B7533 end;
  B7533:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7540); goto B7540 end else begin D.Step(7535); goto B7535 end;
  B7535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7540:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7544;
    D.Enter(19,D.Frame^);
    Exit;
  B7544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7557); goto B7557 end end else begin D.Step(7553); goto B7553 end;
  B7553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(7557); goto B7557 end;
  B7557:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7565); goto B7565 end else begin D.Step(7559); goto B7559 end;
  B7559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(7570); goto B7570 end;
  B7565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(7570); goto B7570 end;
  B7570:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 7574;
    D.Enter(20,D.Frame^);
    Exit;
  B7574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B7575, B7584, B7588, B7632;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      7575: goto B7575;
      7584: goto B7584;
      7588: goto B7588;
      7632: goto B7632;
    else D.Trap('invalid continuation') end;
  B7575:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 54);
    if v2=0 then begin D.Step(7588); goto B7588 end else begin D.Step(7584); goto B7584 end;
  B7584:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B7588:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(23)];
    D.ForwardWords(v4,v5,18);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],18);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],18);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Global(24)];
    D.ForwardWords(v8,v9,6);
    v10 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v10)],6);
    v11 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v11)],6);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 7632;
    D.Enter(24,D.Frame^);
    Exit;
  B7632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+14)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Check(Int64(v14)+18);
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v13)+8)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B7654, B7664, B7669, B7671, B7683;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7654: goto B7654;
      7664: goto B7664;
      7669: goto B7669;
      7671: goto B7671;
      7683: goto B7683;
    else D.Trap('invalid continuation') end;
  B7654:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 7664;
    D.Enter(28,D.Frame^);
    Exit;
  B7664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7671); goto B7671 end else begin D.Step(7669); goto B7669 end;
  B7669:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7671:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(25)];
    D.ForwardWords(v1,v2,5);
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
    PC := 7683;
    D.Enter(84,D.Frame^);
    Exit;
  B7683:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(Int64(v11)+13)] := v13;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B7703;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7703: goto B7703;
    else D.Trap('invalid continuation') end;
  B7703:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B7718, B7728, B7737, B7738, B7750, B7755, B7760, B7767, B7769, B7776, B7781, B7795, B7797, B7802, B7803;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7718: goto B7718;
      7728: goto B7728;
      7737: goto B7737;
      7738: goto B7738;
      7750: goto B7750;
      7755: goto B7755;
      7760: goto B7760;
      7767: goto B7767;
      7769: goto B7769;
      7776: goto B7776;
      7781: goto B7781;
      7795: goto B7795;
      7797: goto B7797;
      7802: goto B7802;
      7803: goto B7803;
    else D.Trap('invalid continuation') end;
  B7718:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 7728;
    D.Enter(1,D.Frame^);
    Exit;
  B7728:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 7737;
    D.Enter(19,D.Frame^);
    Exit;
  B7737:
    PC := 7738;
    D.Enter(6,D.Frame^);
    Exit;
  B7738:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],54);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7750;
    D.Enter(28,D.Frame^);
    Exit;
  B7750:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7760); goto B7760 end else begin D.Step(7755); goto B7755 end;
  B7755:
    D.Words[D.Check(D.Frame^+9)] := 128;
    begin D.Step(7797); goto B7797 end;
  B7760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7767;
    D.Enter(85,D.Frame^);
    Exit;
  B7767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7781); goto B7781 end else begin D.Step(7769); goto B7769 end;
  B7769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7776;
    D.Enter(29,D.Frame^);
    Exit;
  B7776:
    D.Words[D.Check(D.Frame^+9)] := 128;
    begin D.Step(7797); goto B7797 end;
  B7781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.Words[D.Check(Int64(v2)+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 7795;
    D.Enter(86,D.Frame^);
    Exit;
  B7795:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(7797); goto B7797 end;
  B7797:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 7802;
    D.Enter(20,D.Frame^);
    Exit;
  B7802:
    PC := 7803;
    D.Enter(7,D.Frame^);
    Exit;
  B7803:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B7805, B7822, B7824, B7833, B7842, B7847, B7849, B7854, B7865, B7868, B7875, B7878, B7882, B7888, B7898, B7903, B7908, B7912, B7918, B7923, B7930, B7936, B7942, B7949, B7964, B7971, B7976;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7805: goto B7805;
      7822: goto B7822;
      7824: goto B7824;
      7833: goto B7833;
      7842: goto B7842;
      7847: goto B7847;
      7849: goto B7849;
      7854: goto B7854;
      7865: goto B7865;
      7868: goto B7868;
      7875: goto B7875;
      7878: goto B7878;
      7882: goto B7882;
      7888: goto B7888;
      7898: goto B7898;
      7903: goto B7903;
      7908: goto B7908;
      7912: goto B7912;
      7918: goto B7918;
      7923: goto B7923;
      7930: goto B7930;
      7936: goto B7936;
      7942: goto B7942;
      7949: goto B7949;
      7964: goto B7964;
      7971: goto B7971;
      7976: goto B7976;
    else D.Trap('invalid continuation') end;
  B7805:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7824); goto B7824 end else begin D.Step(7822); goto B7822 end;
  B7822:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 7833;
    D.Enter(19,D.Frame^);
    Exit;
  B7833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 16724);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7847); goto B7847 end end else begin D.Step(7842); goto B7842 end;
  B7842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 5);
    D.ResultWord(v4);
    begin D.Step(7847); goto B7847 end;
  B7847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7854); goto B7854 end else begin D.Step(7849); goto B7849 end;
  B7849:
    D.Words[D.Check(D.Frame^+6)] := 135;
    begin D.Step(7971); goto B7971 end;
  B7854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(7868); goto B7868 end else begin D.Step(7865); goto B7865 end;
  B7865:
    D.Trap('TRAP 72');
    Exit;
  B7868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(7878); goto B7878 end else begin D.Step(7875); goto B7875 end;
  B7875:
    D.Trap('TRAP 72');
    Exit;
  B7878:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7908); goto B7908 end else begin D.Step(7882); goto B7882 end;
  B7882:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(7908); goto B7908 end else begin D.Step(7888); goto B7888 end;
  B7888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    PC := 7898;
    D.Enter(42,D.Frame^);
    Exit;
  B7898:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7878); goto B7878 end else begin D.Step(7903); goto B7903 end;
  B7903:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(7878); goto B7878 end;
  B7908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7971); goto B7971 end else begin D.Step(7912); goto B7912 end;
  B7912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(7949); goto B7949 end else begin D.Step(7918); goto B7918 end;
  B7918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(7923); goto B7923 end;
  B7923:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7949); goto B7949 end else begin D.Step(7930); goto B7930 end;
  B7930:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7942); goto B7942 end else begin D.Step(7936); goto B7936 end;
  B7936:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(7949); goto B7949 end;
  B7942:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(7923); goto B7923 end;
  B7949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Check(D.Frame^+9);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 7964;
    D.Enter(29,D.Frame^);
    Exit;
  B7964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 7971;
    D.Enter(29,D.Frame^);
    Exit;
  B7971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 7976;
    D.Enter(20,D.Frame^);
    Exit;
  B7976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B7978, B7993, B7999, B8001, B8002, B8010, B8016, B8018, B8019, B8024, B8025, B8031, B8033, B8038, B8044, B8050, B8055, B8057, B8062, B8068, B8072, B8077, B8082, B8083;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7978: goto B7978;
      7993: goto B7993;
      7999: goto B7999;
      8001: goto B8001;
      8002: goto B8002;
      8010: goto B8010;
      8016: goto B8016;
      8018: goto B8018;
      8019: goto B8019;
      8024: goto B8024;
      8025: goto B8025;
      8031: goto B8031;
      8033: goto B8033;
      8038: goto B8038;
      8044: goto B8044;
      8050: goto B8050;
      8055: goto B8055;
      8057: goto B8057;
      8062: goto B8062;
      8068: goto B8068;
      8072: goto B8072;
      8077: goto B8077;
      8082: goto B8082;
      8083: goto B8083;
    else D.Trap('invalid continuation') end;
  B7978:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7999); goto B7999 end end else begin D.Step(7993); goto B7993 end;
  B7993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(7999); goto B7999 end;
  B7999:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8002); goto B8002 end else begin D.Step(8001); goto B8001 end;
  B8001:
    D.ReturnFrame();
    Exit;
  B8002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8016); goto B8016 end end else begin D.Step(8010); goto B8010 end;
  B8010:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(8016); goto B8016 end;
  B8016:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8019); goto B8019 end else begin D.Step(8018); goto B8018 end;
  B8018:
    D.ReturnFrame();
    Exit;
  B8019:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 8024;
    D.Enter(19,D.Frame^);
    Exit;
  B8024:
    PC := 8025;
    D.Enter(6,D.Frame^);
    Exit;
  B8025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8031;
    D.Enter(83,D.Frame^);
    Exit;
  B8031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8033); goto B8033 end;
  B8033:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8055); goto B8055 end else begin D.Step(8038); goto B8038 end;
  B8038:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8050); goto B8050 end else begin D.Step(8044); goto B8044 end;
  B8044:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 0);
    begin D.Step(8050); goto B8050 end;
  B8050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(8033); goto B8033 end;
  B8055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8057); goto B8057 end;
  B8057:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8077); goto B8077 end else begin D.Step(8062); goto B8062 end;
  B8062:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8072); goto B8072 end else begin D.Step(8068); goto B8068 end;
  B8068:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8072;
    D.Enter(3,D.Frame^);
    Exit;
  B8072:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(8057); goto B8057 end;
  B8077:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 8082;
    D.Enter(20,D.Frame^);
    Exit;
  B8082:
    PC := 8083;
    D.Enter(7,D.Frame^);
    Exit;
  B8083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B8084, B8091, B8100, B8102;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8084: goto B8084;
      8091: goto B8091;
      8100: goto B8100;
      8102: goto B8102;
    else D.Trap('invalid continuation') end;
  B8084:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 8091;
    D.Enter(1,D.Frame^);
    Exit;
  B8091:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8102); goto B8102 end else begin D.Step(8100); goto B8100 end;
  B8100:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B8105, B8114, B8120, B8122, B8127;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8105: goto B8105;
      8114: goto B8114;
      8120: goto B8120;
      8122: goto B8122;
      8127: goto B8127;
    else D.Trap('invalid continuation') end;
  B8105:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 8114;
    D.Enter(28,D.Frame^);
    Exit;
  B8114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8122); goto B8122 end else begin D.Step(8120); goto B8120 end;
  B8120:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8127;
    D.Enter(11,D.Frame^);
    Exit;
  B8127:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B8129, B8139, B8145, B8147, B8155, B8162, B8164, B8201, B8238, B8242, B8254, B8256, B8258, B8270, B8272, B8274, B8283, B8301, B8308, B8310, B8321, B8326, B8328, B8342, B8344, B8346, B8354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      8129: goto B8129;
      8139: goto B8139;
      8145: goto B8145;
      8147: goto B8147;
      8155: goto B8155;
      8162: goto B8162;
      8164: goto B8164;
      8201: goto B8201;
      8238: goto B8238;
      8242: goto B8242;
      8254: goto B8254;
      8256: goto B8256;
      8258: goto B8258;
      8270: goto B8270;
      8272: goto B8272;
      8274: goto B8274;
      8283: goto B8283;
      8301: goto B8301;
      8308: goto B8308;
      8310: goto B8310;
      8321: goto B8321;
      8326: goto B8326;
      8328: goto B8328;
      8342: goto B8342;
      8344: goto B8344;
      8346: goto B8346;
      8354: goto B8354;
    else D.Trap('invalid continuation') end;
  B8129:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(38);
    PC := 8139;
    D.Enter(28,D.Frame^);
    Exit;
  B8139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8147); goto B8147 end else begin D.Step(8145); goto B8145 end;
  B8145:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 8155;
    D.Enter(28,D.Frame^);
    Exit;
  B8155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(8164); goto B8164 end else begin D.Step(8162); goto B8162 end;
  B8162:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(25)];
    D.ForwardWords(v3,v4,5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(D.Frame^+8)] := v14;
    D.Words[D.Check(Int64(v14)+0)] := 16724;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Global(41)];
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Global(41);
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v18);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^)];
    PC := 8201;
    D.Enter(88,v19);
    Exit;
  B8201:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+34)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := 1;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+5)] := 1;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+12)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+13)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+14)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+16)] := 0;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+17)] := 1;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+15)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) + (6));
    D.ResultWord(v14);
    PC := 8238;
    D.Enter(18,D.Frame^);
    Exit;
  B8238:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(8242); goto B8242 end;
  B8242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(Int64(v3)+18);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 8254;
    D.Enter(89,v7);
    Exit;
  B8254:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8258); goto B8258 end else begin D.Step(8256); goto B8256 end;
  B8256:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8258:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(Int64(v3)+26);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 8270;
    D.Enter(89,v7);
    Exit;
  B8270:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8274); goto B8274 end else begin D.Step(8272); goto B8272 end;
  B8272:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8242); goto B8242 end else begin D.Step(8283); goto B8283 end;
  B8283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+36)] := 454;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+35);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 8301;
    D.Enter(28,D.Frame^);
    Exit;
  B8301:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8310); goto B8310 end else begin D.Step(8308); goto B8308 end;
  B8308:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8310:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+37)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(182);
    PC := 8321;
    D.Enter(28,D.Frame^);
    Exit;
  B8321:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8328); goto B8328 end else begin D.Step(8326); goto B8326 end;
  B8326:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Token(0,87);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(182);
    PC := 8342;
    D.Enter(85,D.Frame^);
    Exit;
  B8342:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8346); goto B8346 end else begin D.Step(8344); goto B8344 end;
  B8344:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8346:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 8354;
    D.Enter(86,D.Frame^);
    Exit;
  B8354:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B8356, B8372, B8378, B8380, B8383, B8384, B8388, B8391, B8392, B8395, B8399, B8404, B8406, B8411, B8414, B8419, B8423, B8424;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8356: goto B8356;
      8372: goto B8372;
      8378: goto B8378;
      8380: goto B8380;
      8383: goto B8383;
      8384: goto B8384;
      8388: goto B8388;
      8391: goto B8391;
      8392: goto B8392;
      8395: goto B8395;
      8399: goto B8399;
      8404: goto B8404;
      8406: goto B8406;
      8411: goto B8411;
      8414: goto B8414;
      8419: goto B8419;
      8423: goto B8423;
      8424: goto B8424;
    else D.Trap('invalid continuation') end;
  B8356:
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
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8378); goto B8378 end end else begin D.Step(8372); goto B8372 end;
  B8372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(8378); goto B8378 end;
  B8378:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8383); goto B8383 end else begin D.Step(8380); goto B8380 end;
  B8380:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B8383:
    PC := 8384;
    D.Enter(6,D.Frame^);
    Exit;
  B8384:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 8388;
    D.Enter(26,D.Frame^);
    Exit;
  B8388:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8395); goto B8395 end else begin D.Step(8391); goto B8391 end;
  B8391:
    PC := 8392;
    D.Enter(7,D.Frame^);
    Exit;
  B8392:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B8395:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8399;
    D.Enter(19,D.Frame^);
    Exit;
  B8399:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8404;
    D.Enter(90,D.Frame^);
    Exit;
  B8404:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8411); goto B8411 end else begin D.Step(8406); goto B8406 end;
  B8406:
    D.Words[D.Check(D.Frame^+6)] := 128;
    begin D.Step(8419); goto B8419 end;
  B8411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    PC := 8414;
    D.Enter(2,D.Frame^);
    Exit;
  B8414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(8419); goto B8419 end;
  B8419:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8423;
    D.Enter(20,D.Frame^);
    Exit;
  B8423:
    PC := 8424;
    D.Enter(7,D.Frame^);
    Exit;
  B8424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B8426, B8445, B8450, B8453, B8464, B8466, B8475, B8478, B8486;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8426: goto B8426;
      8445: goto B8445;
      8450: goto B8450;
      8453: goto B8453;
      8464: goto B8464;
      8466: goto B8466;
      8475: goto B8475;
      8478: goto B8478;
      8486: goto B8486;
    else D.Trap('invalid continuation') end;
  B8426:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],54);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Check(D.Frame^+5);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8445;
    D.Enter(28,D.Frame^);
    Exit;
  B8445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8453); goto B8453 end else begin D.Step(8450); goto B8450 end;
  B8450:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B8453:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8464;
    D.Enter(85,D.Frame^);
    Exit;
  B8464:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8478); goto B8478 end else begin D.Step(8466); goto B8466 end;
  B8466:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8475;
    D.Enter(29,D.Frame^);
    Exit;
  B8475:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B8478:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8486;
    D.Enter(86,D.Frame^);
    Exit;
  B8486:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v5)+5)] := 4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B8496, B8506, B8512, B8514, B8517, B8522, B8523, B8529, B8534, B8536, B8537, B8542, B8543;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8496: goto B8496;
      8506: goto B8506;
      8512: goto B8512;
      8514: goto B8514;
      8517: goto B8517;
      8522: goto B8522;
      8523: goto B8523;
      8529: goto B8529;
      8534: goto B8534;
      8536: goto B8536;
      8537: goto B8537;
      8542: goto B8542;
      8543: goto B8543;
    else D.Trap('invalid continuation') end;
  B8496:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8512); goto B8512 end end else begin D.Step(8506); goto B8506 end;
  B8506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(8512); goto B8512 end;
  B8512:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8517); goto B8517 end else begin D.Step(8514); goto B8514 end;
  B8514:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B8517:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 8522;
    D.Enter(19,D.Frame^);
    Exit;
  B8522:
    PC := 8523;
    D.Enter(6,D.Frame^);
    Exit;
  B8523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(8534); goto B8534 end else begin D.Step(8529); goto B8529 end;
  B8529:
    D.Words[D.Check(D.Frame^+7)] := 136;
    begin D.Step(8537); goto B8537 end;
  B8534:
    PC := 8536;
    D.Enter(91,D.Frame^);
    Exit;
  B8536:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(8537); goto B8537 end;
  B8537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 8542;
    D.Enter(20,D.Frame^);
    Exit;
  B8542:
    PC := 8543;
    D.Enter(7,D.Frame^);
    Exit;
  B8543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B8545, B8552, B8556, B8561, B8573, B8575;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8545: goto B8545;
      8552: goto B8552;
      8556: goto B8556;
      8561: goto B8561;
      8573: goto B8573;
      8575: goto B8575;
    else D.Trap('invalid continuation') end;
  B8545:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 8552;
    D.Enter(1,D.Frame^);
    Exit;
  B8552:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(8556); goto B8556 end;
  B8556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8575); goto B8575 end else begin D.Step(8561); goto B8561 end;
  B8561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v7);
    PC := 8573;
    D.IndirectCall();
    Exit;
  B8573:
    begin D.Step(8556); goto B8556 end;
  B8575:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B8576, B8586, B8592, B8608, B8618, B8633, B8638, B8640, B8645, B8653, B8661, B8663;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8576: goto B8576;
      8586: goto B8586;
      8592: goto B8592;
      8608: goto B8608;
      8618: goto B8618;
      8633: goto B8633;
      8638: goto B8638;
      8640: goto B8640;
      8645: goto B8645;
      8653: goto B8653;
      8661: goto B8661;
      8663: goto B8663;
    else D.Trap('invalid continuation') end;
  B8576:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(8586); goto B8586 end;
  B8586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8663); goto B8663 end else begin D.Step(8592); goto B8592 end;
  B8592:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Token(0,92);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 8608;
    D.Enter(84,D.Frame^);
    Exit;
  B8608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8618;
    D.Enter(11,D.Frame^);
    Exit;
  B8618:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Words[D.Check(Int64(v3)+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    PC := 8633;
    D.Enter(2,D.Frame^);
    Exit;
  B8633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 8638;
    D.Enter(20,D.Frame^);
    Exit;
  B8638:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 8640;
    D.Enter(15,D.Frame^);
    Exit;
  B8640:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 8645;
    D.Enter(19,D.Frame^);
    Exit;
  B8645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(8586); goto B8586 end else begin D.Step(8653); goto B8653 end;
  B8653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 71);
    if v4=0 then begin D.Step(8586); goto B8586 end else begin D.Step(8661); goto B8661 end;
  B8661:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8663:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B8665, B8674, B8678, B8683, B8689, B8694, B8698;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8665: goto B8665;
      8674: goto B8674;
      8678: goto B8678;
      8683: goto B8683;
      8689: goto B8689;
      8694: goto B8694;
      8698: goto B8698;
    else D.Trap('invalid continuation') end;
  B8665:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(40)];
    D.ResultWord(v2);
    PC := 8674;
    D.Enter(19,D.Frame^);
    Exit;
  B8674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(8678); goto B8678 end;
  B8678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8683); goto B8683 end;
  B8683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+18);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 8689;
    D.Enter(12,D.Frame^);
    Exit;
  B8689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(8678); goto B8678 end;
  B8694:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8698;
    D.Enter(20,D.Frame^);
    Exit;
  B8698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B8699, B8708, B8712, B8717, B8723, B8728, B8732, B8736, B8745, B8750, B8754, B8759, B8760, B8766, B8771;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8699: goto B8699;
      8708: goto B8708;
      8712: goto B8712;
      8717: goto B8717;
      8723: goto B8723;
      8728: goto B8728;
      8732: goto B8732;
      8736: goto B8736;
      8745: goto B8745;
      8750: goto B8750;
      8754: goto B8754;
      8759: goto B8759;
      8760: goto B8760;
      8766: goto B8766;
      8771: goto B8771;
    else D.Trap('invalid continuation') end;
  B8699:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(40)];
    D.ResultWord(v2);
    PC := 8708;
    D.Enter(19,D.Frame^);
    Exit;
  B8708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(8712); goto B8712 end;
  B8712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8728); goto B8728 end else begin D.Step(8717); goto B8717 end;
  B8717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+18);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    PC := 8723;
    D.Enter(12,D.Frame^);
    Exit;
  B8723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(8712); goto B8712 end;
  B8728:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8732;
    D.Enter(20,D.Frame^);
    Exit;
  B8732:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8736;
    D.Enter(19,D.Frame^);
    Exit;
  B8736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(8750); goto B8750 end else begin D.Step(8745); goto B8745 end;
  B8745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(8750); goto B8750 end;
  B8750:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8754;
    D.Enter(20,D.Frame^);
    Exit;
  B8754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8760); goto B8760 end else begin D.Step(8759); goto B8759 end;
  B8759:
    D.ReturnFrame();
    Exit;
  B8760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+26);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    PC := 8766;
    D.Enter(15,D.Frame^);
    Exit;
  B8766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 8771;
    D.Enter(36,D.Frame^);
    Exit;
  B8771:
    begin D.Step(8732); goto B8732 end;
  end;
  procedure Routine96;
  label B8773, B8789, B8790, B8794, B8803, B8808, B8813, B8819, B8826, B8831, B8836, B8843, B8848, B8853, B8867, B8871, B8883;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8773: goto B8773;
      8789: goto B8789;
      8790: goto B8790;
      8794: goto B8794;
      8803: goto B8803;
      8808: goto B8808;
      8813: goto B8813;
      8819: goto B8819;
      8826: goto B8826;
      8831: goto B8831;
      8836: goto B8836;
      8843: goto B8843;
      8848: goto B8848;
      8853: goto B8853;
      8867: goto B8867;
      8871: goto B8871;
      8883: goto B8883;
    else D.Trap('invalid continuation') end;
  B8773:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(8790); goto B8790 end else begin D.Step(8789); goto B8789 end;
  B8789:
    D.ReturnFrame();
    Exit;
  B8790:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8794;
    D.Enter(19,D.Frame^);
    Exit;
  B8794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(8848); goto B8848 end else begin D.Step(8803); goto B8803 end;
  B8803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(8808); goto B8808 end;
  B8808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8826); goto B8826 end else begin D.Step(8813); goto B8813 end;
  B8813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(8826); goto B8826 end else begin D.Step(8819); goto B8819 end;
  B8819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(8808); goto B8808 end;
  B8826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8848); goto B8848 end else begin D.Step(8831); goto B8831 end;
  B8831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8836); goto B8836 end;
  B8836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8848); goto B8848 end;
  B8843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    begin D.Step(8848); goto B8848 end;
  B8848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8867); goto B8867 end else begin D.Step(8853); goto B8853 end;
  B8853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(42)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(42)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := D.Words[D.Global(43)];
    D.Words[D.Check(Int64(v7)+8)] := v8;
    begin D.Step(8867); goto B8867 end;
  B8867:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 8871;
    D.Enter(20,D.Frame^);
    Exit;
  B8871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+26);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := -(2);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8883;
    D.Enter(13,D.Frame^);
    Exit;
  B8883:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B8884, B8894, B8900, B8909, B8923, B8931, B8937, B8944;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8884: goto B8884;
      8894: goto B8894;
      8900: goto B8900;
      8909: goto B8909;
      8923: goto B8923;
      8931: goto B8931;
      8937: goto B8937;
      8944: goto B8944;
    else D.Trap('invalid continuation') end;
  B8884:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8894;
    D.Enter(4,D.Frame^);
    Exit;
  B8894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8931); goto B8931 end else begin D.Step(8900); goto B8900 end;
  B8900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 77);
    if v5=0 then begin D.Step(8931); goto B8931 end else begin D.Step(8909); goto B8909 end;
  B8909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 > 0);
    if v8=0 then begin D.Step(8931); goto B8931 end else begin D.Step(8923); goto B8923 end;
  B8923:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+16)] := v4;
    begin D.Step(8931); goto B8931 end;
  B8931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8944); goto B8944 end end else begin D.Step(8937); goto B8937 end;
  B8937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 71);
    D.ResultWord(v5);
    begin D.Step(8944); goto B8944 end;
  B8944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B8945, B8957, B8958, B8963, B8971, B8977, B8979, B8980, B8981, B8993, B8999, B9004, B9012, B9018, B9023, B9029, B9033, B9035, B9040, B9043, B9052, B9054, B9059, B9065, B9069, B9070, B9075, B9077, B9079, B9084, B9090, B9093, B9099, B9103, B9109, B9115, B9123, B9128, B9130, B9133, B9136, B9137;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8945: goto B8945;
      8957: goto B8957;
      8958: goto B8958;
      8963: goto B8963;
      8971: goto B8971;
      8977: goto B8977;
      8979: goto B8979;
      8980: goto B8980;
      8981: goto B8981;
      8993: goto B8993;
      8999: goto B8999;
      9004: goto B9004;
      9012: goto B9012;
      9018: goto B9018;
      9023: goto B9023;
      9029: goto B9029;
      9033: goto B9033;
      9035: goto B9035;
      9040: goto B9040;
      9043: goto B9043;
      9052: goto B9052;
      9054: goto B9054;
      9059: goto B9059;
      9065: goto B9065;
      9069: goto B9069;
      9070: goto B9070;
      9075: goto B9075;
      9077: goto B9077;
      9079: goto B9079;
      9084: goto B9084;
      9090: goto B9090;
      9093: goto B9093;
      9099: goto B9099;
      9103: goto B9103;
      9109: goto B9109;
      9115: goto B9115;
      9123: goto B9123;
      9128: goto B9128;
      9130: goto B9130;
      9133: goto B9133;
      9136: goto B9136;
      9137: goto B9137;
    else D.Trap('invalid continuation') end;
  B8945:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 8957;
    D.Enter(6,D.Frame^);
    Exit;
  B8957:
    PC := 8958;
    D.Enter(1,D.Frame^);
    Exit;
  B8958:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8963;
    D.Enter(5,D.Frame^);
    Exit;
  B8963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8977); goto B8977 end end else begin D.Step(8971); goto B8971 end;
  B8971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(8977); goto B8977 end;
  B8977:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8981); goto B8981 end else begin D.Step(8979); goto B8979 end;
  B8979:
    PC := 8980;
    D.Enter(7,D.Frame^);
    Exit;
  B8980:
    D.ReturnFrame();
    Exit;
  B8981:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(25)];
    D.ForwardWords(v2,v3,5);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (6));
    D.ResultWord(v5);
    PC := 8993;
    D.Enter(19,D.Frame^);
    Exit;
  B8993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8999;
    D.Enter(86,D.Frame^);
    Exit;
  B8999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 9004;
    D.Enter(20,D.Frame^);
    Exit;
  B9004:
    v1 := -(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+18);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 9012;
    D.Enter(17,D.Frame^);
    Exit;
  B9012:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 9018;
    D.Enter(19,D.Frame^);
    Exit;
  B9018:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9054); goto B9054 end else begin D.Step(9023); goto B9023 end;
  B9023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(9123); goto B9123 end else begin D.Step(9029); goto B9029 end;
  B9029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9033;
    D.Enter(97,D.Frame^);
    Exit;
  B9033:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9043); goto B9043 end else begin D.Step(9035); goto B9035 end;
  B9035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9040;
    D.Enter(93,D.Frame^);
    Exit;
  B9040:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9130); goto B9130 end else begin D.Step(9043); goto B9043 end;
  B9043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9052;
    D.Enter(13,D.Frame^);
    Exit;
  B9052:
    begin D.Step(9123); goto B9123 end;
  B9054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(9079); goto B9079 end else begin D.Step(9059); goto B9059 end;
  B9059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(9070); goto B9070 end else begin D.Step(9065); goto B9065 end;
  B9065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9069;
    D.Enter(97,D.Frame^);
    Exit;
  B9069:
    v1 := D.Argument();
    begin D.Step(9070); goto B9070 end;
  B9070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9075;
    D.Enter(93,D.Frame^);
    Exit;
  B9075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9130); goto B9130 end else begin D.Step(9077); goto B9077 end;
  B9077:
    begin D.Step(9130); goto B9130 end;
  B9079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(9099); goto B9099 end else begin D.Step(9084); goto B9084 end;
  B9084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9093); goto B9093 end else begin D.Step(9090); goto B9090 end;
  B9090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9093;
    D.Enter(94,D.Frame^);
    Exit;
  B9093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+17)] := 1;
    begin D.Step(9123); goto B9123 end;
  B9099:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9123); goto B9123 end else begin D.Step(9103); goto B9103 end;
  B9103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(9123); goto B9123 end else begin D.Step(9109); goto B9109 end;
  B9109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.ResultWord(v3);
    PC := 9115;
    D.Enter(2,D.Frame^);
    Exit;
  B9115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+18);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 9123;
    D.Enter(29,D.Frame^);
    Exit;
  B9123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 9128;
    D.Enter(20,D.Frame^);
    Exit;
  B9128:
    begin D.Step(9004); goto B9004 end;
  B9130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9133;
    D.Enter(95,D.Frame^);
    Exit;
  B9133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9136;
    D.Enter(96,D.Frame^);
    Exit;
  B9136:
    PC := 9137;
    D.Enter(7,D.Frame^);
    Exit;
  B9137:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B9138, B9144, B9147, B9151, B9157, B9161, B9170, B9174, B9179, B9189;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9138: goto B9138;
      9144: goto B9144;
      9147: goto B9147;
      9151: goto B9151;
      9157: goto B9157;
      9161: goto B9161;
      9170: goto B9170;
      9174: goto B9174;
      9179: goto B9179;
      9189: goto B9189;
    else D.Trap('invalid continuation') end;
  B9138:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(9144); goto B9144 end;
  B9144:
    v1 := D.Words[D.Global(43)];
    D.ResultWord(v1);
    PC := 9147;
    D.Enter(15,D.Frame^);
    Exit;
  B9147:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 9151;
    D.Enter(19,D.Frame^);
    Exit;
  B9151:
    v1 := D.Words[D.Global(42)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9161); goto B9161 end else begin D.Step(9157); goto B9157 end;
  B9157:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(9170); goto B9170 end;
  B9161:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(42)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(42)] := v4;
    begin D.Step(9170); goto B9170 end;
  B9170:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 9174;
    D.Enter(20,D.Frame^);
    Exit;
  B9174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(9144); goto B9144 end else begin D.Step(9179); goto B9179 end;
  B9179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    PC := 9189;
    D.Enter(27,D.Frame^);
    Exit;
  B9189:
    begin D.Step(9144); goto B9144 end;
  end;
  procedure Routine98;
  label B9191;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9191: goto B9191;
    else D.Trap('invalid continuation') end;
  B9191:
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
  procedure Routine50;
  label B9197;
  var v1, v2: LongInt;
  begin
    case PC of
      9197: goto B9197;
    else D.Trap('invalid continuation') end;
  B9197:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B9201;
  var v1: LongInt;
  begin
    case PC of
      9201: goto B9201;
    else D.Trap('invalid continuation') end;
  B9201:
    v1 := D.Token(0,98);
    D.Words[D.Global(14)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B9206, B9227, B9231, B9233, B9242, B9248, B9251, B9261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9206: goto B9206;
      9227: goto B9227;
      9231: goto B9231;
      9233: goto B9233;
      9242: goto B9242;
      9248: goto B9248;
      9251: goto B9251;
      9261: goto B9261;
    else D.Trap('invalid continuation') end;
  B9206:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 131;
    v3 := D.Words[D.Check(Int64(131)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (3));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    begin D.Step(9227); goto B9227 end;
  B9227:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9233); goto B9233 end else begin D.Step(9231); goto B9231 end;
  B9231:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 = 36);
    if v5=0 then begin D.Step(9251); goto B9251 end else begin D.Step(9242); goto B9242 end;
  B9242:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9261); goto B9261 end else begin D.Step(9248); goto B9248 end;
  B9248:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(9251); goto B9251 end;
  B9251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    begin D.Step(9227); goto B9227 end;
  B9261:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v6)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B9273, B9286, B9290, B9300, B9307, B9313;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9273: goto B9273;
      9286: goto B9286;
      9290: goto B9290;
      9300: goto B9300;
      9307: goto B9307;
      9313: goto B9313;
    else D.Trap('invalid continuation') end;
  B9273:
    D.Words[D.Global(2)] := -2147483398;
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(9290); goto B9290 end else begin D.Step(9286); goto B9286 end;
  B9286:
    v1 := D.Words[D.Global(2)];
    v2 := v1 or (1);
    D.Words[D.Global(2)] := v2;
    begin D.Step(9290); goto B9290 end;
  B9290:
    v1 := D.Mask^;
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+2)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9313); goto B9313 end else begin D.Step(9300); goto B9300 end;
  B9300:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(9313); goto B9313 end else begin D.Step(9307); goto B9307 end;
  B9307:
    v1 := D.Words[D.Global(2)];
    v2 := v1 or (4097);
    D.Words[D.Global(2)] := v2;
    begin D.Step(9313); goto B9313 end;
  B9313:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B9314, B9361, B9363, B9368, B9370, B9372, B9376, B9387, B9404;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9314: goto B9314;
      9361: goto B9361;
      9363: goto B9363;
      9368: goto B9368;
      9370: goto B9370;
      9372: goto B9372;
      9376: goto B9376;
      9387: goto B9387;
      9404: goto B9404;
    else D.Trap('invalid continuation') end;
  B9314:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    D.Words[D.Global(28)] := 2147483520;
    D.Words[D.Global(34)] := 2147483520;
    D.Words[D.Global(36)] := 2147483520;
    D.Words[D.Global(42)] := 2147483520;
    D.Words[D.Global(15)] := 18771;
    D.Words[D.Global(16)] := 21837;
    D.Words[D.Global(17)] := 21057;
    PC := 9361;
    D.Enter(51,D.Frame^);
    Exit;
  B9361:
    PC := 9363;
    D.Enter(99,D.Frame^);
    Exit;
  B9363:
    v1 := D.Token(6,1);
    D.ResultWord(v1);
    PC := 9368;
    D.Enter(50,D.Frame^);
    Exit;
  B9368:
    PC := 9370;
    D.Enter(77,D.Frame^);
    Exit;
  B9370:
    PC := 9372;
    D.Enter(80,D.Frame^);
    Exit;
  B9372:
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    PC := 9376;
    D.Enter(18,D.Frame^);
    Exit;
  B9376:
    D.Words[D.Global(41)] := 1;
    D.Words[D.Global(42)] := 2147483520;
    v1 := D.Words[D.Global(43)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 9387;
    D.Enter(11,D.Frame^);
    Exit;
  B9387:
    D.Words[D.Global(3)] := 1310;
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Pool()+123;
    v3 := D.Pool()+125;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 9404;
    D.Enter(43,D.Frame^);
    Exit;
  B9404:
    D.Release(1);
    v1 := D.Argument();
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    400..411: Routine55;
    412..574: Routine24;
    575..640: Routine56;
    642..651: Routine57;
    652..700: Routine58;
    702..1015: Routine59;
    1018..1076: Routine25;
    1077..1118: Routine60;
    1120..1120: Routine1;
    1130..1145: Routine2;
    1149..1233: Routine61;
    1243..1392: Routine62;
    1400..1532: Routine63;
    1533..1569: Routine64;
    1570..1695: Routine3;
    1699..1776: Routine65;
    1781..1921: Routine8;
    1925..2002: Routine66;
    2006..2125: Routine9;
    2129..2273: Routine10;
    2277..2277: Routine6;
    2289..2368: Routine7;
    2369..2436: Routine5;
    2440..2510: Routine15;
    2514..2658: Routine16;
    2663..2969: Routine17;
    2978..3036: Routine12;
    3040..3098: Routine13;
    3107..3139: Routine14;
    3143..3155: Routine11;
    3168..3250: Routine19;
    3254..3384: Routine21;
    3389..3486: Routine20;
    3490..3490: Routine18;
    3508..3759: Routine67;
    3761..3800: Routine22;
    3803..3877: Routine23;
    3881..4117: Routine68;
    4121..4137: Routine69;
    4139..4244: Routine70;
    4248..4339: Routine71;
    4340..4350: Routine72;
    4360..4414: Routine30;
    4415..4447: Routine73;
    4448..4460: Routine53;
    4461..4508: Routine74;
    4509..4545: Routine54;
    4546..4718: Routine75;
    4722..4825: Routine28;
    4826..5085: Routine29;
    5089..5107: Routine26;
    5109..5139: Routine76;
    5140..5215: Routine27;
    5216..5500: Routine78;
    5502..5518: Routine79;
    5527..5608: Routine77;
    5609..5632: Routine81;
    5633..6125: Routine80;
    6126..6345: Routine82;
    6347..6460: Routine43;
    6462..6592: Routine44;
    6594..6695: Routine45;
    6697..6824: Routine46;
    6826..6920: Routine47;
    6922..7040: Routine48;
    7042..7110: Routine40;
    7112..7191: Routine83;
    7195..7296: Routine34;
    7298..7327: Routine35;
    7328..7394: Routine36;
    7395..7395: Routine33;
    7406..7456: Routine37;
    7457..7515: Routine38;
    7516..7574: Routine39;
    7575..7632: Routine84;
    7654..7683: Routine85;
    7703..7703: Routine86;
    7718..7803: Routine41;
    7805..7976: Routine42;
    7978..8083: Routine4;
    8084..8102: Routine88;
    8105..8127: Routine89;
    8129..8354: Routine90;
    8356..8424: Routine31;
    8426..8486: Routine91;
    8496..8543: Routine32;
    8545..8575: Routine92;
    8576..8663: Routine93;
    8665..8698: Routine94;
    8699..8771: Routine95;
    8773..8883: Routine96;
    8884..8944: Routine97;
    8945..9137: Routine87;
    9138..9189: Routine49;
    9191..9191: Routine98;
    9197..9197: Routine50;
    9201..9201: Routine51;
    9206..9261: Routine52;
    9273..9313: Routine99;
    9314..9404: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot134_pmWnd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from graph/pmWnd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init134(var Image: TCodeModule);
procedure Run134(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init134(var Image: TCodeModule);
  const DataBytes: array[0..471] of Byte = (
    112,109,87,110,100,0,0,0,163,3,0,0,199,3,0,0,250,3,0,0,60,4,0,0,239,5,0,0,25,6,0,0,
    88,6,0,0,172,6,0,0,74,29,0,0,229,28,0,0,80,29,0,0,46,29,0,0,94,29,0,0,105,29,0,0,
    123,29,0,0,148,29,0,0,166,29,0,0,60,30,0,0,4,29,0,0,228,29,0,0,184,29,0,0,197,29,0,0,
    210,29,0,0,28,30,0,0,0,30,0,0,230,41,0,0,62,10,0,0,228,10,0,0,194,18,0,0,12,19,0,0,
    95,19,0,0,76,20,0,0,244,21,0,0,120,23,0,0,167,24,0,0,0,24,0,0,81,24,0,0,149,25,0,0,
    251,24,0,0,123,26,0,0,58,26,0,0,204,26,0,0,243,26,0,0,45,27,0,0,132,27,0,0,203,27,0,0,
    237,27,0,0,133,22,0,0,214,22,0,0,250,22,0,0,38,23,0,0,74,23,0,0,15,28,0,0,0,31,0,0,
    236,31,0,0,115,36,0,0,96,31,0,0,1,32,0,0,125,32,0,0,241,32,0,0,93,33,0,0,218,33,0,0,
    104,34,0,0,246,34,0,0,148,35,0,0,55,37,0,0,123,38,0,0,249,38,0,0,128,39,0,0,255,39,0,0,
    179,37,0,0,23,38,0,0,108,41,0,0,68,41,0,0,138,41,0,0,107,40,0,0,168,41,0,0,200,41,0,0,
    210,41,0,0,220,41,0,0,100,1,0,0,113,1,0,0,126,1,0,0,132,1,0,0,138,1,0,0,160,1,0,0,
    181,1,0,0,183,2,0,0,143,4,0,0,23,7,0,0,102,7,0,0,173,7,0,0,210,7,0,0,15,8,0,0,
    76,8,0,0,138,8,0,0,195,8,0,0,252,8,0,0,139,9,0,0,83,9,0,0,239,11,0,0,31,11,0,0,
    78,11,0,0,112,12,0,0,158,12,0,0,150,13,0,0,145,14,0,0,133,15,0,0,124,16,0,0,158,17,0,0,
    49,28,0,0,76,30,0,0,187,30,0,0,24,41,0,0,14,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'pmWnd'; Path := Name+'.pas';
    Pool := 27; Procs := 89; Code := Procs;
    Multi := 1; Extra := 10;
    Globals := 33; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 129;
    Imports[2].Target := 33;
    Imports[3].Target := 130;
    Imports[4].Target := 37;
    Imports[5].Target := 66;
    Imports[6].Target := 128;
    Imports[7].Target := 56;
    Imports[8].Target := 55;
    Imports[9].Target := 35;
    Imports[10].Target := 67;
    Imports[11].Target := 68;
  end end;

procedure Run134(var PC: Integer; const D: TDirectContext);
  procedure Routine55;
  label B356, B365, B367;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      356: goto B356;
      365: goto B365;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B356:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(367); goto B367 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B369, B378, B380;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      369: goto B369;
      378: goto B378;
      380: goto B380;
    else D.Trap('invalid continuation') end;
  B369:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(380); goto B380 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B382;
  begin
    case PC of
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B382:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B388;
  begin
    case PC of
      388: goto B388;
    else D.Trap('invalid continuation') end;
  B388:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B394, B403, B411, B415;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      394: goto B394;
      403: goto B403;
      411: goto B411;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B394:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 403;
    D.Invoke(D.Target(8),4);
    Exit;
  B403:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(415); goto B415 end;
  B415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B416, B424, B432, B436;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      416: goto B416;
      424: goto B424;
      432: goto B432;
      436: goto B436;
    else D.Trap('invalid continuation') end;
  B416:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 424;
    D.Invoke(D.Target(8),6);
    Exit;
  B424:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(436); goto B436 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(436); goto B436 end;
  B436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B437, B491, B492, B515, B525, B530, B540, B548, B553, B561, B566, B571, B574, B576, B577, B605, B627, B633, B657, B674, B694;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      437: goto B437;
      491: goto B491;
      492: goto B492;
      515: goto B515;
      525: goto B525;
      530: goto B530;
      540: goto B540;
      548: goto B548;
      553: goto B553;
      561: goto B561;
      566: goto B566;
      571: goto B571;
      574: goto B574;
      576: goto B576;
      577: goto B577;
      605: goto B605;
      627: goto B627;
      633: goto B633;
      657: goto B657;
      674: goto B674;
      694: goto B694;
    else D.Trap('invalid continuation') end;
  B437:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(14)];
    D.ForwardWords(v3,v4,10);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+40)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+40)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+49)];
    D.Words[D.Check(D.Frame^+15)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+35)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(D.Frame^+16)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+36)];
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(D.Frame^+17)] := v20;
    v21 := D.Words[D.Check(D.Frame^+15)];
    v22 := Ord(v21 = 2147483520);
    if v22=0 then begin D.Step(492); goto B492 end else begin D.Step(491); goto B491 end;
  B491:
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(525); goto B525 end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(540); goto B540 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(553); goto B553 end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(566); goto B566 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(574); goto B574 end end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Argument();
    if v1=0 then begin D.Step(577); goto B577 end else begin D.Step(576); goto B576 end;
  B576:
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+15)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Global(16)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(16)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) * (v17));
    D.Words[D.Check(D.Frame^+19)] := v18;
    begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(16)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v2 and (v4);
    D.Words[D.Check(D.Frame^+20)] := v5;
    v6 := D.Words[D.Global(16)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(D.Frame^+22)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (6));
    D.Words[D.Check(D.Frame^+21)] := v9;
    begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(657); goto B657 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+22)];
    if v8=$7FFFFF80 then D.Trap('NIL');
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
    begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+22);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(627); goto B627 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+19);
    v5 := D.Words[D.Global(16)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(605); goto B605 end else begin D.Step(694); goto B694 end;
  B694:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B695, B727, B728, B751, B761, B766, B776, B784, B789, B797, B802, B807, B810, B812, B813, B857, B863, B905, B918, B927, B931, B966, B967, B1017, B1018, B1083, B1084, B1164, B1165;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53: LongInt;
  begin
    case PC of
      695: goto B695;
      727: goto B727;
      728: goto B728;
      751: goto B751;
      761: goto B761;
      766: goto B766;
      776: goto B776;
      784: goto B784;
      789: goto B789;
      797: goto B797;
      802: goto B802;
      807: goto B807;
      810: goto B810;
      812: goto B812;
      813: goto B813;
      857: goto B857;
      863: goto B863;
      905: goto B905;
      918: goto B918;
      927: goto B927;
      931: goto B931;
      966: goto B966;
      967: goto B967;
      1017: goto B1017;
      1018: goto B1018;
      1083: goto B1083;
      1084: goto B1084;
      1164: goto B1164;
      1165: goto B1165;
    else D.Trap('invalid continuation') end;
  B695:
    D.SaveValues();
    D.Reserve(13);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+22)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+49)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(728); goto B728 end else begin D.Step(727); goto B727 end;
  B727:
    D.ReturnFrame();
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(761); goto B761 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(776); goto B776 end else begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(789); goto B789 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+13)] := v4;
    begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(802); goto B802 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(810); goto B810 end end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Argument();
    if v1=0 then begin D.Step(813); goto B813 end else begin D.Step(812); goto B812 end;
  B812:
    D.ReturnFrame();
    Exit;
  B813:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Global(16)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(16)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) * (v17));
    D.Words[D.Check(D.Frame^+16)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+40)];
    v21 := D.Words[D.Global(16)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := v20 and (v22);
    D.Words[D.Check(D.Frame^+21)] := v23;
    D.Words[D.Check(D.Frame^+19)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(905); goto B905 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Global(16)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (6));
    v7 := D.Words[D.Check(D.Frame^+20)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+19)];
    if (v10<0) or (v10>3) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+14)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (6));
    v13 := D.Words[D.Check(D.Frame^+20)];
    if (v13<0) or (v13>7) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    D.Words[D.Check(Int64(v9)+(v10))] := v14;
    v15 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v15)],1);
    begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(857); goto B857 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1165); goto B1165 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B931:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BitTransfer(False);
    v12 := D.Check(D.Frame^+15);
    v13 := D.Words[D.Check(D.Frame^+14)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+2)];
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Check(D.Frame^+16);
    v16 := D.Words[D.Global(16)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    Inc(D.Words[D.Check(v15)],v17);
    v18 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := Ord(v19=0);
    if v20=0 then begin D.Step(931); goto B931 end else begin D.Step(966); goto B966 end;
  B966:
    D.ReturnFrame();
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BitTransfer(False);
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+15)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.BitTransfer(False);
    v23 := D.Check(D.Frame^+15);
    v24 := D.Words[D.Check(D.Frame^+14)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+2)];
    Inc(D.Words[D.Check(v23)],v25);
    v26 := D.Check(D.Frame^+16);
    v27 := D.Words[D.Global(16)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(Int64(v27)+2)];
    Inc(D.Words[D.Check(v26)],v28);
    v29 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+12)];
    v31 := Ord(v30=0);
    if v31=0 then begin D.Step(967); goto B967 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BitTransfer(False);
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+15)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.BitTransfer(False);
    v23 := D.Words[D.Check(D.Frame^+17)];
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := D.Words[D.Check(D.Frame^+16)];
    v26 := LongInt(Int64(v24) + (v25));
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+18)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    v30 := D.Words[D.Check(D.Frame^+15)];
    v31 := LongInt(Int64(v29) + (v30));
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.BitTransfer(False);
    v34 := D.Check(D.Frame^+15);
    v35 := D.Words[D.Check(D.Frame^+14)];
    if v35=$7FFFFF80 then D.Trap('NIL');
    v36 := D.Words[D.Check(Int64(v35)+2)];
    Inc(D.Words[D.Check(v34)],v36);
    v37 := D.Check(D.Frame^+16);
    v38 := D.Words[D.Global(16)];
    if v38=$7FFFFF80 then D.Trap('NIL');
    v39 := D.Words[D.Check(Int64(v38)+2)];
    Inc(D.Words[D.Check(v37)],v39);
    v40 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v40)],1);
    v41 := D.Words[D.Check(D.Frame^+12)];
    v42 := Ord(v41=0);
    if v42=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1083); goto B1083 end;
  B1083:
    D.ReturnFrame();
    Exit;
  B1084:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.BitTransfer(False);
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+15)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.BitTransfer(False);
    v23 := D.Words[D.Check(D.Frame^+17)];
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := D.Words[D.Check(D.Frame^+16)];
    v26 := LongInt(Int64(v24) + (v25));
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+18)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    v30 := D.Words[D.Check(D.Frame^+15)];
    v31 := LongInt(Int64(v29) + (v30));
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.BitTransfer(False);
    v34 := D.Words[D.Check(D.Frame^+17)];
    v35 := D.Words[D.Check(Int64(v34)+3)];
    v36 := D.Words[D.Check(D.Frame^+16)];
    v37 := LongInt(Int64(v35) + (v36));
    v38 := D.Words[D.Check(D.Frame^+10)];
    v39 := D.Words[D.Check(D.Frame^+18)];
    v40 := D.Words[D.Check(Int64(v39)+3)];
    v41 := D.Words[D.Check(D.Frame^+15)];
    v42 := LongInt(Int64(v40) + (v41));
    v43 := D.Words[D.Check(D.Frame^+7)];
    v44 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v37);
    D.ResultWord(v38);
    D.ResultWord(v42);
    D.ResultWord(v43);
    D.ResultWord(v44);
    D.BitTransfer(False);
    v45 := D.Check(D.Frame^+15);
    v46 := D.Words[D.Check(D.Frame^+14)];
    if v46=$7FFFFF80 then D.Trap('NIL');
    v47 := D.Words[D.Check(Int64(v46)+2)];
    Inc(D.Words[D.Check(v45)],v47);
    v48 := D.Check(D.Frame^+16);
    v49 := D.Words[D.Global(16)];
    if v49=$7FFFFF80 then D.Trap('NIL');
    v50 := D.Words[D.Check(Int64(v49)+2)];
    Inc(D.Words[D.Check(v48)],v50);
    v51 := D.Check(D.Frame^+12);
    Dec(D.Words[D.Check(v51)],1);
    v52 := D.Words[D.Check(D.Frame^+12)];
    v53 := Ord(v52=0);
    if v53=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1164); goto B1164 end;
  B1164:
    D.ReturnFrame();
    Exit;
  B1165:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B1167, B1207, B1208, B1231, B1241, B1246, B1256, B1264, B1269, B1277, B1282, B1287, B1290, B1292, B1293, B1344, B1349, B1376, B1411, B1417, B1447, B1476, B1479, B1502, B1515, B1519, B1560, B1561, B1623, B1624, B1707, B1708, B1812, B1813;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65: LongInt;
  begin
    case PC of
      1167: goto B1167;
      1207: goto B1207;
      1208: goto B1208;
      1231: goto B1231;
      1241: goto B1241;
      1246: goto B1246;
      1256: goto B1256;
      1264: goto B1264;
      1269: goto B1269;
      1277: goto B1277;
      1282: goto B1282;
      1287: goto B1287;
      1290: goto B1290;
      1292: goto B1292;
      1293: goto B1293;
      1344: goto B1344;
      1349: goto B1349;
      1376: goto B1376;
      1411: goto B1411;
      1417: goto B1417;
      1447: goto B1447;
      1476: goto B1476;
      1479: goto B1479;
      1502: goto B1502;
      1515: goto B1515;
      1519: goto B1519;
      1560: goto B1560;
      1561: goto B1561;
      1623: goto B1623;
      1624: goto B1624;
      1707: goto B1707;
      1708: goto B1708;
      1812: goto B1812;
      1813: goto B1813;
    else D.Trap('invalid continuation') end;
  B1167:
    D.SaveValues();
    D.Reserve(17);
    v1 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+26)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+22)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+23)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+24)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+25)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+49)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1207); goto B1207 end;
  B1207:
    D.ReturnFrame();
    Exit;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1269); goto B1269 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1277); goto B1277 end;
  B1277:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1290); goto B1290 end end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1292); goto B1292 end;
  B1292:
    D.ReturnFrame();
    Exit;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+17)] := v9;
    v10 := D.Words[D.Global(16)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(16)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) * (v17));
    D.Words[D.Check(D.Frame^+18)] := v18;
    v19 := D.Words[D.Global(16)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.Words[D.Check(D.Frame^+13)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(Int64(v21)+40)];
    D.Words[D.Check(D.Frame^+19)] := v22;
    v23 := D.Words[D.Check(D.Frame^+9)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+41)];
    D.Words[D.Check(D.Frame^+16)] := v24;
    D.Words[D.Check(D.Frame^+21)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1349); goto B1349 end;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Global(16)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (6));
    v7 := D.Words[D.Check(D.Frame^+21)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v3)+(v4))] := v8;
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := v9 and (1);
    if v10=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1376); goto B1376 end;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+21)];
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := D.Words[D.Check(D.Frame^+20)];
    if (v8<0) or (v8>3) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Words[D.Check(D.Frame^+25)];
    v11 := D.Words[D.Check(D.Frame^+20)];
    if (v11<0) or (v11>3) then D.Trap('range');
    v12 := D.Check(D.Frame^+17);
    D.Words[D.Check(Int64(v10)+(v11))] := v12;
    begin D.Step(1476); goto B1476 end;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := v6 and (31);
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Words[D.Check(D.Frame^+25)];
    v9 := D.Words[D.Check(D.Frame^+20)];
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Check(D.Frame^+21);
    D.Words[D.Check(Int64(v8)+(v9))] := v10;
    begin D.Step(1476); goto B1476 end;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := v6 and (31);
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Words[D.Check(D.Frame^+25)];
    v9 := D.Words[D.Check(D.Frame^+20)];
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Check(D.Frame^+21);
    D.Words[D.Check(Int64(v8)+(v9))] := v10;
    begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Check(D.Frame^+20);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1502); goto B1502 end;
  B1502:
    D.Words[D.Check(D.Frame^+21)] := 0;
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+25)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.BitTransfer(False);
    v15 := D.Check(D.Frame^+17);
    v16 := D.Words[D.Check(D.Frame^+10)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+2)];
    Inc(D.Words[D.Check(v15)],v17);
    v18 := D.Check(D.Frame^+18);
    v19 := D.Words[D.Global(16)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+2)];
    Inc(D.Words[D.Check(v18)],v20);
    v21 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v21)],1);
    v22 := D.Words[D.Check(D.Frame^+14)];
    v23 := Ord(v22=0);
    if v23=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1560); goto B1560 end;
  B1560:
    D.ReturnFrame();
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+25)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.BitTransfer(False);
    v15 := D.Words[D.Check(D.Frame^+22)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+24)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+25)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(D.Frame^+23)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v25);
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.BitTransfer(False);
    v29 := D.Check(D.Frame^+17);
    v30 := D.Words[D.Check(D.Frame^+10)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    v31 := D.Words[D.Check(Int64(v30)+2)];
    Inc(D.Words[D.Check(v29)],v31);
    v32 := D.Check(D.Frame^+18);
    v33 := D.Words[D.Global(16)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(Int64(v33)+2)];
    Inc(D.Words[D.Check(v32)],v34);
    v35 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v35)],1);
    v36 := D.Words[D.Check(D.Frame^+14)];
    v37 := Ord(v36=0);
    if v37=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1623); goto B1623 end;
  B1623:
    D.ReturnFrame();
    Exit;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+25)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.BitTransfer(False);
    v15 := D.Words[D.Check(D.Frame^+22)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+24)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+25)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(D.Frame^+23)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v25);
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.BitTransfer(False);
    v29 := D.Words[D.Check(D.Frame^+22)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := D.Words[D.Check(D.Frame^+18)];
    v32 := LongInt(Int64(v30) + (v31));
    v33 := D.Words[D.Check(D.Frame^+11)];
    v34 := D.Words[D.Check(D.Frame^+24)];
    v35 := D.Words[D.Check(Int64(v34)+2)];
    v36 := D.Words[D.Check(D.Frame^+25)];
    v37 := D.Words[D.Check(Int64(v36)+2)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := D.Words[D.Check(Int64(v37)+0)];
    v39 := LongInt(Int64(v35) + (v38));
    v40 := D.Words[D.Check(D.Frame^+23)];
    v41 := D.Words[D.Check(Int64(v40)+2)];
    v42 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v39);
    D.ResultWord(v41);
    D.ResultWord(v42);
    D.BitTransfer(False);
    v43 := D.Check(D.Frame^+17);
    v44 := D.Words[D.Check(D.Frame^+10)];
    if v44=$7FFFFF80 then D.Trap('NIL');
    v45 := D.Words[D.Check(Int64(v44)+2)];
    Inc(D.Words[D.Check(v43)],v45);
    v46 := D.Check(D.Frame^+18);
    v47 := D.Words[D.Global(16)];
    if v47=$7FFFFF80 then D.Trap('NIL');
    v48 := D.Words[D.Check(Int64(v47)+2)];
    Inc(D.Words[D.Check(v46)],v48);
    v49 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v49)],1);
    v50 := D.Words[D.Check(D.Frame^+14)];
    v51 := Ord(v50=0);
    if v51=0 then begin D.Step(1624); goto B1624 end else begin D.Step(1707); goto B1707 end;
  B1707:
    D.ReturnFrame();
    Exit;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+25)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(D.Frame^+23)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.BitTransfer(False);
    v15 := D.Words[D.Check(D.Frame^+22)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+24)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+25)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(D.Frame^+23)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v25);
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.BitTransfer(False);
    v29 := D.Words[D.Check(D.Frame^+22)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := D.Words[D.Check(D.Frame^+18)];
    v32 := LongInt(Int64(v30) + (v31));
    v33 := D.Words[D.Check(D.Frame^+11)];
    v34 := D.Words[D.Check(D.Frame^+24)];
    v35 := D.Words[D.Check(Int64(v34)+2)];
    v36 := D.Words[D.Check(D.Frame^+25)];
    v37 := D.Words[D.Check(Int64(v36)+2)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := D.Words[D.Check(Int64(v37)+0)];
    v39 := LongInt(Int64(v35) + (v38));
    v40 := D.Words[D.Check(D.Frame^+23)];
    v41 := D.Words[D.Check(Int64(v40)+2)];
    v42 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v39);
    D.ResultWord(v41);
    D.ResultWord(v42);
    D.BitTransfer(False);
    v43 := D.Words[D.Check(D.Frame^+22)];
    v44 := D.Words[D.Check(Int64(v43)+3)];
    v45 := D.Words[D.Check(D.Frame^+18)];
    v46 := LongInt(Int64(v44) + (v45));
    v47 := D.Words[D.Check(D.Frame^+11)];
    v48 := D.Words[D.Check(D.Frame^+24)];
    v49 := D.Words[D.Check(Int64(v48)+3)];
    v50 := D.Words[D.Check(D.Frame^+25)];
    v51 := D.Words[D.Check(Int64(v50)+3)];
    if v51=$7FFFFF80 then D.Trap('NIL');
    v52 := D.Words[D.Check(Int64(v51)+0)];
    v53 := LongInt(Int64(v49) + (v52));
    v54 := D.Words[D.Check(D.Frame^+23)];
    v55 := D.Words[D.Check(Int64(v54)+3)];
    v56 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v46);
    D.ResultWord(v47);
    D.ResultWord(v53);
    D.ResultWord(v55);
    D.ResultWord(v56);
    D.BitTransfer(False);
    v57 := D.Check(D.Frame^+17);
    v58 := D.Words[D.Check(D.Frame^+10)];
    if v58=$7FFFFF80 then D.Trap('NIL');
    v59 := D.Words[D.Check(Int64(v58)+2)];
    Inc(D.Words[D.Check(v57)],v59);
    v60 := D.Check(D.Frame^+18);
    v61 := D.Words[D.Global(16)];
    if v61=$7FFFFF80 then D.Trap('NIL');
    v62 := D.Words[D.Check(Int64(v61)+2)];
    Inc(D.Words[D.Check(v60)],v62);
    v63 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v63)],1);
    v64 := D.Words[D.Check(D.Frame^+14)];
    v65 := Ord(v64=0);
    if v65=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1812); goto B1812 end;
  B1812:
    D.ReturnFrame();
    Exit;
  B1813:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B1815, B1821, B1827, B1832, B1838, B1848, B1855, B1865, B1872, B1877, B1882, B1893;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1815: goto B1815;
      1821: goto B1821;
      1827: goto B1827;
      1832: goto B1832;
      1838: goto B1838;
      1848: goto B1848;
      1855: goto B1855;
      1865: goto B1865;
      1872: goto B1872;
      1877: goto B1877;
      1882: goto B1882;
      1893: goto B1893;
    else D.Trap('invalid continuation') end;
  B1815:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1827); goto B1827 end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1832); goto B1832 end;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1865); goto B1865 end;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+73)];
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
    PC := 1893;
    D.IndirectCall();
    Exit;
  B1893:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B1894, B1900, B1906, B1911, B1917, B1925, B1930, B1938, B1943, B1948, B1953, B1964;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1894: goto B1894;
      1900: goto B1900;
      1906: goto B1906;
      1911: goto B1911;
      1917: goto B1917;
      1925: goto B1925;
      1930: goto B1930;
      1938: goto B1938;
      1943: goto B1943;
      1948: goto B1948;
      1953: goto B1953;
      1964: goto B1964;
    else D.Trap('invalid continuation') end;
  B1894:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1906); goto B1906 end;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1911); goto B1911 end;
  B1911:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1930); goto B1930 end else begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1930); goto B1930 end;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1948); goto B1948 end;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1953); goto B1953 end;
  B1953:
    v1 := D.Words[D.Global(13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+45)];
    D.Store(v2);
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1964;
    D.IndirectCall();
    Exit;
  B1964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B1965, B1999;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1965: goto B1965;
      1999: goto B1999;
    else D.Trap('invalid continuation') end;
  B1965:
    D.SaveValues();
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(14)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(16)];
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
    PC := 1999;
    D.Invoke(D.Target(6),10);
    Exit;
  B1999:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B2002, B2014, B2029, B2060, B2062;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2002: goto B2002;
      2014: goto B2014;
      2029: goto B2029;
      2060: goto B2060;
      2062: goto B2062;
    else D.Trap('invalid continuation') end;
  B2002:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v1;
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+71)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+72)] := v5;
    D.ReturnFrame();
    Exit;
  B2029:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+71)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+72)] := v4;
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+72)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+71)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v9;
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Global(9)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(2062); goto B2062 end;
  B2062:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B2063, B2075, B2090, B2121, B2123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2063: goto B2063;
      2075: goto B2075;
      2090: goto B2090;
      2121: goto B2121;
      2123: goto B2123;
    else D.Trap('invalid continuation') end;
  B2063:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2075); goto B2075 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v1;
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+71)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+72)] := v5;
    D.ReturnFrame();
    Exit;
  B2090:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+71)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+72)] := v4;
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+72)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+71)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Global(9)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(2123); goto B2123 end;
  B2123:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B2124, B2136, B2139, B2148, B2153, B2158, B2163;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2124: goto B2124;
      2136: goto B2136;
      2139: goto B2139;
      2148: goto B2148;
      2153: goto B2153;
      2158: goto B2158;
      2163: goto B2163;
    else D.Trap('invalid continuation') end;
  B2124:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2139); goto B2139 end else begin D.Step(2136); goto B2136 end;
  B2136:
    D.Trap('TRAP 72');
    Exit;
  B2139:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2153); goto B2153 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Global(7)] := v2;
    begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+71)];
    D.Words[D.Global(8)] := v2;
    begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+71)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    D.Words[D.Check(Int64(v2)+72)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+72)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+71)];
    D.Words[D.Check(Int64(v6)+71)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B2186, B2203, B2205, B2239, B2242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2186: goto B2186;
      2203: goto B2203;
      2205: goto B2205;
      2239: goto B2239;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2186:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    D.Words[D.Check(Int64(v1)+71)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+72)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+71)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+72)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+72)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+71)] := v11;
    v12 := D.Words[D.Global(7)];
    v13 := D.Words[D.Global(8)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2239); goto B2239 end;
  B2239:
    D.Trap('TRAP 72');
    Exit;
  B2242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B2243, B2260, B2262, B2296, B2299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2243: goto B2243;
      2260: goto B2260;
      2262: goto B2262;
      2296: goto B2296;
      2299: goto B2299;
    else D.Trap('invalid continuation') end;
  B2243:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(2262); goto B2262 end;
  B2262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+71)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+72)];
    D.Words[D.Check(Int64(v3)+72)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+71)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+72)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+72)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+71)] := v11;
    v12 := D.Words[D.Global(7)];
    v13 := D.Words[D.Global(8)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2296); goto B2296 end;
  B2296:
    D.Trap('TRAP 72');
    Exit;
  B2299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B2300, B2313, B2314, B2323, B2335, B2353, B2362, B2372;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2300: goto B2300;
      2313: goto B2313;
      2314: goto B2314;
      2323: goto B2323;
      2335: goto B2335;
      2353: goto B2353;
      2362: goto B2362;
      2372: goto B2372;
    else D.Trap('invalid continuation') end;
  B2300:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2314); goto B2314 end else begin D.Step(2313); goto B2313 end;
  B2313:
    D.ReturnFrame();
    Exit;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2353); goto B2353 end else begin D.Step(2335); goto B2335 end;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 2353;
    D.Invoke(D.Target(8),5);
    Exit;
  B2353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2362); goto B2362 end;
  B2362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 2372;
    D.Invoke(D.Target(8),5);
    Exit;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+49)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+35);
    D.ForwardWords(v2,v4,35);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B2387, B2394, B2407, B2428, B2437, B2442;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2387: goto B2387;
      2394: goto B2394;
      2407: goto B2407;
      2428: goto B2428;
      2437: goto B2437;
      2442: goto B2442;
    else D.Trap('invalid continuation') end;
  B2387:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(2428); goto B2428 end else begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v8) * (v11));
    D.ResultWord(v5);
    D.ResultWord(v12);
    PC := 2428;
    D.Invoke(D.Target(8),5);
    Exit;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2437); goto B2437 end;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 2442;
    D.Invoke(D.Target(8),5);
    Exit;
  B2442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B2443, B2457, B2461, B2462, B2498, B2501, B2504, B2518, B2525, B2542, B2546, B2550, B2551, B2563, B2574, B2592, B2601, B2603, B2607;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2443: goto B2443;
      2457: goto B2457;
      2461: goto B2461;
      2462: goto B2462;
      2498: goto B2498;
      2501: goto B2501;
      2504: goto B2504;
      2518: goto B2518;
      2525: goto B2525;
      2542: goto B2542;
      2546: goto B2546;
      2550: goto B2550;
      2551: goto B2551;
      2563: goto B2563;
      2574: goto B2574;
      2592: goto B2592;
      2601: goto B2601;
      2603: goto B2603;
      2607: goto B2607;
    else D.Trap('invalid continuation') end;
  B2443:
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
    PC := 2457;
    D.Enter(59,D.Frame^);
    Exit;
  B2457:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2462); goto B2462 end else begin D.Step(2461); goto B2461 end;
  B2461:
    D.ReturnFrame();
    Exit;
  B2462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+40)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+3)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := LongInt(Int64(v13) + (6));
    D.ResultWord(v14);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    PC := 2498;
    D.Invoke(D.Target(3),6);
    Exit;
  B2498:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2603); goto B2603 end else begin D.Step(2501); goto B2501 end;
  B2501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2603); goto B2603 end else begin D.Step(2504); goto B2504 end;
  B2504:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := v3 and (31);
    Inc(D.Words[D.Check(v1)],v4);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2592); goto B2592 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 2542;
    D.Enter(59,D.Frame^);
    Exit;
  B2542:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2551); goto B2551 end else begin D.Step(2546); goto B2546 end;
  B2546:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2550;
    D.Enter(74,D.Frame^);
    Exit;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2563); goto B2563 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(2592); goto B2592 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 2592;
    D.Invoke(D.Target(3),3);
    Exit;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2518); goto B2518 end else begin D.Step(2601); goto B2601 end;
  B2601:
    begin D.Step(2607); goto B2607 end;
  B2603:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+49)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+35);
    D.ForwardWords(v3,v5,35);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2622, B2633, B2637, B2641, B2659, B2663, B2670, B2671, B2785;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      2622: goto B2622;
      2633: goto B2633;
      2637: goto B2637;
      2641: goto B2641;
      2659: goto B2659;
      2663: goto B2663;
      2670: goto B2670;
      2671: goto B2671;
      2785: goto B2785;
    else D.Trap('invalid continuation') end;
  B2622:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(75);
    PC := 2633;
    D.Enter(59,D.Frame^);
    Exit;
  B2633:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2641); goto B2641 end else begin D.Step(2637); goto B2637 end;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+70)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+49)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2659;
    D.Enter(73,D.Frame^);
    Exit;
  B2659:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2663); goto B2663 end;
  B2663:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(75);
    PC := 2670;
    D.Invoke(D.Target(8),5);
    Exit;
  B2670:
    D.ReturnFrame();
    Exit;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(Int64(v1)+60);
    v3 := D.Words[D.Global(14)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+66)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+35)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+37)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+67)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+36)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+38)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(Int64(v10)+50);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(Int64(v12)+60);
    D.ForwardWords(v11,v13,10);
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+43)] := 1;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+41)] := 0;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Global(16)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v16)+40)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+40)];
    D.Words[D.Check(Int64(v19)+42)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v21)+39)] := 3;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Token(0,62);
    D.Words[D.Check(Int64(v22)+46)] := v23;
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Token(0,63);
    D.Words[D.Check(Int64(v24)+45)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v26)+48)] := 2147483520;
    v27 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v27)+44)] := 1;
    v28 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v28)+47)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := D.Check(Int64(v29)+35);
    D.ForwardWords(v29,v30,35);
    v31 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v31)+74)] := 2147483520;
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Token(0,63);
    D.Words[D.Check(Int64(v32)+73)] := v33;
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v34)+70)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v36);
    PC := 2785;
    D.Enter(67,D.Frame^);
    Exit;
  B2785:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2788, B2801, B2809, B2812, B2814, B2815, B2822, B2825, B2828, B2831, B2843;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2788: goto B2788;
      2801: goto B2801;
      2809: goto B2809;
      2812: goto B2812;
      2814: goto B2814;
      2815: goto B2815;
      2822: goto B2822;
      2825: goto B2825;
      2828: goto B2828;
      2831: goto B2831;
      2843: goto B2843;
    else D.Trap('invalid continuation') end;
  B2788:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2812); goto B2812 end end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2812); goto B2812 end end else begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2812); goto B2812 end;
  B2812:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2815); goto B2815 end else begin D.Step(2814); goto B2814 end;
  B2814:
    D.ReturnFrame();
    Exit;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2822); goto B2822 end;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2825;
    D.Enter(4,D.Frame^);
    Exit;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2828;
    D.Enter(72,D.Frame^);
    Exit;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2831;
    D.Enter(69,D.Frame^);
    Exit;
  B2831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+70)] := 0;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(75);
    PC := 2843;
    D.Invoke(D.Target(8),5);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B2847, B2858, B2869, B2884, B2893;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2847: goto B2847;
      2858: goto B2858;
      2869: goto B2869;
      2884: goto B2884;
      2893: goto B2893;
    else D.Trap('invalid continuation') end;
  B2847:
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
    begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2884); goto B2884 end else begin D.Step(2869); goto B2869 end;
  B2869:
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
    PC := 2884;
    D.Invoke(D.Target(8),5);
    Exit;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2858); goto B2858 end else begin D.Step(2893); goto B2893 end;
  B2893:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B2894, B2913, B2917, B2918, B2933, B2939, B2946, B2951, B2952, B2994, B2998, B3014, B3019, B3054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      2894: goto B2894;
      2913: goto B2913;
      2917: goto B2917;
      2918: goto B2918;
      2933: goto B2933;
      2939: goto B2939;
      2946: goto B2946;
      2951: goto B2951;
      2952: goto B2952;
      2994: goto B2994;
      2998: goto B2998;
      3014: goto B3014;
      3019: goto B3019;
      3054: goto B3054;
    else D.Trap('invalid continuation') end;
  B2894:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) * (v11));
    D.ResultWord(v7);
    D.ResultWord(v12);
    PC := 2913;
    D.Enter(59,D.Frame^);
    Exit;
  B2913:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2918); goto B2918 end else begin D.Step(2917); goto B2917 end;
  B2917:
    D.ReturnFrame();
    Exit;
  B2918:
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
    PC := 2933;
    D.Invoke(D.Target(3),3);
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2939;
    D.Enter(55,D.Frame^);
    Exit;
  B2939:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2946;
    D.Enter(55,D.Frame^);
    Exit;
  B2946:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2952); goto B2952 end else begin D.Step(2951); goto B2951 end;
  B2951:
    D.ReturnFrame();
    Exit;
  B2952:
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
    if v26=0 then begin D.Step(2998); goto B2998 end else begin D.Step(2994); goto B2994 end;
  B2994:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(3014); goto B3014 end;
  B2998:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>31) then D.Trap('range');
    v2 := LongInt(Int64(31) - (v1));
    v3 := Ord(v2 >= 0);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    v5 := SarLongInt(v4,v2 and 31);
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(3014); goto B3014 end;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3019); goto B3019 end;
  B3019:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+13)] := v7;
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+13)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := v9 and not (v10);
    D.Words[D.Check(Int64(v7)+0)] := v11;
    v12 := D.Check(D.Frame^+11);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    Dec(D.Words[D.Check(v12)],v14);
    v15 := D.Check(D.Frame^+9);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    Dec(D.Words[D.Check(v15)],v17);
    v18 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := Ord(v19=0);
    if v20=0 then begin D.Step(3019); goto B3019 end else begin D.Step(3054); goto B3054 end;
  B3054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B3055, B3075, B3080, B3081, B3111, B3114, B3117, B3121, B3127, B3133, B3137, B3140, B3141, B3152, B3160, B3169, B3171, B3174, B3178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3055: goto B3055;
      3075: goto B3075;
      3080: goto B3080;
      3081: goto B3081;
      3111: goto B3111;
      3114: goto B3114;
      3117: goto B3117;
      3121: goto B3121;
      3127: goto B3127;
      3133: goto B3133;
      3137: goto B3137;
      3140: goto B3140;
      3141: goto B3141;
      3152: goto B3152;
      3160: goto B3160;
      3169: goto B3169;
      3171: goto B3171;
      3174: goto B3174;
      3178: goto B3178;
    else D.Trap('invalid continuation') end;
  B3055:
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
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+49)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(3081); goto B3081 end else begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3080;
    D.Enter(73,D.Frame^);
    Exit;
  B3080:
    D.ReturnFrame();
    Exit;
  B3081:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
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
    PC := 3111;
    D.Invoke(D.Target(3),6);
    Exit;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3171); goto B3171 end else begin D.Step(3114); goto B3114 end;
  B3114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3171); goto B3171 end else begin D.Step(3117); goto B3117 end;
  B3117:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 7;
    begin D.Step(3121); goto B3121 end;
  B3121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(3160); goto B3160 end else begin D.Step(3127); goto B3127 end;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3133;
    D.Enter(77,D.Frame^);
    Exit;
  B3133:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3141); goto B3141 end else begin D.Step(3137); goto B3137 end;
  B3137:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3140;
    D.Enter(76,D.Frame^);
    Exit;
  B3140:
    D.ReturnFrame();
    Exit;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3160); goto B3160 end else begin D.Step(3152); goto B3152 end;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(3160); goto B3160 end;
  B3160:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3121); goto B3121 end else begin D.Step(3169); goto B3169 end;
  B3169:
    begin D.Step(3174); goto B3174 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(3174); goto B3174 end;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 3178;
    D.Enter(76,D.Frame^);
    Exit;
  B3178:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B3184, B3195, B3208, B3218, B3229;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3184: goto B3184;
      3195: goto B3195;
      3208: goto B3208;
      3218: goto B3218;
      3229: goto B3229;
    else D.Trap('invalid continuation') end;
  B3184:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := Ord(v3 <= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3229); goto B3229 end end else begin D.Step(3195); goto B3195 end;
  B3195:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+37)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3229); goto B3229 end end else begin D.Step(3208); goto B3208 end;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+36)];
    v6 := Ord(v3 <= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3229); goto B3229 end end else begin D.Step(3218); goto B3218 end;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+38)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <= v6);
    D.ResultWord(v7);
    begin D.Step(3229); goto B3229 end;
  B3229:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B3230, B3236, B3239, B3241, B3242, B3247, B3267, B3268, B3274, B3281, B3283, B3296, B3299, B3307, B3316, B3330, B3340, B3348, B3366, B3384, B3388, B3396, B3405, B3419, B3429, B3437, B3455, B3473, B3477;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3230: goto B3230;
      3236: goto B3236;
      3239: goto B3239;
      3241: goto B3241;
      3242: goto B3242;
      3247: goto B3247;
      3267: goto B3267;
      3268: goto B3268;
      3274: goto B3274;
      3281: goto B3281;
      3283: goto B3283;
      3296: goto B3296;
      3299: goto B3299;
      3307: goto B3307;
      3316: goto B3316;
      3330: goto B3330;
      3340: goto B3340;
      3348: goto B3348;
      3366: goto B3366;
      3384: goto B3384;
      3388: goto B3388;
      3396: goto B3396;
      3405: goto B3405;
      3419: goto B3419;
      3429: goto B3429;
      3437: goto B3437;
      3455: goto B3455;
      3473: goto B3473;
      3477: goto B3477;
    else D.Trap('invalid continuation') end;
  B3230:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3239); goto B3239 end end else begin D.Step(3236); goto B3236 end;
  B3236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(3239); goto B3239 end;
  B3239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3242); goto B3242 end else begin D.Step(3241); goto B3241 end;
  B3241:
    D.ReturnFrame();
    Exit;
  B3242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3268); goto B3268 end else begin D.Step(3247); goto B3247 end;
  B3247:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+36)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3267;
    D.Enter(64,D.Frame^);
    Exit;
  B3267:
    D.ReturnFrame();
    Exit;
  B3268:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3281); goto B3281 end end else begin D.Step(3274); goto B3274 end;
  B3274:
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
    PC := 3281;
    D.Enter(78,D.Frame^);
    Exit;
  B3281:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3299); goto B3299 end else begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3296;
    D.Enter(79,D.Frame^);
    Exit;
  B3296:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3307); goto B3307 end;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3316;
    D.Enter(55,D.Frame^);
    Exit;
  B3316:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3330;
    D.Enter(79,D.Frame^);
    Exit;
  B3330:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(3340); goto B3340 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3348); goto B3348 end;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3366;
    D.Enter(55,D.Frame^);
    Exit;
  B3366:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 3384;
    D.Enter(79,D.Frame^);
    Exit;
  B3384:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3388); goto B3388 end;
  B3388:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3429); goto B3429 end else begin D.Step(3396); goto B3396 end;
  B3396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3405;
    D.Enter(55,D.Frame^);
    Exit;
  B3405:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3419;
    D.Enter(79,D.Frame^);
    Exit;
  B3419:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3429); goto B3429 end;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3437); goto B3437 end;
  B3437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3455;
    D.Enter(55,D.Frame^);
    Exit;
  B3455:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3473;
    D.Enter(79,D.Frame^);
    Exit;
  B3473:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3477); goto B3477 end;
  B3477:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B3478, B3484, B3487, B3489, B3490, B3495, B3501, B3502, B3508, B3515, B3517, B3530, B3533, B3541, B3550, B3564, B3574, B3582, B3600, B3618, B3622, B3630, B3639, B3653, B3663, B3671, B3689, B3707, B3711, B3728;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3478: goto B3478;
      3484: goto B3484;
      3487: goto B3487;
      3489: goto B3489;
      3490: goto B3490;
      3495: goto B3495;
      3501: goto B3501;
      3502: goto B3502;
      3508: goto B3508;
      3515: goto B3515;
      3517: goto B3517;
      3530: goto B3530;
      3533: goto B3533;
      3541: goto B3541;
      3550: goto B3550;
      3564: goto B3564;
      3574: goto B3574;
      3582: goto B3582;
      3600: goto B3600;
      3618: goto B3618;
      3622: goto B3622;
      3630: goto B3630;
      3639: goto B3639;
      3653: goto B3653;
      3663: goto B3663;
      3671: goto B3671;
      3689: goto B3689;
      3707: goto B3707;
      3711: goto B3711;
      3728: goto B3728;
    else D.Trap('invalid continuation') end;
  B3478:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3487); goto B3487 end end else begin D.Step(3484); goto B3484 end;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(3487); goto B3487 end;
  B3487:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3490); goto B3490 end else begin D.Step(3489); goto B3489 end;
  B3489:
    D.ReturnFrame();
    Exit;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3495); goto B3495 end;
  B3495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3501;
    D.Enter(65,D.Frame^);
    Exit;
  B3501:
    D.ReturnFrame();
    Exit;
  B3502:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3515); goto B3515 end end else begin D.Step(3508); goto B3508 end;
  B3508:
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
    PC := 3515;
    D.Enter(78,D.Frame^);
    Exit;
  B3515:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3533); goto B3533 end else begin D.Step(3517); goto B3517 end;
  B3517:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3530;
    D.Enter(80,D.Frame^);
    Exit;
  B3530:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3574); goto B3574 end else begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3550;
    D.Enter(55,D.Frame^);
    Exit;
  B3550:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3564;
    D.Enter(80,D.Frame^);
    Exit;
  B3564:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3622); goto B3622 end else begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3600;
    D.Enter(55,D.Frame^);
    Exit;
  B3600:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 3618;
    D.Enter(80,D.Frame^);
    Exit;
  B3618:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3622); goto B3622 end;
  B3622:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3630); goto B3630 end;
  B3630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3639;
    D.Enter(55,D.Frame^);
    Exit;
  B3639:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3653;
    D.Enter(80,D.Frame^);
    Exit;
  B3653:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3663); goto B3663 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3711); goto B3711 end else begin D.Step(3671); goto B3671 end;
  B3671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3689;
    D.Enter(55,D.Frame^);
    Exit;
  B3689:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3707;
    D.Enter(80,D.Frame^);
    Exit;
  B3707:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3711); goto B3711 end;
  B3711:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+36)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3728;
    D.Enter(64,D.Frame^);
    Exit;
  B3728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B3729, B3735, B3738, B3740, B3741, B3746, B3760, B3763, B3769, B3776, B3778, B3791, B3794, B3802, B3811, B3825, B3835, B3843, B3861, B3879, B3883, B3891, B3900, B3914, B3924, B3932, B3950, B3968, B3972;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3729: goto B3729;
      3735: goto B3735;
      3738: goto B3738;
      3740: goto B3740;
      3741: goto B3741;
      3746: goto B3746;
      3760: goto B3760;
      3763: goto B3763;
      3769: goto B3769;
      3776: goto B3776;
      3778: goto B3778;
      3791: goto B3791;
      3794: goto B3794;
      3802: goto B3802;
      3811: goto B3811;
      3825: goto B3825;
      3835: goto B3835;
      3843: goto B3843;
      3861: goto B3861;
      3879: goto B3879;
      3883: goto B3883;
      3891: goto B3891;
      3900: goto B3900;
      3914: goto B3914;
      3924: goto B3924;
      3932: goto B3932;
      3950: goto B3950;
      3968: goto B3968;
      3972: goto B3972;
    else D.Trap('invalid continuation') end;
  B3729:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3738); goto B3738 end end else begin D.Step(3735); goto B3735 end;
  B3735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(3738); goto B3738 end;
  B3738:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3741); goto B3741 end else begin D.Step(3740); goto B3740 end;
  B3740:
    D.ReturnFrame();
    Exit;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3763); goto B3763 end else begin D.Step(3746); goto B3746 end;
  B3746:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+72)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3760;
    D.Enter(80,D.Frame^);
    Exit;
  B3760:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3776); goto B3776 end end else begin D.Step(3769); goto B3769 end;
  B3769:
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
    PC := 3776;
    D.Enter(78,D.Frame^);
    Exit;
  B3776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3794); goto B3794 end else begin D.Step(3778); goto B3778 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3791;
    D.Enter(81,D.Frame^);
    Exit;
  B3791:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3835); goto B3835 end else begin D.Step(3802); goto B3802 end;
  B3802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3811;
    D.Enter(55,D.Frame^);
    Exit;
  B3811:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3825;
    D.Enter(81,D.Frame^);
    Exit;
  B3825:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3861;
    D.Enter(55,D.Frame^);
    Exit;
  B3861:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 3879;
    D.Enter(81,D.Frame^);
    Exit;
  B3879:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3883); goto B3883 end;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3924); goto B3924 end else begin D.Step(3891); goto B3891 end;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3900;
    D.Enter(55,D.Frame^);
    Exit;
  B3900:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3914;
    D.Enter(81,D.Frame^);
    Exit;
  B3914:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3924); goto B3924 end;
  B3924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3972); goto B3972 end else begin D.Step(3932); goto B3932 end;
  B3932:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 3950;
    D.Enter(55,D.Frame^);
    Exit;
  B3950:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3968;
    D.Enter(81,D.Frame^);
    Exit;
  B3968:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3972); goto B3972 end;
  B3972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B3973, B3979, B3984, B3987, B3989, B3990, B3996, B4003, B4005, B4018, B4021, B4029, B4038, B4052, B4062, B4070, B4088, B4106, B4110, B4118, B4127, B4141, B4151, B4159, B4177, B4195, B4199, B4219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3973: goto B3973;
      3979: goto B3979;
      3984: goto B3984;
      3987: goto B3987;
      3989: goto B3989;
      3990: goto B3990;
      3996: goto B3996;
      4003: goto B4003;
      4005: goto B4005;
      4018: goto B4018;
      4021: goto B4021;
      4029: goto B4029;
      4038: goto B4038;
      4052: goto B4052;
      4062: goto B4062;
      4070: goto B4070;
      4088: goto B4088;
      4106: goto B4106;
      4110: goto B4110;
      4118: goto B4118;
      4127: goto B4127;
      4141: goto B4141;
      4151: goto B4151;
      4159: goto B4159;
      4177: goto B4177;
      4195: goto B4195;
      4199: goto B4199;
      4219: goto B4219;
    else D.Trap('invalid continuation') end;
  B3973:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3987); goto B3987 end end else begin D.Step(3979); goto B3979 end;
  B3979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3987); goto B3987 end end else begin D.Step(3984); goto B3984 end;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(3987); goto B3987 end;
  B3987:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3990); goto B3990 end else begin D.Step(3989); goto B3989 end;
  B3989:
    D.ReturnFrame();
    Exit;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4003); goto B4003 end end else begin D.Step(3996); goto B3996 end;
  B3996:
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
    PC := 4003;
    D.Enter(78,D.Frame^);
    Exit;
  B4003:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4021); goto B4021 end else begin D.Step(4005); goto B4005 end;
  B4005:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4018;
    D.Enter(82,D.Frame^);
    Exit;
  B4018:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4062); goto B4062 end else begin D.Step(4029); goto B4029 end;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4038;
    D.Enter(55,D.Frame^);
    Exit;
  B4038:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4052;
    D.Enter(82,D.Frame^);
    Exit;
  B4052:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(4062); goto B4062 end;
  B4062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4110); goto B4110 end else begin D.Step(4070); goto B4070 end;
  B4070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4088;
    D.Enter(55,D.Frame^);
    Exit;
  B4088:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 4106;
    D.Enter(82,D.Frame^);
    Exit;
  B4106:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4110); goto B4110 end;
  B4110:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4151); goto B4151 end else begin D.Step(4118); goto B4118 end;
  B4118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4127;
    D.Enter(55,D.Frame^);
    Exit;
  B4127:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4141;
    D.Enter(82,D.Frame^);
    Exit;
  B4141:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(4151); goto B4151 end;
  B4151:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4199); goto B4199 end else begin D.Step(4159); goto B4159 end;
  B4159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4177;
    D.Enter(55,D.Frame^);
    Exit;
  B4177:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 4195;
    D.Enter(82,D.Frame^);
    Exit;
  B4195:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4199); goto B4199 end;
  B4199:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+36)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4219;
    D.Enter(64,D.Frame^);
    Exit;
  B4219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B4220, B4226, B4231, B4235, B4237, B4238, B4245, B4253, B4255, B4274, B4277, B4286, B4296, B4316, B4326, B4335, B4355, B4379, B4383, B4392, B4402, B4422, B4432, B4441, B4461, B4485, B4489, B4509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4220: goto B4220;
      4226: goto B4226;
      4231: goto B4231;
      4235: goto B4235;
      4237: goto B4237;
      4238: goto B4238;
      4245: goto B4245;
      4253: goto B4253;
      4255: goto B4255;
      4274: goto B4274;
      4277: goto B4277;
      4286: goto B4286;
      4296: goto B4296;
      4316: goto B4316;
      4326: goto B4326;
      4335: goto B4335;
      4355: goto B4355;
      4379: goto B4379;
      4383: goto B4383;
      4392: goto B4392;
      4402: goto B4402;
      4422: goto B4422;
      4432: goto B4432;
      4441: goto B4441;
      4461: goto B4461;
      4485: goto B4485;
      4489: goto B4489;
      4509: goto B4509;
    else D.Trap('invalid continuation') end;
  B4220:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4235); goto B4235 end end else begin D.Step(4226); goto B4226 end;
  B4226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4235); goto B4235 end end else begin D.Step(4231); goto B4231 end;
  B4231:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(4235); goto B4235 end;
  B4235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4238); goto B4238 end else begin D.Step(4237); goto B4237 end;
  B4237:
    D.ReturnFrame();
    Exit;
  B4238:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4253); goto B4253 end end else begin D.Step(4245); goto B4245 end;
  B4245:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4253;
    D.Enter(78,D.Frame^);
    Exit;
  B4253:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4277); goto B4277 end else begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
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
    PC := 4274;
    D.Enter(83,D.Frame^);
    Exit;
  B4274:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B4277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4326); goto B4326 end else begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4296;
    D.Enter(55,D.Frame^);
    Exit;
  B4296:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+72)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4316;
    D.Enter(83,D.Frame^);
    Exit;
  B4316:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(4326); goto B4326 end;
  B4326:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4383); goto B4383 end else begin D.Step(4335); goto B4335 end;
  B4335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4355;
    D.Enter(55,D.Frame^);
    Exit;
  B4355:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+72)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) - (v13));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v14);
    PC := 4379;
    D.Enter(83,D.Frame^);
    Exit;
  B4379:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4383); goto B4383 end;
  B4383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4432); goto B4432 end else begin D.Step(4392); goto B4392 end;
  B4392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4402;
    D.Enter(55,D.Frame^);
    Exit;
  B4402:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+72)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4422;
    D.Enter(83,D.Frame^);
    Exit;
  B4422:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(4432); goto B4432 end;
  B4432:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4489); goto B4489 end else begin D.Step(4441); goto B4441 end;
  B4441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4461;
    D.Enter(55,D.Frame^);
    Exit;
  B4461:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+72)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 4485;
    D.Enter(83,D.Frame^);
    Exit;
  B4485:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4489); goto B4489 end;
  B4489:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+36)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4509;
    D.Enter(64,D.Frame^);
    Exit;
  B4509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B4510, B4516, B4519, B4521, B4522, B4528, B4547, B4550, B4557, B4565, B4567, B4586, B4589, B4598, B4608, B4628, B4638, B4647, B4667, B4691, B4695, B4704, B4714, B4734, B4744, B4753, B4773, B4797, B4801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4510: goto B4510;
      4516: goto B4516;
      4519: goto B4519;
      4521: goto B4521;
      4522: goto B4522;
      4528: goto B4528;
      4547: goto B4547;
      4550: goto B4550;
      4557: goto B4557;
      4565: goto B4565;
      4567: goto B4567;
      4586: goto B4586;
      4589: goto B4589;
      4598: goto B4598;
      4608: goto B4608;
      4628: goto B4628;
      4638: goto B4638;
      4647: goto B4647;
      4667: goto B4667;
      4691: goto B4691;
      4695: goto B4695;
      4704: goto B4704;
      4714: goto B4714;
      4734: goto B4734;
      4744: goto B4744;
      4753: goto B4753;
      4773: goto B4773;
      4797: goto B4797;
      4801: goto B4801;
    else D.Trap('invalid continuation') end;
  B4510:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4519); goto B4519 end end else begin D.Step(4516); goto B4516 end;
  B4516:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(4519); goto B4519 end;
  B4519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4522); goto B4522 end else begin D.Step(4521); goto B4521 end;
  B4521:
    D.ReturnFrame();
    Exit;
  B4522:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4528); goto B4528 end;
  B4528:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+72)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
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
    PC := 4547;
    D.Enter(83,D.Frame^);
    Exit;
  B4547:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B4550:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4565); goto B4565 end end else begin D.Step(4557); goto B4557 end;
  B4557:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4565;
    D.Enter(78,D.Frame^);
    Exit;
  B4565:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4589); goto B4589 end else begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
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
    PC := 4586;
    D.Enter(84,D.Frame^);
    Exit;
  B4586:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B4589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4638); goto B4638 end else begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4608;
    D.Enter(55,D.Frame^);
    Exit;
  B4608:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+71)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4628;
    D.Enter(84,D.Frame^);
    Exit;
  B4628:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    begin D.Step(4638); goto B4638 end;
  B4638:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4695); goto B4695 end else begin D.Step(4647); goto B4647 end;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+36)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+38)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4667;
    D.Enter(55,D.Frame^);
    Exit;
  B4667:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+71)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) - (v13));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v14);
    PC := 4691;
    D.Enter(84,D.Frame^);
    Exit;
  B4691:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4695); goto B4695 end;
  B4695:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4744); goto B4744 end else begin D.Step(4704); goto B4704 end;
  B4704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4714;
    D.Enter(55,D.Frame^);
    Exit;
  B4714:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+71)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4734;
    D.Enter(84,D.Frame^);
    Exit;
  B4734:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(4744); goto B4744 end;
  B4744:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(4801); goto B4801 end else begin D.Step(4753); goto B4753 end;
  B4753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 4773;
    D.Enter(55,D.Frame^);
    Exit;
  B4773:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+71)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 4797;
    D.Enter(84,D.Frame^);
    Exit;
  B4797:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4801); goto B4801 end;
  B4801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B4802, B4814, B4820, B4822, B4824, B4825, B4834, B4835, B4873;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4802: goto B4802;
      4814: goto B4814;
      4820: goto B4820;
      4822: goto B4822;
      4824: goto B4824;
      4825: goto B4825;
      4834: goto B4834;
      4835: goto B4835;
      4873: goto B4873;
    else D.Trap('invalid continuation') end;
  B4802:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4820); goto B4820 end end else begin D.Step(4814); goto B4814 end;
  B4814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4820); goto B4820 end;
  B4820:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4825); goto B4825 end else begin D.Step(4822); goto B4822 end;
  B4822:
    PC := 4824;
    D.Enter(58,D.Frame^);
    Exit;
  B4824:
    D.ReturnFrame();
    Exit;
  B4825:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4834); goto B4834 end;
  B4834:
    D.ReturnFrame();
    Exit;
  B4835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+44)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+35);
    D.ForwardWords(v2,v4,35);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+71)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+35)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+36)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+37)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+38)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 4873;
    D.Enter(79,D.Frame^);
    Exit;
  B4873:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B4876, B4888, B4894, B4896, B4898, B4899, B4904, B4909, B4917, B4918, B4956;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4876: goto B4876;
      4888: goto B4888;
      4894: goto B4894;
      4896: goto B4896;
      4898: goto B4898;
      4899: goto B4899;
      4904: goto B4904;
      4909: goto B4909;
      4917: goto B4917;
      4918: goto B4918;
      4956: goto B4956;
    else D.Trap('invalid continuation') end;
  B4876:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4894); goto B4894 end end else begin D.Step(4888); goto B4888 end;
  B4888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4894); goto B4894 end;
  B4894:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4899); goto B4899 end else begin D.Step(4896); goto B4896 end;
  B4896:
    PC := 4898;
    D.Enter(58,D.Frame^);
    Exit;
  B4898:
    D.ReturnFrame();
    Exit;
  B4899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4909); goto B4909 end else begin D.Step(4904); goto B4904 end;
  B4904:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(4909); goto B4909 end;
  B4909:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4917); goto B4917 end;
  B4917:
    D.ReturnFrame();
    Exit;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+44)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+35);
    D.ForwardWords(v2,v4,35);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+71)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+35)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+36)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+37)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+38)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 4956;
    D.Enter(81,D.Frame^);
    Exit;
  B4956:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B4959, B4973, B4979, B4981, B4983, B4984, B4989, B4994, B5004, B5012, B5013, B5065, B5066, B5090, B5104, B5106, B5118, B5122, B5127, B5142, B5146, B5159, B5163, B5168, B5172, B5188, B5190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      4959: goto B4959;
      4973: goto B4973;
      4979: goto B4979;
      4981: goto B4981;
      4983: goto B4983;
      4984: goto B4984;
      4989: goto B4989;
      4994: goto B4994;
      5004: goto B5004;
      5012: goto B5012;
      5013: goto B5013;
      5065: goto B5065;
      5066: goto B5066;
      5090: goto B5090;
      5104: goto B5104;
      5106: goto B5106;
      5118: goto B5118;
      5122: goto B5122;
      5127: goto B5127;
      5142: goto B5142;
      5146: goto B5146;
      5159: goto B5159;
      5163: goto B5163;
      5168: goto B5168;
      5172: goto B5172;
      5188: goto B5188;
      5190: goto B5190;
    else D.Trap('invalid continuation') end;
  B4959:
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
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4979); goto B4979 end end else begin D.Step(4973); goto B4973 end;
  B4973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(4979); goto B4979 end;
  B4979:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4984); goto B4984 end else begin D.Step(4981); goto B4981 end;
  B4981:
    PC := 4983;
    D.Enter(58,D.Frame^);
    Exit;
  B4983:
    D.ReturnFrame();
    Exit;
  B4984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4994); goto B4994 end else begin D.Step(4989); goto B4989 end;
  B4989:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(4994); goto B4994 end;
  B4994:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5013); goto B5013 end else begin D.Step(5004); goto B5004 end;
  B5004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+36)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5013); goto B5013 end else begin D.Step(5012); goto B5012 end;
  B5012:
    D.ReturnFrame();
    Exit;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+35)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+37)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+38)];
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+13)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+35)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+36)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+1)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+44)];
    if v24=0 then begin D.Step(5066); goto B5066 end else begin D.Step(5065); goto B5065 end;
  B5065:
    D.ReturnFrame();
    Exit;
  B5066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+37)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+38)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 5090;
    D.Enter(79,D.Frame^);
    Exit;
  B5090:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+44)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5104;
    D.Enter(78,D.Frame^);
    Exit;
  B5104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5122); goto B5122 end else begin D.Step(5106); goto B5106 end;
  B5106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5118;
    D.Enter(81,D.Frame^);
    Exit;
  B5118:
    D.Release(1);
    begin D.Step(5190); goto B5190 end;
  B5122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5146); goto B5146 end else begin D.Step(5127); goto B5127 end;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := Abs(v9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 5142;
    D.Enter(81,D.Frame^);
    Exit;
  B5142:
    D.Release(1);
    begin D.Step(5163); goto B5163 end;
  B5146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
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
    PC := 5159;
    D.Enter(81,D.Frame^);
    Exit;
  B5159:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(5163); goto B5163 end;
  B5163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5172); goto B5172 end else begin D.Step(5168); goto B5168 end;
  B5168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(5172); goto B5172 end;
  B5172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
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
    PC := 5188;
    D.Enter(81,D.Frame^);
    Exit;
  B5188:
    D.Release(1);
    begin D.Step(5190); goto B5190 end;
  B5190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+44)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B5196, B5210, B5216, B5218, B5220, B5221, B5226, B5231, B5238, B5243, B5250, B5252, B5257, B5259, B5267, B5275, B5276, B5301, B5327, B5352, B5355, B5362, B5368, B5373, B5377, B5378, B5461, B5484, B5488, B5514, B5517, B5537, B5561, B5587, B5617, B5619;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      5196: goto B5196;
      5210: goto B5210;
      5216: goto B5216;
      5218: goto B5218;
      5220: goto B5220;
      5221: goto B5221;
      5226: goto B5226;
      5231: goto B5231;
      5238: goto B5238;
      5243: goto B5243;
      5250: goto B5250;
      5252: goto B5252;
      5257: goto B5257;
      5259: goto B5259;
      5267: goto B5267;
      5275: goto B5275;
      5276: goto B5276;
      5301: goto B5301;
      5327: goto B5327;
      5352: goto B5352;
      5355: goto B5355;
      5362: goto B5362;
      5368: goto B5368;
      5373: goto B5373;
      5377: goto B5377;
      5378: goto B5378;
      5461: goto B5461;
      5484: goto B5484;
      5488: goto B5488;
      5514: goto B5514;
      5517: goto B5517;
      5537: goto B5537;
      5561: goto B5561;
      5587: goto B5587;
      5617: goto B5617;
      5619: goto B5619;
    else D.Trap('invalid continuation') end;
  B5196:
    D.Reserve(13);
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
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5216); goto B5216 end end else begin D.Step(5210); goto B5210 end;
  B5210:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5216); goto B5216 end;
  B5216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5221); goto B5221 end else begin D.Step(5218); goto B5218 end;
  B5218:
    PC := 5220;
    D.Enter(58,D.Frame^);
    Exit;
  B5220:
    D.ReturnFrame();
    Exit;
  B5221:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5231); goto B5231 end else begin D.Step(5226); goto B5226 end;
  B5226:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(5231); goto B5231 end;
  B5231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(5243); goto B5243 end else begin D.Step(5238); goto B5238 end;
  B5238:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 165;
    begin D.Step(5243); goto B5243 end;
  B5243:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5252); goto B5252 end else begin D.Step(5250); goto B5250 end;
  B5250:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5252); goto B5252 end;
  B5252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5259); goto B5259 end else begin D.Step(5257); goto B5257 end;
  B5257:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5259); goto B5259 end;
  B5259:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5276); goto B5276 end else begin D.Step(5267); goto B5267 end;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+38)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5276); goto B5276 end else begin D.Step(5275); goto B5275 end;
  B5275:
    D.ReturnFrame();
    Exit;
  B5276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+38)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+44)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(5362); goto B5362 end else begin D.Step(5301); goto B5301 end;
  B5301:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+44)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+35)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+36)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := -(v12);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 5327;
    D.Enter(81,D.Frame^);
    Exit;
  B5327:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := -(v10);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5352;
    D.Enter(55,D.Frame^);
    Exit;
  B5352:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5355;
    D.Enter(81,D.Frame^);
    Exit;
  B5355:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+44)] := 0;
    begin D.Step(5362); goto B5362 end;
  B5362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5368); goto B5368 end;
  B5368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5373;
    D.Enter(75,D.Frame^);
    Exit;
  B5373:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5377); goto B5377 end;
  B5377:
    D.ReturnFrame();
    Exit;
  B5378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+50);
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+37)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+38)];
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Check(D.Frame^+16)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := LongInt(Int64(v16) - (v18));
    D.Words[D.Check(D.Frame^+13)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+37)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v22)+66)] := v23;
    v24 := D.Words[D.Check(D.Frame^+7)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Check(Int64(v24)+56);
    v26 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v25)],v26);
    v27 := D.Words[D.Check(D.Frame^+7)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+38)] := v28;
    v29 := D.Words[D.Check(D.Frame^+7)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v29)+67)] := v30;
    v31 := D.Words[D.Check(D.Frame^+7)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Check(Int64(v31)+57);
    v33 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v32)],v33);
    v34 := D.Words[D.Check(D.Frame^+7)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(D.Frame^+7)];
    if v35=$7FFFFF80 then D.Trap('NIL');
    v36 := D.Check(Int64(v35)+35);
    D.ForwardWords(v34,v36,35);
    v37 := D.Words[D.Check(D.Frame^+7)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := D.Words[D.Check(Int64(v37)+44)];
    v39 := Ord(v38=0);
    if v39=0 then begin D.Step(5619); goto B5619 end else begin D.Step(5461); goto B5461 end;
  B5461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5484;
    D.Enter(56,D.Frame^);
    Exit;
  B5484:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 5488;
    D.Enter(79,D.Frame^);
    Exit;
  B5488:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+36)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 5514;
    D.Enter(55,D.Frame^);
    Exit;
  B5514:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5517;
    D.Enter(79,D.Frame^);
    Exit;
  B5517:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5537;
    D.Enter(79,D.Frame^);
    Exit;
  B5537:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5561;
    D.Enter(79,D.Frame^);
    Exit;
  B5561:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) - (v14));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v15);
    PC := 5587;
    D.Enter(79,D.Frame^);
    Exit;
  B5587:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+36)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := LongInt(Int64(v17) - (v18));
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v19);
    PC := 5617;
    D.Enter(79,D.Frame^);
    Exit;
  B5617:
    D.Release(1);
    begin D.Step(5619); goto B5619 end;
  B5619:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B5620, B5634, B5640, B5642, B5644, B5645, B5671, B5679, B5680, B5708, B5719, B5731, B5738, B5762, B5764;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5620: goto B5620;
      5634: goto B5634;
      5640: goto B5640;
      5642: goto B5642;
      5644: goto B5644;
      5645: goto B5645;
      5671: goto B5671;
      5679: goto B5679;
      5680: goto B5680;
      5708: goto B5708;
      5719: goto B5719;
      5731: goto B5731;
      5738: goto B5738;
      5762: goto B5762;
      5764: goto B5764;
    else D.Trap('invalid continuation') end;
  B5620:
    D.Reserve(4);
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
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5640); goto B5640 end end else begin D.Step(5634); goto B5634 end;
  B5634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5640); goto B5640 end;
  B5640:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5645); goto B5645 end else begin D.Step(5642); goto B5642 end;
  B5642:
    PC := 5644;
    D.Enter(58,D.Frame^);
    Exit;
  B5644:
    D.ReturnFrame();
    Exit;
  B5645:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v1 and (v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v5 and not (v6);
    v8 := D.Words[D.Global(16)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := v7 and (v9);
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+40)];
    v14 := Ord(v11 = v13);
    if v14=0 then begin D.Step(5680); goto B5680 end else begin D.Step(5671); goto B5671 end;
  B5671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+41)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(5680); goto B5680 end else begin D.Step(5679); goto B5679 end;
  B5679:
    D.ReturnFrame();
    Exit;
  B5680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(16)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+40)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v7 and not (v8);
    v10 := D.Words[D.Global(16)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := v9 and (v11);
    D.Words[D.Check(Int64(v6)+41)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+43)];
    if v14=0 then begin D.Step(5719); goto B5719 end else begin D.Step(5708); goto B5708 end;
  B5708:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+38)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5719;
    D.Enter(73,D.Frame^);
    Exit;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+35);
    D.ForwardWords(v1,v3,35);
    v4 := D.Words[D.Global(2)];
    if v4=0 then begin D.Step(5764); goto B5764 end else begin D.Step(5731); goto B5731 end;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5764); goto B5764 end else begin D.Step(5738); goto B5738 end;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+37)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+38)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 5762;
    D.Enter(79,D.Frame^);
    Exit;
  B5762:
    D.Release(1);
    begin D.Step(5764); goto B5764 end;
  B5764:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B5765, B5778, B5784, B5786, B5788, B5789, B5799, B5800, B5803, B5814, B5818, B5819, B5828, B5831;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5765: goto B5765;
      5778: goto B5778;
      5784: goto B5784;
      5786: goto B5786;
      5788: goto B5788;
      5789: goto B5789;
      5799: goto B5799;
      5800: goto B5800;
      5803: goto B5803;
      5814: goto B5814;
      5818: goto B5818;
      5819: goto B5819;
      5828: goto B5828;
      5831: goto B5831;
    else D.Trap('invalid continuation') end;
  B5765:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5784); goto B5784 end end else begin D.Step(5778); goto B5778 end;
  B5778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5784); goto B5784 end;
  B5784:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5789); goto B5789 end else begin D.Step(5786); goto B5786 end;
  B5786:
    PC := 5788;
    D.Enter(58,D.Frame^);
    Exit;
  B5788:
    D.ReturnFrame();
    Exit;
  B5789:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5800); goto B5800 end else begin D.Step(5799); goto B5799 end;
  B5799:
    D.ReturnFrame();
    Exit;
  B5800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5828); goto B5828 end else begin D.Step(5803); goto B5803 end;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+37)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+38)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5814;
    D.Enter(73,D.Frame^);
    Exit;
  B5814:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5819); goto B5819 end else begin D.Step(5818); goto B5818 end;
  B5818:
    D.ReturnFrame();
    Exit;
  B5819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Token(0,62);
    D.Words[D.Check(Int64(v1)+46)] := v2;
    begin D.Step(5831); goto B5831 end;
  B5828:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5831;
    D.Enter(72,D.Frame^);
    Exit;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+43)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+35);
    D.ForwardWords(v3,v5,35);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B5846, B5859, B5865, B5867, B5869, B5870;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5846: goto B5846;
      5859: goto B5859;
      5865: goto B5865;
      5867: goto B5867;
      5869: goto B5869;
      5870: goto B5870;
    else D.Trap('invalid continuation') end;
  B5846:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5865); goto B5865 end end else begin D.Step(5859); goto B5859 end;
  B5859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5865); goto B5865 end;
  B5865:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5870); goto B5870 end else begin D.Step(5867); goto B5867 end;
  B5867:
    PC := 5869;
    D.Enter(58,D.Frame^);
    Exit;
  B5869:
    D.ReturnFrame();
    Exit;
  B5870:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+46)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B5882, B5895, B5901, B5903, B5905, B5906;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5882: goto B5882;
      5895: goto B5895;
      5901: goto B5901;
      5903: goto B5903;
      5905: goto B5905;
      5906: goto B5906;
    else D.Trap('invalid continuation') end;
  B5882:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5901); goto B5901 end end else begin D.Step(5895); goto B5895 end;
  B5895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5901); goto B5901 end;
  B5901:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5906); goto B5906 end else begin D.Step(5903); goto B5903 end;
  B5903:
    PC := 5905;
    D.Enter(58,D.Frame^);
    Exit;
  B5905:
    D.ReturnFrame();
    Exit;
  B5906:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+45)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+45)];
    D.Words[D.Check(Int64(v5)+73)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B5926, B5939, B5945, B5947, B5949, B5950;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5926: goto B5926;
      5939: goto B5939;
      5945: goto B5945;
      5947: goto B5947;
      5949: goto B5949;
      5950: goto B5950;
    else D.Trap('invalid continuation') end;
  B5926:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5945); goto B5945 end end else begin D.Step(5939); goto B5939 end;
  B5939:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5945); goto B5945 end;
  B5945:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5950); goto B5950 end else begin D.Step(5947); goto B5947 end;
  B5947:
    PC := 5949;
    D.Enter(58,D.Frame^);
    Exit;
  B5949:
    D.ReturnFrame();
    Exit;
  B5950:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+48)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+13)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B5962, B5975, B5981, B5983, B5985, B5986, B5991, B5996;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5962: goto B5962;
      5975: goto B5975;
      5981: goto B5981;
      5983: goto B5983;
      5985: goto B5985;
      5986: goto B5986;
      5991: goto B5991;
      5996: goto B5996;
    else D.Trap('invalid continuation') end;
  B5962:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5981); goto B5981 end end else begin D.Step(5975); goto B5975 end;
  B5975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5981); goto B5981 end;
  B5981:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5986); goto B5986 end else begin D.Step(5983); goto B5983 end;
  B5983:
    PC := 5985;
    D.Enter(58,D.Frame^);
    Exit;
  B5985:
    D.ReturnFrame();
    Exit;
  B5986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5996); goto B5996 end else begin D.Step(5991); goto B5991 end;
  B5991:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(5996); goto B5996 end;
  B5996:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+12)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B6008, B6020, B6026, B6028, B6030, B6031, B6036, B6041, B6046, B6052, B6057, B6063, B6092, B6100, B6103, B6111, B6119, B6122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6008: goto B6008;
      6020: goto B6020;
      6026: goto B6026;
      6028: goto B6028;
      6030: goto B6030;
      6031: goto B6031;
      6036: goto B6036;
      6041: goto B6041;
      6046: goto B6046;
      6052: goto B6052;
      6057: goto B6057;
      6063: goto B6063;
      6092: goto B6092;
      6100: goto B6100;
      6103: goto B6103;
      6111: goto B6111;
      6119: goto B6119;
      6122: goto B6122;
    else D.Trap('invalid continuation') end;
  B6008:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6026); goto B6026 end end else begin D.Step(6020); goto B6020 end;
  B6020:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6026); goto B6026 end;
  B6026:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6031); goto B6031 end else begin D.Step(6028); goto B6028 end;
  B6028:
    PC := 6030;
    D.Enter(58,D.Frame^);
    Exit;
  B6030:
    D.ReturnFrame();
    Exit;
  B6031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6041); goto B6041 end else begin D.Step(6036); goto B6036 end;
  B6036:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6041); goto B6041 end;
  B6041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6052); goto B6052 end else begin D.Step(6046); goto B6046 end;
  B6046:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6052); goto B6052 end;
  B6052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6063); goto B6063 end else begin D.Step(6057); goto B6057 end;
  B6057:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6063); goto B6063 end;
  B6063:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+54);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+64);
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+54);
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord(v10 > v12);
    if v13=0 then begin D.Step(6100); goto B6100 end else begin D.Step(6092); goto B6092 end;
  B6092:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    begin D.Step(6103); goto B6103 end;
  B6100:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(6103); goto B6103 end;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(6119); goto B6119 end else begin D.Step(6111); goto B6111 end;
  B6111:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    begin D.Step(6122); goto B6122 end;
  B6119:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(6122); goto B6122 end;
  B6122:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+58)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+59)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+35);
    D.ForwardWords(v5,v7,35);
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B6144, B6156, B6162, B6164, B6166, B6167, B6172, B6177, B6184, B6185, B6192, B6216, B6218, B6221, B6224;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6144: goto B6144;
      6156: goto B6156;
      6162: goto B6162;
      6164: goto B6164;
      6166: goto B6166;
      6167: goto B6167;
      6172: goto B6172;
      6177: goto B6177;
      6184: goto B6184;
      6185: goto B6185;
      6192: goto B6192;
      6216: goto B6216;
      6218: goto B6218;
      6221: goto B6221;
      6224: goto B6224;
    else D.Trap('invalid continuation') end;
  B6144:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6162); goto B6162 end end else begin D.Step(6156); goto B6156 end;
  B6156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6162); goto B6162 end;
  B6162:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6167); goto B6167 end else begin D.Step(6164); goto B6164 end;
  B6164:
    PC := 6166;
    D.Enter(58,D.Frame^);
    Exit;
  B6166:
    D.ReturnFrame();
    Exit;
  B6167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6177); goto B6177 end else begin D.Step(6172); goto B6172 end;
  B6172:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6177); goto B6177 end;
  B6177:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6185); goto B6185 end else begin D.Step(6184); goto B6184 end;
  B6184:
    D.ReturnFrame();
    Exit;
  B6185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6218); goto B6218 end else begin D.Step(6192); goto B6192 end;
  B6192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+37)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+38)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 6216;
    D.Enter(82,D.Frame^);
    Exit;
  B6216:
    D.Release(1);
    begin D.Step(6218); goto B6218 end;
  B6218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6221;
    D.Enter(69,D.Frame^);
    Exit;
  B6221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6224;
    D.Enter(67,D.Frame^);
    Exit;
  B6224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B6225, B6237, B6243, B6245, B6247, B6248, B6253, B6258, B6265, B6266, B6273, B6302, B6304, B6307, B6310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6225: goto B6225;
      6237: goto B6237;
      6243: goto B6243;
      6245: goto B6245;
      6247: goto B6247;
      6248: goto B6248;
      6253: goto B6253;
      6258: goto B6258;
      6265: goto B6265;
      6266: goto B6266;
      6273: goto B6273;
      6302: goto B6302;
      6304: goto B6304;
      6307: goto B6307;
      6310: goto B6310;
    else D.Trap('invalid continuation') end;
  B6225:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6243); goto B6243 end end else begin D.Step(6237); goto B6237 end;
  B6237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6243); goto B6243 end;
  B6243:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6248); goto B6248 end else begin D.Step(6245); goto B6245 end;
  B6245:
    PC := 6247;
    D.Enter(58,D.Frame^);
    Exit;
  B6247:
    D.ReturnFrame();
    Exit;
  B6248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6258); goto B6258 end else begin D.Step(6253); goto B6253 end;
  B6253:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6258); goto B6258 end;
  B6258:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6266); goto B6266 end else begin D.Step(6265); goto B6265 end;
  B6265:
    D.ReturnFrame();
    Exit;
  B6266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6304); goto B6304 end else begin D.Step(6273); goto B6273 end;
  B6273:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+35)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+37)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+38)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 6302;
    D.Enter(84,D.Frame^);
    Exit;
  B6302:
    D.Release(2);
    begin D.Step(6304); goto B6304 end;
  B6304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6307;
    D.Enter(69,D.Frame^);
    Exit;
  B6307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6310;
    D.Enter(68,D.Frame^);
    Exit;
  B6310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B6311, B6330, B6332, B6337, B6343, B6345, B6347, B6352, B6358, B6360, B6362, B6367, B6369, B6374, B6379, B6384, B6386, B6393;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6311: goto B6311;
      6330: goto B6330;
      6332: goto B6332;
      6337: goto B6337;
      6343: goto B6343;
      6345: goto B6345;
      6347: goto B6347;
      6352: goto B6352;
      6358: goto B6358;
      6360: goto B6360;
      6362: goto B6362;
      6367: goto B6367;
      6369: goto B6369;
      6374: goto B6374;
      6379: goto B6379;
      6384: goto B6384;
      6386: goto B6386;
      6393: goto B6393;
    else D.Trap('invalid continuation') end;
  B6311:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(6332); goto B6332 end else begin D.Step(6330); goto B6330 end;
  B6330:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6343); goto B6343 end end else begin D.Step(6337); goto B6337 end;
  B6337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6343); goto B6343 end;
  B6343:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6347); goto B6347 end else begin D.Step(6345); goto B6345 end;
  B6345:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6347:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6358); goto B6358 end end else begin D.Step(6352); goto B6352 end;
  B6352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6358); goto B6358 end;
  B6358:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6362); goto B6362 end else begin D.Step(6360); goto B6360 end;
  B6360:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6369); goto B6369 end else begin D.Step(6367); goto B6367 end;
  B6367:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(6374); goto B6374 end;
  B6374:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(6393); goto B6393 end else begin D.Step(6379); goto B6379 end;
  B6379:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6386); goto B6386 end else begin D.Step(6384); goto B6384 end;
  B6384:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6386:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(6374); goto B6374 end;
  B6393:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B6395, B6412, B6418, B6420, B6422, B6423, B6428, B6434, B6436, B6438, B6439, B6444, B6447, B6449, B6454, B6461, B6467, B6469, B6470, B6477, B6480, B6482, B6514, B6518, B6539, B6541, B6544, B6548;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      6395: goto B6395;
      6412: goto B6412;
      6418: goto B6418;
      6420: goto B6420;
      6422: goto B6422;
      6423: goto B6423;
      6428: goto B6428;
      6434: goto B6434;
      6436: goto B6436;
      6438: goto B6438;
      6439: goto B6439;
      6444: goto B6444;
      6447: goto B6447;
      6449: goto B6449;
      6454: goto B6454;
      6461: goto B6461;
      6467: goto B6467;
      6469: goto B6469;
      6470: goto B6470;
      6477: goto B6477;
      6480: goto B6480;
      6482: goto B6482;
      6514: goto B6514;
      6518: goto B6518;
      6539: goto B6539;
      6541: goto B6541;
      6544: goto B6544;
      6548: goto B6548;
    else D.Trap('invalid continuation') end;
  B6395:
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
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(6418); goto B6418 end end else begin D.Step(6412); goto B6412 end;
  B6412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6418); goto B6418 end;
  B6418:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6423); goto B6423 end else begin D.Step(6420); goto B6420 end;
  B6420:
    PC := 6422;
    D.Enter(58,D.Frame^);
    Exit;
  B6422:
    D.ReturnFrame();
    Exit;
  B6423:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6434); goto B6434 end end else begin D.Step(6428); goto B6428 end;
  B6428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6439); goto B6439 end else begin D.Step(6436); goto B6436 end;
  B6436:
    PC := 6438;
    D.Enter(58,D.Frame^);
    Exit;
  B6438:
    D.ReturnFrame();
    Exit;
  B6439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6447); goto B6447 end end else begin D.Step(6444); goto B6444 end;
  B6444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(6447); goto B6447 end;
  B6447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6454); goto B6454 end else begin D.Step(6449); goto B6449 end;
  B6449:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6454); goto B6454 end;
  B6454:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6467); goto B6467 end end else begin D.Step(6461); goto B6461 end;
  B6461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+71)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(6467); goto B6467 end;
  B6467:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6470); goto B6470 end else begin D.Step(6469); goto B6469 end;
  B6469:
    D.ReturnFrame();
    Exit;
  B6470:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6541); goto B6541 end else begin D.Step(6477); goto B6477 end;
  B6477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6480;
    D.Enter(9,D.Frame^);
    Exit;
  B6480:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6518); goto B6518 end else begin D.Step(6482); goto B6482 end;
  B6482:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+72)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+35)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+36)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+37)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+38)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 6514;
    D.Enter(84,D.Frame^);
    Exit;
  B6514:
    D.Release(2);
    begin D.Step(6541); goto B6541 end;
  B6518:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+35)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+36)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+37)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+38)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 6539;
    D.Enter(79,D.Frame^);
    Exit;
  B6539:
    D.Release(1);
    begin D.Step(6541); goto B6541 end;
  B6541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6544;
    D.Enter(69,D.Frame^);
    Exit;
  B6544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6548;
    D.Enter(71,D.Frame^);
    Exit;
  B6548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B6549, B6562, B6564, B6565, B6570, B6572, B6573, B6582, B6588, B6590, B6592, B6593, B6598, B6604, B6606, B6608, B6609, B6614, B6619, B6626, B6632, B6634, B6635, B6642, B6645, B6647, B6676, B6680, B6704, B6706, B6709, B6713;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6549: goto B6549;
      6562: goto B6562;
      6564: goto B6564;
      6565: goto B6565;
      6570: goto B6570;
      6572: goto B6572;
      6573: goto B6573;
      6582: goto B6582;
      6588: goto B6588;
      6590: goto B6590;
      6592: goto B6592;
      6593: goto B6593;
      6598: goto B6598;
      6604: goto B6604;
      6606: goto B6606;
      6608: goto B6608;
      6609: goto B6609;
      6614: goto B6614;
      6619: goto B6619;
      6626: goto B6626;
      6632: goto B6632;
      6634: goto B6634;
      6635: goto B6635;
      6642: goto B6642;
      6645: goto B6645;
      6647: goto B6647;
      6676: goto B6676;
      6680: goto B6680;
      6704: goto B6704;
      6706: goto B6706;
      6709: goto B6709;
      6713: goto B6713;
    else D.Trap('invalid continuation') end;
  B6549:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6562); goto B6562 end;
  B6562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6564;
    D.Enter(10,D.Frame^);
    Exit;
  B6564:
    D.ReturnFrame();
    Exit;
  B6565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6573); goto B6573 end else begin D.Step(6570); goto B6570 end;
  B6570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6572;
    D.Enter(11,D.Frame^);
    Exit;
  B6572:
    D.ReturnFrame();
    Exit;
  B6573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6588); goto B6588 end end else begin D.Step(6582); goto B6582 end;
  B6582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6588); goto B6588 end;
  B6588:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6593); goto B6593 end else begin D.Step(6590); goto B6590 end;
  B6590:
    PC := 6592;
    D.Enter(58,D.Frame^);
    Exit;
  B6592:
    D.ReturnFrame();
    Exit;
  B6593:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6604); goto B6604 end end else begin D.Step(6598); goto B6598 end;
  B6598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6604); goto B6604 end;
  B6604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6609); goto B6609 end else begin D.Step(6606); goto B6606 end;
  B6606:
    PC := 6608;
    D.Enter(58,D.Frame^);
    Exit;
  B6608:
    D.ReturnFrame();
    Exit;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6619); goto B6619 end else begin D.Step(6614); goto B6614 end;
  B6614:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    begin D.Step(6619); goto B6619 end;
  B6619:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6632); goto B6632 end end else begin D.Step(6626); goto B6626 end;
  B6626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(6632); goto B6632 end;
  B6632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6635); goto B6635 end else begin D.Step(6634); goto B6634 end;
  B6634:
    D.ReturnFrame();
    Exit;
  B6635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6706); goto B6706 end else begin D.Step(6642); goto B6642 end;
  B6642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6645;
    D.Enter(9,D.Frame^);
    Exit;
  B6645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6680); goto B6680 end else begin D.Step(6647); goto B6647 end;
  B6647:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+71)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+35)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+37)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+38)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 6676;
    D.Enter(84,D.Frame^);
    Exit;
  B6676:
    D.Release(2);
    begin D.Step(6706); goto B6706 end;
  B6680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+37)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+38)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 6704;
    D.Enter(79,D.Frame^);
    Exit;
  B6704:
    D.Release(1);
    begin D.Step(6706); goto B6706 end;
  B6706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6709;
    D.Enter(69,D.Frame^);
    Exit;
  B6709:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6713;
    D.Enter(70,D.Frame^);
    Exit;
  B6713:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B6714, B6724, B6730, B6732, B6734, B6735, B6743, B6748, B6751, B6753, B6754, B6776;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6714: goto B6714;
      6724: goto B6724;
      6730: goto B6730;
      6732: goto B6732;
      6734: goto B6734;
      6735: goto B6735;
      6743: goto B6743;
      6748: goto B6748;
      6751: goto B6751;
      6753: goto B6753;
      6754: goto B6754;
      6776: goto B6776;
    else D.Trap('invalid continuation') end;
  B6714:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6730); goto B6730 end end else begin D.Step(6724); goto B6724 end;
  B6724:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6730); goto B6730 end;
  B6730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6735); goto B6735 end else begin D.Step(6732); goto B6732 end;
  B6732:
    PC := 6734;
    D.Enter(58,D.Frame^);
    Exit;
  B6734:
    D.ReturnFrame();
    Exit;
  B6735:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6751); goto B6751 end end else begin D.Step(6743); goto B6743 end;
  B6743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6751); goto B6751 end end else begin D.Step(6748); goto B6748 end;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(6751); goto B6751 end;
  B6751:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6754); goto B6754 end else begin D.Step(6753); goto B6753 end;
  B6753:
    D.ReturnFrame();
    Exit;
  B6754:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+36)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 6776;
    D.Enter(79,D.Frame^);
    Exit;
  B6776:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B6779, B6789, B6795, B6797, B6799, B6800, B6808, B6813, B6816, B6818, B6819, B6849;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6779: goto B6779;
      6789: goto B6789;
      6795: goto B6795;
      6797: goto B6797;
      6799: goto B6799;
      6800: goto B6800;
      6808: goto B6808;
      6813: goto B6813;
      6816: goto B6816;
      6818: goto B6818;
      6819: goto B6819;
      6849: goto B6849;
    else D.Trap('invalid continuation') end;
  B6779:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6795); goto B6795 end end else begin D.Step(6789); goto B6789 end;
  B6789:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6795); goto B6795 end;
  B6795:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6800); goto B6800 end else begin D.Step(6797); goto B6797 end;
  B6797:
    PC := 6799;
    D.Enter(58,D.Frame^);
    Exit;
  B6799:
    D.ReturnFrame();
    Exit;
  B6800:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6816); goto B6816 end end else begin D.Step(6808); goto B6808 end;
  B6808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6816); goto B6816 end end else begin D.Step(6813); goto B6813 end;
  B6813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(6816); goto B6816 end;
  B6816:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6819); goto B6819 end else begin D.Step(6818); goto B6818 end;
  B6818:
    D.ReturnFrame();
    Exit;
  B6819:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+46)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+71)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+35)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+36)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6849;
    D.Enter(79,D.Frame^);
    Exit;
  B6849:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+45)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B6860, B6872, B6878, B6880, B6882, B6883, B6898;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6860: goto B6860;
      6872: goto B6872;
      6878: goto B6878;
      6880: goto B6880;
      6882: goto B6882;
      6883: goto B6883;
      6898: goto B6898;
    else D.Trap('invalid continuation') end;
  B6860:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6878); goto B6878 end end else begin D.Step(6872); goto B6872 end;
  B6872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6878); goto B6878 end;
  B6878:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6883); goto B6883 end else begin D.Step(6880); goto B6880 end;
  B6880:
    PC := 6882;
    D.Enter(58,D.Frame^);
    Exit;
  B6882:
    D.ReturnFrame();
    Exit;
  B6883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+50);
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
    PC := 6898;
    D.Enter(14,D.Frame^);
    Exit;
  B6898:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B6899, B6912, B6913, B6920, B6944, B6946, B6956;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6899: goto B6899;
      6912: goto B6912;
      6913: goto B6913;
      6920: goto B6920;
      6944: goto B6944;
      6946: goto B6946;
      6956: goto B6956;
    else D.Trap('invalid continuation') end;
  B6899:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6913); goto B6913 end else begin D.Step(6912); goto B6912 end;
  B6912:
    D.ReturnFrame();
    Exit;
  B6913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6946); goto B6946 end else begin D.Step(6920); goto B6920 end;
  B6920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+35)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+37)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+38)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 6944;
    D.Enter(79,D.Frame^);
    Exit;
  B6944:
    D.Release(1);
    begin D.Step(6946); goto B6946 end;
  B6946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6913); goto B6913 end else begin D.Step(6956); goto B6956 end;
  B6956:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B6957, B6967, B6973, B6975, B6977, B6978, B6986, B6991, B6996, B7001, B7003, B7004, B7033;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6957: goto B6957;
      6967: goto B6967;
      6973: goto B6973;
      6975: goto B6975;
      6977: goto B6977;
      6978: goto B6978;
      6986: goto B6986;
      6991: goto B6991;
      6996: goto B6996;
      7001: goto B7001;
      7003: goto B7003;
      7004: goto B7004;
      7033: goto B7033;
    else D.Trap('invalid continuation') end;
  B6957:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6973); goto B6973 end end else begin D.Step(6967); goto B6967 end;
  B6967:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6973); goto B6973 end;
  B6973:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6978); goto B6978 end else begin D.Step(6975); goto B6975 end;
  B6975:
    PC := 6977;
    D.Enter(58,D.Frame^);
    Exit;
  B6977:
    D.ReturnFrame();
    Exit;
  B6978:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7001); goto B7001 end end else begin D.Step(6986); goto B6986 end;
  B6986:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7001); goto B7001 end end else begin D.Step(6991); goto B6991 end;
  B6991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7001); goto B7001 end end else begin D.Step(6996); goto B6996 end;
  B6996:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(7001); goto B7001 end;
  B7001:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7004); goto B7004 end else begin D.Step(7003); goto B7003 end;
  B7003:
    D.ReturnFrame();
    Exit;
  B7004:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Token(0,61);
    D.Words[D.Check(Int64(v1)+73)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+71)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+35)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+36)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 7033;
    D.Enter(79,D.Frame^);
    Exit;
  B7033:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+45)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B7044, B7057, B7059, B7066, B7096, B7098, B7108, B7111, B7114;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      7044: goto B7044;
      7057: goto B7057;
      7059: goto B7059;
      7066: goto B7066;
      7096: goto B7096;
      7098: goto B7098;
      7108: goto B7108;
      7111: goto B7111;
      7114: goto B7114;
    else D.Trap('invalid continuation') end;
  B7044:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7059); goto B7059 end else begin D.Step(7057); goto B7057 end;
  B7057:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7059:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7098); goto B7098 end else begin D.Step(7066); goto B7066 end;
  B7066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+35)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+36)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+37)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+38)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := LongInt(Int64(v10) - (1));
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v14);
    D.ResultWord(v13);
    D.Graphics(0);
    v15 := D.Argument();
    if v15=0 then begin D.Step(7098); goto B7098 end else begin D.Step(7096); goto B7096 end;
  B7096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7098:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7059); goto B7059 end else begin D.Step(7108); goto B7108 end;
  B7108:
    D.Trap('TRAP 72');
    Exit;
  B7111:
    D.Trap('TRAP 70');
    Exit;
  B7114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B7115, B7127, B7133, B7135, B7137, B7142, B7144;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7115: goto B7115;
      7127: goto B7127;
      7133: goto B7133;
      7135: goto B7135;
      7137: goto B7137;
      7142: goto B7142;
      7144: goto B7144;
    else D.Trap('invalid continuation') end;
  B7115:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7133); goto B7133 end end else begin D.Step(7127); goto B7127 end;
  B7127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7133); goto B7133 end;
  B7133:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7137); goto B7137 end else begin D.Step(7135); goto B7135 end;
  B7135:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7144); goto B7144 end else begin D.Step(7142); goto B7142 end;
  B7142:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+71)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B7149, B7161, B7167, B7169, B7171, B7176, B7178;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7149: goto B7149;
      7161: goto B7161;
      7167: goto B7167;
      7169: goto B7169;
      7171: goto B7171;
      7176: goto B7176;
      7178: goto B7178;
    else D.Trap('invalid continuation') end;
  B7149:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7167); goto B7167 end end else begin D.Step(7161); goto B7161 end;
  B7161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7167); goto B7167 end;
  B7167:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7171); goto B7171 end else begin D.Step(7169); goto B7169 end;
  B7169:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7178); goto B7178 end else begin D.Step(7176); goto B7176 end;
  B7176:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B7178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B7183, B7196, B7202, B7204, B7205;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7183: goto B7183;
      7196: goto B7196;
      7202: goto B7202;
      7204: goto B7204;
      7205: goto B7205;
    else D.Trap('invalid continuation') end;
  B7183:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7202); goto B7202 end end else begin D.Step(7196); goto B7196 end;
  B7196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7202); goto B7202 end;
  B7202:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7205); goto B7205 end else begin D.Step(7204); goto B7204 end;
  B7204:
    D.ReturnFrame();
    Exit;
  B7205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+39)] := v4;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B7217, B7303, B7343, B7349, B7353, B7355, B7356, B7364, B7373, B7382, B7393, B7397, B7425, B7428, B7465, B7470, B7495, B7498, B7503, B7504, B7517, B7518, B7528, B7529, B7544, B7547, B7569, B7572, B7587, B7590, B7605, B7608, B7620, B7621, B7633, B7634, B7649, B7652, B7677, B7680, B7705, B7708, B7737, B7740, B7750, B7751, B7755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      7217: goto B7217;
      7303: goto B7303;
      7343: goto B7343;
      7349: goto B7349;
      7353: goto B7353;
      7355: goto B7355;
      7356: goto B7356;
      7364: goto B7364;
      7373: goto B7373;
      7382: goto B7382;
      7393: goto B7393;
      7397: goto B7397;
      7425: goto B7425;
      7428: goto B7428;
      7465: goto B7465;
      7470: goto B7470;
      7495: goto B7495;
      7498: goto B7498;
      7503: goto B7503;
      7504: goto B7504;
      7517: goto B7517;
      7518: goto B7518;
      7528: goto B7528;
      7529: goto B7529;
      7544: goto B7544;
      7547: goto B7547;
      7569: goto B7569;
      7572: goto B7572;
      7587: goto B7587;
      7590: goto B7590;
      7605: goto B7605;
      7608: goto B7608;
      7620: goto B7620;
      7621: goto B7621;
      7633: goto B7633;
      7634: goto B7634;
      7649: goto B7649;
      7652: goto B7652;
      7677: goto B7677;
      7680: goto B7680;
      7705: goto B7705;
      7708: goto B7708;
      7737: goto B7737;
      7740: goto B7740;
      7750: goto B7750;
      7751: goto B7751;
      7755: goto B7755;
    else D.Trap('invalid continuation') end;
  B7217:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Pool()+10;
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
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+74)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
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
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(Int64(v25)+35)];
    Inc(D.Words[D.Check(v24)],v26);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := LongInt(Int64(v27) + (9));
    v29 := D.Words[D.Check(D.Frame^+9)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+36)];
    Inc(D.Words[D.Check(v28)],v30);
    v31 := D.Words[D.Check(D.Frame^+11)];
    v32 := LongInt(Int64(v31) + (4));
    v33 := D.Words[D.Check(D.Frame^+10)];
    v34 := D.Words[D.Check(D.Frame^+11)];
    v35 := LongInt(Int64(v34) + (4));
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v35);
    PC := 7303;
    D.Invoke(D.Target(6),1);
    Exit;
  B7303:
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
    v10 := D.Words[D.Global(16)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+16)];
    v13 := D.Words[D.Global(16)];
    if v13=$7FFFFF80 then D.Trap('NIL');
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
    PC := 7343;
    D.Invoke(D.Target(6),1);
    Exit;
  B7343:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7353); goto B7353 end end else begin D.Step(7349); goto B7349 end;
  B7349:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(7353); goto B7353 end;
  B7353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7356); goto B7356 end else begin D.Step(7355); goto B7355 end;
  B7355:
    D.ReturnFrame();
    Exit;
  B7356:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(7373); goto B7373 end else begin D.Step(7364); goto B7364 end;
  B7364:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(7382); goto B7382 end;
  B7373:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+40)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(7382); goto B7382 end;
  B7382:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=16));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(7751); goto B7751 end else begin D.Step(7393); goto B7393 end;
  B7393:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7397:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(4194303);
    PC := 7425;
    D.Invoke(D.Target(6),5);
    Exit;
  B7425:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B7428:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Reserve(4);
    v5 := D.Words[D.Global(16)];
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
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(16777215);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 7465;
    D.Invoke(D.Target(6),28);
    Exit;
  B7465:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B7470:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(16)];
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
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 7495;
    D.Invoke(D.Target(6),2);
    Exit;
  B7495:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B7498:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 7503;
    D.Invoke(D.Target(6),3);
    Exit;
  B7503:
    D.ReturnFrame();
    Exit;
  B7504:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 7517;
    D.Invoke(D.Target(6),6);
    Exit;
  B7517:
    D.ReturnFrame();
    Exit;
  B7518:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 7528;
    D.Invoke(D.Target(6),7);
    Exit;
  B7528:
    D.ReturnFrame();
    Exit;
  B7529:
    v1 := D.Words[D.Global(16)];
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
    PC := 7544;
    D.Invoke(D.Target(6),8);
    Exit;
  B7544:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7547:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(16)];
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
    PC := 7569;
    D.Invoke(D.Target(6),9);
    Exit;
  B7569:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B7572:
    v1 := D.Words[D.Global(16)];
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
    PC := 7587;
    D.Invoke(D.Target(6),10);
    Exit;
  B7587:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7590:
    v1 := D.Words[D.Global(16)];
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
    PC := 7605;
    D.Invoke(D.Target(6),11);
    Exit;
  B7605:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7608:
    v1 := D.Words[D.Global(16)];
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
    PC := 7620;
    D.Invoke(D.Target(6),14);
    Exit;
  B7620:
    D.ReturnFrame();
    Exit;
  B7621:
    v1 := D.Words[D.Global(16)];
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
    PC := 7633;
    D.Invoke(D.Target(6),15);
    Exit;
  B7633:
    D.ReturnFrame();
    Exit;
  B7634:
    v1 := D.Words[D.Global(16)];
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
    PC := 7649;
    D.Invoke(D.Target(6),16);
    Exit;
  B7649:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7652:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(16)];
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
    PC := 7677;
    D.Invoke(D.Target(6),21);
    Exit;
  B7677:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B7680:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(16)];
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
    PC := 7705;
    D.Invoke(D.Target(6),13);
    Exit;
  B7705:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B7708:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(16)];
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
    PC := 7737;
    D.Invoke(D.Target(6),12);
    Exit;
  B7737:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B7740:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 7750;
    D.Invoke(D.Target(6),22);
    Exit;
  B7750:
    D.ReturnFrame();
    Exit;
  B7751:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B7755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B7756, B7767, B7777, B7782, B7785, B7787, B7788, B7808, B7854;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      7756: goto B7756;
      7767: goto B7767;
      7777: goto B7777;
      7782: goto B7782;
      7785: goto B7785;
      7787: goto B7787;
      7788: goto B7788;
      7808: goto B7808;
      7854: goto B7854;
    else D.Trap('invalid continuation') end;
  B7756:
    D.SaveValues();
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+44)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7785); goto B7785 end end else begin D.Step(7767); goto B7767 end;
  B7767:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7785); goto B7785 end end else begin D.Step(7777); goto B7777 end;
  B7777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7785); goto B7785 end end else begin D.Step(7782); goto B7782 end;
  B7782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(7785); goto B7785 end;
  B7785:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7788); goto B7788 end else begin D.Step(7787); goto B7787 end;
  B7787:
    D.ReturnFrame();
    Exit;
  B7788:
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
    PC := 7808;
    D.Invoke(D.Target(6),1);
    Exit;
  B7808:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+46)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^-1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+71)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+35)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^-1)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+36)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Check(Int64(v25)+3)];
    D.ResultWord(v6);
    D.ResultWord(v14);
    D.ResultWord(v22);
    D.ResultWord(v24);
    D.ResultWord(v26);
    PC := 7854;
    D.Enter(79,D.Frame^);
    Exit;
  B7854:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+45)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B7867, B7925;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      7867: goto B7867;
      7925: goto B7925;
    else D.Trap('invalid continuation') end;
  B7867:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+74)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Token(0,85);
    D.Words[D.Check(Int64(v5)+73)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (4));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+71)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+35)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+8)];
    v21 := LongInt(Int64(v17) + (v20));
    v22 := D.Words[D.Check(D.Frame^+5)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+36)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(Int64(v28)+9)];
    v30 := LongInt(Int64(v26) + (v29));
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(Int64(v31)+2)];
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.Words[D.Check(Int64(v33)+3)];
    D.ResultWord(v12);
    D.ResultWord(v21);
    D.ResultWord(v30);
    D.ResultWord(v32);
    D.ResultWord(v34);
    PC := 7925;
    D.Enter(79,D.Frame^);
    Exit;
  B7925:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+45)];
    D.Words[D.Check(Int64(v1)+73)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B7936, B7953, B7959, B7961, B7963, B7964, B7972, B7980, B7990, B7991, B7995, B8004, B8005, B8008, B8009, B8016, B8024, B8031;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7936: goto B7936;
      7953: goto B7953;
      7959: goto B7959;
      7961: goto B7961;
      7963: goto B7963;
      7964: goto B7964;
      7972: goto B7972;
      7980: goto B7980;
      7990: goto B7990;
      7991: goto B7991;
      7995: goto B7995;
      8004: goto B8004;
      8005: goto B8005;
      8008: goto B8008;
      8009: goto B8009;
      8016: goto B8016;
      8024: goto B8024;
      8031: goto B8031;
    else D.Trap('invalid continuation') end;
  B7936:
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
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7959); goto B7959 end end else begin D.Step(7953); goto B7953 end;
  B7953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7959); goto B7959 end;
  B7959:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7964); goto B7964 end else begin D.Step(7961); goto B7961 end;
  B7961:
    PC := 7963;
    D.Enter(58,D.Frame^);
    Exit;
  B7963:
    D.ReturnFrame();
    Exit;
  B7964:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8009); goto B8009 end else begin D.Step(7972); goto B7972 end;
  B7972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8009); goto B8009 end else begin D.Step(7980); goto B7980 end;
  B7980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7991); goto B7991 end else begin D.Step(7990); goto B7990 end;
  B7990:
    D.ReturnFrame();
    Exit;
  B7991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7995;
    D.Invoke(D.Target(6),3);
    Exit;
  B7995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8005); goto B8005 end else begin D.Step(8004); goto B8004 end;
  B8004:
    D.ReturnFrame();
    Exit;
  B8005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8008;
    D.Enter(16,D.Frame^);
    Exit;
  B8008:
    D.ReturnFrame();
    Exit;
  B8009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8031); goto B8031 end else begin D.Step(8016); goto B8016 end;
  B8016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8031); goto B8031 end else begin D.Step(8024); goto B8024 end;
  B8024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8031;
    D.Enter(87,D.Frame^);
    Exit;
  B8031:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B8032, B8050, B8056, B8058, B8060, B8061, B8069, B8077, B8087, B8088, B8104, B8115, B8116, B8130, B8133, B8140, B8148, B8171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8032: goto B8032;
      8050: goto B8050;
      8056: goto B8056;
      8058: goto B8058;
      8060: goto B8060;
      8061: goto B8061;
      8069: goto B8069;
      8077: goto B8077;
      8087: goto B8087;
      8088: goto B8088;
      8104: goto B8104;
      8115: goto B8115;
      8116: goto B8116;
      8130: goto B8130;
      8133: goto B8133;
      8140: goto B8140;
      8148: goto B8148;
      8171: goto B8171;
    else D.Trap('invalid continuation') end;
  B8032:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8056); goto B8056 end end else begin D.Step(8050); goto B8050 end;
  B8050:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8056); goto B8056 end;
  B8056:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8061); goto B8061 end else begin D.Step(8058); goto B8058 end;
  B8058:
    PC := 8060;
    D.Enter(58,D.Frame^);
    Exit;
  B8060:
    D.ReturnFrame();
    Exit;
  B8061:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8133); goto B8133 end else begin D.Step(8069); goto B8069 end;
  B8069:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8133); goto B8133 end else begin D.Step(8077); goto B8077 end;
  B8077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8088); goto B8088 end else begin D.Step(8087); goto B8087 end;
  B8087:
    D.ReturnFrame();
    Exit;
  B8088:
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
    PC := 8104;
    D.Invoke(D.Target(6),5);
    Exit;
  B8104:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8116); goto B8116 end else begin D.Step(8115); goto B8115 end;
  B8115:
    D.ReturnFrame();
    Exit;
  B8116:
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
    PC := 8130;
    D.Enter(86,D.Frame^);
    Exit;
  B8130:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8133:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8171); goto B8171 end else begin D.Step(8140); goto B8140 end;
  B8140:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8171); goto B8171 end else begin D.Step(8148); goto B8148 end;
  B8148:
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
    PC := 8171;
    D.Enter(87,D.Frame^);
    Exit;
  B8171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B8172, B8190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8172: goto B8172;
      8190: goto B8190;
    else D.Trap('invalid continuation') end;
  B8172:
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
    PC := 8190;
    D.Enter(31,D.Frame^);
    Exit;
  B8190:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B8193, B8210, B8216, B8218, B8220, B8221, B8229, B8237, B8247, B8248, B8256, B8265, B8266, B8279, B8282, B8289, B8297, B8316;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8193: goto B8193;
      8210: goto B8210;
      8216: goto B8216;
      8218: goto B8218;
      8220: goto B8220;
      8221: goto B8221;
      8229: goto B8229;
      8237: goto B8237;
      8247: goto B8247;
      8248: goto B8248;
      8256: goto B8256;
      8265: goto B8265;
      8266: goto B8266;
      8279: goto B8279;
      8282: goto B8282;
      8289: goto B8289;
      8297: goto B8297;
      8316: goto B8316;
    else D.Trap('invalid continuation') end;
  B8193:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8216); goto B8216 end end else begin D.Step(8210); goto B8210 end;
  B8210:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8216); goto B8216 end;
  B8216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8221); goto B8221 end else begin D.Step(8218); goto B8218 end;
  B8218:
    PC := 8220;
    D.Enter(58,D.Frame^);
    Exit;
  B8220:
    D.ReturnFrame();
    Exit;
  B8221:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8282); goto B8282 end else begin D.Step(8229); goto B8229 end;
  B8229:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8282); goto B8282 end else begin D.Step(8237); goto B8237 end;
  B8237:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8248); goto B8248 end else begin D.Step(8247); goto B8247 end;
  B8247:
    D.ReturnFrame();
    Exit;
  B8248:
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
    PC := 8256;
    D.Invoke(D.Target(6),6);
    Exit;
  B8256:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8266); goto B8266 end else begin D.Step(8265); goto B8265 end;
  B8265:
    D.ReturnFrame();
    Exit;
  B8266:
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
    PC := 8279;
    D.Enter(86,D.Frame^);
    Exit;
  B8279:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8282:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8316); goto B8316 end else begin D.Step(8289); goto B8289 end;
  B8289:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8316); goto B8316 end else begin D.Step(8297); goto B8297 end;
  B8297:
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
    PC := 8316;
    D.Enter(87,D.Frame^);
    Exit;
  B8316:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B8317, B8334, B8340, B8342, B8344, B8345, B8353, B8361, B8371, B8372, B8379, B8388, B8389, B8398, B8401, B8408, B8416, B8432;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8317: goto B8317;
      8334: goto B8334;
      8340: goto B8340;
      8342: goto B8342;
      8344: goto B8344;
      8345: goto B8345;
      8353: goto B8353;
      8361: goto B8361;
      8371: goto B8371;
      8372: goto B8372;
      8379: goto B8379;
      8388: goto B8388;
      8389: goto B8389;
      8398: goto B8398;
      8401: goto B8401;
      8408: goto B8408;
      8416: goto B8416;
      8432: goto B8432;
    else D.Trap('invalid continuation') end;
  B8317:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8340); goto B8340 end end else begin D.Step(8334); goto B8334 end;
  B8334:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8340); goto B8340 end;
  B8340:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8345); goto B8345 end else begin D.Step(8342); goto B8342 end;
  B8342:
    PC := 8344;
    D.Enter(58,D.Frame^);
    Exit;
  B8344:
    D.ReturnFrame();
    Exit;
  B8345:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8401); goto B8401 end else begin D.Step(8353); goto B8353 end;
  B8353:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8401); goto B8401 end else begin D.Step(8361); goto B8361 end;
  B8361:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8372); goto B8372 end else begin D.Step(8371); goto B8371 end;
  B8371:
    D.ReturnFrame();
    Exit;
  B8372:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8379;
    D.Invoke(D.Target(6),7);
    Exit;
  B8379:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8389); goto B8389 end else begin D.Step(8388); goto B8388 end;
  B8388:
    D.ReturnFrame();
    Exit;
  B8389:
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
    PC := 8398;
    D.Enter(86,D.Frame^);
    Exit;
  B8398:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8432); goto B8432 end else begin D.Step(8408); goto B8408 end;
  B8408:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8432); goto B8432 end else begin D.Step(8416); goto B8416 end;
  B8416:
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
    PC := 8432;
    D.Enter(87,D.Frame^);
    Exit;
  B8432:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B8433, B8451, B8457, B8459, B8461, B8462, B8470, B8478, B8488, B8489, B8499, B8510, B8511, B8517, B8518, B8540;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8433: goto B8433;
      8451: goto B8451;
      8457: goto B8457;
      8459: goto B8459;
      8461: goto B8461;
      8462: goto B8462;
      8470: goto B8470;
      8478: goto B8478;
      8488: goto B8488;
      8489: goto B8489;
      8499: goto B8499;
      8510: goto B8510;
      8511: goto B8511;
      8517: goto B8517;
      8518: goto B8518;
      8540: goto B8540;
    else D.Trap('invalid continuation') end;
  B8433:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8457); goto B8457 end end else begin D.Step(8451); goto B8451 end;
  B8451:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8457); goto B8457 end;
  B8457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8462); goto B8462 end else begin D.Step(8459); goto B8459 end;
  B8459:
    PC := 8461;
    D.Enter(58,D.Frame^);
    Exit;
  B8461:
    D.ReturnFrame();
    Exit;
  B8462:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8511); goto B8511 end else begin D.Step(8470); goto B8470 end;
  B8470:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8511); goto B8511 end else begin D.Step(8478); goto B8478 end;
  B8478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8489); goto B8489 end else begin D.Step(8488); goto B8488 end;
  B8488:
    D.ReturnFrame();
    Exit;
  B8489:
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
    PC := 8499;
    D.Invoke(D.Target(6),8);
    Exit;
  B8499:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8511); goto B8511 end else begin D.Step(8510); goto B8510 end;
  B8510:
    D.ReturnFrame();
    Exit;
  B8511:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(8518); goto B8518 end else begin D.Step(8517); goto B8517 end;
  B8517:
    D.ReturnFrame();
    Exit;
  B8518:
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
    PC := 8540;
    D.Enter(87,D.Frame^);
    Exit;
  B8540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B8541, B8559, B8565, B8567, B8569, B8570, B8578, B8586, B8596, B8597, B8616, B8627, B8628, B8634, B8635, B8661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8541: goto B8541;
      8559: goto B8559;
      8565: goto B8565;
      8567: goto B8567;
      8569: goto B8569;
      8570: goto B8570;
      8578: goto B8578;
      8586: goto B8586;
      8596: goto B8596;
      8597: goto B8597;
      8616: goto B8616;
      8627: goto B8627;
      8628: goto B8628;
      8634: goto B8634;
      8635: goto B8635;
      8661: goto B8661;
    else D.Trap('invalid continuation') end;
  B8541:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8565); goto B8565 end end else begin D.Step(8559); goto B8559 end;
  B8559:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8565); goto B8565 end;
  B8565:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8570); goto B8570 end else begin D.Step(8567); goto B8567 end;
  B8567:
    PC := 8569;
    D.Enter(58,D.Frame^);
    Exit;
  B8569:
    D.ReturnFrame();
    Exit;
  B8570:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8628); goto B8628 end else begin D.Step(8578); goto B8578 end;
  B8578:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8628); goto B8628 end else begin D.Step(8586); goto B8586 end;
  B8586:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8597); goto B8597 end else begin D.Step(8596); goto B8596 end;
  B8596:
    D.ReturnFrame();
    Exit;
  B8597:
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
    PC := 8616;
    D.Invoke(D.Target(6),9);
    Exit;
  B8616:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8628); goto B8628 end else begin D.Step(8627); goto B8627 end;
  B8627:
    D.ReturnFrame();
    Exit;
  B8628:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(8635); goto B8635 end else begin D.Step(8634); goto B8634 end;
  B8634:
    D.ReturnFrame();
    Exit;
  B8635:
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
    PC := 8661;
    D.Enter(87,D.Frame^);
    Exit;
  B8661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B8666, B8683, B8689, B8691, B8693, B8694, B8702, B8710, B8720, B8721, B8731, B8742, B8743, B8748, B8754, B8767, B8770, B8777, B8785, B8807;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8666: goto B8666;
      8683: goto B8683;
      8689: goto B8689;
      8691: goto B8691;
      8693: goto B8693;
      8694: goto B8694;
      8702: goto B8702;
      8710: goto B8710;
      8720: goto B8720;
      8721: goto B8721;
      8731: goto B8731;
      8742: goto B8742;
      8743: goto B8743;
      8748: goto B8748;
      8754: goto B8754;
      8767: goto B8767;
      8770: goto B8770;
      8777: goto B8777;
      8785: goto B8785;
      8807: goto B8807;
    else D.Trap('invalid continuation') end;
  B8666:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8689); goto B8689 end end else begin D.Step(8683); goto B8683 end;
  B8683:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8689); goto B8689 end;
  B8689:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8694); goto B8694 end else begin D.Step(8691); goto B8691 end;
  B8691:
    PC := 8693;
    D.Enter(58,D.Frame^);
    Exit;
  B8693:
    D.ReturnFrame();
    Exit;
  B8694:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8770); goto B8770 end else begin D.Step(8702); goto B8702 end;
  B8702:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8770); goto B8770 end else begin D.Step(8710); goto B8710 end;
  B8710:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8721); goto B8721 end else begin D.Step(8720); goto B8720 end;
  B8720:
    D.ReturnFrame();
    Exit;
  B8721:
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
    PC := 8731;
    D.Invoke(D.Target(6),8);
    Exit;
  B8731:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8743); goto B8743 end else begin D.Step(8742); goto B8742 end;
  B8742:
    D.ReturnFrame();
    Exit;
  B8743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(8754); goto B8754 end else begin D.Step(8748); goto B8748 end;
  B8748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(8754); goto B8754 end;
  B8754:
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
    PC := 8767;
    D.Enter(86,D.Frame^);
    Exit;
  B8767:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8770:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8807); goto B8807 end else begin D.Step(8777); goto B8777 end;
  B8777:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8807); goto B8807 end else begin D.Step(8785); goto B8785 end;
  B8785:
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
    PC := 8807;
    D.Enter(87,D.Frame^);
    Exit;
  B8807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B8808, B8825, B8831, B8833, B8835, B8836, B8844, B8852, B8862, B8863, B8873, B8884, B8885, B8890, B8896, B8909, B8912, B8919, B8927, B8949;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8808: goto B8808;
      8825: goto B8825;
      8831: goto B8831;
      8833: goto B8833;
      8835: goto B8835;
      8836: goto B8836;
      8844: goto B8844;
      8852: goto B8852;
      8862: goto B8862;
      8863: goto B8863;
      8873: goto B8873;
      8884: goto B8884;
      8885: goto B8885;
      8890: goto B8890;
      8896: goto B8896;
      8909: goto B8909;
      8912: goto B8912;
      8919: goto B8919;
      8927: goto B8927;
      8949: goto B8949;
    else D.Trap('invalid continuation') end;
  B8808:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8831); goto B8831 end end else begin D.Step(8825); goto B8825 end;
  B8825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8831); goto B8831 end;
  B8831:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8836); goto B8836 end else begin D.Step(8833); goto B8833 end;
  B8833:
    PC := 8835;
    D.Enter(58,D.Frame^);
    Exit;
  B8835:
    D.ReturnFrame();
    Exit;
  B8836:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(8912); goto B8912 end else begin D.Step(8844); goto B8844 end;
  B8844:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8912); goto B8912 end else begin D.Step(8852); goto B8852 end;
  B8852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8863); goto B8863 end else begin D.Step(8862); goto B8862 end;
  B8862:
    D.ReturnFrame();
    Exit;
  B8863:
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
    PC := 8873;
    D.Invoke(D.Target(6),8);
    Exit;
  B8873:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8885); goto B8885 end else begin D.Step(8884); goto B8884 end;
  B8884:
    D.ReturnFrame();
    Exit;
  B8885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(8896); goto B8896 end else begin D.Step(8890); goto B8890 end;
  B8890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(8896); goto B8896 end;
  B8896:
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
    PC := 8909;
    D.Enter(86,D.Frame^);
    Exit;
  B8909:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8912:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8949); goto B8949 end else begin D.Step(8919); goto B8919 end;
  B8919:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8949); goto B8949 end else begin D.Step(8927); goto B8927 end;
  B8927:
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
    PC := 8949;
    D.Enter(87,D.Frame^);
    Exit;
  B8949:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B8950, B8968, B8974, B8976, B8978, B8979, B8987, B8995, B9005, B9006, B9016, B9027, B9028, B9033, B9039, B9044, B9050, B9067, B9070, B9077, B9085, B9107;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8950: goto B8950;
      8968: goto B8968;
      8974: goto B8974;
      8976: goto B8976;
      8978: goto B8978;
      8979: goto B8979;
      8987: goto B8987;
      8995: goto B8995;
      9005: goto B9005;
      9006: goto B9006;
      9016: goto B9016;
      9027: goto B9027;
      9028: goto B9028;
      9033: goto B9033;
      9039: goto B9039;
      9044: goto B9044;
      9050: goto B9050;
      9067: goto B9067;
      9070: goto B9070;
      9077: goto B9077;
      9085: goto B9085;
      9107: goto B9107;
    else D.Trap('invalid continuation') end;
  B8950:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8974); goto B8974 end end else begin D.Step(8968); goto B8968 end;
  B8968:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8974); goto B8974 end;
  B8974:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8979); goto B8979 end else begin D.Step(8976); goto B8976 end;
  B8976:
    PC := 8978;
    D.Enter(58,D.Frame^);
    Exit;
  B8978:
    D.ReturnFrame();
    Exit;
  B8979:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9070); goto B9070 end else begin D.Step(8987); goto B8987 end;
  B8987:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9070); goto B9070 end else begin D.Step(8995); goto B8995 end;
  B8995:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9006); goto B9006 end else begin D.Step(9005); goto B9005 end;
  B9005:
    D.ReturnFrame();
    Exit;
  B9006:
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
    PC := 9016;
    D.Invoke(D.Target(6),10);
    Exit;
  B9016:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9028); goto B9028 end else begin D.Step(9027); goto B9027 end;
  B9027:
    D.ReturnFrame();
    Exit;
  B9028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(9039); goto B9039 end else begin D.Step(9033); goto B9033 end;
  B9033:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(9039); goto B9039 end;
  B9039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(9050); goto B9050 end else begin D.Step(9044); goto B9044 end;
  B9044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(9050); goto B9050 end;
  B9050:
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
    PC := 9067;
    D.Enter(86,D.Frame^);
    Exit;
  B9067:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9070:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9107); goto B9107 end else begin D.Step(9077); goto B9077 end;
  B9077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9107); goto B9107 end else begin D.Step(9085); goto B9085 end;
  B9085:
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
    PC := 9107;
    D.Enter(87,D.Frame^);
    Exit;
  B9107:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B9108, B9126, B9132, B9134, B9136, B9137, B9145, B9153, B9163, B9164, B9174, B9182, B9189, B9191, B9192, B9197, B9203, B9208, B9214, B9231, B9234, B9236, B9245, B9248, B9257, B9268, B9279, B9290, B9293, B9300, B9308, B9330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      9108: goto B9108;
      9126: goto B9126;
      9132: goto B9132;
      9134: goto B9134;
      9136: goto B9136;
      9137: goto B9137;
      9145: goto B9145;
      9153: goto B9153;
      9163: goto B9163;
      9164: goto B9164;
      9174: goto B9174;
      9182: goto B9182;
      9189: goto B9189;
      9191: goto B9191;
      9192: goto B9192;
      9197: goto B9197;
      9203: goto B9203;
      9208: goto B9208;
      9214: goto B9214;
      9231: goto B9231;
      9234: goto B9234;
      9236: goto B9236;
      9245: goto B9245;
      9248: goto B9248;
      9257: goto B9257;
      9268: goto B9268;
      9279: goto B9279;
      9290: goto B9290;
      9293: goto B9293;
      9300: goto B9300;
      9308: goto B9308;
      9330: goto B9330;
    else D.Trap('invalid continuation') end;
  B9108:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9132); goto B9132 end end else begin D.Step(9126); goto B9126 end;
  B9126:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9132); goto B9132 end;
  B9132:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9137); goto B9137 end else begin D.Step(9134); goto B9134 end;
  B9134:
    PC := 9136;
    D.Enter(58,D.Frame^);
    Exit;
  B9136:
    D.ReturnFrame();
    Exit;
  B9137:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9293); goto B9293 end else begin D.Step(9145); goto B9145 end;
  B9145:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9293); goto B9293 end else begin D.Step(9153); goto B9153 end;
  B9153:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9164); goto B9164 end else begin D.Step(9163); goto B9163 end;
  B9163:
    D.ReturnFrame();
    Exit;
  B9164:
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
    PC := 9174;
    D.Invoke(D.Target(6),11);
    Exit;
  B9174:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9189); goto B9189 end end else begin D.Step(9182); goto B9182 end;
  B9182:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(9189); goto B9189 end;
  B9189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9192); goto B9192 end else begin D.Step(9191); goto B9191 end;
  B9191:
    D.ReturnFrame();
    Exit;
  B9192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(9203); goto B9203 end else begin D.Step(9197); goto B9197 end;
  B9197:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(9203); goto B9203 end;
  B9203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(9214); goto B9214 end else begin D.Step(9208); goto B9208 end;
  B9208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(9214); goto B9214 end;
  B9214:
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
    if v9<>0 then begin D.ResultWord(1); begin D.Step(9234); goto B9234 end end else begin D.Step(9231); goto B9231 end;
  B9231:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    D.ResultWord(v2);
    begin D.Step(9234); goto B9234 end;
  B9234:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9236); goto B9236 end;
  B9236:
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
    PC := 9245;
    D.Enter(86,D.Frame^);
    Exit;
  B9245:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9248:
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
    PC := 9257;
    D.Enter(86,D.Frame^);
    Exit;
  B9257:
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
    PC := 9268;
    D.Enter(86,D.Frame^);
    Exit;
  B9268:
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
    PC := 9279;
    D.Enter(86,D.Frame^);
    Exit;
  B9279:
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
    PC := 9290;
    D.Enter(86,D.Frame^);
    Exit;
  B9290:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9293:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9330); goto B9330 end else begin D.Step(9300); goto B9300 end;
  B9300:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9330); goto B9330 end else begin D.Step(9308); goto B9308 end;
  B9308:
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
    PC := 9330;
    D.Enter(87,D.Frame^);
    Exit;
  B9330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B9331, B9355, B9361, B9363, B9365, B9366, B9371, B9377, B9379, B9381, B9382, B9390, B9398, B9404, B9414, B9415, B9425, B9426, B9442, B9453, B9454, B9466, B9469, B9475, B9483, B9493, B9494, B9520, B9521;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      9331: goto B9331;
      9355: goto B9355;
      9361: goto B9361;
      9363: goto B9363;
      9365: goto B9365;
      9366: goto B9366;
      9371: goto B9371;
      9377: goto B9377;
      9379: goto B9379;
      9381: goto B9381;
      9382: goto B9382;
      9390: goto B9390;
      9398: goto B9398;
      9404: goto B9404;
      9414: goto B9414;
      9415: goto B9415;
      9425: goto B9425;
      9426: goto B9426;
      9442: goto B9442;
      9453: goto B9453;
      9454: goto B9454;
      9466: goto B9466;
      9469: goto B9469;
      9475: goto B9475;
      9483: goto B9483;
      9493: goto B9493;
      9494: goto B9494;
      9520: goto B9520;
      9521: goto B9521;
    else D.Trap('invalid continuation') end;
  B9331:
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
    if v5<>0 then begin D.ResultWord(1); begin D.Step(9361); goto B9361 end end else begin D.Step(9355); goto B9355 end;
  B9355:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9361); goto B9361 end;
  B9361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9366); goto B9366 end else begin D.Step(9363); goto B9363 end;
  B9363:
    PC := 9365;
    D.Enter(58,D.Frame^);
    Exit;
  B9365:
    D.ReturnFrame();
    Exit;
  B9366:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9377); goto B9377 end end else begin D.Step(9371); goto B9371 end;
  B9371:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9377); goto B9377 end;
  B9377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9382); goto B9382 end else begin D.Step(9379); goto B9379 end;
  B9379:
    PC := 9381;
    D.Enter(58,D.Frame^);
    Exit;
  B9381:
    D.ReturnFrame();
    Exit;
  B9382:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9469); goto B9469 end else begin D.Step(9390); goto B9390 end;
  B9390:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9469); goto B9469 end else begin D.Step(9398); goto B9398 end;
  B9398:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9469); goto B9469 end else begin D.Step(9404); goto B9404 end;
  B9404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9415); goto B9415 end else begin D.Step(9414); goto B9414 end;
  B9414:
    D.ReturnFrame();
    Exit;
  B9415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9426); goto B9426 end else begin D.Step(9425); goto B9425 end;
  B9425:
    D.ReturnFrame();
    Exit;
  B9426:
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
    PC := 9442;
    D.Invoke(D.Target(6),2);
    Exit;
  B9442:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9454); goto B9454 end else begin D.Step(9453); goto B9453 end;
  B9453:
    D.ReturnFrame();
    Exit;
  B9454:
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
    PC := 9466;
    D.Enter(86,D.Frame^);
    Exit;
  B9466:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9469:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9521); goto B9521 end else begin D.Step(9475); goto B9475 end;
  B9475:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9521); goto B9521 end else begin D.Step(9483); goto B9483 end;
  B9483:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9494); goto B9494 end else begin D.Step(9493); goto B9493 end;
  B9493:
    D.ReturnFrame();
    Exit;
  B9494:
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
    PC := 9520;
    D.Enter(87,D.Frame^);
    Exit;
  B9520:
    D.ReturnFrame();
    Exit;
  B9521:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 142;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B9527, B9544, B9550, B9552, B9554, B9555, B9563, B9571, B9581, B9582, B9589, B9598, B9599, B9616, B9619, B9626, B9634, B9650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9527: goto B9527;
      9544: goto B9544;
      9550: goto B9550;
      9552: goto B9552;
      9554: goto B9554;
      9555: goto B9555;
      9563: goto B9563;
      9571: goto B9571;
      9581: goto B9581;
      9582: goto B9582;
      9589: goto B9589;
      9598: goto B9598;
      9599: goto B9599;
      9616: goto B9616;
      9619: goto B9619;
      9626: goto B9626;
      9634: goto B9634;
      9650: goto B9650;
    else D.Trap('invalid continuation') end;
  B9527:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9550); goto B9550 end end else begin D.Step(9544); goto B9544 end;
  B9544:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9550); goto B9550 end;
  B9550:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9555); goto B9555 end else begin D.Step(9552); goto B9552 end;
  B9552:
    PC := 9554;
    D.Enter(58,D.Frame^);
    Exit;
  B9554:
    D.ReturnFrame();
    Exit;
  B9555:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9563); goto B9563 end;
  B9563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9571); goto B9571 end;
  B9571:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9582); goto B9582 end else begin D.Step(9581); goto B9581 end;
  B9581:
    D.ReturnFrame();
    Exit;
  B9582:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9589;
    D.Invoke(D.Target(6),22);
    Exit;
  B9589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9599); goto B9599 end else begin D.Step(9598); goto B9598 end;
  B9598:
    D.ReturnFrame();
    Exit;
  B9599:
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
    PC := 9616;
    D.Enter(86,D.Frame^);
    Exit;
  B9616:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B9619:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9650); goto B9650 end else begin D.Step(9626); goto B9626 end;
  B9626:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(9650); goto B9650 end else begin D.Step(9634); goto B9634 end;
  B9634:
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
    PC := 9650;
    D.Enter(87,D.Frame^);
    Exit;
  B9650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B9651, B9668, B9674, B9676, B9678, B9679, B9687, B9695, B9705, B9706, B9714, B9723, B9724, B9730, B9731, B9750;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      9651: goto B9651;
      9668: goto B9668;
      9674: goto B9674;
      9676: goto B9676;
      9678: goto B9678;
      9679: goto B9679;
      9687: goto B9687;
      9695: goto B9695;
      9705: goto B9705;
      9706: goto B9706;
      9714: goto B9714;
      9723: goto B9723;
      9724: goto B9724;
      9730: goto B9730;
      9731: goto B9731;
      9750: goto B9750;
    else D.Trap('invalid continuation') end;
  B9651:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9674); goto B9674 end end else begin D.Step(9668); goto B9668 end;
  B9668:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9674); goto B9674 end;
  B9674:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9679); goto B9679 end else begin D.Step(9676); goto B9676 end;
  B9676:
    PC := 9678;
    D.Enter(58,D.Frame^);
    Exit;
  B9678:
    D.ReturnFrame();
    Exit;
  B9679:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9724); goto B9724 end else begin D.Step(9687); goto B9687 end;
  B9687:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9724); goto B9724 end else begin D.Step(9695); goto B9695 end;
  B9695:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9706); goto B9706 end else begin D.Step(9705); goto B9705 end;
  B9705:
    D.ReturnFrame();
    Exit;
  B9706:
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
    PC := 9714;
    D.Invoke(D.Target(6),14);
    Exit;
  B9714:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9724); goto B9724 end else begin D.Step(9723); goto B9723 end;
  B9723:
    D.ReturnFrame();
    Exit;
  B9724:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(9731); goto B9731 end else begin D.Step(9730); goto B9730 end;
  B9730:
    D.ReturnFrame();
    Exit;
  B9731:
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
    PC := 9750;
    D.Enter(87,D.Frame^);
    Exit;
  B9750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B9751, B9768, B9774, B9776, B9778, B9779, B9787, B9795, B9805, B9806, B9814, B9823, B9824, B9830, B9831, B9850;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      9751: goto B9751;
      9768: goto B9768;
      9774: goto B9774;
      9776: goto B9776;
      9778: goto B9778;
      9779: goto B9779;
      9787: goto B9787;
      9795: goto B9795;
      9805: goto B9805;
      9806: goto B9806;
      9814: goto B9814;
      9823: goto B9823;
      9824: goto B9824;
      9830: goto B9830;
      9831: goto B9831;
      9850: goto B9850;
    else D.Trap('invalid continuation') end;
  B9751:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9774); goto B9774 end end else begin D.Step(9768); goto B9768 end;
  B9768:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9774); goto B9774 end;
  B9774:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9779); goto B9779 end else begin D.Step(9776); goto B9776 end;
  B9776:
    PC := 9778;
    D.Enter(58,D.Frame^);
    Exit;
  B9778:
    D.ReturnFrame();
    Exit;
  B9779:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9824); goto B9824 end else begin D.Step(9787); goto B9787 end;
  B9787:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9824); goto B9824 end else begin D.Step(9795); goto B9795 end;
  B9795:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9806); goto B9806 end else begin D.Step(9805); goto B9805 end;
  B9805:
    D.ReturnFrame();
    Exit;
  B9806:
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
    PC := 9814;
    D.Invoke(D.Target(6),15);
    Exit;
  B9814:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9824); goto B9824 end else begin D.Step(9823); goto B9823 end;
  B9823:
    D.ReturnFrame();
    Exit;
  B9824:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(9831); goto B9831 end else begin D.Step(9830); goto B9830 end;
  B9830:
    D.ReturnFrame();
    Exit;
  B9831:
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
    PC := 9850;
    D.Enter(87,D.Frame^);
    Exit;
  B9850:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B9851, B9869, B9875, B9877, B9879, B9880, B9888, B9896, B9906, B9907, B9927, B9938, B9939, B9945, B9946, B9976;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      9851: goto B9851;
      9869: goto B9869;
      9875: goto B9875;
      9877: goto B9877;
      9879: goto B9879;
      9880: goto B9880;
      9888: goto B9888;
      9896: goto B9896;
      9906: goto B9906;
      9907: goto B9907;
      9927: goto B9927;
      9938: goto B9938;
      9939: goto B9939;
      9945: goto B9945;
      9946: goto B9946;
      9976: goto B9976;
    else D.Trap('invalid continuation') end;
  B9851:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9875); goto B9875 end end else begin D.Step(9869); goto B9869 end;
  B9869:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9875); goto B9875 end;
  B9875:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9880); goto B9880 end else begin D.Step(9877); goto B9877 end;
  B9877:
    PC := 9879;
    D.Enter(58,D.Frame^);
    Exit;
  B9879:
    D.ReturnFrame();
    Exit;
  B9880:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9888); goto B9888 end;
  B9888:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9896); goto B9896 end;
  B9896:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9907); goto B9907 end else begin D.Step(9906); goto B9906 end;
  B9906:
    D.ReturnFrame();
    Exit;
  B9907:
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
    PC := 9927;
    D.Invoke(D.Target(6),21);
    Exit;
  B9927:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9938); goto B9938 end;
  B9938:
    D.ReturnFrame();
    Exit;
  B9939:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(9946); goto B9946 end else begin D.Step(9945); goto B9945 end;
  B9945:
    D.ReturnFrame();
    Exit;
  B9946:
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
    PC := 9976;
    D.Enter(87,D.Frame^);
    Exit;
  B9976:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B9977, B9995, B10001, B10003, B10005, B10006, B10014, B10022, B10032, B10033, B10057, B10068, B10069, B10075, B10076, B10111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      9977: goto B9977;
      9995: goto B9995;
      10001: goto B10001;
      10003: goto B10003;
      10005: goto B10005;
      10006: goto B10006;
      10014: goto B10014;
      10022: goto B10022;
      10032: goto B10032;
      10033: goto B10033;
      10057: goto B10057;
      10068: goto B10068;
      10069: goto B10069;
      10075: goto B10075;
      10076: goto B10076;
      10111: goto B10111;
    else D.Trap('invalid continuation') end;
  B9977:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10001); goto B10001 end end else begin D.Step(9995); goto B9995 end;
  B9995:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10001); goto B10001 end;
  B10001:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10006); goto B10006 end else begin D.Step(10003); goto B10003 end;
  B10003:
    PC := 10005;
    D.Enter(58,D.Frame^);
    Exit;
  B10005:
    D.ReturnFrame();
    Exit;
  B10006:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10069); goto B10069 end else begin D.Step(10014); goto B10014 end;
  B10014:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10069); goto B10069 end else begin D.Step(10022); goto B10022 end;
  B10022:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10033); goto B10033 end else begin D.Step(10032); goto B10032 end;
  B10032:
    D.ReturnFrame();
    Exit;
  B10033:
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
    PC := 10057;
    D.Invoke(D.Target(6),12);
    Exit;
  B10057:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10069); goto B10069 end else begin D.Step(10068); goto B10068 end;
  B10068:
    D.ReturnFrame();
    Exit;
  B10069:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(10076); goto B10076 end else begin D.Step(10075); goto B10075 end;
  B10075:
    D.ReturnFrame();
    Exit;
  B10076:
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
    PC := 10111;
    D.Enter(87,D.Frame^);
    Exit;
  B10111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B10112, B10130, B10136, B10138, B10140, B10141, B10149, B10157, B10167, B10168, B10188, B10199, B10200, B10206, B10207, B10238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      10112: goto B10112;
      10130: goto B10130;
      10136: goto B10136;
      10138: goto B10138;
      10140: goto B10140;
      10141: goto B10141;
      10149: goto B10149;
      10157: goto B10157;
      10167: goto B10167;
      10168: goto B10168;
      10188: goto B10188;
      10199: goto B10199;
      10200: goto B10200;
      10206: goto B10206;
      10207: goto B10207;
      10238: goto B10238;
    else D.Trap('invalid continuation') end;
  B10112:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10136); goto B10136 end end else begin D.Step(10130); goto B10130 end;
  B10130:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10136); goto B10136 end;
  B10136:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10141); goto B10141 end else begin D.Step(10138); goto B10138 end;
  B10138:
    PC := 10140;
    D.Enter(58,D.Frame^);
    Exit;
  B10140:
    D.ReturnFrame();
    Exit;
  B10141:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10200); goto B10200 end else begin D.Step(10149); goto B10149 end;
  B10149:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10200); goto B10200 end else begin D.Step(10157); goto B10157 end;
  B10157:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10168); goto B10168 end else begin D.Step(10167); goto B10167 end;
  B10167:
    D.ReturnFrame();
    Exit;
  B10168:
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
    PC := 10188;
    D.Invoke(D.Target(6),13);
    Exit;
  B10188:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10200); goto B10200 end else begin D.Step(10199); goto B10199 end;
  B10199:
    D.ReturnFrame();
    Exit;
  B10200:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(10207); goto B10207 end else begin D.Step(10206); goto B10206 end;
  B10206:
    D.ReturnFrame();
    Exit;
  B10207:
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
    PC := 10238;
    D.Enter(87,D.Frame^);
    Exit;
  B10238:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B10239, B10257, B10263, B10265, B10267, B10268, B10276, B10284, B10294, B10295, B10305, B10316, B10317, B10323, B10324, B10346;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      10239: goto B10239;
      10257: goto B10257;
      10263: goto B10263;
      10265: goto B10265;
      10267: goto B10267;
      10268: goto B10268;
      10276: goto B10276;
      10284: goto B10284;
      10294: goto B10294;
      10295: goto B10295;
      10305: goto B10305;
      10316: goto B10316;
      10317: goto B10317;
      10323: goto B10323;
      10324: goto B10324;
      10346: goto B10346;
    else D.Trap('invalid continuation') end;
  B10239:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10263); goto B10263 end end else begin D.Step(10257); goto B10257 end;
  B10257:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10263); goto B10263 end;
  B10263:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10268); goto B10268 end else begin D.Step(10265); goto B10265 end;
  B10265:
    PC := 10267;
    D.Enter(58,D.Frame^);
    Exit;
  B10267:
    D.ReturnFrame();
    Exit;
  B10268:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10317); goto B10317 end else begin D.Step(10276); goto B10276 end;
  B10276:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10317); goto B10317 end else begin D.Step(10284); goto B10284 end;
  B10284:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10295); goto B10295 end else begin D.Step(10294); goto B10294 end;
  B10294:
    D.ReturnFrame();
    Exit;
  B10295:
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
    PC := 10305;
    D.Invoke(D.Target(6),16);
    Exit;
  B10305:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(10317); goto B10317 end else begin D.Step(10316); goto B10316 end;
  B10316:
    D.ReturnFrame();
    Exit;
  B10317:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    if v2=0 then begin D.Step(10324); goto B10324 end else begin D.Step(10323); goto B10323 end;
  B10323:
    D.ReturnFrame();
    Exit;
  B10324:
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
    PC := 10346;
    D.Enter(87,D.Frame^);
    Exit;
  B10346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B10347, B10365, B10371, B10373, B10375, B10378, B10386, B10394, B10404, B10407, B10431, B10442, B10465, B10469, B10476, B10484, B10515, B10518;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      10347: goto B10347;
      10365: goto B10365;
      10371: goto B10371;
      10373: goto B10373;
      10375: goto B10375;
      10378: goto B10378;
      10386: goto B10386;
      10394: goto B10394;
      10404: goto B10404;
      10407: goto B10407;
      10431: goto B10431;
      10442: goto B10442;
      10465: goto B10465;
      10469: goto B10469;
      10476: goto B10476;
      10484: goto B10484;
      10515: goto B10515;
      10518: goto B10518;
    else D.Trap('invalid continuation') end;
  B10347:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10371); goto B10371 end end else begin D.Step(10365); goto B10365 end;
  B10365:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+70)];
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10371); goto B10371 end;
  B10371:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10378); goto B10378 end else begin D.Step(10373); goto B10373 end;
  B10373:
    PC := 10375;
    D.Enter(58,D.Frame^);
    Exit;
  B10375:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10378:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+43)];
    if v2=0 then begin D.Step(10469); goto B10469 end else begin D.Step(10386); goto B10386 end;
  B10386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(10469); goto B10469 end else begin D.Step(10394); goto B10394 end;
  B10394:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+49)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10407); goto B10407 end else begin D.Step(10404); goto B10404 end;
  B10404:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10407:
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
    PC := 10431;
    D.Invoke(D.Target(6),28);
    Exit;
  B10431:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+39)];
    v4 := v3 and (1);
    if v4=0 then begin D.Step(10518); goto B10518 end else begin D.Step(10442); goto B10442 end;
  B10442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 10465;
    D.Enter(86,D.Frame^);
    Exit;
  B10465:
    D.Release(1);
    begin D.Step(10518); goto B10518 end;
  B10469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+44)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10518); goto B10518 end else begin D.Step(10476); goto B10476 end;
  B10476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+39)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(10518); goto B10518 end else begin D.Step(10484); goto B10484 end;
  B10484:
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
    PC := 10515;
    D.Enter(87,D.Frame^);
    Exit;
  B10515:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(10518); goto B10518 end;
  B10518:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B10520, B10559;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      10520: goto B10520;
      10559: goto B10559;
    else D.Trap('invalid continuation') end;
  B10520:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(Int64(v2)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    if v11=$7FFFFF80 then D.Trap('NIL');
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
    PC := 10559;
    D.Enter(50,D.Frame^);
    Exit;
  B10559:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B10564, B10599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      10564: goto B10564;
      10599: goto B10599;
    else D.Trap('invalid continuation') end;
  B10564:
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
    v12 := D.Token(0,88);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 10599;
    D.Invoke(D.Target(10),1);
    Exit;
  B10599:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B10604, B10629;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10604: goto B10604;
      10629: goto B10629;
    else D.Trap('invalid continuation') end;
  B10604:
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
    PC := 10629;
    D.Enter(48,D.Frame^);
    Exit;
  B10629:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^-2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B10634, B10659;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10634: goto B10634;
      10659: goto B10659;
    else D.Trap('invalid continuation') end;
  B10634:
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
    PC := 10659;
    D.Enter(50,D.Frame^);
    Exit;
  B10659:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^-2)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B10664, B10692;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      10664: goto B10664;
      10692: goto B10692;
    else D.Trap('invalid continuation') end;
  B10664:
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
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10692;
    D.Enter(50,D.Frame^);
    Exit;
  B10692:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B10696, B10705;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10696: goto B10696;
      10705: goto B10705;
    else D.Trap('invalid continuation') end;
  B10696:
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
    PC := 10705;
    D.Invoke(D.Target(6),24);
    Exit;
  B10705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B10706, B10715;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10706: goto B10706;
      10715: goto B10715;
    else D.Trap('invalid continuation') end;
  B10706:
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
    PC := 10715;
    D.Invoke(D.Target(6),25);
    Exit;
  B10715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B10716, B10725;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10716: goto B10716;
      10725: goto B10725;
    else D.Trap('invalid continuation') end;
  B10716:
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
    PC := 10725;
    D.Invoke(D.Target(6),26);
    Exit;
  B10725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B10726, B10757, B10763, B10769, B10775, B10781, B10787, B10789, B10798, B10804, B10810, B10816, B10818, B10826, B10916, B10921, B10926, B10931, B10938, B10945, B10948;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      10726: goto B10726;
      10757: goto B10757;
      10763: goto B10763;
      10769: goto B10769;
      10775: goto B10775;
      10781: goto B10781;
      10787: goto B10787;
      10789: goto B10789;
      10798: goto B10798;
      10804: goto B10804;
      10810: goto B10810;
      10816: goto B10816;
      10818: goto B10818;
      10826: goto B10826;
      10916: goto B10916;
      10921: goto B10921;
      10926: goto B10926;
      10931: goto B10931;
      10938: goto B10938;
      10945: goto B10945;
      10948: goto B10948;
    else D.Trap('invalid continuation') end;
  B10726:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(10)] := 0;
    v1 := D.Global(16);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 10757;
    D.Invoke(D.Target(9),8);
    Exit;
  B10757:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10769); goto B10769 end else begin D.Step(10763); goto B10763 end;
  B10763:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10769:
    v1 := D.Global(15);
    D.ResultWord(v1);
    D.ResultWord(128);
    PC := 10775;
    D.Enter(59,D.Frame^);
    Exit;
  B10775:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10789); goto B10789 end else begin D.Step(10781); goto B10781 end;
  B10781:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10787:
    begin D.Step(10798); goto B10798 end;
  B10789:
    v1 := D.Words[D.Global(15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    PC := 10798;
    D.Invoke(D.Target(3),6);
    Exit;
  B10798:
    v1 := D.Global(17);
    D.ResultWord(v1);
    D.ResultWord(128);
    PC := 10804;
    D.Enter(59,D.Frame^);
    Exit;
  B10804:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10818); goto B10818 end else begin D.Step(10810); goto B10810 end;
  B10810:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10816:
    begin D.Step(10826); goto B10826 end;
  B10818:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 10826;
    D.Invoke(D.Target(3),5);
    Exit;
  B10826:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(12)] := 4476503;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    v1 := D.ExternalWord(D.Target(9),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(4)] := v2;
    v3 := D.ExternalWord(D.Target(9),4);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(16)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Global(6)] := v6;
    v7 := D.Words[D.Global(14)];
    D.Words[D.Global(19)] := v7;
    v8 := D.Words[D.Global(16)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Global(19)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v12)+8)] := 0;
    v13 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v13)+0)] := 0;
    v14 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v14)+3)] := 0;
    v15 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v15)+9)] := 0;
    v16 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v16)+4)] := 0;
    v17 := D.Words[D.Global(19)];
    v18 := D.ExternalWord(D.Target(9),4);
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+2)];
    D.Words[D.Check(Int64(v17)+6)] := v19;
    v20 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v20)+5)] := 0;
    v21 := D.Words[D.Global(19)];
    v22 := D.ExternalWord(D.Target(9),4);
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.Words[D.Check(Int64(v21)+7)] := v23;
    D.Words[D.Global(9)] := 2147483520;
    v24 := D.Global(18);
    D.ResultWord(v24);
    PC := 10916;
    D.Enter(1,D.Frame^);
    Exit;
  B10916:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 10921;
    D.Enter(22,D.Frame^);
    Exit;
  B10921:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10926;
    D.Enter(7,D.Frame^);
    Exit;
  B10926:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10931;
    D.Enter(6,D.Frame^);
    Exit;
  B10931:
    v1 := D.Words[D.Global(18)];
    v2 := D.Token(0,66);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10938;
    D.Enter(23,D.Frame^);
    Exit;
  B10938:
    v1 := D.Words[D.Global(18)];
    v2 := D.Token(0,66);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10945;
    D.Enter(24,D.Frame^);
    Exit;
  B10945:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 10948;
    D.Enter(3,D.Frame^);
    Exit;
  B10948:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(9)] := v1;
    D.Words[D.Global(13)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    356..367: Routine55;
    369..380: Routine56;
    382..382: Routine57;
    388..388: Routine58;
    394..415: Routine59;
    416..436: Routine60;
    437..694: Routine61;
    695..1165: Routine62;
    1167..1813: Routine63;
    1815..1893: Routine64;
    1894..1964: Routine65;
    1965..1999: Routine66;
    2002..2062: Routine67;
    2063..2123: Routine68;
    2124..2163: Routine69;
    2186..2242: Routine70;
    2243..2299: Routine71;
    2300..2372: Routine72;
    2387..2442: Routine74;
    2443..2607: Routine73;
    2622..2785: Routine1;
    2788..2843: Routine2;
    2847..2893: Routine76;
    2894..3054: Routine77;
    3055..3178: Routine75;
    3184..3229: Routine78;
    3230..3477: Routine79;
    3478..3728: Routine80;
    3729..3972: Routine81;
    3973..4219: Routine82;
    4220..4509: Routine83;
    4510..4801: Routine84;
    4802..4873: Routine3;
    4876..4956: Routine4;
    4959..5190: Routine5;
    5196..5619: Routine6;
    5620..5764: Routine7;
    5765..5831: Routine22;
    5846..5870: Routine23;
    5882..5906: Routine24;
    5926..5950: Routine25;
    5962..5996: Routine26;
    6008..6122: Routine8;
    6144..6224: Routine10;
    6225..6310: Routine11;
    6311..6393: Routine9;
    6395..6548: Routine13;
    6549..6713: Routine12;
    6714..6776: Routine15;
    6779..6849: Routine14;
    6860..6898: Routine16;
    6899..6956: Routine17;
    6957..7033: Routine18;
    7044..7114: Routine19;
    7115..7144: Routine20;
    7149..7178: Routine21;
    7183..7205: Routine27;
    7217..7755: Routine85;
    7756..7854: Routine86;
    7867..7925: Routine87;
    7936..8031: Routine28;
    8032..8171: Routine31;
    8172..8190: Routine29;
    8193..8316: Routine32;
    8317..8432: Routine33;
    8433..8540: Routine34;
    8541..8661: Routine35;
    8666..8807: Routine36;
    8808..8949: Routine37;
    8950..9107: Routine38;
    9108..9330: Routine39;
    9331..9521: Routine30;
    9527..9650: Routine40;
    9651..9750: Routine45;
    9751..9850: Routine46;
    9851..9976: Routine41;
    9977..10111: Routine42;
    10112..10238: Routine43;
    10239..10346: Routine44;
    10347..10518: Routine50;
    10520..10559: Routine88;
    10564..10599: Routine48;
    10604..10629: Routine47;
    10634..10659: Routine49;
    10664..10692: Routine51;
    10696..10705: Routine52;
    10706..10715: Routine53;
    10716..10725: Routine54;
    10726..10948: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

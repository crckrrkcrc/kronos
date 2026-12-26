unit ExAot723_libwindows6;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libwindows6.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init723(var Image: TCodeModule);
procedure Run723(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init723(var Image: TCodeModule);
  const DataBytes: array[0..263] of Byte = (
    108,105,98,87,105,110,100,111,119,115,0,0,193,12,0,0,193,12,0,0,193,12,0,0,193,12,0,0,195,12,0,0,
    195,12,0,0,195,12,0,0,195,12,0,0,197,12,0,0,197,12,0,0,197,12,0,0,197,12,0,0,199,12,0,0,
    199,12,0,0,199,12,0,0,199,12,0,0,155,13,0,0,134,0,0,0,35,1,0,0,3,4,0,0,48,4,0,0,
    66,4,0,0,108,5,0,0,211,5,0,0,94,7,0,0,39,6,0,0,171,9,0,0,200,10,0,0,238,8,0,0,
    242,12,0,0,18,13,0,0,71,12,0,0,75,12,0,0,156,12,0,0,132,0,0,0,200,7,0,0,95,1,0,0,
    68,2,0,0,179,3,0,0,221,2,0,0,126,4,0,0,124,6,0,0,33,9,0,0,91,9,0,0,147,9,0,0,
    114,10,0,0,209,12,0,0,175,12,0,0,53,13,0,0,29,0,0,0,25,0,0,0,28,0,0,0,25,0,0,0,
    27,0,0,0,25,0,0,0,26,0,0,0,48,0,0,0,24,0,0,0,6,0,0,0,23,0,0,0,6,0,0,0,
    22,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'libWindows'; Path := Name+'.pas';
    Pool := 19; Procs := 33; Code := Procs;
    Multi := 7; Extra := 140;
    Globals := 38; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 543;
    Imports[2].Target := 544;
    Imports[3].Target := 869;
    Imports[4].Target := 55;
  end end;

procedure Run723(var PC: Integer; const D: TDirectContext);
  procedure Routine18;
  label B132;
  begin
    case PC of
      132: goto B132;
    else D.Trap('invalid continuation') end;
  B132:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B134, B160, B162, B167, B174, B178, B185, B192, B196;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      134: goto B134;
      160: goto B160;
      162: goto B162;
      167: goto B167;
      174: goto B174;
      178: goto B178;
      185: goto B185;
      192: goto B192;
      196: goto B196;
    else D.Trap('invalid continuation') end;
  B134:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Reserve(78);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v8) * (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v11);
    PC := 160;
    D.Invoke(D.Target(4),1);
    Exit;
  B160:
    v1 := D.Argument();
    if v1=0 then begin D.Step(178); goto B178 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(174); goto B174 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 174;
    D.Invoke(D.Target(3),2);
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 178;
    D.Invoke(D.Target(4),4);
    Exit;
  B178:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 185;
    D.Invoke(D.Target(3),1);
    Exit;
  B185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 192;
    D.Invoke(D.Target(3),1);
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 196;
    D.Invoke(D.Target(4),2);
    Exit;
  B196:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    D.Words[D.Check(Int64(v11)+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v15)+14)] := 0;
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v16)+16)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v17)+17)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+15)];
    D.Words[D.Check(Int64(v19)+0)] := 0;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(Int64(v20)+15)];
    v22 := LongInt(Int64(v21) + (1));
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(Int64(v23)+15)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := LongInt(Int64(v25) - (1));
    D.ForwardWords(v22,v24,v26);
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := -(1);
    D.Words[D.Check(Int64(v27)+4)] := v28;
    v29 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v29)+5)] := 0;
    v30 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v30)+6)] := 0;
    v31 := D.Words[D.Check(D.Frame^+8)];
    v32 := D.Token(0,18);
    D.Words[D.Check(Int64(v31)+18)] := v32;
    v33 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v33)+19)] := 2147483520;
    v34 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v34)+10)] := 0;
    v35 := D.Words[D.Check(D.Frame^+8)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := LongInt(Int64(v36) - (1));
    D.Words[D.Check(Int64(v35)+11)] := v37;
    v38 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v38)+12)] := 0;
    v39 := D.Words[D.Check(D.Frame^+8)];
    v40 := D.Words[D.Check(D.Frame^+4)];
    v41 := LongInt(Int64(v40) - (1));
    D.Words[D.Check(Int64(v39)+13)] := v41;
    v42 := D.Words[D.Check(D.Frame^+8)];
    v43 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v42)+20)] := v43;
    v44 := D.Global(25);
    Inc(D.Words[D.Check(v44)],1);
    v45 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v45);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B291, B300, B301, B308, B311, B324, B327, B330, B344, B350;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      291: goto B291;
      300: goto B300;
      301: goto B301;
      308: goto B308;
      311: goto B311;
      324: goto B324;
      327: goto B327;
      330: goto B330;
      344: goto B344;
      350: goto B350;
    else D.Trap('invalid continuation') end;
  B291:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(301); goto B301 end else begin D.Step(300); goto B300 end;
  B300:
    D.ReturnFrame();
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(311); goto B311 end else begin D.Step(308); goto B308 end;
  B308:
    D.Trap('TRAP 72');
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v6) * (v9));
    v11 := Ord(v3 <> v10);
    if v11=0 then begin D.Step(327); goto B327 end else begin D.Step(324); goto B324 end;
  B324:
    D.Trap('TRAP 72');
    Exit;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 330;
    D.Enter(6,D.Frame^);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (15));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 344;
    D.Invoke(D.Target(3),2);
    Exit;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 350;
    D.Invoke(D.Target(3),2);
    Exit;
  B350:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B351, B359, B366, B371, B378, B385, B389, B396, B400, B405, B408, B410, B411, B466, B482, B526, B527, B579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      351: goto B351;
      359: goto B359;
      366: goto B366;
      371: goto B371;
      378: goto B378;
      385: goto B385;
      389: goto B389;
      396: goto B396;
      400: goto B400;
      405: goto B405;
      408: goto B408;
      410: goto B410;
      411: goto B411;
      466: goto B466;
      482: goto B482;
      526: goto B526;
      527: goto B527;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B351:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(366); goto B366 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(378); goto B378 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(389); goto B389 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(400); goto B400 end else begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(408); goto B408 end end else begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Argument();
    if v1=0 then begin D.Step(411); goto B411 end else begin D.Step(410); goto B410 end;
  B410:
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v1) + (v7));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) * (v20));
    v22 := LongInt(Int64(v10) + (v21));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    D.Words[D.Check(D.Frame^+9)] := v24;
    v25 := LongInt(Int64(v24) + (v24));
    D.Words[D.Check(D.Frame^+10)] := v25;
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := LongInt(Int64(v25) + (v26));
    D.Words[D.Check(D.Frame^+11)] := v27;
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v28;
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(Int64(v30)+8)];
    v32 := LongInt(Int64(v29) - (v31));
    D.Words[D.Check(D.Frame^+12)] := v32;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := v32 or (v33);
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := v35 and (31);
    v37 := v34 or (v36);
    v38 := Ord(v37=0);
    if v38=0 then begin D.Step(527); goto B527 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := SarLongInt(v2,5 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := SarLongInt(v6,5 and 31);
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Global(10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v6,v9,v10);
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Global(11)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v13,v16,v17);
    v18 := D.Words[D.Check(D.Frame^+15)];
    v19 := D.Words[D.Global(12)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v21) + (v22));
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v20,v23,v24);
    v25 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Check(D.Frame^+15);
    v27 := D.Words[D.Global(9)];
    Dec(D.Words[D.Check(v26)],v27);
    v28 := D.Check(D.Frame^+14);
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    Dec(D.Words[D.Check(v28)],v30);
    v31 := D.Words[D.Check(D.Frame^+13)];
    v32 := Ord(v31=0);
    if v32=0 then begin D.Step(482); goto B482 end else begin D.Step(526); goto B526 end;
  B526:
    D.ReturnFrame();
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.BitTransfer(False);
    v15 := D.Words[D.Check(D.Frame^+15)];
    v16 := D.Words[D.Global(11)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) + (v20));
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.BitTransfer(False);
    v24 := D.Words[D.Check(D.Frame^+15)];
    v25 := D.Words[D.Global(12)];
    v26 := LongInt(Int64(v24) + (v25));
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(D.Frame^+14)];
    v29 := D.Words[D.Check(D.Frame^+11)];
    v30 := LongInt(Int64(v28) + (v29));
    v31 := D.Words[D.Check(D.Frame^+12)];
    v32 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    D.ResultWord(v30);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.BitTransfer(False);
    v33 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Check(D.Frame^+15);
    v35 := D.Words[D.Global(9)];
    Dec(D.Words[D.Check(v34)],v35);
    v36 := D.Check(D.Frame^+14);
    v37 := D.Words[D.Check(D.Frame^+8)];
    v38 := D.Words[D.Check(Int64(v37)+2)];
    Dec(D.Words[D.Check(v36)],v38);
    v39 := D.Words[D.Check(D.Frame^+13)];
    v40 := Ord(v39=0);
    if v40=0 then begin D.Step(527); goto B527 end else begin D.Step(579); goto B579 end;
  B579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B580, B588, B595, B600, B607, B614, B618, B625, B629, B634, B637, B639, B640, B652, B679, B686, B697, B710, B718, B732;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      580: goto B580;
      588: goto B588;
      595: goto B595;
      600: goto B600;
      607: goto B607;
      614: goto B614;
      618: goto B618;
      625: goto B625;
      629: goto B629;
      634: goto B634;
      637: goto B637;
      639: goto B639;
      640: goto B640;
      652: goto B652;
      679: goto B679;
      686: goto B686;
      697: goto B697;
      710: goto B710;
      718: goto B718;
      732: goto B732;
    else D.Trap('invalid continuation') end;
  B580:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(595); goto B595 end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(607); goto B607 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(618); goto B618 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(629); goto B629 end else begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(637); goto B637 end end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(640); goto B640 end else begin D.Step(639); goto B639 end;
  B639:
    D.ReturnFrame();
    Exit;
  B640:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v1) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    begin D.Step(652); goto B652 end;
  B652:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.BitTransfer(False);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(14)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.BitTransfer(False);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Global(11)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Global(14)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.BitTransfer(False);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := v17 and (1);
    if v18=0 then begin D.Step(710); goto B710 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (3);
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(697); goto B697 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.BitTransfer(False);
    begin D.Step(718); goto B718 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.BitTransfer(False);
    begin D.Step(718); goto B718 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.BitTransfer(False);
    begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Global(9)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(652); goto B652 end else begin D.Step(732); goto B732 end;
  B732:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B733, B740, B748, B749, B758, B768, B769, B778, B788, B789, B797, B807, B808, B816, B826, B827, B833, B846, B856, B869, B871, B877, B890, B901, B923, B936, B946;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      733: goto B733;
      740: goto B740;
      748: goto B748;
      749: goto B749;
      758: goto B758;
      768: goto B768;
      769: goto B769;
      778: goto B778;
      788: goto B788;
      789: goto B789;
      797: goto B797;
      807: goto B807;
      808: goto B808;
      816: goto B816;
      826: goto B826;
      827: goto B827;
      833: goto B833;
      846: goto B846;
      856: goto B856;
      869: goto B869;
      871: goto B871;
      877: goto B877;
      890: goto B890;
      901: goto B901;
      923: goto B923;
      936: goto B936;
      946: goto B946;
    else D.Trap('invalid continuation') end;
  B733:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(749); goto B749 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 748;
    D.Enter(20,D.Frame^);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(769); goto B769 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 768;
    D.Enter(23,v7);
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  B769:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(789); goto B789 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 788;
    D.Enter(23,v7);
    Exit;
  B788:
    D.ReturnFrame();
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(808); goto B808 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 807;
    D.Enter(23,v7);
    Exit;
  B807:
    D.ReturnFrame();
    Exit;
  B808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(827); goto B827 end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 826;
    D.Enter(23,v7);
    Exit;
  B826:
    D.ReturnFrame();
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(856); goto B856 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 846;
    D.Enter(23,v10);
    Exit;
  B846:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(871); goto B871 end else begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(890); goto B890 end else begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 890;
    D.Enter(23,v10);
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(923); goto B923 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 923;
    D.Enter(23,v19);
    Exit;
  B923:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(946); goto B946 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 946;
    D.Enter(23,v7);
    Exit;
  B946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B947, B957, B958, B962, B971, B981, B988, B1000, B1004, B1005, B1017, B1020, B1026;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      947: goto B947;
      957: goto B957;
      958: goto B958;
      962: goto B962;
      971: goto B971;
      981: goto B981;
      988: goto B988;
      1000: goto B1000;
      1004: goto B1004;
      1005: goto B1005;
      1017: goto B1017;
      1020: goto B1020;
      1026: goto B1026;
    else D.Trap('invalid continuation') end;
  B947:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(958); goto B958 end else begin D.Step(957); goto B957 end;
  B957:
    D.ReturnFrame();
    Exit;
  B958:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1000); goto B1000 end end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1000); goto B1000 end end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(1000); goto B1000 end end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1000); goto B1000 end end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Int64(v1) - (6));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 < v8);
    D.ResultWord(v9);
    begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1004); goto B1004 end;
  B1004:
    PC := 1005;
    D.Enter(12,D.Frame^);
    Exit;
  B1005:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1017;
    D.Enter(23,D.Frame^);
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1026;
    D.Enter(19,D.Frame^);
    Exit;
  B1026:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1027, B1037, B1042, B1048, B1056, B1061, B1066, B1071;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1027: goto B1027;
      1037: goto B1037;
      1042: goto B1042;
      1048: goto B1048;
      1056: goto B1056;
      1061: goto B1061;
      1066: goto B1066;
      1071: goto B1071;
    else D.Trap('invalid continuation') end;
  B1027:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(22)];
    D.ResultWord(v4);
    PC := 1037;
    D.Invoke(D.Target(5),19);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1066;
    D.Enter(22,D.Frame^);
    Exit;
  B1066:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1071;
    D.Invoke(D.Target(5),20);
    Exit;
  B1071:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1072, B1078, B1084, B1089;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1072: goto B1072;
      1078: goto B1078;
      1084: goto B1084;
      1089: goto B1089;
    else D.Trap('invalid continuation') end;
  B1072:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v2);
    PC := 1078;
    D.Invoke(D.Target(5),19);
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1084;
    D.Enter(22,D.Frame^);
    Exit;
  B1084:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1089;
    D.Invoke(D.Target(5),20);
    Exit;
  B1089:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1090, B1096, B1098, B1100, B1101, B1106, B1111, B1133, B1144, B1149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1090: goto B1090;
      1096: goto B1096;
      1098: goto B1098;
      1100: goto B1100;
      1101: goto B1101;
      1106: goto B1106;
      1111: goto B1111;
      1133: goto B1133;
      1144: goto B1144;
      1149: goto B1149;
    else D.Trap('invalid continuation') end;
  B1090:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1098); goto B1098 end end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.ResultWord(v2);
    begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1100); goto B1100 end;
  B1100:
    D.ReturnFrame();
    Exit;
  B1101:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1106;
    D.Invoke(D.Target(5),19);
    Exit;
  B1106:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    D.Words[D.Check(Int64(v3)+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+17)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+17)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+16)] := v11;
    begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+14)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 1144;
    D.Enter(22,D.Frame^);
    Exit;
  B1144:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1149;
    D.Invoke(D.Target(5),20);
    Exit;
  B1149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1150, B1160, B1166, B1167, B1176, B1178, B1187, B1195, B1196, B1205, B1213, B1214, B1222, B1230, B1231, B1239, B1247, B1248, B1254, B1265, B1275, B1288, B1290, B1296, B1307, B1312, B1314, B1325, B1345, B1353, B1357, B1366, B1379, B1387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1150: goto B1150;
      1160: goto B1160;
      1166: goto B1166;
      1167: goto B1167;
      1176: goto B1176;
      1178: goto B1178;
      1187: goto B1187;
      1195: goto B1195;
      1196: goto B1196;
      1205: goto B1205;
      1213: goto B1213;
      1214: goto B1214;
      1222: goto B1222;
      1230: goto B1230;
      1231: goto B1231;
      1239: goto B1239;
      1247: goto B1247;
      1248: goto B1248;
      1254: goto B1254;
      1265: goto B1265;
      1275: goto B1275;
      1288: goto B1288;
      1290: goto B1290;
      1296: goto B1296;
      1307: goto B1307;
      1312: goto B1312;
      1314: goto B1314;
      1325: goto B1325;
      1345: goto B1345;
      1353: goto B1353;
      1357: goto B1357;
      1366: goto B1366;
      1379: goto B1379;
      1387: goto B1387;
    else D.Trap('invalid continuation') end;
  B1150:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1167); goto B1167 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1166;
    D.Enter(21,D.Frame^);
    Exit;
  B1166:
    D.ReturnFrame();
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1176); goto B1176 end;
  B1176:
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1195;
    D.Enter(24,v6);
    Exit;
  B1195:
    D.ReturnFrame();
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1213;
    D.Enter(24,v6);
    Exit;
  B1213:
    D.ReturnFrame();
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1230;
    D.Enter(24,v6);
    Exit;
  B1230:
    D.ReturnFrame();
    Exit;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1247;
    D.Enter(24,v6);
    Exit;
  B1247:
    D.ReturnFrame();
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1275); goto B1275 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1265;
    D.Enter(24,v9);
    Exit;
  B1265:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1290); goto B1290 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1307;
    D.Enter(24,v9);
    Exit;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1314); goto B1314 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1345;
    D.Enter(24,v18);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(1357); goto B1357 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1366;
    D.Enter(20,D.Frame^);
    Exit;
  B1366:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1387;
    D.Enter(24,v6);
    Exit;
  B1387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1388, B1396, B1399, B1401, B1402, B1407, B1411, B1417, B1420, B1425, B1429, B1434, B1438, B1454, B1473, B1479, B1485, B1490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1388: goto B1388;
      1396: goto B1396;
      1399: goto B1399;
      1401: goto B1401;
      1402: goto B1402;
      1407: goto B1407;
      1411: goto B1411;
      1417: goto B1417;
      1420: goto B1420;
      1425: goto B1425;
      1429: goto B1429;
      1434: goto B1434;
      1438: goto B1438;
      1454: goto B1454;
      1473: goto B1473;
      1479: goto B1479;
      1485: goto B1485;
      1490: goto B1490;
    else D.Trap('invalid continuation') end;
  B1388:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1399); goto B1399 end end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1402); goto B1402 end else begin D.Step(1401); goto B1401 end;
  B1401:
    D.ReturnFrame();
    Exit;
  B1402:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1407;
    D.Invoke(D.Target(5),19);
    Exit;
  B1407:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1411;
    D.Enter(12,D.Frame^);
    Exit;
  B1411:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1417); goto B1417 end;
  B1417:
    D.Words[D.Global(21)] := 2147483520;
    begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1434); goto B1434 end;
  B1434:
    D.Words[D.Global(2)] := 2147483520;
    begin D.Step(1454); goto B1454 end;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.Words[D.Check(Int64(v2)+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+16)];
    D.Words[D.Check(Int64(v6)+16)] := v8;
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+17)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1473;
    D.Enter(24,D.Frame^);
    Exit;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1485;
    D.Enter(19,D.Frame^);
    Exit;
  B1485:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1490;
    D.Invoke(D.Target(5),20);
    Exit;
  B1490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1491, B1499, B1500, B1505, B1510, B1514, B1560, B1563, B1569, B1574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1491: goto B1491;
      1499: goto B1499;
      1500: goto B1500;
      1505: goto B1505;
      1510: goto B1510;
      1514: goto B1514;
      1560: goto B1560;
      1563: goto B1563;
      1569: goto B1569;
      1574: goto B1574;
    else D.Trap('invalid continuation') end;
  B1491:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1499); goto B1499 end;
  B1499:
    D.ReturnFrame();
    Exit;
  B1500:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1505;
    D.Invoke(D.Target(5),19);
    Exit;
  B1505:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1514;
    D.Enter(12,D.Frame^);
    Exit;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.Words[D.Check(Int64(v2)+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+16)];
    D.Words[D.Check(Int64(v6)+16)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+16)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(Int64(v12)+17)];
    D.Words[D.Check(Int64(v11)+17)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+16)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+17)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+17)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+16)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    D.ResultWord(v21);
    D.ResultWord(0);
    D.ResultWord(v23);
    PC := 1560;
    D.Enter(22,D.Frame^);
    Exit;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1563); goto B1563 end;
  B1563:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1569;
    D.Enter(19,D.Frame^);
    Exit;
  B1569:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1574;
    D.Invoke(D.Target(5),20);
    Exit;
  B1574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1575, B1585, B1587, B1592, B1594, B1599, B1603, B1613, B1623, B1633, B1643, B1647, B1653, B1658;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1575: goto B1575;
      1585: goto B1585;
      1587: goto B1587;
      1592: goto B1592;
      1594: goto B1594;
      1599: goto B1599;
      1603: goto B1603;
      1613: goto B1613;
      1623: goto B1623;
      1633: goto B1633;
      1643: goto B1643;
      1647: goto B1647;
      1653: goto B1653;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1575:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1585); goto B1585 end;
  B1585:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1587:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1592;
    D.Invoke(D.Target(5),19);
    Exit;
  B1592:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1599); goto B1599 end;
  B1599:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1653); goto B1653 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 < v7);
    if v8=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 < v7);
    if v8=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1643); goto B1643 end;
  B1643:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1653); goto B1653 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1594); goto B1594 end;
  B1653:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1658;
    D.Invoke(D.Target(5),20);
    Exit;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1660, B1671, B1672, B1685, B1693, B1694, B1703, B1711, B1712, B1720, B1728, B1729, B1737, B1745, B1746, B1752, B1763, B1773, B1786, B1788, B1794, B1805, B1810, B1812, B1823, B1843, B1851, B1855, B1864, B1877, B1885;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1660: goto B1660;
      1671: goto B1671;
      1672: goto B1672;
      1685: goto B1685;
      1693: goto B1693;
      1694: goto B1694;
      1703: goto B1703;
      1711: goto B1711;
      1712: goto B1712;
      1720: goto B1720;
      1728: goto B1728;
      1729: goto B1729;
      1737: goto B1737;
      1745: goto B1745;
      1746: goto B1746;
      1752: goto B1752;
      1763: goto B1763;
      1773: goto B1773;
      1786: goto B1786;
      1788: goto B1788;
      1794: goto B1794;
      1805: goto B1805;
      1810: goto B1810;
      1812: goto B1812;
      1823: goto B1823;
      1843: goto B1843;
      1851: goto B1851;
      1855: goto B1855;
      1864: goto B1864;
      1877: goto B1877;
      1885: goto B1885;
    else D.Trap('invalid continuation') end;
  B1660:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1671); goto B1671 end;
  B1671:
    D.ReturnFrame();
    Exit;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 >= v8);
    if v9=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1693;
    D.Enter(25,v6);
    Exit;
  B1693:
    D.ReturnFrame();
    Exit;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1711;
    D.Enter(25,v6);
    Exit;
  B1711:
    D.ReturnFrame();
    Exit;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1728;
    D.Enter(25,v6);
    Exit;
  B1728:
    D.ReturnFrame();
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1746); goto B1746 end else begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1745;
    D.Enter(25,v6);
    Exit;
  B1745:
    D.ReturnFrame();
    Exit;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1763;
    D.Enter(25,v9);
    Exit;
  B1763:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(1773); goto B1773 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1788); goto B1788 end else begin D.Step(1786); goto B1786 end;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1794); goto B1794 end;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1805;
    D.Enter(25,v9);
    Exit;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1812); goto B1812 end;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(1851); goto B1851 end else begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1843;
    D.Enter(25,v18);
    Exit;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(1855); goto B1855 end;
  B1851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1864;
    D.Enter(20,D.Frame^);
    Exit;
  B1864:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1885;
    D.Enter(25,v6);
    Exit;
  B1885:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1886, B1894, B1895, B1900, B1907, B1911, B1916, B1920, B1925, B1928, B1977, B1980, B1986, B1991;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      1886: goto B1886;
      1894: goto B1894;
      1895: goto B1895;
      1900: goto B1900;
      1907: goto B1907;
      1911: goto B1911;
      1916: goto B1916;
      1920: goto B1920;
      1925: goto B1925;
      1928: goto B1928;
      1977: goto B1977;
      1980: goto B1980;
      1986: goto B1986;
      1991: goto B1991;
    else D.Trap('invalid continuation') end;
  B1886:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1894); goto B1894 end;
  B1894:
    D.ReturnFrame();
    Exit;
  B1895:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1900;
    D.Invoke(D.Target(5),19);
    Exit;
  B1900:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1986); goto B1986 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1911;
    D.Enter(12,D.Frame^);
    Exit;
  B1911:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1920); goto B1920 end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1925); goto B1925 end;
  B1925:
    D.Trap('TRAP 72');
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.Words[D.Check(Int64(v2)+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+16)];
    D.Words[D.Check(Int64(v6)+16)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+16)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(Int64(v12)+17)];
    D.Words[D.Check(Int64(v11)+17)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+16)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+17)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+17)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+16)] := v19;
    v20 := D.Words[D.Global(2)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+9)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    D.ResultWord(v20);
    D.ResultWord(v22);
    D.ResultWord(v24);
    D.ResultWord(v26);
    D.ResultWord(v28);
    PC := 1977;
    D.Enter(25,D.Frame^);
    Exit;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1986); goto B1986 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1986;
    D.Enter(19,D.Frame^);
    Exit;
  B1986:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1991;
    D.Invoke(D.Target(5),20);
    Exit;
  B1991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1992, B2001, B2006, B2008, B2009, B2014, B2017, B2019, B2020, B2025, B2041, B2081, B2083, B2089, B2095, B2101, B2102, B2131, B2186, B2188, B2221, B2276;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1992: goto B1992;
      2001: goto B2001;
      2006: goto B2006;
      2008: goto B2008;
      2009: goto B2009;
      2014: goto B2014;
      2017: goto B2017;
      2019: goto B2019;
      2020: goto B2020;
      2025: goto B2025;
      2041: goto B2041;
      2081: goto B2081;
      2083: goto B2083;
      2089: goto B2089;
      2095: goto B2095;
      2101: goto B2101;
      2102: goto B2102;
      2131: goto B2131;
      2186: goto B2186;
      2188: goto B2188;
      2221: goto B2221;
      2276: goto B2276;
    else D.Trap('invalid continuation') end;
  B1992:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2006); goto B2006 end end else begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2009); goto B2009 end else begin D.Step(2008); goto B2008 end;
  B2008:
    D.ReturnFrame();
    Exit;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 5);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2017); goto B2017 end end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2019); goto B2019 end;
  B2019:
    D.ReturnFrame();
    Exit;
  B2020:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2025); goto B2025 end;
  B2025:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := LongInt(Int64(v4) * (v8));
    v10 := LongInt(Int64(v3) + (v9));
    D.Words[D.Check(D.Frame^+8)] := v10;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.BitField(False);
    v5 := D.Argument();
    v6 := D.Argument();
    v7 := D.Argument();
    D.Words[D.Check(Int64(v7)+(v6))] := v5;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(24)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>5) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    v13 := D.Words[D.Global(23)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if (v14<0) or (v14>5) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := v12 xor (v15);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(13);
    D.ResultWord(v16);
    D.BitField(True);
    v17 := D.Check(D.Frame^+8);
    v18 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v17)],v18);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Check(D.Frame^+6)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := Ord(v20 > v21);
    if v22=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2081); goto B2081 end;
  B2081:
    begin D.Step(2276); goto B2276 end;
  B2083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(19)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2089); goto B2089 end;
  B2089:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2095); goto B2095 end;
  B2095:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2101); goto B2101 end;
  B2101:
    D.ReturnFrame();
    Exit;
  B2102:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Global(19)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := LongInt(Int64(v4) * (v8));
    v10 := LongInt(Int64(v3) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(13)];
    v12 := D.Words[D.Global(10)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Global(9)];
    v15 := D.Words[D.Global(8)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := LongInt(Int64(v14) * (v18));
    v20 := LongInt(Int64(v13) + (v19));
    D.Words[D.Check(D.Frame^+8)] := v20;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Global(24)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>5) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    D.BitField(False);
    v12 := D.Argument();
    v13 := D.Argument();
    v14 := D.Argument();
    D.Words[D.Check(Int64(v14)+(v13))] := v12;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(24)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    if (v18<0) or (v18>5) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Global(23)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v21<0) or (v21>5) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(v21))];
    v23 := v19 xor (v22);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(13);
    D.ResultWord(v23);
    D.BitField(True);
    v24 := D.Check(D.Frame^+8);
    v25 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v24)],v25);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := LongInt(Int64(v26) + (1));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v27 > v28);
    if v29=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2186); goto B2186 end;
  B2186:
    begin D.Step(2276); goto B2276 end;
  B2188:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Global(19)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Global(9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v3) + (v10));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Global(13)];
    v13 := D.Words[D.Global(10)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Global(8)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := LongInt(Int64(v18) + (5));
    v20 := D.Words[D.Global(9)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v14) + (v21));
    D.Words[D.Check(D.Frame^+8)] := v22;
    D.Words[D.Check(D.Frame^+6)] := 5;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Global(9)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Global(24)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>5) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    D.BitField(False);
    v12 := D.Argument();
    v13 := D.Argument();
    v14 := D.Argument();
    D.Words[D.Check(Int64(v14)+(v13))] := v12;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(24)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    if (v18<0) or (v18>5) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Global(23)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v21<0) or (v21>5) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(v21))];
    v23 := v19 xor (v22);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(13);
    D.ResultWord(v23);
    D.BitField(True);
    v24 := D.Check(D.Frame^+8);
    v25 := D.Words[D.Global(9)];
    Dec(D.Words[D.Check(v24)],v25);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := LongInt(Int64(v26) - (1));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v27 < v28);
    if v29=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2276); goto B2276 end;
  B2276:
    D.Words[D.Global(20)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(19)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2286, B2292, B2309, B2333, B2336;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2286: goto B2286;
      2292: goto B2292;
      2309: goto B2309;
      2333: goto B2333;
      2336: goto B2336;
    else D.Trap('invalid continuation') end;
  B2286:
    D.Reserve(3);
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Global(19)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Global(9)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v3) + (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 5;
    begin D.Step(2309); goto B2309 end;
  B2309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Check(D.Frame^+5);
    v7 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2309); goto B2309 end else begin D.Step(2333); goto B2333 end;
  B2333:
    D.Words[D.Global(20)] := 0;
    begin D.Step(2336); goto B2336 end;
  B2336:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2337, B2346, B2356, B2360, B2365, B2367, B2372, B2374, B2381, B2385, B2390, B2394;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2337: goto B2337;
      2346: goto B2346;
      2356: goto B2356;
      2360: goto B2360;
      2365: goto B2365;
      2367: goto B2367;
      2372: goto B2372;
      2374: goto B2374;
      2381: goto B2381;
      2385: goto B2385;
      2390: goto B2390;
      2394: goto B2394;
    else D.Trap('invalid continuation') end;
  B2337:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    if v3=0 then begin D.Step(2356); goto B2356 end else begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(2360); goto B2360 end;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v2;
    begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2365); goto B2365 end;
  B2365:
    D.Words[D.Global(5)] := 0;
    begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 5);
    if v2=0 then begin D.Step(2374); goto B2374 end else begin D.Step(2372); goto B2372 end;
  B2372:
    D.Words[D.Global(6)] := 5;
    begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (13));
    D.Words[D.Global(5)] := v2;
    begin D.Step(2385); goto B2385 end;
  B2385:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2390); goto B2390 end;
  B2390:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(6)] := v2;
    begin D.Step(2394); goto B2394 end;
  B2394:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2395, B2406, B2408, B2414, B2423, B2429, B2438, B2440, B2449;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2395: goto B2395;
      2406: goto B2406;
      2408: goto B2408;
      2414: goto B2414;
      2423: goto B2423;
      2429: goto B2429;
      2438: goto B2438;
      2440: goto B2440;
      2449: goto B2449;
    else D.Trap('invalid continuation') end;
  B2395:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2406); goto B2406 end;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2440); goto B2440 end else begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2449); goto B2449 end;
  B2449:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2451, B2457, B2466, B2471, B2474;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2451: goto B2451;
      2457: goto B2457;
      2466: goto B2466;
      2471: goto B2471;
      2474: goto B2474;
    else D.Trap('invalid continuation') end;
  B2451:
    D.SaveValues();
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 2457;
    D.Invoke(D.Target(5),20);
    Exit;
  B2457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2466;
    D.IndirectCall();
    Exit;
  B2466:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 2471;
    D.Invoke(D.Target(5),19);
    Exit;
  B2471:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2474;
    D.Enter(27,v1);
    Exit;
  B2474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2475, B2482, B2484, B2490, B2495, B2498, B2507, B2510, B2515, B2518, B2521, B2525, B2527, B2531, B2537, B2539, B2543, B2545, B2550, B2563, B2565, B2571, B2583, B2585, B2591, B2599, B2611, B2615, B2618, B2624, B2636, B2638, B2644, B2652, B2664, B2668, B2672;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2475: goto B2475;
      2482: goto B2482;
      2484: goto B2484;
      2490: goto B2490;
      2495: goto B2495;
      2498: goto B2498;
      2507: goto B2507;
      2510: goto B2510;
      2515: goto B2515;
      2518: goto B2518;
      2521: goto B2521;
      2525: goto B2525;
      2527: goto B2527;
      2531: goto B2531;
      2537: goto B2537;
      2539: goto B2539;
      2543: goto B2543;
      2545: goto B2545;
      2550: goto B2550;
      2563: goto B2563;
      2565: goto B2565;
      2571: goto B2571;
      2583: goto B2583;
      2585: goto B2585;
      2591: goto B2591;
      2599: goto B2599;
      2611: goto B2611;
      2615: goto B2615;
      2618: goto B2618;
      2624: goto B2624;
      2636: goto B2636;
      2638: goto B2638;
      2644: goto B2644;
      2652: goto B2652;
      2664: goto B2664;
      2668: goto B2668;
      2672: goto B2672;
    else D.Trap('invalid continuation') end;
  B2475:
    D.Reserve(4);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 2482;
    D.Invoke(D.Target(5),19);
    Exit;
  B2482:
    PC := 2484;
    D.Enter(27,D.Frame^);
    Exit;
  B2484:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2490;
    D.Enter(19,D.Frame^);
    Exit;
  B2490:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 2495;
    D.Invoke(D.Target(5),20);
    Exit;
  B2495:
    PC := 2498;
    D.Invoke(D.Target(2),4);
    Exit;
  B2498:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2507;
    D.Invoke(D.Target(2),2);
    Exit;
  B2507:
    PC := 2510;
    D.Invoke(D.Target(2),3);
    Exit;
  B2510:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 2515;
    D.Invoke(D.Target(5),19);
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2525); goto B2525 end end else begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2525); goto B2525 end end else begin D.Step(2521); goto B2521 end;
  B2521:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2531;
    D.Enter(26,D.Frame^);
    Exit;
  B2531:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2543); goto B2543 end else begin D.Step(2537); goto B2537 end;
  B2537:
    PC := 2539;
    D.Enter(27,D.Frame^);
    Exit;
  B2539:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2565); goto B2565 end;
  B2543:
    PC := 2545;
    D.Enter(27,D.Frame^);
    Exit;
  B2545:
    v1 := D.Words[D.Global(21)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2565); goto B2565 end else begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Words[D.Global(21)];
    v2 := -(1000);
    v3 := -(1000);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2563;
    D.Enter(28,D.Frame^);
    Exit;
  B2563:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2565); goto B2565 end;
  B2565:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2571); goto B2571 end;
  B2571:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2583;
    D.Enter(28,D.Frame^);
    Exit;
  B2583:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2591); goto B2591 end;
  B2591:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2611;
    D.Enter(28,D.Frame^);
    Exit;
  B2611:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2585); goto B2585 end;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2618); goto B2618 end;
  B2618:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2624); goto B2624 end;
  B2624:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2636;
    D.Enter(28,D.Frame^);
    Exit;
  B2636:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2638); goto B2638 end;
  B2638:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2652); goto B2652 end;
  B2652:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2664;
    D.Enter(28,D.Frame^);
    Exit;
  B2664:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    begin D.Step(2638); goto B2638 end;
  B2668:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2672;
    D.Enter(19,D.Frame^);
    Exit;
  B2672:
    begin D.Step(2490); goto B2490 end;
  end;
  procedure Routine29;
  label B2674, B2691, B2705, B2717, B2729, B2730;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2674: goto B2674;
      2691: goto B2691;
      2705: goto B2705;
      2717: goto B2717;
      2729: goto B2729;
      2730: goto B2730;
    else D.Trap('invalid continuation') end;
  B2674:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(2705); goto B2705 end else begin D.Step(2691); goto B2691 end;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    begin D.Step(2717); goto B2717 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    begin D.Step(2717); goto B2717 end;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.Graphics(4);
    v6 := D.Argument();
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2729); goto B2729 end;
  B2729:
    D.ReturnFrame();
    Exit;
  B2730:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Global(3)];
    v12 := D.Words[D.Global(13)];
    v13 := D.Words[D.Global(10)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Global(3)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.Graphics(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2760, B2772, B2778, B2782, B2784, B2791, B2796, B2800, B2804, B2809, B2817, B2819, B2825, B2869, B2879, B2888, B2896, B2898, B2904, B2938, B2942, B2950, B2955, B2964, B2974, B2983, B2991, B2994, B3002, B3005, B3010, B3018, B3020, B3026, B3030, B3032, B3041, B3051, B3060, B3068, B3072, B3076, B3080, B3083, B3089, B3107, B3113, B3131, B3137, B3142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2760: goto B2760;
      2772: goto B2772;
      2778: goto B2778;
      2782: goto B2782;
      2784: goto B2784;
      2791: goto B2791;
      2796: goto B2796;
      2800: goto B2800;
      2804: goto B2804;
      2809: goto B2809;
      2817: goto B2817;
      2819: goto B2819;
      2825: goto B2825;
      2869: goto B2869;
      2879: goto B2879;
      2888: goto B2888;
      2896: goto B2896;
      2898: goto B2898;
      2904: goto B2904;
      2938: goto B2938;
      2942: goto B2942;
      2950: goto B2950;
      2955: goto B2955;
      2964: goto B2964;
      2974: goto B2974;
      2983: goto B2983;
      2991: goto B2991;
      2994: goto B2994;
      3002: goto B3002;
      3005: goto B3005;
      3010: goto B3010;
      3018: goto B3018;
      3020: goto B3020;
      3026: goto B3026;
      3030: goto B3030;
      3032: goto B3032;
      3041: goto B3041;
      3051: goto B3051;
      3060: goto B3060;
      3068: goto B3068;
      3072: goto B3072;
      3076: goto B3076;
      3080: goto B3080;
      3083: goto B3083;
      3089: goto B3089;
      3107: goto B3107;
      3113: goto B3113;
      3131: goto B3131;
      3137: goto B3137;
      3142: goto B3142;
    else D.Trap('invalid continuation') end;
  B2760:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2791); goto B2791 end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2782); goto B2782 end end else begin D.Step(2778); goto B2778 end;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2791); goto B2791 end else begin D.Step(2784); goto B2784 end;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2791:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 2796;
    D.Invoke(D.Target(5),19);
    Exit;
  B2796:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2804;
    D.Enter(19,D.Frame^);
    Exit;
  B2804:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2809); goto B2809 end;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2817;
    D.Enter(29,D.Frame^);
    Exit;
  B2817:
    begin D.Step(2991); goto B2991 end;
  B2819:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2825); goto B2825 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+14)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Global(5)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := LongInt(Int64(v19) - (v20));
    D.Words[D.Check(D.Frame^+15)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Global(6)];
    v28 := LongInt(Int64(v26) + (v27));
    v29 := D.Words[D.Check(D.Frame^+12)];
    v30 := LongInt(Int64(v28) - (v29));
    D.Words[D.Check(D.Frame^+16)] := v30;
    v31 := D.Words[D.Check(D.Frame^+13)];
    v32 := D.Words[D.Check(D.Frame^+14)];
    v33 := D.Words[D.Check(D.Frame^+13)];
    v34 := D.Words[D.Check(D.Frame^+16)];
    v35 := LongInt(Int64(v34) - (1));
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v35);
    PC := 2869;
    D.Enter(29,D.Frame^);
    Exit;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2879;
    D.Enter(29,D.Frame^);
    Exit;
  B2879:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2888;
    D.Enter(29,D.Frame^);
    Exit;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2896;
    D.Enter(29,D.Frame^);
    Exit;
  B2896:
    begin D.Step(2991); goto B2991 end;
  B2898:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2991); goto B2991 end else begin D.Step(2904); goto B2904 end;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Global(5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+15)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Global(6)];
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(D.Frame^+16)] := v22;
    v23 := D.Words[D.Check(D.Frame^+15)];
    v24 := LongInt(Int64(v23) - (5));
    v25 := D.Words[D.Check(D.Frame^+13)];
    v26 := Ord(v24 < v25);
    if v26=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2938); goto B2938 end;
  B2938:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2950); goto B2950 end;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+16)] := v2;
    begin D.Step(2955); goto B2955 end;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2964;
    D.Enter(29,D.Frame^);
    Exit;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2974;
    D.Enter(29,D.Frame^);
    Exit;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2983;
    D.Enter(29,D.Frame^);
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2991;
    D.Enter(29,D.Frame^);
    Exit;
  B2991:
    PC := 2994;
    D.Invoke(D.Target(2),4);
    Exit;
  B2994:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3002;
    D.Invoke(D.Target(2),2);
    Exit;
  B3002:
    PC := 3005;
    D.Invoke(D.Target(2),3);
    Exit;
  B3005:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3010); goto B3010 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3018;
    D.Enter(29,D.Frame^);
    Exit;
  B3018:
    begin D.Step(3068); goto B3068 end;
  B3020:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3030); goto B3030 end end else begin D.Step(3026); goto B3026 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2);
    D.ResultWord(v2);
    begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3068); goto B3068 end else begin D.Step(3032); goto B3032 end;
  B3032:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3041;
    D.Enter(29,D.Frame^);
    Exit;
  B3041:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3051;
    D.Enter(29,D.Frame^);
    Exit;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3060;
    D.Enter(29,D.Frame^);
    Exit;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3068;
    D.Enter(29,D.Frame^);
    Exit;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3072;
    D.Enter(26,D.Frame^);
    Exit;
  B3072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3080); goto B3080 end end else begin D.Step(3076); goto B3076 end;
  B3076:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(3080); goto B3080 end;
  B3080:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2800); goto B2800 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3107); goto B3107 end else begin D.Step(3089); goto B3089 end;
  B3089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(Int64(v7)+0)] := v12;
    begin D.Step(3137); goto B3137 end;
  B3107:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3131); goto B3131 end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(6)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(Int64(v7)+0)] := v12;
    begin D.Step(3137); goto B3137 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(3137); goto B3137 end;
  B3137:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 3142;
    D.Invoke(D.Target(5),20);
    Exit;
  B3142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B3143, B3146;
  begin
    case PC of
      3143: goto B3143;
      3146: goto B3146;
    else D.Trap('invalid continuation') end;
  B3143:
    PC := 3146;
    D.Invoke(D.Target(2),4);
    Exit;
  B3146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3147, B3160, B3171, B3179, B3185, B3191, B3194, B3200, B3203, B3211, B3216, B3222, B3227;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3147: goto B3147;
      3160: goto B3160;
      3171: goto B3171;
      3179: goto B3179;
      3185: goto B3185;
      3191: goto B3191;
      3194: goto B3194;
      3200: goto B3200;
      3203: goto B3203;
      3211: goto B3211;
      3216: goto B3216;
      3222: goto B3222;
      3227: goto B3227;
    else D.Trap('invalid continuation') end;
  B3147:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3160;
    D.Invoke(D.Target(2),2);
    Exit;
  B3160:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(2),2);
    if v5=0 then begin D.Step(3179); goto B3179 end else begin D.Step(3171); goto B3171 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(3185); goto B3185 end;
  B3179:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(3185); goto B3185 end;
  B3185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3194); goto B3194 end else begin D.Step(3191); goto B3191 end;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(3194); goto B3194 end;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 5);
    if v3=0 then begin D.Step(3203); goto B3203 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(3203); goto B3203 end;
  B3203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) - (13));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3216); goto B3216 end else begin D.Step(3211); goto B3211 end;
  B3211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (13));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(3216); goto B3216 end;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3227); goto B3227 end else begin D.Step(3222); goto B3222 end;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(3227); goto B3227 end;
  B3227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3228, B3239, B3243, B3246;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3228: goto B3228;
      3239: goto B3239;
      3243: goto B3243;
      3246: goto B3246;
    else D.Trap('invalid continuation') end;
  B3228:
    D.Reserve(3);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3239;
    D.Invoke(D.Target(2),2);
    Exit;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3243;
    D.Enter(26,D.Frame^);
    Exit;
  B3243:
    PC := 3246;
    D.Invoke(D.Target(2),3);
    Exit;
  B3246:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3247, B3262, B3265, B3267, B3269, B3271, B3273, B3277, B3280;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3247: goto B3247;
      3262: goto B3262;
      3265: goto B3265;
      3267: goto B3267;
      3269: goto B3269;
      3271: goto B3271;
      3273: goto B3273;
      3277: goto B3277;
      3280: goto B3280;
    else D.Trap('invalid continuation') end;
  B3247:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (15);
    v5 := Ord((v4>=0) and (v4<=15));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3273); goto B3273 end else begin D.Step(3262); goto B3262 end;
  B3262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3265:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B3267:
    D.ResultWord(13);
    D.ReturnFrame();
    Exit;
  B3269:
    D.ResultWord(14);
    D.ReturnFrame();
    Exit;
  B3271:
    D.ResultWord(12);
    D.ReturnFrame();
    Exit;
  B3273:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3277:
    D.Trap('TRAP 70');
    Exit;
  B3280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3281, B3295, B3300, B3308;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3281: goto B3281;
      3295: goto B3295;
      3300: goto B3300;
      3308: goto B3308;
    else D.Trap('invalid continuation') end;
  B3281:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(2031632) + (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3295;
    D.Enter(31,D.Frame^);
    Exit;
  B3295:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 3300;
    D.Enter(31,D.Frame^);
    Exit;
  B3300:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 3308;
    D.Enter(31,D.Frame^);
    Exit;
  B3308:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3314;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3314: goto B3314;
    else D.Trap('invalid continuation') end;
  B3314:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(26)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(26)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Check(Int64(v12)+Int64(v13)*3);
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.Words[D.Check(Int64(v11)+0)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3346, B3380;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3346: goto B3346;
      3380: goto B3380;
    else D.Trap('invalid continuation') end;
  B3346:
    D.SaveValues();
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(26)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Global(26)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*3);
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 3380;
    D.Enter(30,D.Frame^);
    Exit;
  B3380:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3381, B3388, B3393, B3398, B3403, B3408, B3413, B3418, B3423, B3428, B3433, B3438, B3443, B3448, B3453, B3458, B3463, B3482;
  var v1, v2: LongInt;
  begin
    case PC of
      3381: goto B3381;
      3388: goto B3388;
      3393: goto B3393;
      3398: goto B3398;
      3403: goto B3403;
      3408: goto B3408;
      3413: goto B3413;
      3418: goto B3418;
      3423: goto B3423;
      3428: goto B3428;
      3433: goto B3433;
      3438: goto B3438;
      3443: goto B3443;
      3448: goto B3448;
      3453: goto B3453;
      3458: goto B3458;
      3463: goto B3463;
      3482: goto B3482;
    else D.Trap('invalid continuation') end;
  B3381:
    D.Reserve(4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3388;
    D.Enter(14,D.Frame^);
    Exit;
  B3388:
    D.ResultWord(1);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 3393;
    D.Enter(14,D.Frame^);
    Exit;
  B3393:
    D.ResultWord(2);
    D.ResultWord(8);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 3398;
    D.Enter(14,D.Frame^);
    Exit;
  B3398:
    D.ResultWord(3);
    D.ResultWord(12);
    D.ResultWord(12);
    D.ResultWord(12);
    PC := 3403;
    D.Enter(14,D.Frame^);
    Exit;
  B3403:
    D.ResultWord(4);
    D.ResultWord(12);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3408;
    D.Enter(14,D.Frame^);
    Exit;
  B3408:
    D.ResultWord(5);
    D.ResultWord(12);
    D.ResultWord(4);
    D.ResultWord(8);
    PC := 3413;
    D.Enter(14,D.Frame^);
    Exit;
  B3413:
    D.ResultWord(6);
    D.ResultWord(12);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 3418;
    D.Enter(14,D.Frame^);
    Exit;
  B3418:
    D.ResultWord(7);
    D.ResultWord(12);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 3423;
    D.Enter(14,D.Frame^);
    Exit;
  B3423:
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 3428;
    D.Enter(14,D.Frame^);
    Exit;
  B3428:
    D.ResultWord(9);
    D.ResultWord(8);
    D.ResultWord(12);
    D.ResultWord(8);
    PC := 3433;
    D.Enter(14,D.Frame^);
    Exit;
  B3433:
    D.ResultWord(10);
    D.ResultWord(0);
    D.ResultWord(12);
    D.ResultWord(8);
    PC := 3438;
    D.Enter(14,D.Frame^);
    Exit;
  B3438:
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(12);
    D.ResultWord(12);
    PC := 3443;
    D.Enter(14,D.Frame^);
    Exit;
  B3443:
    D.ResultWord(12);
    D.ResultWord(12);
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 3448;
    D.Enter(14,D.Frame^);
    Exit;
  B3448:
    D.ResultWord(13);
    D.ResultWord(12);
    D.ResultWord(8);
    D.ResultWord(4);
    PC := 3453;
    D.Enter(14,D.Frame^);
    Exit;
  B3453:
    D.ResultWord(14);
    D.ResultWord(8);
    D.ResultWord(8);
    D.ResultWord(12);
    PC := 3458;
    D.Enter(14,D.Frame^);
    Exit;
  B3458:
    D.ResultWord(15);
    D.ResultWord(8);
    D.ResultWord(4);
    D.ResultWord(12);
    PC := 3463;
    D.Enter(14,D.Frame^);
    Exit;
  B3463:
    D.Words[D.Check(D.Frame^+4)] := 2031616;
    D.Words[D.Check(Int64(2031616)+0)] := 267911168;
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3482;
    D.Enter(21,D.Frame^);
    Exit;
  B3482:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3483, B3501, B3539, B3673, B3717, B3729;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      3483: goto B3483;
      3501: goto B3501;
      3539: goto B3539;
      3673: goto B3673;
      3717: goto B3717;
      3729: goto B3729;
    else D.Trap('invalid continuation') end;
  B3483:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(21)] := 2147483520;
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 3501;
    D.Invoke(D.Target(5),18);
    Exit;
  B3501:
    D.Words[D.Global(4)] := 4;
    D.Words[D.Global(9)] := 16;
    D.Words[D.Global(7)] := 480;
    D.Words[D.Global(8)] := 360;
    D.Words[D.Global(10)] := 8192;
    D.Words[D.Global(11)] := 16384;
    D.Words[D.Global(12)] := 24576;
    D.Words[D.Global(13)] := 2064384;
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 3539;
    D.Invoke(D.Target(3),1);
    Exit;
  B3539:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+15)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+8)] := 0;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+9)] := 0;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+0)] := 480;
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+1)] := 360;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+2)] := 16;
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+7)] := 8192;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+14)] := 0;
    v12 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v12)+16)] := v12;
    v13 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v13)+17)] := v13;
    v14 := D.Words[D.Global(3)];
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+4)] := v15;
    v16 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v16)+5)] := 0;
    v17 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v17)+6)] := 0;
    v18 := D.Words[D.Global(3)];
    v19 := D.Token(0,18);
    D.Words[D.Check(Int64(v18)+18)] := v19;
    v20 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v20)+19)] := 2147483520;
    v21 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v21)+10)] := 0;
    v22 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v22)+11)] := 479;
    v23 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v23)+12)] := 0;
    v24 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v24)+13)] := 359;
    v25 := D.Words[D.Global(7)];
    v26 := SarLongInt(v25,1 and 31);
    D.Words[D.Global(5)] := v26;
    v27 := D.Words[D.Global(8)];
    v28 := SarLongInt(v27,1 and 31);
    D.Words[D.Global(6)] := v28;
    D.Words[D.Global(20)] := 0;
    v29 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v29)+0)] := 1023;
    v30 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v30)+1)] := 387;
    v31 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v31)+2)] := 1795;
    v32 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v32)+3)] := 7227;
    v33 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v33)+4)] := 1767;
    v34 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v34)+5)] := 384;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(30)] := 0;
    D.Words[D.Global(31)] := 24;
    begin D.Step(3673); goto B3673 end;
  B3673:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(30)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(28)];
    v4 := D.Words[D.Global(30)];
    if (v4<0) or (v4>24) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Global(29)];
    v7 := D.Words[D.Global(30)];
    if (v7<0) or (v7>24) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v7))] := 1431655765;
    v8 := D.Words[D.Global(30)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Global(30)] := v9;
    v10 := D.Words[D.Global(31)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3673); goto B3673 end else begin D.Step(3717); goto B3717 end;
  B3717:
    v1 := D.Words[D.Global(27)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Global(28)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Words[D.Global(29)];
    D.Words[D.Global(16)] := v3;
    PC := 3729;
    D.Enter(32,D.Frame^);
    Exit;
  B3729:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    132..132: Routine18;
    134..196: Routine1;
    291..350: Routine2;
    351..579: Routine20;
    580..732: Routine21;
    733..946: Routine23;
    947..1026: Routine22;
    1027..1071: Routine3;
    1072..1089: Routine4;
    1090..1149: Routine5;
    1150..1387: Routine24;
    1388..1490: Routine6;
    1491..1574: Routine7;
    1575..1658: Routine9;
    1660..1885: Routine25;
    1886..1991: Routine8;
    1992..2276: Routine19;
    2286..2336: Routine12;
    2337..2394: Routine26;
    2395..2449: Routine27;
    2451..2474: Routine28;
    2475..2672: Routine10;
    2674..2730: Routine29;
    2760..3142: Routine11;
    3143..3146: Routine15;
    3147..3227: Routine16;
    3228..3246: Routine17;
    3247..3280: Routine31;
    3281..3308: Routine30;
    3314..3314: Routine13;
    3346..3380: Routine14;
    3381..3482: Routine32;
    3483..3729: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
